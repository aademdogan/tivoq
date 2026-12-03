package com.tivoq.catalog.internal;

import static com.tivoq.catalog.internal.Fmt.capacity;
import static com.tivoq.catalog.internal.Fmt.ghz;
import static com.tivoq.catalog.internal.Fmt.list;
import static com.tivoq.catalog.internal.Fmt.map;
import static com.tivoq.catalog.internal.Fmt.pair;
import static com.tivoq.catalog.internal.Fmt.pcie;
import static com.tivoq.catalog.internal.Fmt.slots;
import static com.tivoq.catalog.internal.Fmt.unit;
import static com.tivoq.catalog.internal.Fmt.yesNo;

import com.tivoq.catalog.ProductCategory;
import com.tivoq.catalog.domain.AbstractSpec;
import com.tivoq.catalog.domain.CaseSpec;
import com.tivoq.catalog.domain.CoolerSpec;
import com.tivoq.catalog.domain.CpuSpec;
import com.tivoq.catalog.domain.GpuSpec;
import com.tivoq.catalog.domain.MemorySpec;
import com.tivoq.catalog.domain.MotherboardSpec;
import com.tivoq.catalog.domain.PowerConnector;
import com.tivoq.catalog.domain.PsuSpec;
import com.tivoq.catalog.domain.RadiatorMount;
import com.tivoq.catalog.domain.StorageSpec;
import com.tivoq.catalog.spec.CoolerType;
import com.tivoq.catalog.spec.EfficiencyRating;
import com.tivoq.catalog.spec.MemoryFormFactor;
import com.tivoq.catalog.spec.MemoryType;
import com.tivoq.catalog.spec.MotherboardFormFactor;
import com.tivoq.catalog.spec.PsuFormFactor;
import com.tivoq.catalog.spec.PsuModularity;
import com.tivoq.catalog.spec.StorageFormFactor;
import com.tivoq.catalog.spec.StorageInterface;
import java.util.Comparator;
import java.util.function.Function;
import org.springframework.lang.Nullable;
import org.springframework.stereotype.Component;

/**
 * Teknik özellikleri istemcinin doğrudan gösterebileceği gruplara çevirir.
 *
 * <p>Biçimlendirme ve "kritik" işaretlemesi sunucudadır: mobil uygulama iş kuralı tekrar etmez. Spec satırı
 * hiç yoksa ({@code spec == null}) tüm alanlar "Bilinmiyor" olarak listelenir; eksiklik gizlenmez.
 */
@Component
class SpecPresenter {

    SpecSheet present(ProductCategory category, @Nullable AbstractSpec spec) {
        SpecSheet sheet = new SpecSheet();
        switch (category.specKind()) {
            case CPU -> cpu(sheet, cast(spec, CpuSpec.class));
            case MOTHERBOARD -> motherboard(sheet, cast(spec, MotherboardSpec.class));
            case MEMORY -> memory(sheet, cast(spec, MemorySpec.class));
            case GPU -> gpu(sheet, cast(spec, GpuSpec.class));
            case PSU -> psu(sheet, cast(spec, PsuSpec.class));
            case CASE -> pcCase(sheet, cast(spec, CaseSpec.class));
            case COOLER -> cooler(sheet, cast(spec, CoolerSpec.class));
            case STORAGE -> storage(sheet, cast(spec, StorageSpec.class), category == ProductCategory.HDD);
            case NONE -> { }
        }
        return sheet;
    }

    private void cpu(SpecSheet s, @Nullable CpuSpec c) {
        String socket = get(c, CpuSpec::getSocket);
        String coreThread = pair(get(c, CpuSpec::getCores), get(c, CpuSpec::getThreads), " / ");
        s.group("Temel")
                .critical("socket", "Soket", socket)
                .info("generation", "Nesil", get(c, CpuSpec::getGeneration))
                .info("coresThreads", "Çekirdek / İzlek", coreThread)
                .info("clocks", "Temel / Maks. frekans",
                        pair(ghz(get(c, CpuSpec::getBaseClockMhz)), ghz(get(c, CpuSpec::getBoostClockMhz)), " / "));
        s.group("Güç")
                .critical("tdp", "TDP", unit(get(c, CpuSpec::getTdpW), "W"))
                .critical("maxPower", "Maks. güç tüketimi", unit(get(c, CpuSpec::getMaxPowerW), "W"));
        s.group("Bellek ve bağlantı")
                .critical("memoryTypes", "Desteklenen bellek", list(get(c, CpuSpec::getMemoryTypes), MemoryType::label))
                .info("maxMemory", "Maks. bellek", unit(get(c, CpuSpec::getMaxMemoryGb), "GB"))
                .info("pcie", "PCIe nesli", pcie(get(c, CpuSpec::getPcieGeneration)))
                .critical("integratedGraphics", "Dahili grafik", yesNo(get(c, CpuSpec::getIntegratedGraphics)));
        s.key(socket)
                .key(map(get(c, CpuSpec::getCores), v -> v + " çekirdek"))
                .key(unit(get(c, CpuSpec::getTdpW), "W TDP"));
    }

