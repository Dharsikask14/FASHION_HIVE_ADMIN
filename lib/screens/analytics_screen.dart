import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:http/http.dart' as http;
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../models/models.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> with TickerProviderStateMixin {
  late AnimationController _chartAnim;
  late Animation<double> _chartProgress;
  int _touchedPieIndex = -1;
  String _selectedPeriod = 'Monthly';
  final _periods = ['Weekly', 'Monthly', 'Yearly'];

  // ── Groq AI state ─────────────────────────────────────────────────────────
  String _groqPrediction = '';
  bool _groqLoading = false;
  bool _groqFetched = false;

  // ⚠️ Replace with your Groq API key from https://console.groq.com
  static const _groqApiKey = 'YOUR_GROQ_API_KEY_HERE';

  @override
  void initState() {
    super.initState();
    _chartAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _chartProgress = CurvedAnimation(parent: _chartAnim, curve: Curves.easeOutCubic);
    _chartAnim.forward();
  }

  @override
  void dispose() {
    _chartAnim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: FashionHiveAppBar(
        title: 'Analytics',
        actions: [
          IconButton(
            onPressed: _showExportDialog,
            icon: Icon(Icons.download_outlined, color: Colors.white),
            tooltip: 'Export Excel',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AI Insights Banner
            _buildAIInsights(),
            const SizedBox(height: 20),
            // Period selector
            _buildPeriodSelector(),
            const SizedBox(height: 20),
            // Revenue metrics
            _buildRevenueMetrics(),
            const SizedBox(height: 20),
            // Line chart
            const SectionHeader(title: '📈 Sales Trend'),
            const SizedBox(height: 12),
            _buildLineChart(),
            const SizedBox(height: 20),
            // Category pie
            const SectionHeader(title: '🎯 Sales by Category'),
            const SizedBox(height: 12),
            _buildPieChart(),
            const SizedBox(height: 20),
            // Bar chart - orders
            const SectionHeader(title: '📦 Orders per Month'),
            const SizedBox(height: 12),
            _buildBarChart(),
            const SizedBox(height: 20),
            // Stats table
            const SectionHeader(title: '📊 Performance Stats'),
            const SizedBox(height: 12),
            _buildStatsTable(),
            const SizedBox(height: 20),
            // AI Predictions
            _buildAIPredictions(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildAIInsights() {
    final insights = [
      {'icon': Icons.trending_up, 'text': 'Sales up 15% this week vs last week', 'color': AppColors.success},
      {'icon': Icons.inventory_2_outlined, 'text': 'Jeans demand rising — restock suggested', 'color': AppColors.warning},
      {'icon': Icons.person_off_outlined, 'text': '3 customers at churn risk detected', 'color': AppColors.error},
    ];

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1C3F66), Color(0xFF2E5B8A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.accent.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: AppColors.accentGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.auto_awesome, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 10),
              Text(
                'AI Business Intelligence',
                style: GoogleFonts.dmSans(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...insights.map((ins) => Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: (ins['color'] as Color).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(ins['icon'] as IconData, color: ins['color'] as Color, size: 16),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    ins['text'] as String,
                    style: TextStyle(color: Color(0xFFCCD8E8), fontSize: 13),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Row(
      children: _periods.map((p) {
        final selected = p == _selectedPeriod;
        return GestureDetector(
          onTap: () => setState(() => _selectedPeriod = p),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: EdgeInsets.only(right: 10),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: selected ? AppColors.accentGradient : null,
              color: selected ? null : AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: selected ? Colors.transparent : AppColors.divider),
            ),
            child: Text(
              p,
              style: TextStyle(
                color: selected ? Colors.white : AppColors.textMuted,
                fontSize: 12,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRevenueMetrics() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.4,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _metricCard('Total Revenue', '₹4,82,600', '+15%', true, AppColors.accentGradient),
        _metricCard('Avg Order Value', '₹2,340', '+8%', true, LinearGradient(colors: [Color(0xFF4FC3F7), Color(0xFF0288D1)])),
        _metricCard('Conversion Rate', '3.8%', '+0.5%', true, AppColors.successGradient),
        _metricCard('Return Rate', '4.2%', '-0.8%', true, LinearGradient(colors: [Color(0xFFFFB347), Color(0xFFFF8C00)])),
      ],
    );
  }

  Widget _metricCard(String title, String value, String change, bool positive, LinearGradient gradient) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: GoogleFonts.dmSans(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: (positive ? AppColors.success : AppColors.error).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  change,
                  style: TextStyle(
                    color: positive ? AppColors.success : AppColors.error,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLineChart() {
    final data = DummyData.salesData;
    return AnimatedBuilder(
      animation: _chartProgress,
      builder: (_, __) => Container(
        height: 200,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider),
        ),
        child: LineChart(
          LineChartData(
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              getDrawingHorizontalLine: (_) => FlLine(color: AppColors.divider, strokeWidth: 0.5),
            ),
            titlesData: FlTitlesData(
              leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (v, _) {
                    final i = v.toInt();
                    if (i < 0 || i >= data.length) return const SizedBox();
                    return Text(data[i]['month'] as String, style: TextStyle(color: AppColors.textMuted, fontSize: 10));
                  },
                  reservedSize: 20,
                ),
              ),
            ),
            borderData: FlBorderData(show: false),
            lineBarsData: [
              LineChartBarData(
                spots: List.generate(data.length, (i) {
                  final val = ((data[i]['sales'] as int) / 1000.0) * _chartProgress.value;
                  return FlSpot(i.toDouble(), val);
                }),
                isCurved: true,
                gradient: AppColors.primaryGradient,
                barWidth: 3,
                isStrokeCapRound: true,
                dotData: FlDotData(
                  show: true,
                  getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
                    radius: 3,
                    color: AppColors.accent,
                    strokeWidth: 2,
                    strokeColor: Colors.white,
                  ),
                ),
                belowBarData: BarAreaData(
                  show: true,
                  gradient: LinearGradient(
                    colors: [AppColors.primary.withOpacity(0.2), Colors.transparent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPieChart() {
    final catData = DummyData.categoryData;
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 180,
              child: AnimatedBuilder(
                animation: _chartProgress,
                builder: (_, __) => PieChart(
                  PieChartData(
                    startDegreeOffset: -90,
                    sectionsSpace: 2,
                    centerSpaceRadius: 40,
                    pieTouchData: PieTouchData(
                      touchCallback: (_, response) {
                        setState(() {
                          if (response?.touchedSection != null) {
                            _touchedPieIndex = response!.touchedSection!.touchedSectionIndex;
                          } else {
                            _touchedPieIndex = -1;
                          }
                        });
                      },
                    ),
                    sections: List.generate(catData.length, (i) {
                      final d = catData[i];
                      final isTouched = i == _touchedPieIndex;
                      return PieChartSectionData(
                        value: (d['value'] as int) * _chartProgress.value,
                        color: Color(d['color'] as int),
                        radius: isTouched ? 65 : 55,
                        title: isTouched ? '${d['value']}%' : '',
                        titleStyle: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                      );
                    }),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: catData.map((d) {
              final color = Color(d['color'] as int);
              return Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${d['name']} ${d['value']}%',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    final data = DummyData.salesData;
    return AnimatedBuilder(
      animation: _chartProgress,
      builder: (_, __) => Container(
        height: 180,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider),
        ),
        child: BarChart(
          BarChartData(
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              getDrawingHorizontalLine: (_) => FlLine(color: AppColors.divider, strokeWidth: 0.5),
            ),
            titlesData: FlTitlesData(
              leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (v, _) {
                    final i = v.toInt();
                    if (i < 0 || i >= data.length) return const SizedBox();
                    return Text(data[i]['month'] as String, style: TextStyle(color: AppColors.textMuted, fontSize: 10));
                  },
                  reservedSize: 20,
                ),
              ),
            ),
            borderData: FlBorderData(show: false),
            barGroups: List.generate(data.length, (i) => BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: (data[i]['orders'] as int).toDouble() * _chartProgress.value,
                  gradient: AppColors.primaryGradient,
                  width: 14,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(6)),
                ),
              ],
            )),
          ),
        ),
      ),
    );
  }

  Widget _buildStatsTable() {
    final rows = [
      ['Mean Order Value', '₹2,340', '↑ +8%'],
      ['Median Order', '₹1,999', '↑ +5%'],
      ['Std Deviation', '₹892', '↓ -3%'],
      ['Repeat Purchase', '34%', '↑ +4%'],
      ['Conversion Rate', '3.8%', '↑ +0.5%'],
      ['Cancellation Rate', '4.2%', '↓ -1.2%'],
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: rows.asMap().entries.map((e) {
          final isLast = e.key == rows.length - 1;
          final row = e.value;
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: isLast ? null : Border(bottom: BorderSide(color: AppColors.divider)),
            ),
            child: Row(
              children: [
                Expanded(child: Text(row[0], style: TextStyle(color: AppColors.textSecondary, fontSize: 13))),
                Text(row[1], style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(width: 12),
                Text(
                  row[2],
                  style: TextStyle(
                    color: row[2].startsWith('↑') ? AppColors.success : AppColors.error,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAIPredictions() {
    // Static summary sent as context to Groq
    const salesContext = '''
Siva Silks Admin - Sales Data Summary:
- Total Revenue (This Month): ₹86,420
- Orders: 142 | Delivered: 98 | Pending: 30 | Cancelled: 14
- Top Categories: Sarees (45%), Salwar Suits (25%), Lehengas (20%), Other (10%)
- Best Selling Product: Kanjivaram Silk Saree (32 units)
- Inventory: Silk Blazer overstocked (18 unsold), Jeans low stock (4 units)
- Customer Segments: Frequent 35%, New 45%, Inactive 20%
- Monthly Growth: +15% vs last month
''';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1C3F66), Color(0xFF2E5B8A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.accent.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.psychology_outlined, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('AI Sales Predictions',
                        style: GoogleFonts.dmSans(
                            color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF55036),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Groq',
                              style: GoogleFonts.dmSans(
                                  color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800)),
                        ),
                        const SizedBox(width: 6),
                        Text('llama3-70b-8192',
                            style: GoogleFonts.dmSans(
                                color: Colors.white60, fontSize: 10)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Result area
          if (_groqFetched && _groqPrediction.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white.withOpacity(0.15)),
              ),
              child: Text(
                _groqPrediction,
                style: GoogleFonts.dmSans(
                  color: const Color(0xFFCCD8E8),
                  fontSize: 13,
                  height: 1.6,
                ),
              ),
            )
          else if (!_groqFetched)
            Text(
              'Tap the button below to get AI-powered sales insights and predictions based on your current data.',
              style: GoogleFonts.dmSans(color: Colors.white60, fontSize: 12),
            ),
          const SizedBox(height: 14),
          // Ask Groq button
          SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: _groqLoading ? null : () => _fetchGroqPrediction(salesContext),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  gradient: _groqLoading
                      ? null
                      : const LinearGradient(
                          colors: [Color(0xFFF55036), Color(0xFFFF7A5C)]),
                  color: _groqLoading ? Colors.white12 : null,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_groqLoading)
                      const SizedBox(
                        width: 16, height: 16,
                        child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation(Colors.white)),
                      )
                    else
                      const Icon(Icons.bolt, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      _groqLoading
                          ? 'Analysing your sales data...'
                          : (_groqFetched ? 'Refresh Groq Prediction' : 'Ask Groq AI'),
                      style: GoogleFonts.dmSans(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _fetchGroqPrediction(String context) async {
    setState(() {
      _groqLoading = true;
      _groqPrediction = '';
    });
    try {
      final response = await http.post(
        Uri.parse('https://api.groq.com/openai/v1/chat/completions'),
        headers: {
          'Authorization': 'Bearer $_groqApiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': 'llama3-70b-8192',
          'messages': [
            {
              'role': 'system',
              'content':
                  'You are a retail sales analytics AI for a silk saree and ethnic wear store in India. '
                  'Analyse the provided sales data and give 4 concise bullet-point predictions and recommendations. '
                  'Focus on: next month revenue forecast, best product to promote, stock action needed, and one customer strategy. '
                  'Be direct and use Indian Rupee amounts. Keep total response under 150 words.',
            },
            {
              'role': 'user',
              'content': 'Analyse this data and predict:\n$context',
            },
          ],
          'max_tokens': 300,
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data['choices'][0]['message']['content'] as String;
        setState(() {
          _groqPrediction = text.trim();
          _groqFetched = true;
        });
      } else {
        final err = jsonDecode(response.body);
        setState(() {
          _groqPrediction =
              'Error ${response.statusCode}: ${err['error']?['message'] ?? 'Groq API error'}';
          _groqFetched = true;
        });
      }
    } catch (e) {
      setState(() {
        _groqPrediction =
            'Failed to reach Groq API. Check your internet connection or API key.';
        _groqFetched = true;
      });
    } finally {
      setState(() => _groqLoading = false);
    }
  }

  void _showExportDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.download_outlined, color: AppColors.accent),
            const SizedBox(width: 8),
            Text('Export Report', style: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Select date range and report type', style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
            const SizedBox(height: 16),
            ...['Sales Summary', 'Product Performance', 'Customer Activity', 'Inventory Report', 'Full Report'].map(
              (r) => ListTile(
                leading: Icon(Icons.table_chart_outlined, color: AppColors.accent, size: 20),
                title: Text(r, style: TextStyle(color: AppColors.textPrimary, fontSize: 13)),
                trailing: Icon(Icons.download, color: AppColors.textMuted, size: 16),
                contentPadding: EdgeInsets.zero,
                dense: true,
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$r exported to Excel'),
                      backgroundColor: AppColors.success,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppColors.textMuted)),
          ),
        ],
      ),
    );
  }
}
