import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas8/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, tema, child) {
        return MaterialApp(
          title: 'Theme Demo',
          debugShowCheckedModeBanner: false,
          home: HomePage(),
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: tema.temaMode,
        );
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _nameFormKey = GlobalKey<FormState>();
  String _draftUserName = '';

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    return Scaffold(
      appBar: AppBar(
        title: Text('Pengaturan Tema'),
        leading: Icon(isDark ? Icons.dark_mode : Icons.light),
        foregroundColor: Colors.white,
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                if (!themeProvider.isUserNameLoaded)
                  const CircularProgressIndicator()
                else ...[
                  Text(
                    themeProvider.userName.isEmpty
                        ? 'Masukkan nama Anda'
                        : 'Halo, ${themeProvider.userName}!',
                    key: const Key('user-name-greeting'),
                  ),
                  Form(
                    key: _nameFormKey,
                    child: TextFormField(
                      key: const Key('user-name-input'),
                      initialValue: themeProvider.userName,
                      decoration: const InputDecoration(
                        labelText: 'Nama pengguna',
                      ),
                      textInputAction: TextInputAction.done,
                      onSaved: (value) => _draftUserName = value ?? '',
                      onFieldSubmitted: (_) => _saveUserName(themeProvider),
                    ),
                  ),
                  ElevatedButton(
                    key: const Key('save-user-name'),
                    onPressed: () => _saveUserName(themeProvider),
                    child: const Text('Simpan Nama'),
                  ),
                ],
                Card(
                  child: Column(
                    children: [
                      Icon(
                        isDark ? Icons.dark_mode : Icons.light_mode,
                        size: 80,
                      ),
                      Text(isDark ? 'Mode Gelap' : 'Mode Terang'),
                    ],
                  ),
                ),
                Card(
                  child: SwitchListTile(
                    value: isDark,
                    secondary: Icon(Icons.settings),
                    title: Text('Mode Gelap'),
                    subtitle: Text(isDark ? 'Aktif' : 'Tidak Aktif'),
                    onChanged: (value) {
                      Provider.of<ThemeProvider>(
                        context,
                        listen: false,
                      ).toggleTheme(value);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveUserName(ThemeProvider themeProvider) async {
    _nameFormKey.currentState!.save();
    await themeProvider.saveUserName(_draftUserName);
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Nama berhasil disimpan')));
  }
}
