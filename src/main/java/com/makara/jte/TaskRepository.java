package com.makara.jte;

import jakarta.annotation.PostConstruct;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;

@Repository
public class TaskRepository {

    private final List<Task> tasks = new ArrayList<>();

    public List<Task> getAllTasks() {
        return tasks;
    }
    public void  addTask(Task task) {
        tasks.add(task);
    }
    public boolean deleteTask (String id){
        return tasks.removeIf(task -> task.getId().equals(id));
    }

    @PostConstruct
    void initTask() {
        tasks.add(new Task("Plan the next sprint"));
        tasks.add(new Task("Review pull requests"));
        tasks.add(new Task("Update documentation"));
        tasks.add(new Task("Deploy the application"));
        tasks.add(new Task("Write a blog post"));
        tasks.add(new Task("Prepare for the next sprint"));
        tasks.add(new Task("Review code reviews"));
        tasks.add(new Task("Update the roadmap"));
        tasks.add(new Task("Write a release note"));
    }
}
