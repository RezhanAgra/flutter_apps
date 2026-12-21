import 'dart:typed_data';

import 'package:flutter_apps/apps/models/saved_destinations.dart';
import 'package:flutter_apps/apps/themes/colors.dart';
import 'package:flutter_apps/apps/widgets/animated_widgets.dart';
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
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F9),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            _buildHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Transform.translate(
                    offset: const Offset(0, -28),
                    child: FadeSlideIn(
                      delay: const Duration(milliseconds: 250),
                      child: _buildStats(),
                    ),
                  ),
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 350),
                    child: _section('Informasi Pribadi', [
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
                    ]),
                  ),
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 450),
                    child: _section('Minat & Pekerjaan', [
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
                    ]),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    child: _isEditing
                        ? Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: FilledButton.icon(
                                onPressed: _save,
                                style: FilledButton.styleFrom(
                                  backgroundColor: kPrimary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                ),
                                icon: const Icon(Icons.check_rounded),
                                label: const Text('Simpan Perubahan',
                                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                              ),
                            ),
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [kPrimary, const Color(0xFF2FA4C0)],
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(36)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 56),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Profil',
                      style: TextStyle(
                          fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
                  CircleAvatar(
                    backgroundColor: Colors.white.withValues(alpha: .2),
                    child: IconButton(
                      tooltip: _isEditing ? 'Simpan' : 'Edit',
                      onPressed: _isEditing ? _save : () => setState(() => _isEditing = true),
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, anim) =>
                            ScaleTransition(scale: anim, child: child),
                        child: Icon(
                          _isEditing ? Icons.check_rounded : Icons.edit_outlined,
                          key: ValueKey(_isEditing),
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              FadeSlideIn(
                delay: const Duration(milliseconds: 100),
                child: Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: CircleAvatar(
                        radius: 56,
                        backgroundColor: const Color(0xFFE3F2F7),
                        backgroundImage:
                            _photoBytes != null ? MemoryImage(_photoBytes!) : null,
                        child: _photoBytes == null
                            ? Icon(Icons.person_rounded, size: 56, color: kPrimary)
                            : null,
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: AnimatedScale(
                        scale: _isEditing ? 1 : 0,
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOutBack,
                        child: GestureDetector(
                          onTap: _showPhotoOptions,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.amber.shade600,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(Icons.camera_alt_rounded,
                                size: 18, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              FadeSlideIn(
                delay: const Duration(milliseconds: 180),
                child: ListenableBuilder(
                  listenable: Listenable.merge([_nameController, _emailController]),
                  builder: (context, _) => Column(
                    children: [
                      Text(_nameController.text,
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white)),
                      const SizedBox(height: 2),
                      Text(_emailController.text,
                          style: TextStyle(color: Colors.white.withValues(alpha: .85))),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStats() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Expanded(
            child: ValueListenableBuilder<Set<int>>(
              valueListenable: savedIds,
              builder: (context, ids, _) => _stat(Icons.favorite_rounded, '${ids.length}',
                  'Tersimpan', Colors.red),
            ),
          ),
          _divider(),
          Expanded(child: _stat(Icons.cake_rounded, _age, 'Umur', kPrimary)),
          _divider(),
          Expanded(child: _stat(Icons.interests_rounded, _hobby, 'Hobi', Colors.orange)),
        ],
      ),
    );
  }

  Widget _stat(IconData icon, String value, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w800)),
        ),
        Text(label, style: TextStyle(fontSize: 12, color: kGrey)),
      ],
    );
  }

  Widget _divider() => Container(width: 1, height: 40, color: Colors.grey.shade200);

  BoxDecoration _cardDecoration() => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .07),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      );

  Widget _section(String title, List<Widget> children) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 2),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  InputDecoration _decoration(String label, IconData icon) {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: color),
        );
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: kPrimary),
      filled: true,
      fillColor: _isEditing ? Colors.white : const Color(0xFFF4F7F9),
      border: border(Colors.transparent),
      enabledBorder: border(Colors.grey.shade300),
      disabledBorder: border(Colors.transparent),
      focusedBorder: border(kPrimary),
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
        decoration: _decoration(label, icon),
        items: [
          for (final item in items) DropdownMenuItem(value: item, child: Text(item)),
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
        style: const TextStyle(fontWeight: FontWeight.w600),
        decoration: _decoration(label, icon),
      ),
    );
  }
}
