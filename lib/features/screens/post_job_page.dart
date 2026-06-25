import 'package:flutter/material.dart';
import '/core/widgets/common_app_bar.dart';
import '../../../core/user_role.dart';
import '/core/widgets/common_drawer.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '/core/theme/app_colors.dart';

// ── Responsive helpers ────────────────────────────────────────────────────────
class R {
  static bool isMobile(BuildContext c) => MediaQuery.of(c).size.width < 768;
  static bool isTablet(BuildContext c) {
    final w = MediaQuery.of(c).size.width;
    return w >= 768 && w < 1024;
  }

  static double hPad(BuildContext c) => isMobile(c)
      ? 16
      : isTablet(c)
      ? 24
      : 32;
  static double vPad(BuildContext c) => isMobile(c)
      ? 20
      : isTablet(c)
      ? 28
      : 36;
  static double spacing(BuildContext c) => isMobile(c) ? 14 : 18;
  static double maxW(BuildContext c) => isMobile(c)
      ? double.infinity
      : isTablet(c)
      ? 900
      : 1100;
  static double sectionRadius(BuildContext c) => isMobile(c) ? 16 : 24;
  static double sectionPad(BuildContext c) => isMobile(c) ? 16 : 24;
}

// ── Shared primitives ─────────────────────────────────────────────────────────
Widget _label(String t) => Text(
  t,
  style: const TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
    letterSpacing: 0.1,
  ),
);

OutlineInputBorder _border({Color? color, double width = 1.0}) =>
    OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: color ?? Colors.grey.shade200,
        width: width,
      ),
    );

InputDecoration _inputDec(
  String hint, {
  Widget? prefixIcon,
  Widget? suffix,
  int maxLines = 1,
}) => InputDecoration(
  hintText: hint,
  hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
  prefixIcon: prefixIcon,
  suffixIcon: suffix,
  filled: true,
  fillColor: const Color(0xFFF9FAFB),
  border: _border(),
  enabledBorder: _border(),
  focusedBorder: _border(color: AppColors.yellow, width: 1.5),
  errorBorder: _border(color: const Color(0xFFEF4444)),
  contentPadding: EdgeInsets.symmetric(
    horizontal: 14,
    vertical: maxLines > 1 ? 14 : 12,
  ),
);

// ── Field builders ────────────────────────────────────────────────────────────
Widget buildField({
  required String label,
  required TextEditingController ctrl,
  required String hint,
  int maxLines = 1,
  TextInputType keyboard = TextInputType.text,
  IconData? icon,
  String? Function(String?)? validator,
}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    _label(label),
    const SizedBox(height: 6),
    TextFormField(
      controller: ctrl,
      maxLines: maxLines,
      keyboardType: keyboard,
      validator: validator,
      style: const TextStyle(fontSize: 14, color: AppColors.black),
      decoration: _inputDec(
        hint,
        prefixIcon: icon != null
            ? Icon(icon, size: 18, color: AppColors.blue)
            : null,
        maxLines: maxLines,
      ),
    ),
  ],
);

Widget buildDropdown({
  required String label,
  required String value,
  required List<String> items,
  required ValueChanged<String?> onChanged,
  required IconData icon,
  required String hint,
}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    _label(label),
    const SizedBox(height: 6),
    DropdownButtonFormField<String>(
      value: value,
      style: const TextStyle(fontSize: 14, color: AppColors.black),
      decoration: _inputDec(
        hint,
        prefixIcon: Icon(icon, size: 18, color: AppColors.blue),
      ),
      items: items
          .map(
            (e) => DropdownMenuItem(
              value: e,
              child: Text(e, style: const TextStyle(fontSize: 14)),
            ),
          )
          .toList(),
      onChanged: onChanged,
    ),
  ],
);

