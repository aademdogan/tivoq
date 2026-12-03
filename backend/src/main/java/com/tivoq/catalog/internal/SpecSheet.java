package com.tivoq.catalog.internal;

import com.tivoq.catalog.api.ProductDetailResponse.SpecGroup;
import com.tivoq.catalog.api.ProductDetailResponse.SpecItem;
import java.util.ArrayList;
import java.util.List;
import org.springframework.lang.Nullable;

/** Teknik özellik tablosu kurucusu. Değeri {@code null} olan özellik "Bilinmiyor" olarak, açıkça işaretlenir. */
final class SpecSheet {

    static final String UNKNOWN = "Bilinmiyor";

    private final List<SpecGroup> groups = new ArrayList<>();
    private final List<String> keySpecs = new ArrayList<>();
    private String currentTitle;
    private List<SpecItem> currentItems;

    SpecSheet group(String title) {
        flush();
        currentTitle = title;
        currentItems = new ArrayList<>();
        return this;
    }

    SpecSheet critical(String key, String label, @Nullable String value) {
        return add(key, label, value, true);
    }

    SpecSheet info(String key, String label, @Nullable String value) {
        return add(key, label, value, false);
    }

    /** Liste görünümünde gösterilecek kısa özet; bilinmeyen değerler özete girmez. */
    SpecSheet key(@Nullable String value) {
        if (value != null && keySpecs.size() < 4) {
            keySpecs.add(value);
        }
        return this;
    }

    private SpecSheet add(String key, String label, @Nullable String value, boolean critical) {
        boolean known = value != null;
        currentItems.add(new SpecItem(key, label, known ? value : UNKNOWN, known, critical));
        return this;
    }

    List<SpecGroup> groups() {
        flush();
        return List.copyOf(groups);
    }

    List<String> keySpecs() {
        return List.copyOf(keySpecs);
    }

    List<String> missingCritical() {
        return groups().stream()
                .flatMap(g -> g.items().stream())
                .filter(i -> i.critical() && !i.known())
                .map(SpecItem::label)
                .toList();
    }

    private void flush() {
        if (currentTitle != null && !currentItems.isEmpty()) {
            groups.add(new SpecGroup(currentTitle, List.copyOf(currentItems)));
        }
        currentTitle = null;
        currentItems = null;
    }
}
