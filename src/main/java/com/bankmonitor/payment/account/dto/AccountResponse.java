package com.bankmonitor.payment.account.dto;

import com.bankmonitor.payment.account.Currency;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AccountResponse {

    private Long id;
    private String ownerName;
    private BigDecimal balance;
    private Currency currency;
    private LocalDateTime createdAt;
}