// ── Responsive row (Column on mobile, Row on tablet/web) ──────────────────────
Widget buildRow(BuildContext context, List<Widget> children) {
  final sp = R.spacing(context);
  if (R.isMobile(context)) {
    return Column(
      children: children.expand((w) => [w, SizedBox(height: sp)]).toList()
        ..removeLast(),
    );
  }
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children:
        children
            .expand((w) => [Expanded(child: w), SizedBox(width: sp + 4)])
            .toList()
          ..removeLast(),
  );
}

// ── Section card ──────────────────────────────────────────────────────────────
Widget buildSection({
  required BuildContext context,
  required String title,
  required String subtitle,
  required IconData icon,
  required Widget child,
}) {
  final r = R.sectionRadius(context);
  final p = R.sectionPad(context);
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(r),
      border: Border.all(color: const Color(0xFFEAECF0)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.05),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: p,
            vertical: R.isMobile(context) ? 14 : 18,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            borderRadius: BorderRadius.vertical(top: Radius.circular(r)),
            border: const Border(bottom: BorderSide(color: Color(0xFFEAECF0))),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.yellow.withOpacity(.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: AppColors.yellow),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Body
        Padding(padding: EdgeInsets.all(p), child: child),
      ],
    ),
  );
}

// ── Deadline picker ───────────────────────────────────────────────────────────
Widget buildDeadlinePicker({
  required BuildContext context,
  required DateTime? value,
  required VoidCallback onTap,
  required VoidCallback onClear,
}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    _label("Application Deadline"),
    const SizedBox(height: 6),
    InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              size: 18,
              color: AppColors.blue,
            ),
            const SizedBox(width: 10),
            Text(
              value == null
                  ? 'Select a deadline date'
                  : '${value.day}/${value.month}/${value.year}',
              style: TextStyle(
                fontSize: 14,
                color: value == null ? Colors.grey.shade400 : AppColors.black,
              ),
            ),
            const Spacer(),
            if (value != null)
              GestureDetector(
                onTap: onClear,
                child: Icon(Icons.close, size: 16, color: Colors.grey.shade500),
              ),
          ],
        ),
      ),
    ),
  ],
);

// ── Chip section ──────────────────────────────────────────────────────────────
Widget buildChipSection({
  required String label,
  required String hint,
  required List<String> chips,
  required TextEditingController ctrl,
  required Color color,
  required void Function(List<String>, TextEditingController) onAdd,
  required void Function(List<String>, int) onRemove,
  required void Function(int, int) onReorder,
}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    _label(label),
    const SizedBox(height: 6),
    TextFormField(
      controller: ctrl,
      style: const TextStyle(fontSize: 14),
      decoration: _inputDec(
        hint,
        suffix: IconButton(
          icon: const Icon(Icons.add_circle, color: AppColors.yellow),
          onPressed: () => onAdd(chips, ctrl),
        ),
      ),
      onFieldSubmitted: (_) => onAdd(chips, ctrl),
    ),
    if (chips.isNotEmpty) ...[
      const SizedBox(height: 12),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(.06),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.drag_indicator,
                  size: 14,
                  color: Colors.grey.shade400,
                ),
                const SizedBox(width: 4),
                Text(
                  'Drag to reorder',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade400),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ReorderableChipWrap(
              chips: chips,
              color: color,
              onReorder: onReorder,
              onRemove: (i) => onRemove(chips, i),
            ),
          ],
        ),
      ),
    ],
  ],
);

// ── Draggable chip wrap ───────────────────────────────────────────────────────
class ReorderableChipWrap extends StatefulWidget {
  final List<String> chips;
  final Color color;
  final void Function(int, int) onReorder;
  final void Function(int) onRemove;

  const ReorderableChipWrap({
    super.key,
    required this.chips,
    required this.color,
    required this.onReorder,
    required this.onRemove,
  });

  @override
  State<ReorderableChipWrap> createState() => _ReorderableChipWrapState();
}

class _ReorderableChipWrapState extends State<ReorderableChipWrap> {
  int? _draggingIndex;

