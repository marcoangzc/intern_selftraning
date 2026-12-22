package com.fermion.wellness.checkin;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import com.fermion.wellness.checkin.dto.CreateMoodCheckInRequest;
import com.fermion.wellness.checkin.service.MoodCheckInService;
import com.fermion.wellness.common.exception.BusinessRuleException;

/**
 * Double tap on "Submit": several requests pass the "already checked in?" query before any
 * of them inserts. The UNIQUE constraint stops the extra rows; the service must report that
 * as the normal business rule (409), not as a server error (500).
 */
@SpringBootTest
class MoodCheckInConcurrencyTest {

    private static final int REQUESTS = 8;

    @Autowired
    private MoodCheckInService service;

    @Test
    void simultaneousSubmits_saveOnceAndRejectTheRest() throws Exception {
        CountDownLatch start = new CountDownLatch(1);
        Callable<Throwable> submit = () -> {
            start.await();
            try {
                service.submit("emp-race", new CreateMoodCheckInRequest(4, null));
                return null;
            } catch (RuntimeException e) {
                return e;
            }
        };

        List<Throwable> failures = new ArrayList<>();
        try (ExecutorService pool = Executors.newFixedThreadPool(REQUESTS)) {
            List<Future<Throwable>> futures = new ArrayList<>();
            for (int i = 0; i < REQUESTS; i++) {
                futures.add(pool.submit(submit));
            }
            start.countDown();
            for (Future<Throwable> future : futures) {
                if (future.get() != null) {
                    failures.add(future.get());
                }
            }
        }

        assertThat(service.history("emp-race", 1)).hasSize(1);
        assertThat(failures).hasSize(REQUESTS - 1).allSatisfy(e -> assertThat(e).isInstanceOf(BusinessRuleException.class));
    }
}
