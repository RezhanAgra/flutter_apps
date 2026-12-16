import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _picker = ImagePicker();

  final _nameController = TextEditingController(text: 'John Doe');
  final _emailController = TextEditingController(text: 'john.doe@example.com');
  final _addressController = TextEditingController(text: 'Jl. Merdeka No. 1, Jakarta');

  static const _genders = ['Laki-laki', 'Perempuan'];
  static final _ages = [for (var i = 10; i <= 100; i++) '$i'];
  static const _jobs = [
    'Pelajar / Mahasiswa',
    'Karyawan Swasta',
    'Pegawai Negeri',
    'Wirausaha',
    'Guru / Dosen',
    'Dokter / Tenaga Kesehatan',
    'Programmer / IT',
    'Desainer',
    'Petani / Nelayan',
    'Ibu Rumah Tangga',
    'Lainnya',
  ];
  static const _hobbies = [
    'Membaca',
    'Olahraga',
    'Musik',
    'Traveling',
    'Memasak',
    'Fotografi',
    'Gaming',
    'Menggambar',
    'Berkebun',
    'Menonton Film',
  ];

  String _gender = 'Laki-laki';
  String _age = '25';
  String _job = 'Karyawan Swasta';
  String _hobby = 'Membaca';
  Uint8List? _photoBytes;
  bool _isEditing = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(ImageSource source) async {
    final file = await _picker.pickImage(
      source: source,
      maxWidth: 800,
      imageQuality: 85,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    setState(() => _photoBytes = bytes);
  }

  void _showPhotoOptions() {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Pilih dari Galeri'),
              onTap: () {
                Navigator.pop(sheetContext);
                _pickPhoto(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Ambil dari Kamera'),
              onTap: () {
                Navigator.pop(sheetContext);
                _pickPhoto(ImageSource.camera);
              },
            ),
            if (_photoBytes != null)
              ListTile(
                leading: const Icon(Icons.delete_outline),
                title: const Text('Hapus Foto'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  setState(() => _photoBytes = null);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil berhasil disimpan')),
    );
  }

  String? _required(String? v, String label) =>
      (v == null || v.trim().isEmpty) ? '$label tidak boleh kosong' : null;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Page'),
        centerTitle: true,
        actions: [
          if (_isEditing)
            IconButton(
              tooltip: 'Simpan',
              onPressed: _save,
              icon: const Icon(Icons.check),
            )
          else
            IconButton(
              tooltip: 'Edit',
              onPressed: () => setState(() => _isEditing = true),
              icon: const Icon(Icons.edit_outlined),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 8),
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 64,
                    backgroundColor: colorScheme.primaryContainer,
                    backgroundImage:
                        _photoBytes != null ? MemoryImage(_photoBytes!) : null,
                    child: _photoBytes == null
                        ? Icon(
                            Icons.person,
                            size: 54,
                            color: colorScheme.onPrimaryContainer,
                          )
                        : null,
                  ),
                  if (_isEditing)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: colorScheme.primary,
                        child: IconButton(
                          tooltip: 'Ubah foto',
                          onPressed: _showPhotoOptions,
                          icon: Icon(
                            Icons.camera_alt,
                            size: 20,
                            color: colorScheme.onPrimary,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _field(
              controller: _nameController,
              label: 'Nama Pengguna',
              icon: Icons.person_outline,
              validator: (v) => _required(v, 'Nama'),
            ),
            _field(
              controller: _emailController,
              label: 'Email',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: (v) {
                if (_required(v, 'Email') != null) return 'Email tidak boleh kosong';
                final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v!.trim());
                return ok ? null : 'Format email tidak valid';
              },
            ),
            _dropdown(
              label: 'Umur',
              icon: Icons.cake_outlined,
              value: _age,
              items: _ages,
              onChanged: (v) => setState(() => _age = v),
            ),
            _dropdown(
              label: 'Jenis Kelamin',
              icon: Icons.wc_outlined,
              value: _gender,
              items: _genders,
              onChanged: (v) => setState(() => _gender = v),
            ),
            _field(
              controller: _addressController,
              label: 'Alamat',
              icon: Icons.location_on_outlined,
              maxLines: 3,
              validator: (v) => _required(v, 'Alamat'),
            ),
            _dropdown(
              label: 'Pekerjaan',
              icon: Icons.work_outline,
              value: _job,
              items: _jobs,
              onChanged: (v) => setState(() => _job = v),
            ),
            _dropdown(
              label: 'Hobi',
              icon: Icons.favorite_border,
              value: _hobby,
              items: _hobbies,
              onChanged: (v) => setState(() => _hobby = v),
            ),
            if (_isEditing) ...[
              const SizedBox(height: 8),
              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Simpan'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _dropdown({
    required String label,
    required IconData icon,
    required String value,
    required List<String> items,
    required ValueChanged<String> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        initialValue: value,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
        items: [
          for (final item in items)
            DropdownMenuItem(value: item, child: Text(item)),
        ],
        onChanged: _isEditing ? (v) => onChanged(v ?? value) : null,
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        enabled: _isEditing,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