    private void motherboard(SpecSheet s, @Nullable MotherboardSpec m) {
        String socket = get(m, MotherboardSpec::getSocket);
        String formFactor = map(get(m, MotherboardSpec::getFormFactor), MotherboardFormFactor::label);
        String memoryType = map(get(m, MotherboardSpec::getMemoryType), MemoryType::label);
        s.group("Platform")
                .critical("socket", "Soket", socket)
                .info("chipset", "Yonga seti", get(m, MotherboardSpec::getChipset))
                .critical("formFactor", "Form faktörü", formFactor);
        s.group("Bellek")
                .critical("memoryType", "Bellek türü", memoryType)
                .critical("memorySlots", "Bellek yuvası", unit(get(m, MotherboardSpec::getMemorySlots), "adet"))
                .critical("maxMemory", "Maks. bellek", unit(get(m, MotherboardSpec::getMaxMemoryGb), "GB"))
                .info("maxMemorySpeed", "Maks. bellek hızı", unit(get(m, MotherboardSpec::getMaxMemorySpeedMts), "MT/s"))
                .info("ecc", "ECC desteği", yesNo(get(m, MotherboardSpec::getEccSupport)));
        s.group("Depolama ve genişleme")
                .critical("m2Slots", "M.2 yuvası", unit(get(m, MotherboardSpec::getM2Slots), "adet"))
                .critical("sataPorts", "SATA portu", unit(get(m, MotherboardSpec::getSataPorts), "adet"))
                .info("pcieX16Slots", "PCIe x16 yuvası", unit(get(m, MotherboardSpec::getPcieX16Slots), "adet"));
        s.key(socket).key(get(m, MotherboardSpec::getChipset)).key(formFactor).key(memoryType);
    }

    private void memory(SpecSheet s, @Nullable MemorySpec r) {
        String type = map(get(r, MemorySpec::getMemoryType), MemoryType::label);
        String kit = pair(get(r, MemorySpec::getModuleCount), map(get(r, MemorySpec::getModuleCapacityGb), v -> v + " GB"), " × ");
        String speed = unit(get(r, MemorySpec::getSpeedMts), "MT/s");
        String cl = map(get(r, MemorySpec::getCasLatency), v -> "CL" + v);
        s.group("Modül")
                .critical("memoryType", "Bellek türü", type)
                .critical("formFactor", "Form faktörü", map(get(r, MemorySpec::getFormFactor), MemoryFormFactor::label))
                .critical("kit", "Kit", kit)
                .info("totalCapacity", "Toplam kapasite", unit(get(r, MemorySpec::getTotalCapacityGb), "GB"));
        s.group("Performans")
                .critical("speed", "Hız", speed)
                .info("casLatency", "Gecikme (CAS)", cl);
        s.group("Sunucu özellikleri")
                .critical("ecc", "ECC", yesNo(get(r, MemorySpec::getEcc)))
                .info("registered", "Registered (RDIMM)", yesNo(get(r, MemorySpec::getRegistered)));
        s.key(type).key(kit).key(speed).key(cl);
    }

    private void gpu(SpecSheet s, @Nullable GpuSpec g) {
        String vram = pair(map(get(g, GpuSpec::getVramGb), v -> v + " GB"), get(g, GpuSpec::getVramType), " ");
        if (vram == null) {
            vram = unit(get(g, GpuSpec::getVramGb), "GB");
        }
        String length = unit(get(g, GpuSpec::getLengthMm), "mm");
        String power = unit(get(g, GpuSpec::getBoardPowerW), "W");
        s.group("Grafik işlemcisi")
                .info("gpuChip", "GPU", get(g, GpuSpec::getGpuChip))
                .info("vram", "Bellek", vram)
                .info("pcie", "Arayüz", pcie(get(g, GpuSpec::getPcieGeneration)));
        s.group("Fiziksel")
                .critical("length", "Uzunluk", length)
                .critical("slotWidth", "Kalınlık", slots(get(g, GpuSpec::getSlotWidth)));
        s.group("Güç")
                .critical("boardPower", "Kart gücü", power)
                .critical("recommendedPsu", "Önerilen PSU", unit(get(g, GpuSpec::getRecommendedPsuW), "W"))
                .critical("powerConnectors", "Güç konektörleri", connectors(g == null ? null : g.getPowerConnectors()));
        s.key(get(g, GpuSpec::getGpuChip)).key(map(get(g, GpuSpec::getVramGb), v -> v + " GB")).key(length).key(power);
    }

    private void psu(SpecSheet s, @Nullable PsuSpec p) {
        String watt = unit(get(p, PsuSpec::getWattage), "W");
        String efficiency = map(get(p, PsuSpec::getEfficiencyRating), EfficiencyRating::label);
        String formFactor = map(get(p, PsuSpec::getFormFactor), PsuFormFactor::label);
        String modularity = map(get(p, PsuSpec::getModularity), PsuModularity::label);
        s.group("Güç")
                .critical("wattage", "Güç", watt)
                .info("efficiency", "Verimlilik", efficiency)
                .info("atxVersion", "ATX sürümü", get(p, PsuSpec::getAtxVersion));
        s.group("Fiziksel")
                .critical("formFactor", "Form faktörü", formFactor)
                .critical("length", "Uzunluk", unit(get(p, PsuSpec::getLengthMm), "mm"))
                .info("modularity", "Kablo yapısı", modularity);
        s.group("Bağlantılar")
                .critical("connectors", "PCIe güç konektörleri", connectors(p == null ? null : p.getConnectors()));
        s.key(watt).key(efficiency).key(formFactor).key(modularity);
    }

