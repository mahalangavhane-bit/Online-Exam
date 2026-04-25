
package com.onlineexam.repository;

import com.onlineexam.model.Question;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
public interface QuestionRepository extends JpaRepository<Question, Integer>{
    List<Question> findBySubject(String subject);
    List<Question> findByExamId(int examId);
    List<Question> findByExamIdAndSubject(int examId, String subject);
    @Query(value = "SELECT * FROM questions WHERE exam_id = :examId ORDER BY RAND() LIMIT :limit", nativeQuery = true)
    List<Question> 
        findRandomQuestionsByExamId(@Param("examId") int examId,
            @Param("limit") int limit);
    
    @Modifying
    @Transactional
    @Query("DELETE FROM Question q WHERE q.exam.id = :examId")
    void deleteByExamId(@Param("examId") int examId);
}
