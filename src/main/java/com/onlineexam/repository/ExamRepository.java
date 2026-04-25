
package com.onlineexam.repository;

import com.onlineexam.model.Exam;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
@Repository
public interface ExamRepository extends JpaRepository<Exam, Integer> {
    @Query("SELECT DISTINCT e.subject FROM Exam e WHERE e.id = :examId")
    List<String> findSubjectsByExamId(@Param("examId") Integer examId);

    // Use "findFirst" to avoid NonUniqueResultException when duplicate (examName, subject) rows exist.
    java.util.Optional<Exam> findFirstByExamNameAndSubject(@Param("examName") String examName,
                                                         @Param("subject") String subject);

    @Query("SELECT DISTINCT e.examName FROM Exam e ORDER BY e.examName")
    List<String> findDistinctExamNames();

    @Query("SELECT DISTINCT e.subject FROM Exam e WHERE e.examName = :examName ORDER BY e.subject")
    List<String> findSubjectsByExamName(@Param("examName") String examName);
    
    List<Exam> findByExamNameContaining(String examName);
}
