package com.uteg.bancario.externo.application.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Builder
public class StandardResponse<T> {
    private String message;
    private Integer statusCode;
    private T data;
}
