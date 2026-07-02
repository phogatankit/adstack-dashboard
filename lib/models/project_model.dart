class ProjectModel {
  final String title;
  final String subtitle;
  final bool isSelected;

  const ProjectModel({
    required this.title,
    required this.subtitle,
    this.isSelected = false,
  });
}