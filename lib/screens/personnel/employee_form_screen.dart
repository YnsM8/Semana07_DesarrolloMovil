import 'package:flutter/material.dart';
import '../../models/employee_model.dart';
import '../../services/firestore_service.dart';

class EmployeeFormScreen extends StatefulWidget {
  final Employee? employee;

  const EmployeeFormScreen({super.key, this.employee});

  @override
  State<EmployeeFormScreen> createState() => _EmployeeFormScreenState();
}

class _EmployeeFormScreenState extends State<EmployeeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final FirestoreService _firestoreService = FirestoreService();

  late TextEditingController _nameController;
  late TextEditingController _dniController;
  late TextEditingController _positionController;
  late String _selectedArea;
  late DateTime _selectedDate;
  late bool _isActive;

  final List<String> _areas = ['barista', 'caja', 'cocina', 'administración'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.employee?.fullName ?? '',
    );
    _dniController = TextEditingController(text: widget.employee?.dni ?? '');
    _positionController = TextEditingController(
      text: widget.employee?.position ?? '',
    );
    _selectedArea = widget.employee?.area ?? _areas.first;
    _selectedDate = widget.employee?.entryDate ?? DateTime.now();
    _isActive = widget.employee?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dniController.dispose();
    _positionController.dispose();
    super.dispose();
  }

  void _presentDatePicker() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  void _saveEmployee() async {
    if (_formKey.currentState!.validate()) {
      final employeeData = Employee(
        id: widget.employee?.id,
        fullName: _nameController.text,
        dni: _dniController.text,
        area: _selectedArea,
        position: _positionController.text,
        entryDate: _selectedDate,
        isActive: _isActive,
      );

      if (widget.employee == null) {
        await _firestoreService.addEmployee(employeeData);
      } else {
        await _firestoreService.updateEmployee(employeeData);
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Personal guardado correctamente'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.employee == null ? 'Nuevo Empleado' : 'Editar Empleado',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre Completo',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _dniController,
                decoration: const InputDecoration(
                  labelText: 'DNI',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                maxLength: 8,
                validator:
                    (value) =>
                        value!.length != 8
                            ? 'El DNI debe tener 8 dígitos'
                            : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedArea,
                decoration: const InputDecoration(
                  labelText: 'Área',
                  border: OutlineInputBorder(),
                ),
                items:
                    _areas
                        .map(
                          (area) => DropdownMenuItem(
                            value: area,
                            child: Text(area.toUpperCase()),
                          ),
                        )
                        .toList(),
                onChanged: (value) => setState(() => _selectedArea = value!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _positionController,
                decoration: const InputDecoration(
                  labelText: 'Cargo (Ej. Cajero Principal)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Fecha de Ingreso: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: _presentDatePicker,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Estado (Activo)'),
                value: _isActive,
                onChanged: (value) => setState(() => _isActive = value),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: _saveEmployee,
                child: const Text('Guardar Personal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
