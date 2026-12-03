package com.tivoq.catalog.internal;

import com.tivoq.shared.error.InvalidRequestException;
import java.util.Arrays;
import java.util.stream.Collectors;
import org.springframework.data.domain.Sort;

/** İzin verilen sıralamalar. Serbest alan adıyla sıralama kabul edilmez (sorgu/indeks güvenliği). */
public enum ProductSort {
    NAME_ASC("name", Sort.by(Sort.Order.asc("name"), Sort.Order.asc("id"))),
    NAME_DESC("-name", Sort.by(Sort.Order.desc("name"), Sort.Order.asc("id"))),
    NEWEST("newest", Sort.by(Sort.Order.desc("createdAt"), Sort.Order.asc("id")));

    private final String param;
    private final Sort sort;

    ProductSort(String param, Sort sort) {
        this.param = param;
        this.sort = sort;
    }

    public Sort sort() {
        return sort;
    }

    public static ProductSort fromParam(String value) {
        return Arrays.stream(values())
                .filter(s -> s.param.equals(value))
                .findFirst()
                .orElseThrow(() -> new InvalidRequestException("Geçersiz sıralama: '" + value + "'. İzin verilenler: "
                        + Arrays.stream(values()).map(s -> s.param).collect(Collectors.joining(", "))));
    }
}
