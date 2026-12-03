-- =============================================================================================
-- DEMO KATALOG — yalnızca `demo` profilinde yüklenir (spring.flyway.locations += classpath:db/demo).
--
--  * Tüm ürünler data_source = 'demo-seed'; API `demo: true` döner, uygulama "Demo veri" rozeti gösterir.
--  * Teknik değerler üretici veri sayfalarıyla DOĞRULANMADI (verified_at NULL). Emin olunmayan değerler
--    bilinçli olarak NULL bırakıldı: arayüzde "Bilinmiyor" görünür, uyumluluk motoru UNKNOWN üretir.
--  * Fiyat, stok veya mağaza verisi YOKTUR.
--  * Tekrarlanabilir (R__): içerik değişince demo kayıtları silinip yeniden yüklenir. Kimlikler slug'dan
--    türetildiği için (md5) yeniden yüklemede değişmez.
-- =============================================================================================

DELETE FROM products WHERE data_source = 'demo-seed';

INSERT INTO product_brands (name, slug) VALUES
    ('AMD', 'amd'), ('Intel', 'intel'), ('NVIDIA', 'nvidia'), ('ASUS', 'asus'), ('MSI', 'msi'),
    ('Gigabyte', 'gigabyte'), ('Corsair', 'corsair'), ('Kingston', 'kingston'), ('Samsung', 'samsung'),
    ('Fractal Design', 'fractal-design'), ('NZXT', 'nzxt'), ('Noctua', 'noctua'), ('Thermalright', 'thermalright')
ON CONFLICT DO NOTHING;

INSERT INTO products (id, category_code, brand_id, name, model, variant, slug, status, data_source)
SELECT md5('demo:' || v.slug)::uuid, v.category, b.id, v.name, v.model, v.variant, v.slug, 'ACTIVE', 'demo-seed'
FROM (VALUES
    ('CPU',         'amd',            'AMD Ryzen 7 7800X3D',                       'Ryzen 7 7800X3D',        NULL,                         'amd-ryzen-7-7800x3d'),
    ('CPU',         'amd',            'AMD Ryzen 5 7600',                          'Ryzen 5 7600',           NULL,                         'amd-ryzen-5-7600'),
    ('CPU',         'intel',          'Intel Core i5-13400F',                      'Core i5-13400F',         NULL,                         'intel-core-i5-13400f'),
    ('CPU',         'intel',          'Intel Core i7-14700K',                      'Core i7-14700K',         NULL,                         'intel-core-i7-14700k'),
    ('MOTHERBOARD', 'asus',           'ASUS TUF GAMING B650-PLUS WIFI',            'TUF GAMING B650-PLUS',   'WIFI',                       'asus-tuf-gaming-b650-plus-wifi'),
    ('MOTHERBOARD', 'msi',            'MSI PRO B760M-A WIFI DDR4',                 'PRO B760M-A',            'WIFI DDR4',                  'msi-pro-b760m-a-wifi-ddr4'),
    ('MOTHERBOARD', 'gigabyte',       'Gigabyte B650I AORUS ULTRA',                'B650I AORUS ULTRA',      NULL,                         'gigabyte-b650i-aorus-ultra'),
    ('MEMORY',      'corsair',        'Corsair Vengeance LPX 16GB (2x8GB) DDR4-3200 CL16', 'Vengeance LPX',  '16GB (2x8GB) DDR4-3200 CL16', 'corsair-vengeance-lpx-16gb-ddr4-3200'),
    ('MEMORY',      'kingston',       'Kingston FURY Beast 32GB (2x16GB) DDR5-6000', 'FURY Beast',           '32GB (2x16GB) DDR5-6000',    'kingston-fury-beast-32gb-ddr5-6000'),
    ('GPU',         'nvidia',         'NVIDIA GeForce RTX 4070 SUPER Founders Edition', 'GeForce RTX 4070 SUPER', 'Founders Edition',    'nvidia-geforce-rtx-4070-super-fe'),
    ('GPU',         'amd',            'AMD Radeon RX 7800 XT',                     'Radeon RX 7800 XT',      NULL,                         'amd-radeon-rx-7800-xt'),
    ('PSU',         'corsair',        'Corsair RM750e',                            'RM750e',                 NULL,                         'corsair-rm750e'),
    ('CASE',        'fractal-design', 'Fractal Design North',                      'North',                  NULL,                         'fractal-design-north'),
    ('CASE',        'nzxt',           'NZXT H5 Flow',                              'H5 Flow',                NULL,                         'nzxt-h5-flow'),
    ('CPU_COOLER',  'noctua',         'Noctua NH-D15',                             'NH-D15',                 NULL,                         'noctua-nh-d15'),
    ('CPU_COOLER',  'thermalright',   'Thermalright Peerless Assassin 120 SE',     'Peerless Assassin 120 SE', NULL,                       'thermalright-peerless-assassin-120-se'),
    ('SSD',         'samsung',        'Samsung 990 PRO 2TB',                       '990 PRO',                '2TB',                        'samsung-990-pro-2tb'),
    ('SSD',         'samsung',        'Samsung 990 PRO 1TB',                       '990 PRO',                '1TB',                        'samsung-990-pro-1tb')
) AS v(category, brand_slug, name, model, variant, slug)
JOIN product_brands b ON b.slug = v.brand_slug;

