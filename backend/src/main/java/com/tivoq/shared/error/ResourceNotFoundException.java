package com.tivoq.shared.error;

public class ResourceNotFoundException extends TivoqException {

    public ResourceNotFoundException(String resource, Object id) {
        super(ErrorCode.RESOURCE_NOT_FOUND, resource + " bulunamadı: " + id);
    }
}
