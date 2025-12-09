import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_theme.dart';
import '../../data/models/persona_model.dart';
import '../controllers/persona_controller.dart';

/// Form view for adding new personas using Stepper.
class PersonaFormView extends StatefulWidget {
  const PersonaFormView({super.key});

  @override
  State<PersonaFormView> createState() => _PersonaFormViewState();
}

class _PersonaFormViewState extends State<PersonaFormView> {
  int _currentStep = 0;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // Stats controllers
  final TextEditingController _strController = TextEditingController(text: '1');
  final TextEditingController _magController = TextEditingController(text: '1');
  final TextEditingController _endController = TextEditingController(text: '1');
  final TextEditingController _agiController = TextEditingController(text: '1');
  final TextEditingController _lukController = TextEditingController(text: '1');

  String _selectedArcana = 'Fool';

  // Affinities
  final List<String> _weaknesses = <String>[];
  final List<String> _resistances = <String>[];

  static const List<String> _arcanaList = <String>[
    'Fool', 'Magician', 'Priestess', 'Empress', 'Emperor',
    'Hierophant', 'Lovers', 'Chariot', 'Justice', 'Hermit',
    'Fortune', 'Strength', 'Hanged Man', 'Death', 'Temperance',
    'Devil', 'Tower', 'Star', 'Moon', 'Sun', 'Judgement', 'World',
  ];

  static const List<String> _elements = <String>[
    'Fire', 'Ice', 'Electric', 'Wind', 'Light', 'Dark',
    'Slash', 'Strike', 'Pierce',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _levelController.dispose();
    _descriptionController.dispose();
    _strController.dispose();
    _magController.dispose();
    _endController.dispose();
    _agiController.dispose();
    _lukController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stepper(
      currentStep: _currentStep,
      onStepContinue: _onStepContinue,
      onStepCancel: _onStepCancel,
      onStepTapped: (int step) => setState(() => _currentStep = step),
      steps: <Step>[
        _buildBasicInfoStep(),
        _buildStatsStep(),
        _buildAffinitiesStep(),
        _buildConfirmStep(),
      ],
    );
  }

