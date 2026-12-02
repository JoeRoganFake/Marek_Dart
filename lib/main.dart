import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const LinearSystemsApp());
}

class LinearSystemsApp extends StatelessWidget {
  const LinearSystemsApp({super.key});

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF176B69);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Linear Systems Solver',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: teal,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F6F2),
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Colors.white,
          margin: EdgeInsets.zero,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF4F6F2),
          foregroundColor: Color(0xFF163A39),
          centerTitle: false,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
          isDense: true,
          filled: true,
          fillColor: Color(0xFFFAFCFC),
        ),
      ),
      home: const AppSplashScreen(),
    );
  }
}

class AppSplashScreen extends StatefulWidget {
  const AppSplashScreen({super.key});

  @override
  State<AppSplashScreen> createState() => _AppSplashScreenState();
}

class _AppSplashScreenState extends State<AppSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _controller.forward();
    _timer = Timer(const Duration(milliseconds: 1400), _openApp);
  }

  void _openApp() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, animation, __) => const SolverPage(),
        transitionDuration: const Duration(milliseconds: 450),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF123D3B), Color(0xFF176B69)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.92, end: 1).animate(_fade),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Icon(
                          Icons.calculate_outlined,
                          size: 52,
                          color: Color(0xFF176B69),
                        ),
                      ),
                    ),
                    SizedBox(height: 22),
                    Text(
                      'Linear Systems',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Exact step-by-step solver',
                      style: TextStyle(
                        color: Color(0xFFD6EAE7),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 28),
                    SizedBox(
                      width: 26,
                      height: 26,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroMatrixIllustration extends StatelessWidget {
  const _HeroMatrixIllustration();

  @override
  Widget build(BuildContext context) {
    const values = ['1', '2', '−1', '3', '0', '1', '4', '2', '2'];
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 4,
            height: 104,
            decoration: BoxDecoration(
              color: const Color(0xFFD4E88D),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 14),
          SizedBox(
            width: 132,
            child: Column(
              children: [
                for (var row = 0; row < 3; row++) ...[
                  if (row > 0) const SizedBox(height: 8),
                  Row(
                    children: [
                      for (var column = 0; column < 3; column++) ...[
                        if (column > 0) const SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            height: 28,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: row == column
                                  ? const Color(0xFFD4E88D)
                                  : Colors.white.withValues(alpha: 0.13),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Text(
                              values[row * 3 + column],
                              style: TextStyle(
                                color: row == column
                                    ? const Color(0xFF173B39)
                                    : Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 14),
          Container(
            width: 4,
            height: 104,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.38),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }
}

class SolverPage extends StatefulWidget {
  const SolverPage({super.key});

  @override
  State<SolverPage> createState() => _SolverPageState();
}

class _SolverPageState extends State<SolverPage> {
  static const _maxDimension = 8;

  int _equationCount = 3;
  int _variableCount = 3;
  List<List<TextEditingController>> _controllers = [];
  ReductionResult? _result;
  String? _inputError;

  @override
  void initState() {
    super.initState();
    _createGrid();
  }

  @override
  void dispose() {
    _disposeGrid();
    super.dispose();
  }

  void _disposeGrid() {
    for (final row in _controllers) {
      for (final controller in row) {
        controller.dispose();
      }
    }
  }

  void _createGrid([List<List<String>>? values]) {
    _disposeGrid();
    _controllers = List.generate(
      _equationCount,
      (row) => List.generate(
        _variableCount + 1,
        (column) => TextEditingController(
          text: values != null &&
                  row < values.length &&
                  column < values[row].length
              ? values[row][column]
              : '0',
        ),
      ),
    );
  }

  void _resizeGrid({int? equations, int? variables}) {
    setState(() {
      _equationCount = equations ?? _equationCount;
      _variableCount = variables ?? _variableCount;
      _createGrid();
      _result = null;
      _inputError = null;
    });
  }

  void _loadExample(String example) {
    late final List<List<String>> values;
    switch (example) {
      case 'infinite':
        values = [
          ['1', '1', '2'],
          ['2', '2', '4'],
          ['3', '3', '6'],
        ];
        break;
      case 'inconsistent':
        values = [
          ['1', '1', '2'],
          ['2', '2', '5'],
          ['0', '1', '1'],
        ];
        break;
      default:
        values = [
          ['1', '1', '0', '3'],
          ['0', '1', '1', '4'],
          ['1', '0', '1', '5'],
        ];
    }

    setState(() {
      _equationCount = values.length;
      _variableCount = values.first.length - 1;
      _createGrid(values);
      _result = null;
      _inputError = null;
    });
  }

  void _solve() {
    try {
      final matrix = _controllers
          .map(
            (row) => row.map((controller) {
              final text = controller.text.trim();
              return text.isEmpty ? Fraction.zero() : Fraction.parse(text);
            }).toList(),
          )
          .toList();
      final result = reduceMatrix(matrix, _variableCount);
      setState(() {
        _result = result;
        _inputError = null;
      });
    } on FormatException catch (error) {
      setState(() {
        _inputError = error.message.toString();
        _result = null;
      });
    }
  }

  void _clearGrid() {
    setState(() {
      for (final row in _controllers) {
        for (final controller in row) {
          controller.text = '0';
        }
      }
      _result = null;
      _inputError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF176B69),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.functions_rounded,
                size: 21,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 11),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'MATRIX LAB',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.15,
                  ),
                ),
                Text(
                  'Exact linear systems',
                  style: TextStyle(
                    color: Color(0xFF73817D),
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        toolbarHeight: 68,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: Color(0xFFE1E9E8)),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
            children: [
              _buildIntro(),
              const SizedBox(height: 18),
              _buildInputCard(),
              if (_inputError != null) ...[
                const SizedBox(height: 12),
                _buildError(_inputError!),
              ],
              if (result != null) ...[
                const SizedBox(height: 20),
                _buildAnalysis(result),
                const SizedBox(height: 16),
                EliminationStepsCard(result: result),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIntro() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 560;
        return Container(
          clipBehavior: Clip.antiAlias,
          padding: EdgeInsets.all(compact ? 22 : 30),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF123C3A), Color(0xFF176B69)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(26),
            boxShadow: const [
              BoxShadow(
                color: Color(0x24163A39),
                blurRadius: 24,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -50,
                top: -85,
                child: Container(
                  width: 230,
                  height: 230,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                      width: 28,
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.16),
                            ),
                          ),
                          child: const Text(
                            'LINEAR ALGEBRA, MADE CLEAR',
                            style: TextStyle(
                              color: Color(0xFFD5E9D1),
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'Find the answer.\nFollow every step.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: compact ? 30 : 38,
                            height: 1.08,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -1.1,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Solve systems exactly with fractions, clear explanations, '
                          'and a guided Gauss–Jordan walkthrough.',
                          style: TextStyle(
                            color: Color(0xFFD3E4E1),
                            fontSize: 14,
                            height: 1.55,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!compact) ...[
                    const SizedBox(width: 28),
                    const _HeroMatrixIllustration(),
                  ],
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInputCard() {
    return Card(
      elevation: 2,
      shadowColor: const Color(0x28163A39),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Color(0xFFE1E9E8)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 430;
                return Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF2D6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.tune_rounded,
                        color: Color(0xFF536B2D),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Build your system',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF173B39),
                            ),
                          ),
                          if (!compact)
                            const Text(
                              'Choose the number of equations and unknowns',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF73817D),
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (compact)
                      IconButton(
                        onPressed: _clearGrid,
                        tooltip: 'Clear matrix',
                        icon: const Icon(Icons.restart_alt),
                      )
                    else
                      TextButton.icon(
                        onPressed: _clearGrid,
                        icon: const Icon(Icons.restart_alt, size: 19),
                        label: const Text('Clear'),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 4),
            const Text(
              'Enter one value per cell. Leave a cell empty to use zero.',
              style: TextStyle(color: Color(0xFF647573)),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 16,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _dimensionPicker(
                  label: 'Equations',
                  value: _equationCount,
                  onChanged: (value) => _resizeGrid(equations: value),
                ),
                _dimensionPicker(
                  label: 'Unknowns',
                  value: _variableCount,
                  onChanged: (value) => _resizeGrid(variables: value),
                ),
                OutlinedButton.icon(
                  onPressed: () => _showExamples(context),
                  icon: const Icon(Icons.auto_awesome_outlined),
                  label: const Text('Load example'),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _buildInputMatrix(),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                FilledButton.icon(
                  onPressed: _solve,
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('Solve system'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(170, 48),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const Text(
                  'Use integers, decimals, or fractions such as 3/4.',
                  style: TextStyle(fontSize: 13, color: Color(0xFF647573)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _dimensionPicker({
    required String label,
    required int value,
    required ValueChanged<int?> onChanged,
  }) {
    return SizedBox(
      width: 150,
      child: DropdownButtonFormField<int>(
        initialValue: value,
        decoration: InputDecoration(labelText: label),
        items: List.generate(
          _maxDimension,
          (index) => DropdownMenuItem(
            value: index + 1,
            child: Text('${index + 1}'),
          ),
        ),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildInputMatrix() {
    final headers = [
      for (var column = 0; column < _variableCount; column++) 'x${column + 1}',
      'b',
    ];
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9F9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE3EAE9)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const SizedBox(width: 38),
                for (final header in headers)
                  SizedBox(
                    width: 82,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        header,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: header == 'b'
                              ? const Color(0xFF176B69)
                              : const Color(0xFF536564),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            for (var row = 0; row < _equationCount; row++)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    SizedBox(
                      width: 38,
                      child: Text(
                        '${row + 1}.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF7A8B89),
                        ),
                      ),
                    ),
                    for (var column = 0; column <= _variableCount; column++)
                      SizedBox(
                        width: 82,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: column == _variableCount ? 7 : 0,
                          ),
                          child: TextField(
                            controller: _controllers[row][column],
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.text,
                            onSubmitted: (_) => _solve(),
                            decoration: InputDecoration(
                              hintText: '0',
                              fillColor: column == _variableCount
                                  ? const Color(0xFFEAF5F3)
                                  : Colors.white,
                              filled: true,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 12,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                  color: Color(0xFFDDE7E5),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showExamples(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Try a sample system',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: const Text('Unique solution'),
                subtitle: const Text('Three equations, three unknowns'),
                onTap: () {
                  Navigator.pop(context);
                  _loadExample('unique');
                },
              ),
              ListTile(
                leading: const Icon(Icons.all_inclusive),
                title: const Text('Infinitely many solutions'),
                subtitle:
                    const Text('A consistent system with a free variable'),
                onTap: () {
                  Navigator.pop(context);
                  _loadExample('infinite');
                },
              ),
              ListTile(
                leading: const Icon(Icons.block_outlined),
                title: const Text('No solution'),
                subtitle: const Text('A contradictory system'),
                onTap: () {
                  Navigator.pop(context);
                  _loadExample('inconsistent');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnalysis(ReductionResult result) {
    final inconsistent = result.isInconsistent;
    final hasFreeVariables = result.freeColumns.isNotEmpty;
    final title = inconsistent
        ? 'No solution'
        : hasFreeVariables
            ? 'Infinitely many solutions'
            : 'Unique solution';
    final reason = inconsistent
        ? 'The reduced matrix contains a row of the form 0 = c, where c is '
            'nonzero, so the equations contradict one another.'
        : hasFreeVariables
            ? 'The equations are consistent, but at least one variable is '
                'free and can take any real value.'
            : 'The equations are consistent and every variable is a pivot '
                'variable, so exactly one solution exists.';

    return Card(
      elevation: 2,
      shadowColor: const Color(0x28163A39),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE1E9E8)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Solution analysis',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: inconsistent
                    ? const Color(0xFFFFF2EF)
                    : const Color(0xFFEEF8F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: inconsistent
                          ? const Color(0xFFF0D0C8)
                          : const Color(0xFFD5EAE6),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      inconsistent
                          ? Icons.block
                          : hasFreeVariables
                              ? Icons.all_inclusive
                              : Icons.check_rounded,
                      color: inconsistent
                          ? const Color(0xFF9E3D2D)
                          : const Color(0xFF176B69),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: inconsistent
                                ? const Color(0xFF9E3D2D)
                                : const Color(0xFF176B69),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(reason),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _analysisLine(
              'Pivot variables',
              _variableNames(result.pivotColumns),
            ),
            _analysisLine(
              'Free variables',
              _variableNames(result.freeColumns),
            ),
            const Divider(height: 24),
            const Text(
              'General solution',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            if (inconsistent)
              const Text('There is no vector that satisfies every equation.')
            else
              ..._solutionLines(result).map(
                (line) => Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F7EF),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFE2EBD8)),
                  ),
                  child: SelectableText(
                    line,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            const Divider(height: 24),
            const Text(
              'Automatic substitution check',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            ..._substitutionCheck(result).map(
              (line) => Padding(
                padding: const EdgeInsets.only(top: 4),
                child: SelectableText(
                  line,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _analysisLine(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF647573)),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  String _variableNames(List<int> columns) {
    if (columns.isEmpty) return 'None';
    return columns.map((column) => 'x${column + 1}').join(', ');
  }

  List<String> _solutionLines(ReductionResult result) {
    final parameterForColumn = <int, String>{};
    for (var index = 0; index < result.freeColumns.length; index++) {
      parameterForColumn[result.freeColumns[index]] = 't${index + 1}';
    }

    final lines = <String>[];
    for (var column = 0; column < result.variableCount; column++) {
      final row = result.pivotRowForColumn[column];
      if (row == null) {
        lines.add('x${column + 1} = ${parameterForColumn[column]}');
        continue;
      }

      final terms = <String>[];
      final constant = result.rref[row][result.variableCount];
      if (!constant.isZero) terms.add(constant.toString());
      for (final freeColumn in result.freeColumns) {
        final coefficient = -result.rref[row][freeColumn];
        if (coefficient.isZero) continue;
        final parameter = parameterForColumn[freeColumn]!;
        final magnitude = coefficient.abs();
        final term =
            magnitude == Fraction.one() ? parameter : '${magnitude}*$parameter';
        if (terms.isEmpty) {
          terms.add(coefficient.isNegative ? '-$term' : term);
        } else {
          terms.add(coefficient.isNegative ? '- $term' : '+ $term');
        }
      }
      lines.add('x${column + 1} = ${terms.isEmpty ? '0' : terms.join(' ')}');
    }
    return lines;
  }

  List<String> _substitutionCheck(ReductionResult result) {
    if (result.isInconsistent) {
      for (var row = 0; row < result.rref.length; row++) {
        final coefficients = result.rref[row].take(result.variableCount);
        if (coefficients.every((value) => value.isZero) &&
            !result.rref[row][result.variableCount].isZero) {
          return [
            'Contradiction: 0 = ${result.rref[row][result.variableCount]}.',
            'No substitution can satisfy this reduced equation.',
          ];
        }
      }
      return ['The reduced system is inconsistent.'];
    }

    final particular = List.generate(
      result.variableCount,
      (_) => Fraction.zero(),
    );
    for (final column in result.pivotColumns) {
      final row = result.pivotRowForColumn[column]!;
      particular[column] = result.rref[row][result.variableCount];
    }

    final checks = <String>[
      'Set every free parameter to 0; substitute this particular solution:',
    ];
    for (var row = 0; row < result.original.length; row++) {
      var left = Fraction.zero();
      for (var column = 0; column < result.variableCount; column++) {
        left += result.original[row][column] * particular[column];
      }
      final right = result.original[row][result.variableCount];
      checks.add(
          'Equation ${row + 1}: $left = $right  ${left == right ? '✓' : '✗'}');
    }
    return checks;
  }

  Widget _buildError(String message) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF2EF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF2C8C0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline, color: Color(0xFF9E3D2D)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Invalid matrix entry: $message '
              'Enter an integer, decimal, or fraction such as 3/4.',
              style: const TextStyle(color: Color(0xFF7D3024)),
            ),
          ),
        ],
      ),
    );
  }
}

class EliminationStepsCard extends StatefulWidget {
  const EliminationStepsCard({super.key, required this.result});

  final ReductionResult result;

  @override
  State<EliminationStepsCard> createState() => _EliminationStepsCardState();
}

class _EliminationStepsCardState extends State<EliminationStepsCard> {
  int _currentStep = 0;
  bool _showAllSteps = false;

  @override
  void didUpdateWidget(covariant EliminationStepsCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.result, widget.result)) {
      _currentStep = 0;
      _showAllSteps = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final steps = widget.result.steps;
    final safeCurrentStep = _currentStep.clamp(0, steps.length - 1).toInt();

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE1E9E8)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Elimination steps',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            const Text(
              'Each row operation is followed by the resulting exact matrix.',
              style: TextStyle(color: Color(0xFF647573)),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: safeCurrentStep > 0
                      ? () => setState(() => _currentStep--)
                      : null,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Previous'),
                ),
                OutlinedButton.icon(
                  onPressed: safeCurrentStep < steps.length - 1
                      ? () => setState(() => _currentStep++)
                      : null,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Next'),
                ),
                Text('${safeCurrentStep + 1} / ${steps.length}'),
                TextButton(
                  onPressed: () => setState(() {
                    _showAllSteps = !_showAllSteps;
                  }),
                  child: Text(
                    _showAllSteps ? 'Show one step' : 'Show all steps',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_showAllSteps)
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 520),
                child: ListView.builder(
                  itemCount: steps.length,
                  itemBuilder: (context, index) => EliminationStepView(
                    step: steps[index],
                    variableCount: widget.result.variableCount,
                  ),
                ),
              )
            else
              EliminationStepView(
                step: steps[safeCurrentStep],
                variableCount: widget.result.variableCount,
              ),
          ],
        ),
      ),
    );
  }
}

class EliminationStepView extends StatelessWidget {
  const EliminationStepView({
    super.key,
    required this.step,
    required this.variableCount,
  });

  final StepEntry step;
  final int variableCount;

  @override
  Widget build(BuildContext context) {
    final stage = switch (step.phase) {
      StepPhase.input => 'INPUT',
      StepPhase.ref => 'REF',
      StepPhase.rref => 'RREF',
    };
    return RepaintBoundary(
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFFAFBFB),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE7ECEB)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 9,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F1EF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    stage,
                    style: const TextStyle(
                      color: Color(0xFF176B69),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.7,
                    ),
                  ),
                ),
                Text(
                  step.label,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 10),
            MatrixTable(
              matrix: step.matrix,
              variableCount: variableCount,
              highlights: step.highlights,
            ),
          ],
        ),
      ),
    );
  }
}

class MatrixTable extends StatelessWidget {
  const MatrixTable({
    super.key,
    required this.matrix,
    required this.variableCount,
    required this.highlights,
  });

  final List<List<Fraction>> matrix;
  final int variableCount;
  final Set<String> highlights;

  @override
  Widget build(BuildContext context) {
    final widths = <int, TableColumnWidth>{
      for (var column = 0; column <= variableCount; column++)
        column: const FixedColumnWidth(78),
    };
    return RepaintBoundary(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Table(
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          columnWidths: widths,
          children: [
            for (var row = 0; row < matrix.length; row++)
              TableRow(
                children: [
                  for (var column = 0; column <= variableCount; column++)
                    Container(
                      alignment: Alignment.center,
                      constraints: const BoxConstraints(minHeight: 40),
                      decoration: BoxDecoration(
                        color: highlights.contains('$row:$column')
                            ? const Color(0xFFFFE7A8)
                            : Colors.white,
                        border: Border(
                          top: const BorderSide(color: Color(0xFFE2E9E8)),
                          bottom: const BorderSide(color: Color(0xFFE2E9E8)),
                          right: const BorderSide(color: Color(0xFFE2E9E8)),
                          left: BorderSide(
                            color: column == variableCount
                                ? const Color(0xFF176B69)
                                : const Color(0xFFE2E9E8),
                            width: column == variableCount ? 2 : 1,
                          ),
                        ),
                      ),
                      child: Text(
                        matrix[row][column].toString(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontWeight: highlights.contains('$row:$column')
                              ? FontWeight.w800
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

enum StepPhase { input, ref, rref }

class CellPosition {
  const CellPosition(this.row, this.column);

  final int row;
  final int column;

  String get key => '$row:$column';
}

class StepEntry {
  const StepEntry({
    required this.label,
    required this.matrix,
    required this.phase,
    this.highlights = const {},
  });

  final String label;
  final List<List<Fraction>> matrix;
  final StepPhase phase;
  final Set<String> highlights;
}

class ReductionResult {
  const ReductionResult({
    required this.original,
    required this.ref,
    required this.rref,
    required this.variableCount,
    required this.pivots,
    required this.steps,
  });

  final List<List<Fraction>> original;
  final List<List<Fraction>> ref;
  final List<List<Fraction>> rref;
  final int variableCount;
  final List<CellPosition> pivots;
  final List<StepEntry> steps;

  List<int> get pivotColumns => pivots
      .where((pivot) => pivot.column < variableCount)
      .map((pivot) => pivot.column)
      .toList();

  List<int> get freeColumns => [
        for (var column = 0; column < variableCount; column++)
          if (!pivotColumns.contains(column)) column,
      ];

  Map<int, int> get pivotRowForColumn => {
        for (final pivot in pivots)
          if (pivot.column < variableCount) pivot.column: pivot.row,
      };

  bool get isInconsistent {
    return rref.any((row) {
      final allCoefficientsZero =
          row.take(variableCount).every((value) => value.isZero);
      return allCoefficientsZero && !row[variableCount].isZero;
    });
  }
}

ReductionResult reduceMatrix(
  List<List<Fraction>> source,
  int variableCount,
) {
  final matrix = source.map((row) => List<Fraction>.from(row)).toList();
  final original = source.map((row) => List<Fraction>.from(row)).toList();
  final steps = <StepEntry>[
    StepEntry(
      label: 'Starting augmented matrix',
      matrix: _copyMatrix(matrix),
      phase: StepPhase.input,
    ),
  ];
  final pivots = <CellPosition>[];
  var pivotRow = 0;

  for (var column = 0;
      column <= variableCount && pivotRow < matrix.length;
      column++) {
    var selectedRow = pivotRow;
    while (selectedRow < matrix.length && matrix[selectedRow][column].isZero) {
      selectedRow++;
    }
    if (selectedRow == matrix.length) continue;

    if (selectedRow != pivotRow) {
      final temp = matrix[selectedRow];
      matrix[selectedRow] = matrix[pivotRow];
      matrix[pivotRow] = temp;
      steps.add(
        StepEntry(
          label: 'R${pivotRow + 1} ↔ R${selectedRow + 1}',
          matrix: _copyMatrix(matrix),
          phase: StepPhase.ref,
        ),
      );
    }

    final pivot = matrix[pivotRow][column];
    if (pivot != Fraction.one()) {
      final scale = Fraction.one() / pivot;
      matrix[pivotRow] =
          matrix[pivotRow].map((value) => value * scale).toList();
      steps.add(
        StepEntry(
          label: 'R${pivotRow + 1} ← (${scale})R${pivotRow + 1}',
          matrix: _copyMatrix(matrix),
          phase: StepPhase.ref,
          highlights: {'$pivotRow:$column'},
        ),
      );
    }

    pivots.add(CellPosition(pivotRow, column));
    for (var row = pivotRow + 1; row < matrix.length; row++) {
      final factor = matrix[row][column];
      if (factor.isZero) continue;
      matrix[row] = [
        for (var entry = 0; entry < matrix[row].length; entry++)
          matrix[row][entry] - factor * matrix[pivotRow][entry],
      ];
      steps.add(
        StepEntry(
          label: 'R${row + 1} ← R${row + 1} − (${factor})R${pivotRow + 1}',
          matrix: _copyMatrix(matrix),
          phase: StepPhase.ref,
          highlights: {'$pivotRow:$column'},
        ),
      );
    }
    pivotRow++;
  }

  final ref = _copyMatrix(matrix);
  steps.add(
    StepEntry(
      label: 'Row echelon form reached',
      matrix: _copyMatrix(matrix),
      phase: StepPhase.ref,
      highlights: _pivotHighlights(pivots),
    ),
  );

  for (final pivotPosition in pivots.reversed) {
    final row = pivotPosition.row;
    final column = pivotPosition.column;
    for (var targetRow = 0; targetRow < row; targetRow++) {
      final factor = matrix[targetRow][column];
      if (factor.isZero) continue;
      matrix[targetRow] = [
        for (var entry = 0; entry < matrix[targetRow].length; entry++)
          matrix[targetRow][entry] - factor * matrix[row][entry],
      ];
      steps.add(
        StepEntry(
          label:
              'R${targetRow + 1} ← R${targetRow + 1} − (${factor})R${row + 1}',
          matrix: _copyMatrix(matrix),
          phase: StepPhase.rref,
          highlights: {'$row:$column'},
        ),
      );
    }
  }

  final rref = _copyMatrix(matrix);
  steps.add(
    StepEntry(
      label: 'Reduced row echelon form reached',
      matrix: _copyMatrix(matrix),
      phase: StepPhase.rref,
      highlights: _pivotHighlights(pivots),
    ),
  );

  return ReductionResult(
    original: original,
    ref: ref,
    rref: rref,
    variableCount: variableCount,
    pivots: pivots,
    steps: steps,
  );
}

Set<String> _pivotHighlights(List<CellPosition> pivots) =>
    pivots.map((pivot) => pivot.key).toSet();

List<List<Fraction>> _copyMatrix(List<List<Fraction>> matrix) =>
    matrix.map((row) => List<Fraction>.from(row)).toList();

class Fraction {
  factory Fraction(BigInt numerator, [BigInt? denominator]) {
    var top = numerator;
    var bottom = denominator ?? BigInt.one;
    if (bottom == BigInt.zero) {
      throw const FormatException('A fraction cannot have a zero denominator.');
    }
    if (bottom.isNegative) {
      top = -top;
      bottom = -bottom;
    }
    final divisor = top.abs().gcd(bottom);
    if (divisor != BigInt.zero) {
      top ~/= divisor;
      bottom ~/= divisor;
    }
    return Fraction._(top, bottom);
  }

  const Fraction._(this.numerator, this.denominator);

  final BigInt numerator;
  final BigInt denominator;

  factory Fraction.zero() => Fraction(BigInt.zero);
  factory Fraction.one() => Fraction(BigInt.one);

  bool get isZero => numerator == BigInt.zero;
  bool get isNegative => numerator.isNegative;

  static Fraction parse(String input) {
    final text = input.trim();
    if (text.isEmpty) return Fraction.zero();
    if (text.contains('/')) {
      final parts = text.split('/');
      if (parts.length != 2) {
        throw FormatException('“$text” is not a valid fraction.');
      }
      final top = BigInt.tryParse(parts[0].trim());
      final bottom = BigInt.tryParse(parts[1].trim());
      if (top == null || bottom == null) {
        throw FormatException('“$text” is not a valid fraction.');
      }
      if (bottom == BigInt.zero) {
        throw FormatException('“$text” has a zero denominator.');
      }
      return Fraction(top, bottom);
    }

    if (!RegExp(r'^[+-]?(?:\d+(?:\.\d*)?|\.\d+)$').hasMatch(text)) {
      throw FormatException('“$text” is not a valid number.');
    }
    if (!text.contains('.')) {
      return Fraction(BigInt.parse(text));
    }

    final negative = text.startsWith('-');
    final unsigned =
        text.startsWith('-') || text.startsWith('+') ? text.substring(1) : text;
    final parts = unsigned.split('.');
    final whole = parts[0].isEmpty ? '0' : parts[0];
    final decimals = parts[1];
    final scale = BigInt.from(10).pow(decimals.length);
    var top = BigInt.parse(whole) * scale;
    if (decimals.isNotEmpty) top += BigInt.parse(decimals);
    if (negative) top = -top;
    return Fraction(top, scale);
  }

  Fraction operator +(Fraction other) => Fraction(
        numerator * other.denominator + other.numerator * denominator,
        denominator * other.denominator,
      );

  Fraction operator -(Fraction other) => Fraction(
        numerator * other.denominator - other.numerator * denominator,
        denominator * other.denominator,
      );

  Fraction operator -() => Fraction(-numerator, denominator);

  Fraction operator *(Fraction other) => Fraction(
        numerator * other.numerator,
        denominator * other.denominator,
      );

  Fraction operator /(Fraction other) {
    if (other.isZero) {
      throw const FormatException('Division by zero during elimination.');
    }
    return Fraction(
      numerator * other.denominator,
      denominator * other.numerator,
    );
  }

  Fraction abs() => Fraction(numerator.abs(), denominator);

  @override
  bool operator ==(Object other) =>
      other is Fraction &&
      numerator == other.numerator &&
      denominator == other.denominator;

  @override
  int get hashCode => Object.hash(numerator, denominator);

  @override
  String toString() =>
      denominator == BigInt.one ? '$numerator' : '$numerator/$denominator';
}
