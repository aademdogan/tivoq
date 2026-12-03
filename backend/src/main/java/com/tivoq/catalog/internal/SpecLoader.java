package com.tivoq.catalog.internal;

import com.tivoq.catalog.ProductCategory;
import com.tivoq.catalog.ProductCategory.SpecKind;
import com.tivoq.catalog.domain.AbstractSpec;
import com.tivoq.catalog.domain.Product;
import com.tivoq.catalog.infrastructure.CaseSpecRepository;
import com.tivoq.catalog.infrastructure.CoolerSpecRepository;
import com.tivoq.catalog.infrastructure.CpuSpecRepository;
import com.tivoq.catalog.infrastructure.GpuSpecRepository;
import com.tivoq.catalog.infrastructure.MemorySpecRepository;
import com.tivoq.catalog.infrastructure.MotherboardSpecRepository;
import com.tivoq.catalog.infrastructure.PsuSpecRepository;
import com.tivoq.catalog.infrastructure.StorageSpecRepository;
import java.util.Collection;
import java.util.EnumMap;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;
import java.util.function.Function;
import java.util.stream.Collectors;
import org.springframework.stereotype.Component;

/** Kategoriye göre doğru spec tablosundan okur; sayfa yüklemelerinde spec türü başına tek sorgu yapar. */
@Component
class SpecLoader {

    private final CpuSpecRepository cpu;
    private final MotherboardSpecRepository motherboard;
    private final MemorySpecRepository memory;
    private final GpuSpecRepository gpu;
    private final PsuSpecRepository psu;
    private final CaseSpecRepository pcCase;
    private final CoolerSpecRepository cooler;
    private final StorageSpecRepository storage;

    SpecLoader(CpuSpecRepository cpu, MotherboardSpecRepository motherboard, MemorySpecRepository memory,
               GpuSpecRepository gpu, PsuSpecRepository psu, CaseSpecRepository pcCase,
               CoolerSpecRepository cooler, StorageSpecRepository storage) {
        this.cpu = cpu;
        this.motherboard = motherboard;
        this.memory = memory;
        this.gpu = gpu;
        this.psu = psu;
        this.pcCase = pcCase;
        this.cooler = cooler;
        this.storage = storage;
    }

    Optional<AbstractSpec> load(ProductCategory category, UUID productId) {
        return Optional.ofNullable(loadByKind(category.specKind(), List.of(productId)).get(productId));
    }

    Map<UUID, AbstractSpec> loadAll(Collection<Product> products) {
        Map<SpecKind, List<UUID>> idsByKind = new EnumMap<>(SpecKind.class);
        for (Product p : products) {
            idsByKind.computeIfAbsent(p.getCategory().specKind(), k -> new java.util.ArrayList<>()).add(p.getId());
        }
        Map<UUID, AbstractSpec> result = new HashMap<>();
        idsByKind.forEach((kind, ids) -> result.putAll(loadByKind(kind, ids)));
        return result;
    }

    private Map<UUID, AbstractSpec> loadByKind(SpecKind kind, List<UUID> ids) {
        List<? extends AbstractSpec> specs = switch (kind) {
            case CPU -> cpu.findAllById(ids);
            case MOTHERBOARD -> motherboard.findAllById(ids);
            case MEMORY -> memory.findAllById(ids);
            case GPU -> gpu.findByProductIdIn(ids);
            case PSU -> psu.findByProductIdIn(ids);
            case CASE -> pcCase.findByProductIdIn(ids);
            case COOLER -> cooler.findAllById(ids);
            case STORAGE -> storage.findAllById(ids);
            case NONE -> List.of();
        };
        return specs.stream().collect(Collectors.toMap(AbstractSpec::getProductId, Function.identity()));
    }
}
