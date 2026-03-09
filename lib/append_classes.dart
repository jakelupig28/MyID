class IDCardFront extends StatelessWidget {
  final StudentData studentData;

  const IDCardFront({super.key, required this.studentData});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 600,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Decorative background logo/seal
            Positioned(
              right: -50,
              top: 100,
              child: Icon(
                Icons.account_balance,
                size: 250,
                color: Colors.grey.shade100,
              ),
            ),
            
            // Minimal Blue Geometric shapes
            Positioned(
              right: -20,
              bottom: -20,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: const Color(0xFF0D47A1).withOpacity(0.05),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            // Top Header solid block
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 130,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
                  ),
                ),
              ),
            ),
            
            Column(
              children: [
                // Top border / Space for Lanyard
                const SizedBox(height: 15),
                Container(
                  width: 60,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.black26, // Makes it look cut out
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.white24, width: 1),
                  ),
                ),
                
                const SizedBox(height: 15),
                // University Name
                const Text(
                  'GLOBAL UNIVERSITY',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2.5,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade700,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'STUDENT',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                
                const SizedBox(height: 25),
                
                // Student Photo
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: studentData.imageBytes != null
                        ? Image.memory(
                            studentData.imageBytes!,
                            fit: BoxFit.cover,
                          )
                        : Image.file(
                            File(studentData.imagePath),
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Student Name
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    studentData.fullName.toUpperCase(),
                    style: const TextStyle(
                      color: Color(0xFF0D47A1),
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                
                Container(
                  margin: const EdgeInsets.only(top: 8, bottom: 20),
                  child: Text(
                    studentData.course.toUpperCase(),
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                // Detailed Information
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    children: [
                      _buildProfessionalRow('ID NUMBER:', studentData.studentNumber),
                      const SizedBox(height: 8),
                      // Divider line
                      Container(height: 1, color: Colors.grey.shade200),
                      const SizedBox(height: 8),
                      _buildProfessionalRow('ADDRESS:', studentData.address),
                    ],
                  ),
                ),
                
                const Spacer(),
                
                // Simulated Barcode
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _buildFakeBarcode(),
                ),
                 
                // Flip Hint (Subtle footer)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  color: const Color(0xFFF5F7FA),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.flip, size: 14, color: Colors.black45),
                      SizedBox(width: 8),
                      Text(
                        'Tap ID to flip',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.black45,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfessionalRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value.toUpperCase(),
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFakeBarcode() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(40, (index) {
        double width = (index % 5 == 0) ? 3.0 : ((index % 3 == 0) ? 2.0 : 1.0);
        return Container(
          width: width,
          height: 35,
          margin: const EdgeInsets.only(right: 2),
          color: Colors.black87,
        );
      }),
    );
  }
}

class IDCardBack extends StatelessWidget {
  final StudentData studentData;

  const IDCardBack({super.key, required this.studentData});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 600,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Dark Header for back of card
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 50,
                color: Colors.grey.shade900,
                child: const Center(
                  child: Text(
                    'PROPERTY OF GLOBAL UNIVERSITY',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
            ),
            
            Column(
              children: [
                const SizedBox(height: 70),
                
                // Terms and Conditions text
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Text(
                    'This identification card is non-transferable and remains the property of the University. It must be surrendered upon graduation, withdrawal, or upon request by an authorized University Official.\n\nIF FOUND, PLEASE DROP IN ANY MAILBOX OR RETURN TO:\nUniversity Registrar\'s Office\n123 University Avenue',
                    style: TextStyle(
                      color: Colors.grey.shade800,
                      fontSize: 10,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Important Warning Box for Emergency
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.red.shade200, width: 2),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.red.shade600,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                        ),
                        child: const Center(
                          child: Text(
                            'EMERGENCY CONTACT',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Text(
                              studentData.emergencyContactName.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.black87,
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.phone, size: 16, color: Colors.red.shade700),
                                  const SizedBox(width: 8),
                                  Text(
                                    studentData.emergencyContactNumber,
                                    style: TextStyle(
                                      color: Colors.black87,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                const Spacer(),
                
                // Simulated QR Code
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                         color: Colors.white,
                         border: Border.all(color: Colors.black, width: 2),
                         borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.qr_code_2, size: 50),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'SCAN TO VERIFY',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                    letterSpacing: 1,
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Subtly colored footer matching the front
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  color: const Color(0xFFF5F7FA),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.flip, size: 14, color: Colors.black45),
                      SizedBox(width: 8),
                      Text(
                        'Tap ID to flip',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.black45,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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
