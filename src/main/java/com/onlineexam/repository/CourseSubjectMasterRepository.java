package com.onlineexam.repository;

import com.onlineexam.model.CourseSubjectMaster;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CourseSubjectMasterRepository extends JpaRepository<CourseSubjectMaster, Integer> {

    // Distinct course names
    @Query("SELECT DISTINCT csm.courseName FROM CourseSubjectMaster csm ORDER BY csm.courseName")
    List<String> findDistinctCourseNames();

    // Subjects for a given course (case-insensitive and handles whitespace)
    @Query("SELECT DISTINCT csm.subjectName FROM CourseSubjectMaster csm WHERE TRIM(LOWER(csm.courseName)) = TRIM(LOWER(:courseName)) ORDER BY csm.subjectName")
    List<String> findSubjectsByCourseName(@Param("courseName") String courseName);

    // Return full CourseSubjectMaster records for a given course (used by admin UI to get subject ids)
    List<CourseSubjectMaster> findByCourseNameOrderBySubjectName(String courseName);

    // Fetch a specific record by course and subject (case-insensitive)
    @Query("SELECT csm FROM CourseSubjectMaster csm WHERE TRIM(LOWER(csm.courseName)) = TRIM(LOWER(:courseName)) AND TRIM(LOWER(csm.subjectName)) = TRIM(LOWER(:subjectName))")
    CourseSubjectMaster findByCourseNameAndSubjectName(@Param("courseName") String courseName, @Param("subjectName") String subjectName);

    // Distinct subject names across all courses
    @Query("SELECT DISTINCT csm.subjectName FROM CourseSubjectMaster csm ORDER BY csm.subjectName")
    List<String> findDistinctSubjectNames();
}