-- Üretici parça numaraları (yalnızca emin olunanlar). GTIN eklenmedi: uydurulmaz.
INSERT INTO product_identifiers (product_id, type, value, source)
SELECT p.id, 'MPN', v.mpn, 'demo-seed'
FROM (VALUES
    ('amd-ryzen-7-7800x3d',                  '100-100000910WOF'),
    ('intel-core-i5-13400f',                 'BX8071513400F'),
    ('intel-core-i7-14700k',                 'BX8071514700K'),
    ('corsair-vengeance-lpx-16gb-ddr4-3200', 'CMK16GX4M2B3200C16'),
    ('samsung-990-pro-2tb',                  'MZ-V9P2T0BW'),
    ('samsung-990-pro-1tb',                  'MZ-V9P1T0BW')
) AS v(slug, mpn)
JOIN products p ON p.slug = v.slug;

-- ---------------------------------------------------------------------------------------------
INSERT INTO cpu_specs (product_id, socket, generation, cores, threads, base_clock_mhz, boost_clock_mhz,
                       tdp_w, max_power_w, integrated_graphics, memory_types, max_memory_gb, pcie_generation, spec_source)
SELECT p.id, v.socket, v.gen, v.cores, v.threads, v.base, v.boost, v.tdp, v.maxp, v.igpu, v.mem::text[], v.maxmem, v.pcie,
       'demo-seed: doğrulanmamış'
FROM (VALUES
    ('amd-ryzen-7-7800x3d',  'AM5',     'Ryzen 7000 (Zen 4)',        8,  16, 4200, 5000, 120, 162,  true,  '{DDR5}',      NULL::integer, 5),
    ('amd-ryzen-5-7600',     'AM5',     'Ryzen 7000 (Zen 4)',        6,  12, 3800, 5100, 65,  88,   true,  '{DDR5}',      NULL::integer, 5),
    ('intel-core-i5-13400f', 'LGA1700', '13. nesil (Raptor Lake)',   10, 16, 2500, 4600, 65,  148,  false, '{DDR4,DDR5}', 192, 5),
    ('intel-core-i7-14700k', 'LGA1700', '14. nesil (Raptor Lake Refresh)', 20, 28, 3400, 5600, 125, 253, true, '{DDR4,DDR5}', 192, 5)
) AS v(slug, socket, gen, cores, threads, base, boost, tdp, maxp, igpu, mem, maxmem, pcie)
JOIN products p ON p.slug = v.slug;

-- Anakartlarda maks. bellek, M.2 ve SATA sayıları doğrulanamadığı için NULL bırakıldı.
INSERT INTO motherboard_specs (product_id, socket, chipset, form_factor, memory_type, memory_slots, spec_source)
SELECT p.id, v.socket, v.chipset, v.ff, v.mem, v.slots, 'demo-seed: doğrulanmamış'
FROM (VALUES
    ('asus-tuf-gaming-b650-plus-wifi', 'AM5',     'B650', 'ATX',       'DDR5', 4),
    ('msi-pro-b760m-a-wifi-ddr4',      'LGA1700', 'B760', 'MICRO_ATX', 'DDR4', 4),
    ('gigabyte-b650i-aorus-ultra',     'AM5',     'B650', 'MINI_ITX',  'DDR5', 2)
) AS v(slug, socket, chipset, ff, mem, slots)
JOIN products p ON p.slug = v.slug;