  Widget _chip(String label, int i, {bool dragging = false}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: widget.color.withOpacity(.12),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: widget.color.withOpacity(.35)),
      boxShadow: dragging
          ? [
              BoxShadow(
                color: widget.color.withOpacity(.25),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ]
          : null,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.drag_indicator,
          size: 14,
          color: widget.color.withOpacity(.6),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: widget.color,
          ),
        ),
        const SizedBox(width: 6),
        GestureDetector(
          onTap: () => widget.onRemove(i),
          child: Icon(
            Icons.close,
            size: 14,
            color: widget.color.withOpacity(.7),
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: List.generate(widget.chips.length, (i) {
      final chip = widget.chips[i];
      return Draggable<int>(
        data: i,
        feedback: Material(
          color: Colors.transparent,
          child: _chip(chip, i, dragging: true),
        ),
        childWhenDragging: Opacity(opacity: 0.3, child: _chip(chip, i)),
        onDragStarted: () => setState(() => _draggingIndex = i),
        onDragEnd: (_) => setState(() => _draggingIndex = null),
        child: DragTarget<int>(
          onAcceptWithDetails: (d) => widget.onReorder(d.data, i),
          builder: (_, candidates, __) => AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            decoration: candidates.isNotEmpty
                ? BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: widget.color, width: 2),
                  )
                : null,
            child: _chip(chip, i),
          ),
        ),
      );
    }),
  );
}

// ── PostJobPage ───────────────────────────────────────────────────────────────
class PostJobPage extends StatefulWidget {
  final UserRole role;
  final Map<String, dynamic>? job; //Required for editing

  const PostJobPage({super.key, required this.role, this.job});

  @override
  State<PostJobPage> createState() => _PostJobPageState();
}

class _PostJobPageState extends State<PostJobPage> {
  final _formKey = GlobalKey<FormState>();

  final _company = TextEditingController();
  final _website = TextEditingController();
  final _title = TextEditingController();
  final _category = TextEditingController();
  final _country = TextEditingController();
  final _city = TextEditingController();
  final _region = TextEditingController();
  final _address = TextEditingController();
  final _minSal = TextEditingController();
  final _maxSal = TextEditingController();
  final _desc = TextEditingController();
  final _education = TextEditingController();
  final _skillInput = TextEditingController();

