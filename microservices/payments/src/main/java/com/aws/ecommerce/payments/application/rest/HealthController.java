package com.aws.ecommerce.payments.application.rest;

import org.springframework.web.bind.annotation.RestController;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@RestController
@RequestMapping("/payments")
public class HealthController {

  @RequestMapping(value = "/health", method = RequestMethod.GET, produces=MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<String> health() {
        return ResponseEntity
                .ok()
                .body(this.createHealthCheck());
    }   

    private String createHealthCheck() {
        try {
            final StringBuilder builder = new StringBuilder();
            builder.append("{\"status\":\"up\"}");
            return builder.toString();
        } catch (Exception ex) {
            ex.printStackTrace();
            final StringBuilder builder = new StringBuilder();
            builder.append("{\"status\":\"ERROR\"}");
            return builder.toString();
        }
    }    

}
