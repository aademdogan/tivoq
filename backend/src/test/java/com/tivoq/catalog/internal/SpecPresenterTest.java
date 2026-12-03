package com.tivoq.catalog.internal;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import com.tivoq.catalog.ProductCategory;
import com.tivoq.catalog.api.ProductDetailResponse.SpecItem;
import com.tivoq.shared.error.InvalidRequestException;
import java.util.List;
import org.junit.jupiter.api.Test;

class SpecPresenterTest {

    private final SpecPresenter presenter = new SpecPresenter();

    @Test
    void missingSpecRowShowsEveryFieldAsUnknown() {
        for (ProductCategory category : ProductCategory.values()) {
            SpecSheet sheet = presenter.present(category, null);
            List<SpecItem> items = sheet.groups().stream().flatMap(g -> g.items().stream()).toList();
            assertThat(items).allSatisfy(i -> {
                assertThat(i.known()).isFalse();
                assertThat(i.value()).isEqualTo(SpecSheet.UNKNOWN);
            });
            assertThat(sheet.keySpecs()).isEmpty();
            if (category.specKind() != ProductCategory.SpecKind.NONE) {
                assertThat(sheet.missingCritical()).as(category.name()).isNotEmpty();
            }
        }
    }

    @Test
    void sheetFlagsOnlyUnknownCriticalItems() {
        SpecSheet sheet = new SpecSheet()
                .group("A").critical("a", "Bilinen", "x").critical("b", "Eksik", null).info("c", "Bilgi", null);
        assertThat(sheet.missingCritical()).containsExactly("Eksik");
        assertThat(sheet.groups().get(0).items()).hasSize(3);
    }

    @Test
    void keySpecsSkipUnknownAndAreCapped() {
        SpecSheet sheet = new SpecSheet().key(null).key("1").key("2").key("3").key("4").key("5");
        assertThat(sheet.keySpecs()).containsExactly("1", "2", "3", "4");
    }

    @Test
    void emptyGroupsAreDropped() {
        assertThat(new SpecSheet().group("Boş").groups()).isEmpty();
    }

    @Test
    void sortParamIsWhitelisted() {
        assertThat(ProductSort.fromParam("name")).isEqualTo(ProductSort.NAME_ASC);
        assertThat(ProductSort.fromParam("-name")).isEqualTo(ProductSort.NAME_DESC);
        assertThat(ProductSort.fromParam("newest")).isEqualTo(ProductSort.NEWEST);
        assertThatThrownBy(() -> ProductSort.fromParam("price")).isInstanceOf(InvalidRequestException.class);
        assertThatThrownBy(() -> ProductSort.fromParam("NAME")).isInstanceOf(InvalidRequestException.class);
    }
}