  List<String> skills = [];
  String employmentType = 'Full Time';
  String experienceLevel = 'Entry Level';
  String workMode = 'On Site';
  DateTime? deadline;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    if (widget.job != null) {
      _company.text = widget.job!['company_name'] ?? '';
      _website.text = widget.job!['company_website'] ?? '';
      _title.text = widget.job!['job_title'] ?? '';
      _category.text = widget.job!['category'] ?? '';
      _country.text = widget.job!['country'] ?? '';
      _city.text = widget.job!['city'] ?? '';
      _region.text = widget.job!['region'] ?? '';
      _address.text = widget.job!['address'] ?? '';
      _minSal.text = widget.job!['salary_min']?.toString() ?? '';
      _maxSal.text = widget.job!['salary_max']?.toString() ?? '';
      _desc.text = widget.job!['job_description'] ?? '';
      _education.text = widget.job!['required_education'] ?? '';
      skills = (widget.job!['skills_required'] ?? '')
          .toString()
          .split(', ')
          .where((s) => s.isNotEmpty)
          .toList();
      employmentType = widget.job!['employment_type'] ?? employmentType;
      experienceLevel = widget.job!['experience_level'] ?? experienceLevel;
      workMode = widget.job!['work_mode'] ?? workMode;
      deadline = widget.job!['application_deadline'] != null
          ? DateTime.tryParse(widget.job!['application_deadline'])
          : null;
    }
  }

  @override
  void dispose() {
    for (final c in [
      _company,
      _website,
      _title,
      _category,
      _country,
      _city,
      _region,
      _address,
      _minSal,
      _maxSal,
      _desc,
      _education,
      _skillInput,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  // ── Chip helpers ──────────────────────────────────────────────────────────
  void _addChip(List<String> list, TextEditingController ctrl) {
    final v = ctrl.text.trim();
    if (v.isNotEmpty && !list.contains(v))
      setState(() {
        list.add(v);
        ctrl.clear();
      });
  }

  void _removeChip(List<String> list, int i) =>
      setState(() => list.removeAt(i));

  void _reorderChip(int from, int to) => setState(() {
    if (to > from) to--;
    skills.insert(to, skills.removeAt(from));
  });

  // ── Date picker ───────────────────────────────────────────────────────────
  Future<void> _pickDeadline() async {
    final d = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
      initialDate: DateTime.now(),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.yellow,
            onPrimary: AppColors.black,
          ),
        ),
        child: child!,
      ),
    );
    if (d != null) setState(() => deadline = d);
  }

  // ── Snackbar ──────────────────────────────────────────────────────────────
  void _snack(String msg, {bool error = true}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: error ? Colors.red : Colors.green,
      ),
    );
  }

  // ── Submit ────────────────────────────────────────────────────────────────
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (deadline == null)
      return _snack("Please select an application deadline");
    if (skills.isEmpty) return _snack("Please add at least one required skill");

    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return _snack("User not logged in");

    final minT = _minSal.text.trim(), maxT = _maxSal.text.trim();
    final minS = minT.isEmpty ? null : double.tryParse(minT);
    final maxS = maxT.isEmpty ? null : double.tryParse(maxT);

    if (minT.isNotEmpty && minS == null)
      return _snack("Minimum salary must be a valid number");
    if (maxT.isNotEmpty && maxS == null)
      return _snack("Maximum salary must be a valid number");
    if (minS != null && maxS != null && minS > maxS)
      return _snack("Minimum salary cannot exceed maximum salary");

    setState(() => _isSubmitting = true);
    try {
      final jobData = {
        "company_name": _company.text.trim(),
        "company_website": _website.text.trim().isEmpty
            ? null
            : _website.text.trim(),
        "job_title": _title.text.trim(),
        "category": _category.text.trim(),
        "employment_type": employmentType,
        "work_mode": workMode,
        "experience_level": experienceLevel,
        "country": _country.text.trim(),
        "city": _city.text.trim(),
        "region": _region.text.trim(),
        "address": _address.text.trim().isEmpty ? null : _address.text.trim(),
        "salary_min": minS,
        "salary_max": maxS,
        "job_description": _desc.text.trim(),
        "skills_required": skills.join(", "),
        "required_education": _education.text.trim().isEmpty
            ? null
            : _education.text.trim(),
        "application_deadline": deadline!.toIso8601String().split("T").first,
      };

      if (widget.job == null) {
        // Insert new job
        await Supabase.instance.client.from("jobs").insert({
          "created_by": user.id,
          ...jobData,
        });
        _snack("Job posted successfully!", error: false);
      } else {
        // Update existing job
        await Supabase.instance.client
            .from("jobs")
            .update(jobData)
            .eq("id", widget.job!['id']);
        _snack("Job updated successfully!", error: false);
      }

      if (mounted) Navigator.pop(context);
    } on PostgrestException catch (e) {
      if (mounted) _snack(e.message);
    } catch (e) {
      if (mounted) _snack("Something went wrong: $e");
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  // ── Build ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final sp = R.spacing(context);
    final gap = SizedBox(height: sp + 4);

    Widget sec(String t, String s, IconData i, Widget c) => buildSection(
      context: context,
      title: t,
      subtitle: s,
      icon: i,
      child: c,
    );
    Widget row(List<Widget> c) => buildRow(context, c);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: const CommonAppBar(title: "Post a Job"),
      drawer: CommonDrawer(role: widget.role, selectedMenu: "Post Job"),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: R.hPad(context),
            vertical: R.vPad(context),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: R.maxW(context)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Page header
                  const Text(
                    "Post a New Job",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Fill in the details below to create and publish your job listing.",
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                  ),
                  SizedBox(height: sp * 2),

                  // 1 · Company
                  sec(
                    "Company Information",
                    "Tell candidates who's hiring",
                    Icons.business_outlined,
                    row([
                      buildField(
                        label: "Company Name *",
                        ctrl: _company,
                        hint: "e.g. Acme Corporation",
                        icon: Icons.apartment_outlined,
                        validator: (v) =>
                            v!.isEmpty ? "Company name is required" : null,
                      ),
                      buildField(
                        label: "Company Website",
                        ctrl: _website,
                        hint: "yourcompany.com",
                        icon: Icons.language_outlined,
                        keyboard: TextInputType.url,
                        validator: (v) =>
                            v!.isEmpty ? "Company website is required" : null,
                      ),
                    ]),
                  ),
                  gap,

                  // 2 · Job info
                  sec(
                    "Job Information",
                    "Define the role and type",
                    Icons.work_outline,
                    Column(
                      children: [
                        buildField(
                          label: "Job Title *",
                          ctrl: _title,
                          hint: "e.g. Senior Flutter Developer",
                          icon: Icons.badge_outlined,
                          validator: (v) =>
                              v!.isEmpty ? "Job title is required" : null,
                        ),
                        SizedBox(height: sp),
                        row([
                          buildField(
                            label: "Category",
                            ctrl: _category,
                            hint: "e.g. Engineering, Design, Marketing",
                            icon: Icons.category_outlined,
                            validator: (v) =>
                                v!.isEmpty ? "Category is required" : null,
                          ),
                          buildDropdown(
                            label: "Employment Type",
                            value: employmentType,
                            items: const [
                              "Full Time",
                              "Part Time",
                              "Internship",
                            ],
                            onChanged: (v) =>
                                setState(() => employmentType = v!),
                            icon: Icons.access_time_outlined,
                            hint: "Select employment type",
                          ),
                        ]),
                        SizedBox(height: sp),
                        row([
                          buildDropdown(
                            label: "Experience Level",
                            value: experienceLevel,
                            items: const [
                              "Entry Level",
                              "Mid Level",
                              "Senior Level",
                              "Lead",
                              "Executive",
                            ],
                            onChanged: (v) =>
                                setState(() => experienceLevel = v!),
                            icon: Icons.trending_up_outlined,
                            hint: "Select experience level",
                          ),
                          buildDropdown(
                            label: "Work Mode",
                            value: workMode,
                            items: const ["On Site", "Remote", "Hybrid"],
                            onChanged: (v) => setState(() => workMode = v!),
                            icon: Icons.location_on_outlined,
                            hint: "Select work mode",
                          ),
                        ]),
                      ],
                    ),
                  ),
                  gap,

                  // 3 · Location & compensation
                  sec(
                    "Location & Compensation",
                    "Where is the role based and what does it pay?",
                    Icons.place_outlined,
                    Column(
                      children: [
                        row([
                          buildField(
                            label: "Country",
                            ctrl: _country,
                            hint: "e.g. India",
                            icon: Icons.flag_outlined,
                            validator: (v) =>
                                v!.isEmpty ? "Country is required" : null,
                          ),
                          buildField(
                            label: "City",
                            ctrl: _city,
                            hint: "e.g. Hyderabad",
                            icon: Icons.location_city_outlined,
                            validator: (v) =>
                                v!.isEmpty ? "City is required" : null,
                          ),
                          buildField(
                            label: "Region",
                            ctrl: _region,
                            hint: "e.g. Telangana",
                            icon: Icons.map_outlined,
                            validator: (v) =>
                                v!.isEmpty ? "Region is required" : null,
                          ),
                        ]),
                        SizedBox(height: sp),
                        buildField(
                          label: "Street Address",
                          ctrl: _address,
                          hint: "e.g. 123 Market Street, Suite 400",
                          icon: Icons.home_outlined,
                          validator: (v) => v == null || v.trim().isEmpty
                              ? "Street address is required"
                              : null,
                        ),
                        SizedBox(height: sp),
                        row([
                          buildField(
                            label: "Minimum Salary (₹)",
                            ctrl: _minSal,
                            hint: "e.g. 400000",
                            icon: Icons.currency_rupee,
                            keyboard: TextInputType.number,
                          ),
                          buildField(
                            label: "Maximum Salary (₹)",
                            ctrl: _maxSal,
                            hint: "e.g. 800000",
                            icon: Icons.currency_rupee,
                            keyboard: TextInputType.number,
                          ),
                        ]),
                      ],
                    ),
                  ),
                  gap,

                  // 4 · Description
                  sec(
                    "Job Description",
                    "Describe responsibilities, benefits, and expectations",
                    Icons.description_outlined,
                    buildField(
                      label: "Description *",
                      ctrl: _desc,
                      hint:
                          "Describe the role, key responsibilities, what you're looking for in a candidate, and any perks or benefits...",
                      maxLines: 8,
                      validator: (v) =>
                          v!.isEmpty ? "Description is required" : null,
                    ),
                  ),
                  gap,

                  // 5 · Skills
                  sec(
                    "Skills & Tags",
                    "Type and press Enter or ＋ to add, then drag to reorder",
                    Icons.local_offer_outlined,
                    buildChipSection(
                      label: "Required Skills",
                      hint:
                          "Type a skill and press Enter (e.g. Flutter, Dart, REST APIs)",
                      chips: skills,
                      ctrl: _skillInput,
                      color: AppColors.yellow,
                      onAdd: _addChip,
                      onRemove: _removeChip,
                      onReorder: _reorderChip,
                    ),
                  ),
                  gap,

                  // 6 · Requirements
                  sec(
                    "Requirements",
                    "Minimum qualifications for applicants",
                    Icons.school_outlined,
                    buildField(
                      label: "Minimum Education",
                      ctrl: _education,
                      hint: "e.g. Bachelor's in Computer Science",
                      icon: Icons.school_outlined,
                    ),
                  ),
                  gap,

                  // 7 · Publishing
                  sec(
                    "Publishing Options",
                    "Control visibility and timing",
                    Icons.settings_outlined,
                    buildDeadlinePicker(
                      context: context,
                      value: deadline,
                      onTap: _pickDeadline,
                      onClear: () => setState(() => deadline = null),
                    ),
                  ),

                  SizedBox(height: sp * 2),

                  // Action buttons
                  _ActionButtons(
                    isSubmitting: _isSubmitting,
                    onCancel: () => Navigator.pop(context),
                    onPost: _submit,
                  ),

                  SizedBox(height: sp * 2),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Action buttons (unified mobile + web) ─────────────────────────────────────
class _ActionButtons extends StatelessWidget {
  final bool isSubmitting;
  final VoidCallback onCancel;
  final VoidCallback onPost;

  const _ActionButtons({
    required this.isSubmitting,
    required this.onCancel,
    required this.onPost,
  });

  @override
  Widget build(BuildContext context) {
    final sp = R.spacing(context);

    final cancelBtn = OutlinedButton.icon(
      onPressed: onCancel,
      icon: const Icon(Icons.close, size: 18),
      label: const Text(
        "Cancel",
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 15),
        foregroundColor: AppColors.black,
        side: BorderSide(color: Colors.grey.shade300),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    final postBtn = ElevatedButton.icon(
      onPressed: isSubmitting ? null : onPost,
      icon: isSubmitting
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.black,
              ),
            )
          : const Icon(Icons.check, size: 18),
      label: Text(
        isSubmitting ? "Posting..." : "Post Job",
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 15),
        backgroundColor: AppColors.yellow,
        foregroundColor: AppColors.black,
        disabledBackgroundColor: AppColors.yellow.withOpacity(.6),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    if (R.isMobile(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          postBtn,
          SizedBox(height: sp - 4),
          cancelBtn,
        ],
      );
    }
    return Row(
      children: [
        Expanded(child: cancelBtn),
        SizedBox(width: sp + 4),
        Expanded(flex: 2, child: postBtn),
      ],
    );
  }
}
