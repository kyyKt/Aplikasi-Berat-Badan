import 'package:flutter/material.dart';

void main() {
  runApp(const BMICalculatorApp());
}

class BMICalculatorApp extends StatelessWidget {
  const BMICalculatorApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator BMI Ala kicenn',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const BMICalculatorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BMICalculatorPage extends StatefulWidget {
  const BMICalculatorPage({Key? key}) : super(key: key);

  @override
  State<BMICalculatorPage> createState() => _BMICalculatorPageState();
}

class _BMICalculatorPageState extends State<BMICalculatorPage> {
  final TextEditingController _tinggiController = TextEditingController();
  final TextEditingController _beratController = TextEditingController();
  
  double? _bmi;
  String _kategori = '';
  Color _warnaKategori = Colors.grey;
  String _jenisKelamin = 'Laki-laki';

  void _hitungBMI() {
    if (_tinggiController.text.isNotEmpty && _beratController.text.isNotEmpty) {
      double tinggi = double.parse(_tinggiController.text) / 100;
      double berat = double.parse(_beratController.text);
      
      setState(() {
        _bmi = berat / (tinggi * tinggi);
        _tentukanKategori();
      });
    }
  }

  void _tentukanKategori() {
    if (_bmi == null) return;

    if (_jenisKelamin == 'Laki-laki') {
      if (_bmi! < 18.5) {
        _kategori = 'Kekurangan Berat Badan';
        _warnaKategori = Colors.blue;
      } else if (_bmi! >= 18.5 && _bmi! < 25) {
        _kategori = 'Normal (Ideal)';
        _warnaKategori = Colors.green;
      } else if (_bmi! >= 25 && _bmi! < 30) {
        _kategori = 'Kelebihan Berat Badan';
        _warnaKategori = Colors.orange;
      } else {
        _kategori = 'Obesitas';
        _warnaKategori = Colors.red;
      }
    } else {
      // Perempuan
      if (_bmi! < 17) {
        _kategori = 'Kekurangan Berat Badan';
        _warnaKategori = Colors.blue;
      } else if (_bmi! >= 17 && _bmi! < 23) {
        _kategori = 'Normal (Ideal)';
        _warnaKategori = Colors.green;
      } else if (_bmi! >= 23 && _bmi! < 27) {
        _kategori = 'Kelebihan Berat Badan';
        _warnaKategori = Colors.orange;
      } else {
        _kategori = 'Obesitas';
        _warnaKategori = Colors.red;
      }
    }
  }

  void _reset() {
    setState(() {
      _tinggiController.clear();
      _beratController.clear();
      _bmi = null;
      _kategori = '';
      _warnaKategori = Colors.grey;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade50,
              Colors.indigo.shade100,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.calculate,
                      size: 40,
                      color: Colors.indigo.shade700,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Kalkulator BMI ala kicenn',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 10),
                Text(
                  'Hitung lah bb sesuai diri anda ygy',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // Card Input
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Pilih Jenis Kelamin
                        const Text(
                          'Jenis Kelamin',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: RadioListTile<String>(
                                title: const Text('Laki-laki'),
                                value: 'Laki-laki',
                                groupValue: _jenisKelamin,
                                onChanged: (value) {
                                  setState(() {
                                    _jenisKelamin = value!;
                                    if (_bmi != null) _tentukanKategori();
                                  });
                                },
                                activeColor: Colors.indigo,
                              ),
                            ),
                            Expanded(
                              child: RadioListTile<String>(
                                title: const Text('Perempuan'),
                                value: 'Perempuan',
                                groupValue: _jenisKelamin,
                                onChanged: (value) {
                                  setState(() {
                                    _jenisKelamin = value!;
                                    if (_bmi != null) _tentukanKategori();
                                  });
                                },
                                activeColor: Colors.indigo,
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Input Tinggi
                        const Text(
                          'Tinggi Badan (cm)',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _tinggiController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'Contoh: 170',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.indigo.shade600,
                                width: 2,
                              ),
                            ),
                            prefixIcon: const Icon(Icons.height),
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Input Berat
                        const Text(
                          'Berat Badan (kg)',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _beratController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'Contoh: 65',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.indigo.shade600,
                                width: 2,
                              ),
                            ),
                            prefixIcon: const Icon(Icons.monitor_weight),
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Tombol
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _hitungBMI,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.indigo.shade600,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 4,
                                ),
                                child: const Text(
                                  'Hitung BMI',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              onPressed: _reset,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey.shade300,
                                foregroundColor: Colors.grey.shade700,
                                padding: const EdgeInsets.all(16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Icon(Icons.refresh),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Hasil BMI
                if (_bmi != null) ...[
                  const SizedBox(height: 24),
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(
                          colors: [
                            Colors.indigo.shade50,
                            Colors.blue.shade50,
                          ],
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'BMI Anda ($_jenisKelamin)',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _bmi!.toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 56,
                              fontWeight: FontWeight.bold,
                              color: Colors.indigo.shade700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _kategori,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: _warnaKategori,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                
                const SizedBox(height: 24),
                
                // Tabel Kategori
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kategori BMI ${_jenisKelamin}:',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildKategoriRow(
                          _jenisKelamin == 'Laki-laki' 
                              ? 'Kurang dari 18.5' 
                              : 'Kurang dari 17.0',
                          'Kekurangan BB',
                          Colors.blue,
                        ),
                        _buildKategoriRow(
                          _jenisKelamin == 'Laki-laki'
                              ? '18.5 - 24.9'
                              : '17.0 - 22.9',
                          'Normal',
                          Colors.green,
                        ),
                        _buildKategoriRow(
                          _jenisKelamin == 'Laki-laki'
                              ? '25.0 - 29.9'
                              : '23.0 - 26.9',
                          'Kelebihan BB',
                          Colors.orange,
                        ),
                        _buildKategoriRow(
                          _jenisKelamin == 'Laki-laki'
                              ? '30.0 ke atas'
                              : '27.0 ke atas',
                          'Obesitas',
                          Colors.red,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildKategoriRow(String range, String kategori, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            range,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 14,
            ),
          ),
          Text(
            kategori,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tinggiController.dispose();
    _beratController.dispose();
    super.dispose();
  }
}
