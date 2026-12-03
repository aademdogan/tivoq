-- Faz 2: Ürün kataloğu.
-- İlkeler (docs/architecture/adr/0002-specification-storage.md):
--   * Uyumluluk-kritik özellikler kategori başına tip güvenli tablolarda; gösterim amaçlı olanlar products.extra_specs (JSONB).
--   * Spec kolonları nullable: NULL = "bilinmiyor". Varsayılan değer uydurulmaz.
--   * Enum benzeri değerler normalize edilmiş büyük harf metin + CHECK kısıtı.
--   * Her spec satırında provenans: spec_source, verified_at, verified_by.

-- ---------------------------------------------------------------------------------------------
-- Referans: kategoriler (gerçek referans verisi, demo değil)
-- ---------------------------------------------------------------------------------------------
CREATE TABLE product_categories (
    code               text PRIMARY KEY CHECK (code ~ '^[A-Z_]+$'),
    name               text     NOT NULL,
    sort_order         smallint NOT NULL,
    build_component    boolean  NOT NULL
);

INSERT INTO product_categories (code, name, sort_order, build_component) VALUES
    ('CPU',           'İşlemci',             10,  true),
    ('MOTHERBOARD',   'Anakart',             20,  true),
    ('MEMORY',        'Bellek (RAM)',        30,  true),
    ('GPU',           'Ekran Kartı',         40,  true),
    ('SSD',           'SSD',                 50,  true),
    ('HDD',           'HDD',                 60,  true),
    ('PSU',           'Güç Kaynağı',         70,  true),
    ('CASE',          'Kasa',                80,  true),
    ('CPU_COOLER',    'İşlemci Soğutucusu',  90,  true),
    ('CASE_FAN',      'Kasa Fanı',           100, true),
    ('THERMAL_PASTE', 'Termal Macun',        110, false),
    ('MONITOR',       'Monitör',             120, false),
    ('KEYBOARD',      'Klavye',              130, false),
    ('MOUSE',         'Mouse',               140, false),
    ('HEADSET',       'Kulaklık',            150, false),
    ('OTHER',         'Diğer',               160, false);

