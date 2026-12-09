import 'package:flutter/material.dart';
import 'package:trip_planner/features/catalogue/models/meal.dart';
import 'package:trip_planner/features/plans/models/plan.dart';
import 'package:trip_planner/features/plans/state/plan_list_notifier.dart';

class AddPlanScreen extends StatefulWidget {
  const AddPlanScreen({
    super.key,
    required this.meal,
    required this.planNotifier,
  });

  final Meal meal;
  final PlanListNotifier planNotifier;

  @override
  State<AddPlanScreen> createState() => _AddPlanScreenState();
}

class _AddPlanScreenState extends State<AddPlanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _servingsController = TextEditingController(text: '1');
  final _notesController = TextEditingController();
  final _dayController = TextEditingController();
  String _format(DateTime d) => d.toIso8601String().substring(0, 10);
  DateTime _day = DateTime.now();
  String _mealType = 'Обед';
  @override
  void initState() {
    super.initState();
    _dayController.text = _format(_day);
  }

  @override
  void dispose() {
    _servingsController.dispose();
    _notesController.dispose();
    _dayController.dispose();
    super.dispose();
  }

  Future<void> _pickDay() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _day,
      firstDate: DateTime(2026),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _day = picked;
        _dayController.text = _format(picked);
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final plan = Plan(
      id: '',
      mealId: widget.meal.id,
      mealName: widget.meal.name,
      thumbUrl: widget.meal.thumbUrl,
      day: _day.toIso8601String().substring(0, 10),
      servings: int.parse(_servingsController.text),
      notes: _notesController.text,
    );
    widget.planNotifier.add(plan);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.meal.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                controller: _dayController,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: 'День',
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                onTap: _pickDay,
              ),
              DropdownButtonFormField<String>(
                initialValue: _mealType,
                decoration: const InputDecoration(labelText: 'Приём пищи'),
                items: const [
                  DropdownMenuItem(value: 'Завтрак', child: Text('Завтрак')),
                  DropdownMenuItem(value: 'Обед', child: Text('Обед')),
                  DropdownMenuItem(value: 'Ужин', child: Text('Ужин')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _mealType = value);
                  }
                },
              ),
              TextFormField(
                controller: _servingsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Порций'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите число';
                  }
                  final number = int.tryParse(value);
                  if (number == null || number < 1 || number > 20) {
                    return 'От 1 до 20';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(labelText: 'Заметка'),
              ),
              const SizedBox(height: 24),
              ElevatedButton(onPressed: _submit, child: const Text('В план')),
            ],
          ),
        ),
      ),
    );
  }
}
