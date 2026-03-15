package com.makara.jte;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class TaskController {

    private static final Logger log = LoggerFactory.getLogger(TaskController.class);

    private final TaskRepository taskRepository;

    public TaskController(TaskRepository taskRepository) {
        this.taskRepository = taskRepository;
    }

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("tasks", taskRepository.getAllTasks());
        return "index";
    }

    @PostMapping("/add-task")
    public String addTask(@RequestParam String description, Model model) {

        if (description == null || description.trim().isEmpty()) {
            log.warn("Attempt to create task with empty description");
            return "task-row";
        }

        Task task = new Task(description.trim());
        taskRepository.addTask(task);

        log.info("New task created with id {}", task.getId());

        model.addAttribute("task", task);
        return "task-row";
    }

    @DeleteMapping("/delete-task/{id}")
    @ResponseBody
    public ResponseEntity<Void> deleteTask(@PathVariable String id) {
        boolean removed = taskRepository.deleteTask(id);
        if (removed) {
            log.info("Task with id {} deleted successfully", id);
            return ResponseEntity.ok().build();
        } else {
            log.warn("Task with id {} not found", id);
            return ResponseEntity.notFound().build();
        }
    }
}