package com.fermion.wellness.common.validation;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

import jakarta.validation.Constraint;
import jakarta.validation.Payload;
import jakarta.validation.ReportAsSingleViolation;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

/**
 * One name for "a usable employee id": not blank and short enough for the employee_id column.
 * It only combines existing constraints, so it needs no validator class of its own.
 */
@NotBlank
@Size(max = 64)
@ReportAsSingleViolation
@Constraint(validatedBy = {})
@Target(ElementType.PARAMETER)
@Retention(RetentionPolicy.RUNTIME)
public @interface ValidEmployeeId {

    String message() default "employee id must be 1 to 64 characters";

    Class<?>[] groups() default {};

    Class<? extends Payload>[] payload() default {};
}
