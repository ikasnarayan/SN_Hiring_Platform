import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../auth/auth_screens/login_screen.dart';
import '../auth/auth_screens/signup_screen.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 768;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, isMobile),

            const SizedBox(height: 40), // Add space here

            Expanded(
              child: ScrollConfiguration(
                behavior: const ScrollBehavior().copyWith(scrollbars: false),
                child: Center(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1600),
                        child: Column(
                          children: [
                            /// Heading
                            ShaderMask(
                              shaderCallback: (bounds) {
                                return const LinearGradient(
                                  colors: [
                                    Color(0xFF034EA2),
                                    Color(0xFFFEBD3E),
                                  ],
                                ).createShader(bounds);
                              },
                              child: Text(
                                "Hire Faster.\nBuild Smarter.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  height: 1.05,
                                  fontWeight: FontWeight.w800,
                                  fontSize: isMobile ? 48 : 92,
                                ),
                              ),
                            ),

                            const SizedBox(height: 32),

                            /// Description
                            SizedBox(
                              width: 1500,
                              child: Text(
                                "Sigmanix connects exceptional talent with innovative companies. "
                                "Discover opportunities, streamline recruitment, and build teams "
                                "that drive the future of technology.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.grey.shade700,
                                  fontSize: isMobile ? 18 : 28,
                                  height: 1.7,
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            /// CTA Button
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const SignupScreen(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.yellow,
                                foregroundColor: Colors.white,
                                elevation: 6,
                                padding: EdgeInsets.symmetric(
                                  horizontal: isMobile ? 28 : 40,
                                  vertical: isMobile ? 20 : 24,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Get Started",
                                    style: TextStyle(
                                      fontSize: isMobile ? 18 : 20,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  const Icon(Icons.arrow_forward_rounded),
                                ],
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              "Find talent • Discover opportunities • Grow together",

                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: isMobile ? 14 : 16,
                              ),
                            ),
                            const SizedBox(height: 50),

                            _buildFeaturesSection(isMobile),

                            const SizedBox(height: 40),

                            _buildProcessSection(isMobile),

                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          /// Logo + Company Name
          Row(
            children: [
              Image.asset(
                'assets/images/logo.png',
                height: 50,
                fit: BoxFit.contain,
              ),
            ],
          ),

          const Spacer(),

          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
            child: Text(
              "Sign In",
              style: TextStyle(
                color: AppColors.yellow,
                fontSize: isMobile ? 14 : 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(width: 12),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SignupScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.yellow,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 18 : 24,
                vertical: 15,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              "Get Started",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection(bool isMobile) {
    final features = [
      {
        'icon': Icons.search,
        'title': 'Smart Job Matching',
        'desc':
            'AI-powered matching surfaces the right jobs and candidates instantly.',
      },
      {
        'icon': Icons.flash_on,
        'title': 'One-Click Apply',
        'desc':
            'Apply to jobs in seconds without repetitive forms and paperwork.',
      },
      {
        'icon': Icons.bar_chart,
        'title': 'Real-Time Tracking',
        'desc': 'Track every stage of your application or hiring process.',
      },
      {
        'icon': Icons.verified,
        'title': 'Verified Companies',
        'desc': 'Connect only with trusted and verified employers.',
      },
      {
        'icon': Icons.schedule,
        'title': 'Interview Scheduling',
        'desc': 'Schedule and manage interviews directly from the platform.',
      },
      {
        'icon': Icons.public,
        'title': 'Remote Opportunities',
        'desc': 'Discover remote and hybrid jobs from leading companies.',
      },
    ];

    return Column(
      children: [
        Text(
          "PLATFORM FEATURES",
          style: TextStyle(
            color: AppColors.blue,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          "Everything you need to hire or get hired",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: isMobile ? 28 : 42,
            fontWeight: FontWeight.bold,
            color: AppColors.blue,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          "Built from the ground up for modern hiring teams and career-focused candidates.",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
        ),

        const SizedBox(height: 50),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: features.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isMobile ? 1 : 3,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: isMobile ? 1.8 : 2.2,
          ),
          itemBuilder: (context, index) {
            final item = features[index];

            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    item['icon'] as IconData,
                    color: AppColors.blue,
                    size: 28,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    item['title'] as String,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    item['desc'] as String,
                    style: TextStyle(color: Colors.grey.shade600, height: 1.5),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

Widget _buildProcessSection(bool isMobile) {
  final steps = [
    {"number": "01", "title": "Applied", "color": Colors.blue},
    {"number": "02", "title": "Shortlisted", "color": Colors.indigo},
    {"number": "03", "title": "Interview", "color": Colors.purple},
    {"number": "04", "title": "Offered", "color": Colors.orange},
    {"number": "05", "title": "Hired", "color": Colors.green},
  ];

  return Column(
    children: [
      Text(
        "TRANSPARENT PROCESS",
        style: TextStyle(
          color: AppColors.blue,
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 1.5,
        ),
      ),

      const SizedBox(height: 8),

      Text(
        "Track every step of the journey",
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: isMobile ? 28 : 42,
          fontWeight: FontWeight.bold,
          color: AppColors.blue,
        ),
      ),

      const SizedBox(height: 2),

      Text(
        "Candidates and recruiters always know what comes next.",
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
      ),

      const SizedBox(height: 50),

      Wrap(
        spacing: 16,
        runSpacing: 16,
        alignment: WrapAlignment.center,
        children: steps.map((step) {
          return Container(
            width: 180,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: (step["color"] as Color).withOpacity(.05),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: step["color"] as Color),
            ),
            child: Column(
              children: [
                Text(
                  step["number"] as String,
                  style: TextStyle(
                    color: step["color"] as Color,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  step["title"] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  _getProcessDescription(step["title"] as String),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    ],
  );
}

String _getProcessDescription(String title) {
  switch (title) {
    case 'Applied':
      return 'Your application is submitted and visible to recruiters.';

    case 'Shortlisted':
      return 'Selected to move forward in the hiring process.';

    case 'Interview':
      return 'Interview scheduled through the platform.';

    case 'Offered':
      return 'Review and respond to your offer.';

    case 'Hired':
      return 'Welcome to your new role at the company.';

    default:
      return '';
  }
}
