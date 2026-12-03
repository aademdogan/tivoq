package com.tivoq.catalog;

import static org.assertj.core.api.Assertions.assertThat;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.client.TestRestTemplate;
import org.springframework.boot.testcontainers.service.connection.ServiceConnection;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.ActiveProfiles;
import org.testcontainers.containers.GenericContainer;
import org.testcontainers.containers.PostgreSQLContainer;
import org.testcontainers.junit.jupiter.Container;
import org.testcontainers.junit.jupiter.Testcontainers;

/**
 * Katalog uçtan uca: V2 şeması + demo seed (Flyway), Hibernate şema doğrulaması, arama/filtre SQL'i,
 * Redis önbelleği. Demo verisi testler arasında değişmez; test kendi eklediği satırları kendisi siler.
 */
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
@ActiveProfiles({"test", "demo"})
@Testcontainers(disabledWithoutDocker = true)
class CatalogIntegrationTest {

    @Container
    @ServiceConnection
    static final PostgreSQLContainer<?> POSTGRES = new PostgreSQLContainer<>("postgres:17-alpine");

    @Container
    @ServiceConnection(name = "redis")
    static final GenericContainer<?> REDIS = new GenericContainer<>("redis:7.4-alpine").withExposedPorts(6379);

    @Autowired
    TestRestTemplate http;

    @Autowired
    JdbcTemplate jdbc;

    @Autowired
    ObjectMapper json;

    @Autowired
    StringRedisTemplate redis;

    @Test
    void categoryEnumMatchesReferenceTable() {
        var dbCodes = jdbc.queryForList("select code from product_categories", String.class);
        var enumCodes = Arrays.stream(ProductCategory.values()).map(Enum::name).toList();
        assertThat(dbCodes).containsExactlyInAnyOrderElementsOf(enumCodes);
    }

    @Test
    void categoriesAreOrdered() {
        JsonNode body = getJson("/api/v1/categories");
        assertThat(body.size()).isEqualTo(ProductCategory.values().length);
        assertThat(body.get(0).get("code").asText()).isEqualTo("CPU");
        assertThat(body.get(0).get("name").asText()).isEqualTo("İşlemci");
    }

    @Test
    void listsDemoProductsByCategoryWithKeySpecs() {
        JsonNode page = getJson("/api/v1/products?category=CPU");
        assertThat(page.get("totalElements").asInt()).isEqualTo(4);
        JsonNode first = page.get("items").get(0);
        assertThat(first.get("demo").asBoolean()).isTrue();
        assertThat(names(page)).containsExactly(
                "AMD Ryzen 5 7600", "AMD Ryzen 7 7800X3D", "Intel Core i5-13400F", "Intel Core i7-14700K");
        assertThat(first.get("keySpecs")).isNotEmpty();
    }

    @Test
    void searchIsCaseInsensitiveUnderTurkishLocale() {
        // JVM tr-TR ile çalışır (surefire). "INTEL".toLowerCase(tr) = "ıntel" olurdu; Locale.ROOT kullanılmalı.
        assertThat(names(getJson("/api/v1/products?q=INTEL"))).hasSize(2);
        assertThat(names(getJson("/api/v1/products?q=ryzen 7"))).containsExactly("AMD Ryzen 7 7800X3D");
    }

    @Test
    void searchMatchesExactManufacturerPartNumber() {
        assertThat(names(getJson("/api/v1/products?q=cmk16gx4m2b3200c16")))
                .containsExactly("Corsair Vengeance LPX 16GB (2x8GB) DDR4-3200 CL16");
    }

    @Test
    void likeWildcardsInQueryAreLiteral() {
        assertThat(names(getJson("/api/v1/products?q=%"))).isEmpty();
        assertThat(names(getJson("/api/v1/products?q=_"))).isEmpty();
    }

    @Test
    void specFiltersMatchOnlyKnownValues() {
        assertThat(names(getJson("/api/v1/products?socket=am5"))).containsExactlyInAnyOrder(
                "AMD Ryzen 5 7600", "AMD Ryzen 7 7800X3D", "ASUS TUF GAMING B650-PLUS WIFI", "Gigabyte B650I AORUS ULTRA");
        assertThat(names(getJson("/api/v1/products?memoryType=DDR4"))).containsExactlyInAnyOrder(
                "MSI PRO B760M-A WIFI DDR4", "Corsair Vengeance LPX 16GB (2x8GB) DDR4-3200 CL16");
        assertThat(names(getJson("/api/v1/products?formFactor=MINI_ITX"))).containsExactly("Gigabyte B650I AORUS ULTRA");
        assertThat(names(getJson("/api/v1/products?category=MOTHERBOARD&socket=LGA1700&memoryType=DDR5"))).isEmpty();
    }