  Step _buildBasicInfoStep() {
    return Step(
      title: const Text('Basic Info'),
      isActive: _currentStep >= 0,
      state: _currentStep > 0 ? StepState.complete : StepState.indexed,
      content: Column(
        children: <Widget>[
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Persona Name',
              hintText: 'Enter persona name',
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _levelController,
            decoration: const InputDecoration(
              labelText: 'Level (1-99)',
              hintText: 'Enter level',
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _selectedArcana,
            decoration: const InputDecoration(labelText: 'Arcana'),
            items: _arcanaList.map((String arcana) {
              return DropdownMenuItem<String>(
                value: arcana,
                child: Text(arcana),
              );
            }).toList(),
            onChanged: (String? value) {
              if (value != null) {
                setState(() => _selectedArcana = value);
              }
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _descriptionController,
            decoration: const InputDecoration(
              labelText: 'Description (optional)',
              hintText: 'Enter description',
            ),
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Step _buildStatsStep() {
    return Step(
      title: const Text('Stats'),
      isActive: _currentStep >= 1,
      state: _currentStep > 1 ? StepState.complete : StepState.indexed,
      content: Column(
        children: <Widget>[
          const Text(
            'Set base stats (1-99)',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(child: _buildStatField('STR', _strController)),
              const SizedBox(width: 12),
              Expanded(child: _buildStatField('MAG', _magController)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(child: _buildStatField('END', _endController)),
              const SizedBox(width: 12),
              Expanded(child: _buildStatField('AGI', _agiController)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(child: _buildStatField('LUK', _lukController)),
              const Expanded(child: SizedBox()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatField(String label, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
    );
  }

  Step _buildAffinitiesStep() {
    return Step(
      title: const Text('Affinities'),
      isActive: _currentStep >= 2,
      state: _currentStep > 2 ? StepState.complete : StepState.indexed,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Weaknesses',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.errorColor,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _elements.map((String element) {
              final bool selected = _weaknesses.contains(element);
              return FilterChip(
                label: Text(element),
                selected: selected,
                selectedColor: AppTheme.errorLight,
                checkmarkColor: AppTheme.errorColor,
                onSelected: (bool value) {
                  setState(() {
                    if (value) {
                      _weaknesses.add(element);
                      _resistances.remove(element);
                    } else {
                      _weaknesses.remove(element);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          const Text(
            'Resistances',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.secondaryColor,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _elements.map((String element) {
              final bool selected = _resistances.contains(element);
              return FilterChip(
                label: Text(element),
                selected: selected,
                selectedColor: AppTheme.secondaryLight,
                checkmarkColor: AppTheme.secondaryColor,
                onSelected: (bool value) {
                  setState(() {
                    if (value) {
                      _resistances.add(element);
                      _weaknesses.remove(element);
                    } else {
                      _resistances.remove(element);
                    }
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Step _buildConfirmStep() {
    return Step(
      title: const Text('Confirm'),
      isActive: _currentStep >= 3,
      content: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _buildConfirmRow('Name', _nameController.text),
            _buildConfirmRow('Level', _levelController.text),
            _buildConfirmRow('Arcana', _selectedArcana),
            _buildConfirmRow(
              'Stats',
              'STR:${_strController.text} MAG:${_magController.text} '
                  'END:${_endController.text} AGI:${_agiController.text} '
                  'LUK:${_lukController.text}',
            ),
            if (_weaknesses.isNotEmpty)
              _buildConfirmRow('Weak', _weaknesses.join(', ')),
            if (_resistances.isNotEmpty)
              _buildConfirmRow('Resist', _resistances.join(', ')),
            if (_descriptionController.text.isNotEmpty)
              _buildConfirmRow('Description', _descriptionController.text),
          ],
        ),
      ),
    );
  }

  Widget _buildConfirmRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value.isEmpty ? '-' : value,
              style: const TextStyle(color: AppTheme.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  void _onStepContinue() {
    if (_currentStep == 0 && !_validateBasicInfo()) return;
    if (_currentStep == 1 && !_validateStats()) return;

    if (_currentStep < 3) {
      setState(() => _currentStep++);
    } else {
      _submitForm();
    }
  }

  void _onStepCancel() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  bool _validateBasicInfo() {
    if (_nameController.text.trim().isEmpty) {
      _showSnackBar('Please enter a name');
      return false;
    }
    final int? level = int.tryParse(_levelController.text);
    if (level == null || level < 1 || level > 99) {
      _showSnackBar('Level must be between 1 and 99');
      return false;
    }
    return true;
  }

  bool _validateStats() {
    final List<TextEditingController> controllers = <TextEditingController>[
      _strController,
      _magController,
      _endController,
      _agiController,
      _lukController,
    ];

    for (final TextEditingController c in controllers) {
      final int? value = int.tryParse(c.text);
      if (value == null || value < 1 || value > 99) {
        _showSnackBar('Stats must be between 1 and 99');
        return false;
      }
    }
    return true;
  }

  Future<void> _submitForm() async {
    final PersonaController controller = Get.find<PersonaController>();

    final PersonaModel persona = PersonaModel(
      id: DateTime.now().millisecondsSinceEpoch,
      name: _nameController.text.trim(),
      arcana: _selectedArcana,
      level: int.parse(_levelController.text),
      strength: int.parse(_strController.text),
      magic: int.parse(_magController.text),
      endurance: int.parse(_endController.text),
      agility: int.parse(_agiController.text),
      luck: int.parse(_lukController.text),
      weak: _weaknesses,
      resists: _resistances,
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
    );

    final bool success = await controller.savePersona(persona);

    if (success) {
      _showSnackBar('Persona saved successfully!');
      _resetForm();
    } else {
      _showDialog('Error', controller.errorMessage.value);
    }
  }

  void _resetForm() {
    setState(() {
      _currentStep = 0;
      _nameController.clear();
      _levelController.clear();
      _descriptionController.clear();
      _strController.text = '1';
      _magController.text = '1';
      _endController.text = '1';
      _agiController.text = '1';
      _lukController.text = '1';
      _selectedArcana = 'Fool';
      _weaknesses.clear();
      _resistances.clear();
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _showDialog(String title, String message) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text(title),
        content: Text(message.isEmpty ? 'Unknown error' : message),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