INSERT INTO memory_specs (product_id, memory_type, form_factor, module_count, module_capacity_gb, speed_mts,
                          cas_latency, ecc, registered, spec_source)
SELECT p.id, v.mem, 'DIMM', v.cnt, v.cap, v.speed, v.cl, false, false, 'demo-seed: doğrulanmamış'
FROM (VALUES
    ('corsair-vengeance-lpx-16gb-ddr4-3200', 'DDR4', 2, 8,  3200, 16),
    ('kingston-fury-beast-32gb-ddr5-6000',   'DDR5', 2, 16, 6000, NULL::smallint)
) AS v(slug, mem, cnt, cap, speed, cl)
JOIN products p ON p.slug = v.slug;

INSERT INTO gpu_specs (product_id, chip_vendor, gpu_chip, vram_gb, vram_type, length_mm, slot_width, board_power_w,
                       recommended_psu_w, pcie_generation, spec_source)
SELECT p.id, v.vendor, v.chip, v.vram, v.vtype, v.len, v.slot, v.power, v.psu, 4, 'demo-seed: doğrulanmamış'
FROM (VALUES
    ('nvidia-geforce-rtx-4070-super-fe', 'NVIDIA', 'GeForce RTX 4070 SUPER', 12, 'GDDR6X', 244,           2.0,           220, 650),
    ('amd-radeon-rx-7800-xt',            'AMD',    'Radeon RX 7800 XT',      16, 'GDDR6',  267::smallint, NULL::numeric, 263, 700)
) AS v(slug, vendor, chip, vram, vtype, len, slot, power, psu)
JOIN products p ON p.slug = v.slug;

INSERT INTO gpu_power_connectors (gpu_id, connector_type, quantity)
SELECT p.id, v.ctype, v.qty
FROM (VALUES
    ('nvidia-geforce-rtx-4070-super-fe', 'PCIE_12VHPWR', 1),
    ('amd-radeon-rx-7800-xt',            'PCIE_8PIN',    2)
) AS v(slug, ctype, qty)
JOIN products p ON p.slug = v.slug;

-- PSU uzunluğu ve konektör adetleri doğrulanamadı → NULL / satır yok (bilinmiyor).
INSERT INTO psu_specs (product_id, wattage, efficiency_rating, form_factor, atx_version, modularity, spec_source)
SELECT p.id, 750, 'GOLD', 'ATX', '3.0', 'FULL_MODULAR', 'demo-seed: doğrulanmamış'
FROM products p WHERE p.slug = 'corsair-rm750e';

INSERT INTO case_specs (product_id, motherboard_form_factors, psu_form_factors, max_gpu_length_mm, max_cooler_height_mm, spec_source)
SELECT p.id, '{ATX,MICRO_ATX,MINI_ITX}'::text[], '{ATX}'::text[], v.gpu, v.cooler, 'demo-seed: doğrulanmamış'
FROM (VALUES
    ('fractal-design-north', 355, 170),
    ('nzxt-h5-flow',         365, 165)
) AS v(slug, gpu, cooler)
JOIN products p ON p.slug = v.slug;

-- Soğutma kapasitesi (TDP) üreticiler tarafından tutarlı yayımlanmadığı için NULL.
INSERT INTO cooler_specs (product_id, cooler_type, sockets, height_mm, spec_source)
SELECT p.id, 'AIR', '{AM4,AM5,LGA1700}'::text[], v.height, 'demo-seed: doğrulanmamış'
FROM (VALUES
    ('noctua-nh-d15',                         165),
    ('thermalright-peerless-assassin-120-se', 155)
) AS v(slug, height)
JOIN products p ON p.slug = v.slug;

INSERT INTO storage_specs (product_id, form_factor, interface, pcie_generation, capacity_gb, spec_source)
SELECT p.id, 'M2_2280', 'NVME', 4, v.cap, 'demo-seed: doğrulanmamış'
FROM (VALUES
    ('samsung-990-pro-2tb', 2000),
    ('samsung-990-pro-1tb', 1000)
) AS v(slug, cap)
JOIN products p ON p.slug = v.slug;
