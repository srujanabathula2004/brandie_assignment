class LoadingStep {
  final String title;
  final bool completed;

  const LoadingStep({required this.title, this.completed = false});

  LoadingStep copyWith({bool? completed}) {
    return LoadingStep(title: title, completed: completed ?? this.completed);
  }
}
