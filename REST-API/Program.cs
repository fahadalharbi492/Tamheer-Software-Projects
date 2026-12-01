using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Http;
using System.Collections.Generic;
using System.Linq;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

// Sample student data
var students = new List<Student>
{
    new Student(1, "Ahmed", "Computer Science"),
    new Student(2, "Mohammed", "Information Technology")
};

// API status
app.MapGet("/", () => "Student Management API is running");

// Get all students
app.MapGet("/api/students", () => Results.Ok(students));

// Get student by ID
app.MapGet("/api/students/{id:int}", (int id) =>
{
    var student = students.FirstOrDefault(s => s.Id == id);

    if (student is null)
        return Results.NotFound();

    return Results.Ok(student);
});

// Add a new student
app.MapPost("/api/students", (Student student) =>
{
    if (string.IsNullOrWhiteSpace(student.Name) ||
        string.IsNullOrWhiteSpace(student.Major))
        return Results.BadRequest("All fields are required.");

    if (students.Any(s => s.Id == student.Id))
        return Results.Conflict("Student ID already exists.");

    students.Add(student);

    return Results.Created(
        $"/api/students/{student.Id}", student);
});

// Update student information
app.MapPut("/api/students/{id:int}", (int id, Student updated) =>
{
    var index = students.FindIndex(s => s.Id == id);

    if (index == -1)
        return Results.NotFound();

    if (string.IsNullOrWhiteSpace(updated.Name) ||
        string.IsNullOrWhiteSpace(updated.Major))
        return Results.BadRequest("All fields are required.");

    students[index] = new Student(
        id, updated.Name, updated.Major);

    return Results.Ok(students[index]);
});

// Delete a student
app.MapDelete("/api/students/{id:int}", (int id) =>
{
    var student = students.FirstOrDefault(s => s.Id == id);

    if (student is null)
        return Results.NotFound();

    students.Remove(student);

    return Results.NoContent();
});

app.Run();

record Student(int Id, string Name, string Major);