-- ---------------------------------------------------------------------------------------------
-- Markalar ve ürünler
-- ---------------------------------------------------------------------------------------------
CREATE TABLE product_brands (
    id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name        citext      NOT NULL UNIQUE,
    slug        text        NOT NULL UNIQUE CHECK (slug ~ '^[a-z0-9-]+$'),
    created_at  timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE products (
    id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    category_code  text        NOT NULL REFERENCES product_categories (code),
    brand_id       uuid        NOT NULL REFERENCES product_brands (id),
    -- Marka + model + varyant; listeleme ve arama için uygulama tarafından üretilir.
    name           text        NOT NULL CHECK (length(name) BETWEEN 2 AND 200),
    model          text        NOT NULL CHECK (length(model) BETWEEN 1 AND 150),
    -- Ayırt edici varyant: "SUPER", "OC", "2TB", "2x16GB" ... Eşleştirmede birleştirmeyi engeller.
    variant        text,
    slug           text        NOT NULL UNIQUE CHECK (slug ~ '^[a-z0-9-]+$'),
    image_url      text        CHECK (image_url IS NULL OR image_url ~ '^https://'),
    status         text        NOT NULL DEFAULT 'DRAFT' CHECK (status IN ('DRAFT', 'ACTIVE', 'DISCONTINUED')),
    extra_specs    jsonb       NOT NULL DEFAULT '{}'::jsonb CHECK (jsonb_typeof(extra_specs) = 'object'),
    -- Kaydın kaynağı: 'demo-seed', 'manual:<admin>', 'manufacturer:<url>' ...
    data_source    text        NOT NULL,
    created_at     timestamptz NOT NULL DEFAULT now(),
    updated_at     timestamptz NOT NULL DEFAULT now(),
    version        bigint      NOT NULL DEFAULT 0
);

CREATE INDEX products_category_status_idx ON products (category_code, status);
CREATE INDEX products_brand_idx ON products (brand_id);
-- '%arama%' sorguları için trigram indeksi (lower(name) LIKE ...)
CREATE INDEX products_name_trgm_idx ON products USING gin (lower(name) gin_trgm_ops);

CREATE TABLE product_identifiers (
    id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id  uuid NOT NULL REFERENCES products (id) ON DELETE CASCADE,
    type        text NOT NULL CHECK (type IN ('GTIN', 'MPN', 'SKU')),
    -- Normalize edilmiş: büyük harf, boşluksuz
    value       text NOT NULL CHECK (value ~ '^[A-Z0-9._/-]+$'),
    source      text NOT NULL,
    UNIQUE (product_id, type, value)
);
-- Aynı GTIN iki farklı ürüne ait olamaz (eşleştirme motorunun en güçlü kanıtı).
CREATE UNIQUE INDEX product_identifiers_gtin_uq ON product_identifiers (value) WHERE type = 'GTIN';
CREATE INDEX product_identifiers_lookup_idx ON product_identifiers (type, value);

-- ---------------------------------------------------------------------------------------------
-- Kategoriye özel teknik özellikler (1:1, PK = product_id)
-- ---------------------------------------------------------------------------------------------
CREATE TABLE cpu_specs (
    product_id           uuid PRIMARY KEY REFERENCES products (id) ON DELETE CASCADE,
    socket               text CHECK (socket ~ '^[A-Z0-9]+$'),
    generation           text,
    cores                smallint CHECK (cores > 0),
    threads              smallint CHECK (threads > 0),
    base_clock_mhz       integer  CHECK (base_clock_mhz > 0),
    boost_clock_mhz      integer  CHECK (boost_clock_mhz > 0),
    tdp_w                smallint CHECK (tdp_w > 0),
    max_power_w          smallint CHECK (max_power_w > 0),
    integrated_graphics  boolean,
    memory_types         text[]   CHECK (memory_types <@ ARRAY['DDR3', 'DDR4', 'DDR5']),
    max_memory_gb        integer  CHECK (max_memory_gb > 0),
    pcie_generation      smallint CHECK (pcie_generation BETWEEN 1 AND 6),
    spec_source          text NOT NULL,
    verified_at          timestamptz,
    verified_by          text,
    CHECK (threads IS NULL OR cores IS NULL OR threads >= cores)
);
CREATE INDEX cpu_specs_socket_idx ON cpu_specs (socket);

CREATE TABLE motherboard_specs (
    product_id            uuid PRIMARY KEY REFERENCES products (id) ON DELETE CASCADE,
    socket                text CHECK (socket ~ '^[A-Z0-9]+$'),
    chipset               text,
    form_factor           text CHECK (form_factor IN ('E_ATX', 'ATX', 'MICRO_ATX', 'MINI_ITX')),
    memory_type           text CHECK (memory_type IN ('DDR3', 'DDR4', 'DDR5')),
    memory_slots          smallint CHECK (memory_slots > 0),
    max_memory_gb         integer  CHECK (max_memory_gb > 0),
    max_memory_speed_mts  integer  CHECK (max_memory_speed_mts > 0),
    ecc_support           boolean,
    sata_ports            smallint CHECK (sata_ports >= 0),
    m2_slots              smallint CHECK (m2_slots >= 0),
    pcie_x16_slots        smallint CHECK (pcie_x16_slots >= 0),
    spec_source           text NOT NULL,
    verified_at           timestamptz,
    verified_by           text
);
CREATE INDEX motherboard_specs_filter_idx ON motherboard_specs (socket, form_factor, memory_type);

-- Üreticinin CPU destek listesi. Satır yoksa "bilinmiyor"dur, "desteklenmiyor" değil.
CREATE TABLE motherboard_cpu_support (
    motherboard_id    uuid NOT NULL REFERENCES motherboard_specs (product_id) ON DELETE CASCADE,
    cpu_id            uuid NOT NULL REFERENCES cpu_specs (product_id) ON DELETE CASCADE,
    min_bios_version  text,
    source            text NOT NULL,
    PRIMARY KEY (motherboard_id, cpu_id)
);

CREATE TABLE memory_specs (
    product_id          uuid PRIMARY KEY REFERENCES products (id) ON DELETE CASCADE,
    memory_type         text CHECK (memory_type IN ('DDR3', 'DDR4', 'DDR5')),
    form_factor         text CHECK (form_factor IN ('DIMM', 'SODIMM')),
    module_count        smallint CHECK (module_count > 0),
    module_capacity_gb  smallint CHECK (module_capacity_gb > 0),
    speed_mts           integer  CHECK (speed_mts > 0),
    cas_latency         smallint CHECK (cas_latency > 0),
    ecc                 boolean,
    registered          boolean,
    spec_source         text NOT NULL,
    verified_at         timestamptz,
    verified_by         text
);
CREATE INDEX memory_specs_type_idx ON memory_specs (memory_type);

CREATE TABLE gpu_specs (
    product_id         uuid PRIMARY KEY REFERENCES products (id) ON DELETE CASCADE,
    chip_vendor        text CHECK (chip_vendor IN ('NVIDIA', 'AMD', 'INTEL')),
    gpu_chip           text,
    vram_gb            smallint CHECK (vram_gb > 0),
    vram_type          text,
    length_mm          smallint CHECK (length_mm > 0),
    slot_width         numeric(3, 1) CHECK (slot_width > 0),
    board_power_w      smallint CHECK (board_power_w > 0),
    recommended_psu_w  smallint CHECK (recommended_psu_w > 0),
    pcie_generation    smallint CHECK (pcie_generation BETWEEN 1 AND 6),
    spec_source        text NOT NULL,
    verified_at        timestamptz,
    verified_by        text
);

CREATE TABLE gpu_power_connectors (
    gpu_id          uuid     NOT NULL REFERENCES gpu_specs (product_id) ON DELETE CASCADE,
    connector_type  text     NOT NULL CHECK (connector_type IN ('PCIE_6PIN', 'PCIE_8PIN', 'PCIE_12VHPWR', 'PCIE_12V_2X6')),
    quantity        smallint NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (gpu_id, connector_type)
);

CREATE TABLE psu_specs (
    product_id         uuid PRIMARY KEY REFERENCES products (id) ON DELETE CASCADE,
    wattage            smallint CHECK (wattage > 0),
    efficiency_rating  text CHECK (efficiency_rating IN ('NONE', 'WHITE', 'BRONZE', 'SILVER', 'GOLD', 'PLATINUM', 'TITANIUM')),
    form_factor        text CHECK (form_factor IN ('ATX', 'SFX', 'SFX_L')),
    atx_version        text,
    modularity         text CHECK (modularity IN ('NON_MODULAR', 'SEMI_MODULAR', 'FULL_MODULAR')),
    length_mm          smallint CHECK (length_mm > 0),
    spec_source        text NOT NULL,
    verified_at        timestamptz,
    verified_by        text
);

CREATE TABLE psu_connectors (
    psu_id          uuid     NOT NULL REFERENCES psu_specs (product_id) ON DELETE CASCADE,
    connector_type  text     NOT NULL CHECK (connector_type IN ('PCIE_6PIN', 'PCIE_8PIN', 'PCIE_12VHPWR', 'PCIE_12V_2X6')),
    quantity        smallint NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (psu_id, connector_type)
);

CREATE TABLE case_specs (
    product_id                uuid PRIMARY KEY REFERENCES products (id) ON DELETE CASCADE,
    motherboard_form_factors  text[]   CHECK (motherboard_form_factors <@ ARRAY['E_ATX', 'ATX', 'MICRO_ATX', 'MINI_ITX']),
    psu_form_factors          text[]   CHECK (psu_form_factors <@ ARRAY['ATX', 'SFX', 'SFX_L']),
    max_gpu_length_mm         smallint CHECK (max_gpu_length_mm > 0),
    max_cooler_height_mm      smallint CHECK (max_cooler_height_mm > 0),
    max_psu_length_mm         smallint CHECK (max_psu_length_mm > 0),
    expansion_slots           smallint CHECK (expansion_slots > 0),
    spec_source               text NOT NULL,
    verified_at               timestamptz,
    verified_by               text
);

CREATE TABLE case_radiator_mounts (
    case_id      uuid     NOT NULL REFERENCES case_specs (product_id) ON DELETE CASCADE,
    position     text     NOT NULL CHECK (position IN ('FRONT', 'TOP', 'REAR', 'SIDE', 'BOTTOM')),
    max_size_mm  smallint NOT NULL CHECK (max_size_mm IN (120, 140, 240, 280, 360, 420)),
    PRIMARY KEY (case_id, position)
);

CREATE TABLE cooler_specs (
    product_id        uuid PRIMARY KEY REFERENCES products (id) ON DELETE CASCADE,
    cooler_type       text CHECK (cooler_type IN ('AIR', 'AIO')),
    sockets           text[],
    height_mm         smallint CHECK (height_mm > 0),
    radiator_size_mm  smallint CHECK (radiator_size_mm IN (120, 140, 240, 280, 360, 420)),
    rated_tdp_w       smallint CHECK (rated_tdp_w > 0),
    spec_source       text NOT NULL,
    verified_at       timestamptz,
    verified_by       text
);

CREATE TABLE storage_specs (
    product_id       uuid PRIMARY KEY REFERENCES products (id) ON DELETE CASCADE,
    form_factor      text CHECK (form_factor IN ('M2_2230', 'M2_2242', 'M2_2280', 'M2_22110', 'SATA_2_5', 'SATA_3_5')),
    interface        text CHECK (interface IN ('NVME', 'SATA')),
    pcie_generation  smallint CHECK (pcie_generation BETWEEN 1 AND 6),
    capacity_gb      integer  CHECK (capacity_gb > 0),
    rpm              smallint CHECK (rpm > 0),
    spec_source      text NOT NULL,
    verified_at      timestamptz,
    verified_by      text,
    CHECK (interface <> 'NVME' OR form_factor IS NULL OR form_factor LIKE 'M2_%')
);
