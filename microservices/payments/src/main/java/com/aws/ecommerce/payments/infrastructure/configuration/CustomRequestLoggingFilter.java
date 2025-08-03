package com.aws.ecommerce.payments.infrastructure.configuration;

import java.util.Set;

import javax.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Component;
import org.springframework.web.filter.AbstractRequestLoggingFilter;

@Component
public class CustomRequestLoggingFilter extends AbstractRequestLoggingFilter{

  private Set<String> excludedUrls = Set.of("/payments/health");

  @Override
  protected boolean shouldLog(HttpServletRequest request) {
    if(excludedUrls.contains(request.getRequestURI())) {
        return false;
    }
    return logger.isDebugEnabled();
  }

  @Override
  protected void beforeRequest(HttpServletRequest request, String message) {
    logger.debug(message);
  }

  @Override
  protected void afterRequest(HttpServletRequest request, String message) {
    logger.debug(message);
  }
  
}