    @Test
    void unknownSpecsAndDraftsAreNeverReturned() {
        UUID brand = jdbc.queryForObject("select id from product_brands where slug = 'asus'", UUID.class);
        UUID unknownBoard = UUID.randomUUID();
        UUID noSpecBoard = UUID.randomUUID();
        UUID draft = UUID.randomUUID();
        try {
            insertProduct(unknownBoard, brand, "Test Anakart Bilinmeyen Soket", "test-unknown-socket", "ACTIVE");
            jdbc.update("insert into motherboard_specs (product_id, spec_source) values (?, 'test')", unknownBoard);
            insertProduct(noSpecBoard, brand, "Test Anakart Spec Yok", "test-no-spec", "ACTIVE");
            insertProduct(draft, brand, "Test Anakart Taslak", "test-draft", "DRAFT");
            jdbc.update("insert into motherboard_specs (product_id, socket, spec_source) values (?, 'AM5', 'test')", draft);

            assertThat(names(getJson("/api/v1/products?q=test anakart"))).containsExactlyInAnyOrder(
                    "Test Anakart Bilinmeyen Soket", "Test Anakart Spec Yok");
            assertThat(names(getJson("/api/v1/products?socket=AM5"))).doesNotContain(
                    "Test Anakart Bilinmeyen Soket", "Test Anakart Spec Yok", "Test Anakart Taslak");
            assertThat(http.getForEntity("/api/v1/products/" + draft, String.class).getStatusCode())
                    .isEqualTo(HttpStatus.NOT_FOUND);

            JsonNode detail = getJson("/api/v1/products/" + noSpecBoard);
            assertThat(detail.get("missingCriticalSpecs")).hasSizeGreaterThan(3);
            assertThat(detail.get("provenance").get("verified").asBoolean()).isFalse();
        } finally {
            jdbc.update("delete from products where id in (?, ?, ?)", unknownBoard, noSpecBoard, draft);
        }
    }

    @Test
    void detailShowsSpecsUnknownsProvenanceAndIsCached() {
        UUID id = jdbc.queryForObject("select id from products where slug = 'msi-pro-b760m-a-wifi-ddr4'", UUID.class);

        JsonNode detail = getJson("/api/v1/products/" + id);
        assertThat(detail.get("categoryName").asText()).isEqualTo("Anakart");
        assertThat(detail.get("demo").asBoolean()).isTrue();
        assertThat(detail.get("provenance").get("dataSource").asText()).isEqualTo("demo-seed");
        assertThat(detail.get("provenance").get("verified").asBoolean()).isFalse();
        // Demo seed'de anakart maks. bellek / M.2 / SATA bilinçli olarak bilinmiyor.
        assertThat(detail.get("missingCriticalSpecs").toString()).contains("Maks. bellek", "M.2 yuvası", "SATA portu");
        JsonNode socket = detail.get("specGroups").get(0).get("items").get(0);
        assertThat(socket.get("value").asText()).isEqualTo("LGA1700");
        assertThat(socket.get("known").asBoolean()).isTrue();

        String key = "tivoq:catalog-product-detail::" + id;
        assertThat(redis.keys(key)).hasSize(1);
        // TTL paylaşılan yapılandırmadan (30m) gelir; katalog serializer'ı onu ezmemeli.
        assertThat(redis.getExpire(key)).isBetween(25L * 60, 30L * 60);
        assertThat(getJson("/api/v1/products/" + id)).isEqualTo(detail);
    }

    @Test
    void unknownProductIs404ProblemDetail() {
        ResponseEntity<String> response = http.getForEntity("/api/v1/products/" + UUID.randomUUID(), String.class);
        assertThat(response.getStatusCode()).isEqualTo(HttpStatus.NOT_FOUND);
        assertThat(response.getBody()).contains("\"code\":\"RESOURCE_NOT_FOUND\"");
    }

    @Test
    void brandsOnlyWithActiveProducts() {
        JsonNode body = getJson("/api/v1/brands?category=GPU");
        List<String> slugs = new ArrayList<>();
        body.forEach(b -> slugs.add(b.get("slug").asText()));
        assertThat(slugs).containsExactlyInAnyOrder("amd", "nvidia");
    }

    private void insertProduct(UUID id, UUID brand, String name, String slug, String status) {
        jdbc.update("""
                insert into products (id, category_code, brand_id, name, model, slug, status, data_source)
                values (?, 'MOTHERBOARD', ?, ?, 'Test', ?, ?, 'test')""", id, brand, name, slug, status);
    }

    private JsonNode getJson(String path) {
        ResponseEntity<String> response = http.getForEntity(path, String.class);
        assertThat(response.getStatusCode()).as(path + " → " + response.getBody()).isEqualTo(HttpStatus.OK);
        try {
            return json.readTree(response.getBody());
        } catch (Exception e) {
            throw new AssertionError(e);
        }
    }

    private static List<String> names(JsonNode page) {
        List<String> names = new ArrayList<>();
        page.get("items").forEach(i -> names.add(i.get("name").asText()));
        return names;
    }
}
