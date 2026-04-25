
package com.onlineexam.repository;

import com.onlineexam.model.Exam;
import com.onlineexam.model.Result;
import com.onlineexam.model.User;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface ResultRepository extends JpaRepository<Result, Integer> {
        @Query("SELECT r FROM Result r LEFT JOIN FETCH r.exam LEFT JOIN FETCH r.user WHERE r.user = :user ORDER BY r.examDate DESC")
        List<Result> findByUserOrderByExamDateDesc(@Param("user") User user);
        
        @Query("SELECT r FROM Result r LEFT JOIN FETCH r.exam LEFT JOIN FETCH r.user ORDER BY r.examDate DESC")
        List<Result> findAllByOrderByExamDateDesc();
        
        boolean existsByUserAndExam(User user, Exam exam);
}
