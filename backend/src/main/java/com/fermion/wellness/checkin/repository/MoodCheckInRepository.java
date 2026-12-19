package com.fermion.wellness.checkin.repository;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.fermion.wellness.checkin.dto.DailyMoodSummary;
import com.fermion.wellness.checkin.entity.MoodCheckIn;

/**
 * Database access for {@link MoodCheckIn}. Spring Data JPA writes the SQL for us
 * from the method names; the one custom query uses JPQL.
 */
public interface MoodCheckInRepository extends JpaRepository<MoodCheckIn, Long> {

    boolean existsByEmployeeIdAndCheckInDate(String employeeId, LocalDate checkInDate);

    /** History for one employee, newest first. */
    List<MoodCheckIn> findByEmployeeIdAndCheckInDateGreaterThanEqualOrderByCheckInDateDesc(
            String employeeId, LocalDate from);

    /** Average mood per day across all employees (admin dashboard). */
    @Query("""
            select new com.fermion.wellness.checkin.dto.DailyMoodSummary(c.checkInDate, avg(c.mood), count(c))
            from MoodCheckIn c
            where c.checkInDate >= :from
            group by c.checkInDate
            order by c.checkInDate
            """)
    List<DailyMoodSummary> summarizeSince(LocalDate from);
}
