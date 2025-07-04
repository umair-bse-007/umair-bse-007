import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../services/database_service.dart';

class ComplaintSubmissionScreen extends StatefulWidget {
  @override
  _ComplaintSubmissionScreenState createState() => _ComplaintSubmissionScreenState();
}

class _ComplaintSubmissionScreenState extends State<ComplaintSubmissionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _mediaUrlController = TextEditingController();
  final DatabaseService _databaseService = DatabaseService();

  Future<void> _submitComplaint() async {
    if (_formKey.currentState!.validate()) {
      try {
        print('Submitting complaint - Title: ${_titleController.text}, Description: ${_descriptionController.text}, Media URL: ${_mediaUrlController.text}');
        await _databaseService.submitComplaint(
          title: _titleController.text,
          description: _descriptionController.text,
          mediaUrl: _mediaUrlController.text.isEmpty ? null : _mediaUrlController.text,
        );
        print('Complaint submitted successfully');
        Get.snackbar(
          'Success',
          'Complaint submitted successfully',
          backgroundColor: Color(0xFF0288D1),
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
          borderRadius: 12,
        );
        Get.back();
      } catch (e) {
        print('Error submitting complaint: $e');
        Get.snackbar(
          'Error',
          'Failed to submit complaint: $e',
          backgroundColor: Color(0xFFFFB300),
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
          borderRadius: 12,
        );
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _mediaUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        primaryColor: Color(0xFF0288D1),
        colorScheme: ColorScheme.light(
          primary: Color(0xFF0288D1),
          secondary: Color(0xFFFFB300),
          surface: Colors.white.withOpacity(0.95),
          background: Colors.transparent,
        ),
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(
          TextTheme(
            headlineSmall: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            titleLarge: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.white70,
            ),
            bodyMedium: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Colors.grey[900],
            ),
            titleMedium: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF0288D1),
            ),
            bodySmall: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.grey[700],
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white.withOpacity(0.9),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Color(0xFF0288D1), width: 2),
          ),
          labelStyle: GoogleFonts.poppins(
            color: Colors.grey[700],
            fontSize: 16,
          ),
          hintStyle: GoogleFonts.poppins(
            color: Colors.grey[500],
            fontSize: 16,
          ),
        ),
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text('Submit Complaint'),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, size: 28),
            onPressed: () => Get.back(),
            tooltip: 'Back',
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF0288D1),
                Color(0xFF4FC3F7),
                Color(0xFFB3E5FC),
              ],
              stops: [0.0, 0.5, 1.0],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    NeumorphicCard(
                      child: Padding(
                        padding: EdgeInsets.all(28),
                        child: Column(
                          children: [
                            Text(
                              'Submit a New Complaint',
                              style: Theme.of(context).textTheme.headlineSmall,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Provide details to file your complaint',
                              style: Theme.of(context).textTheme.titleLarge,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    AnimatedScale(
                      delay: 100,
                      child: NeumorphicCard(
                        child: TextFormField(
                          controller: _titleController,
                          decoration: InputDecoration(
                            labelText: 'Title',
                            prefixIcon: Icon(Icons.title, color: Color(0xFF0288D1)),
                          ),
                          validator: (value) => value!.isEmpty ? 'Please enter a title' : null,
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    AnimatedScale(
                      delay: 200,
                      child: NeumorphicCard(
                        child: TextFormField(
                          controller: _descriptionController,
                          decoration: InputDecoration(
                            labelText: 'Description',
                            prefixIcon: Icon(Icons.description, color: Color(0xFF0288D1)),
                          ),
                          maxLines: 4,
                          validator: (value) => value!.isEmpty ? 'Please enter a description' : null,
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    AnimatedScale(
                      delay: 300,
                      child: NeumorphicCard(
                        child: TextFormField(
                          controller: _mediaUrlController,
                          decoration: InputDecoration(
                            labelText: 'Google Drive Link (Optional)',
                            prefixIcon: Icon(Icons.link, color: Color(0xFF0288D1)),
                          ),
                          onTap: () async {
                            const url = 'https://drive.google.com';
                            if (await canLaunchUrl(Uri.parse(url))) {
                              await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
                            } else {
                              Get.snackbar(
                                'Error',
                                'Cannot open Google Drive',
                                backgroundColor: Color(0xFFFFB300),
                                colorText: Colors.white,
                                snackPosition: SnackPosition.BOTTOM,
                                margin: EdgeInsets.all(16),
                                borderRadius: 12,
                              );
                            }
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    AnimatedScale(
                      delay: 400,
                      child: NeumorphicCard(
                        child: InkWell(
                          onTap: _submitComplaint,
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.send, size: 24, color: Color(0xFF0288D1)),
                                SizedBox(width: 12),
                                Text(
                                  'Submit',
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF0288D1),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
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

class NeumorphicCard extends StatelessWidget {
  final Widget child;

  const NeumorphicCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: Offset(5, 5),
            blurRadius: 10,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.white.withOpacity(0.5),
            offset: Offset(-5, -5),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: child,
    );
  }
}

class AnimatedScale extends StatefulWidget {
  final Widget child;
  final int delay;

  const AnimatedScale({required this.child, required this.delay});

  @override
  _AnimatedScaleState createState() => _AnimatedScaleState();
}

class _AnimatedScaleState extends State<AnimatedScale> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: FadeTransition(
        opacity: _animation,
        child: widget.child,
      ),
    );
  }
}