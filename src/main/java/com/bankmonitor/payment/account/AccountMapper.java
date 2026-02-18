package com.bankmonitor.payment.account;

import com.bankmonitor.payment.account.dto.AccountResponse;
import com.bankmonitor.payment.account.dto.CreateAccountRequest;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface AccountMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "version", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(source = "initialBalance", target = "balance")
    Account toEntity(CreateAccountRequest request);

    AccountResponse toResponse(Account account);
}