    private void pcCase(SpecSheet s, @Nullable CaseSpec c) {
        String boards = list(get(c, CaseSpec::getMotherboardFormFactors), MotherboardFormFactor::label);
        String gpuMax = unit(get(c, CaseSpec::getMaxGpuLengthMm), "mm");
        String coolerMax = unit(get(c, CaseSpec::getMaxCoolerHeightMm), "mm");
        s.group("Uyumluluk sınırları")
                .critical("motherboardFormFactors", "Desteklenen anakart", boards)
                .critical("psuFormFactors", "Desteklenen PSU", list(get(c, CaseSpec::getPsuFormFactors), PsuFormFactor::label))
                .critical("maxGpuLength", "Maks. ekran kartı uzunluğu", gpuMax)
                .critical("maxCoolerHeight", "Maks. soğutucu yüksekliği", coolerMax)
                .critical("maxPsuLength", "Maks. PSU uzunluğu", unit(get(c, CaseSpec::getMaxPsuLengthMm), "mm"))
                .info("expansionSlots", "Genişleme yuvası", unit(get(c, CaseSpec::getExpansionSlots), "adet"));
        s.group("Soğutma")
                .critical("radiators", "Radyatör desteği", radiators(c));
        s.key(boards).key(map(gpuMax, v -> "GPU ≤ " + v)).key(map(coolerMax, v -> "Soğutucu ≤ " + v));
    }

    private void cooler(SpecSheet s, @Nullable CoolerSpec c) {
        CoolerType type = get(c, CoolerSpec::getCoolerType);
        String height = unit(get(c, CoolerSpec::getHeightMm), "mm");
        String radiator = unit(get(c, CoolerSpec::getRadiatorSizeMm), "mm");
        s.group("Genel")
                .critical("coolerType", "Tür", map(type, CoolerType::label))
                .critical("sockets", "Desteklenen soketler", list(get(c, CoolerSpec::getSockets), Function.identity()))
                .info("ratedTdp", "Soğutma kapasitesi (TDP)", unit(get(c, CoolerSpec::getRatedTdpW), "W"));
        s.group("Boyutlar");
        if (type != CoolerType.AIO) {
            s.critical("height", "Yükseklik", height);
        }
        if (type != CoolerType.AIR) {
            s.critical("radiatorSize", "Radyatör boyutu", radiator);
        }
        s.key(map(type, CoolerType::label)).key(type == CoolerType.AIO ? radiator : height);
    }

    private void storage(SpecSheet s, @Nullable StorageSpec d, boolean hdd) {
        String capacity = capacity(get(d, StorageSpec::getCapacityGb));
        String iface = map(get(d, StorageSpec::getStorageInterface), StorageInterface::label);
        String formFactor = map(get(d, StorageSpec::getFormFactor), StorageFormFactor::label);
        s.group("Genel")
                .critical("capacity", "Kapasite", capacity)
                .critical("formFactor", "Form faktörü", formFactor)
                .critical("interface", "Arayüz", iface);
        if (!hdd) {
            s.info("pcie", "PCIe nesli", pcie(get(d, StorageSpec::getPcieGeneration)));
        } else {
            s.info("rpm", "Devir", unit(get(d, StorageSpec::getRpm), "RPM"));
        }
        s.key(capacity).key(iface).key(formFactor).key(hdd ? null : pcie(get(d, StorageSpec::getPcieGeneration)));
    }

    @Nullable
    private static String connectors(@Nullable java.util.Set<PowerConnector> connectors) {
        if (connectors == null || connectors.isEmpty()) {
            return null;
        }
        return connectors.stream()
                .sorted(Comparator.comparing(PowerConnector::getType))
                .map(pc -> pc.getQuantity() + " × " + pc.getType().label())
                .collect(java.util.stream.Collectors.joining(", "));
    }

    @Nullable
    private static String radiators(@Nullable CaseSpec c) {
        if (c == null || c.getRadiatorMounts().isEmpty()) {
            return null;
        }
        return c.getRadiatorMounts().stream()
                .sorted(Comparator.comparing(RadiatorMount::getPosition))
                .map(r -> r.getPosition().label() + " " + r.getMaxSizeMm() + " mm")
                .collect(java.util.stream.Collectors.joining(", "));
    }

    @Nullable
    private static <S, R> R get(@Nullable S spec, Function<S, R> getter) {
        return spec == null ? null : getter.apply(spec);
    }

    @Nullable
    private static <S extends AbstractSpec> S cast(@Nullable AbstractSpec spec, Class<S> type) {
        return type.isInstance(spec) ? type.cast(spec) : null;
    }
}
