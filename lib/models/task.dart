class Task {
    final String title;
    final String? description;
    bool isDone;

    Task({
        required this.title,
        this.description,
        this.isDone = false,
    });

    @override
    String toString() {
    return 'Task(title: $title, isDone: $isDone, description: $description)';
    }
}