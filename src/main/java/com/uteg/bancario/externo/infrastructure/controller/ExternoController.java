package com.uteg.bancario.externo.infrastructure.controller;

import com.uteg.bancario.externo.application.dto.StandardResponse;
import io.swagger.v3.oas.annotations.Operation;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/externo")
public class ExternoController {

    @Operation(
            summary = "Verificar el estado de una cuenta externa",
            description = "Este endpoint permite verificar si una cuenta externa está activa o inactiva."
    )
    @GetMapping("/{codeExterno}/status")
    public ResponseEntity<StandardResponse<Object>> status(@PathVariable String codeExterno) {
        return ResponseEntity.ok(
                StandardResponse.builder()
                        .message("Cuenta activa")
                        .statusCode(200)
                        .data(" Cuenta activa  " + codeExterno )
                        .build()

        );
    }

}
