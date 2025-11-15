import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// ---C-Style main function ---
//This is the entry point of your Flutter Application
void main() => runApp(const MyApp());

// --- MyApp widget ---
//This is the root widget of your application 
// It set up the MaterialApp, which define the app's theme and entry point

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Profile DashBoard',
      //Theming the app : 
      // We use Colors.deepPurple as the primary Color.
      // We use Google Fonts.interTextTheme to apply the 'Inter' font globally,
      // giving the app a clean, modern look.
      theme: ThemeData(
        primaryColor: Colors.deepPurple,
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
        scaffoldBackgroundColor: Colors.grey[50], //A light grey background
      ),
      home: const ProfileDashboardScreen(),
      debugShowCheckedModeBanner: false, // Hide the debug banner
    );
  }
}

// ---ProfileDashBoardScreen widget
// This is the main screen widget for our profile dashboard.
// It's a StatelessWidget because it content is static (mock data).
class ProfileDashboardScreen extends StatelessWidget {
  const ProfileDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //AppBar at the top of the screen 
      appBar: AppBar(
        title: const Text(
          "Profile DashBoard",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0, //No Shadow for a flatter look
        backgroundColor: Colors.white, 
        foregroundColor: Colors.black // Dark text/icons on while appBar,
      ),
      // The body of the scaffold, using a ListView for scrollable content
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Section 1: Profile Header
          _buildProfileHeader(),
          const SizedBox(height: 24,),
          
          // Section 2 : user stats
          _buildStatsSection(),
          const SizedBox(height: 24,),

          // Section 3 : Profile completion
          _buildProfileCompletionCard(),
          const SizedBox(height: 24,),

          //Section 4 : Quick Action Menu
          _buildActionMenuCard(),
          const SizedBox(height: 32,),

          //Section 5: Layout Button
         _buildLogoutButton(),
        ],
      ),
    );
  }
}


// ---Helper widget: _buildProfileHeader ---
// Build the section with the user's avatar, name , title.

Widget _buildProfileHeader(){
  return Column(
    children: [
      const CircleAvatar(
        radius: 50,
        //placeholder img URL
        backgroundImage: NetworkImage("https://plus.unsplash.com/premium_photo-1664474619075-644dd191935f?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8aW1hZ2V8ZW58MHx8MHx8fDA%3D&fm=jpg&q=60&w=3000"),
        backgroundColor: Colors.deepPurple,
      ),
      const SizedBox(height: 16,),
      Text(
        "Jane Deo",
        style: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 4.0,),
      Text(
        "Flutter Developer",
        style: GoogleFonts.inter(
          fontSize: 16,
          color: Colors.grey[600],
        ),
      )
    ],
  );
}

// --- Helper Widget _buildStatsSection ---
// Build the horizontal row of user Statistic (Projects, Followers, Following).
Widget _buildStatsSection (){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      _buildStatsItem('12', 'Projects'),
      _buildStatsItem('1.2k', 'Followers'),
      _buildStatsItem('250k', 'Following'),
    ],
  );
}

// --- Helper widget _buildStatsItem ---
// A reusable widget for a single stat item (e.g., "12" and "Projects").
Widget _buildStatsItem(String value, String label){
  return Column(
    children: [
      Text(
        value,
        style: GoogleFonts.inter(
          fontSize: 14,
          color: Colors.grey[600],
        ),
      ),
      const SizedBox(height: 4.0,),
      Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 14,
          color: Colors.grey[600],
        ),
      )
    ],
  );
}

// --- Helper widget : _buildProfileCompletionCard ---
// Builds the card showing the profile completion progress bar.

Widget _buildProfileCompletionCard(){
  const double completionPercentage  = 0.75 ; // 75% complete
  
  return Card(
    elevation: 2.0,
    shadowColor: Colors.black26,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Profile Completion',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12,),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: completionPercentage,
                    minHeight: 12,
                    backgroundColor: Colors.grey[200],
                    color: Colors.deepPurple,
                  ),
                ),
              ),
              const SizedBox(width: 12,),
              Text(
                '${(completionPercentage * 100).toInt()}%',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8,),
          Text(
            'Complete your profile to get more visibility.',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    ),
  );
}

// --- Helper Widget : _buildActionMenuCard ---
// Builds the card containing a menu of ListTiles for quick actions

Widget _buildActionMenuCard() {
  return Card(
    elevation: 2.0,
    shadowColor: Colors.black26,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    //Using ClipRRect to ensure the ListTiles 'ink splash dont bleed outside the card's rounded conners.
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Column(
        children: [
          _buildActionMenuItem(
            icons: Icons.edit_outlined,
            title: 'Edit Profile',
            onTap: (){
              //add navigator or function logic here
            }
          ),

          _buildActionMenuItem(icons: Icons.settings_outlined, title: 'Account setting', onTap: (){
            // add navigator or function logic here
          }),

          _buildActionMenuItem(icons: Icons.notifications_outlined, title: 'Notification', onTap: (){
            // add Navigator or function logic here,
          }),

          _buildActionMenuItem(icons: Icons.security_outlined, title: 'Privacy & Security', onTap: (){
            // add navigator or function logic here.
          },
          hideDivider: true, // No divider on the last item
          ),
        ],
      ),
    ),
  );
}

// --- Helper widget : _builderActionMenuItem ---
// A reusable widget for a single menu item in the actions card
Widget _buildActionMenuItem({
  required IconData icons,
  required String title,
  required VoidCallback onTap,
  bool hideDivider = false,
}){
  return Material(
    color: Colors.white,
    child: InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 12),
            child: Row(
              children: [
                Icon(
                  icons,
                  color: Colors.deepPurple,
                  size: 24,
                ),
                const SizedBox(width: 16,),
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const Spacer(), // Pushes the arrow icon to the end
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey[400],
                  size: 16,
                ),
              ],
            ),            
          ),
          if (!hideDivider)
            Divider(
              height: 1,
              thickness: 1,
              color: Colors.grey[100],
              indent: 16,
              endIndent: 16,
            )
        ],
      ),
    ),
  );
}

// --- Helper widget: _builderLogoutButton --- 
// Builds the final logout button

Widget _buildLogoutButton(){
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: OutlinedButton.icon(
      onPressed: (){
      // add logout logic here
    },
    style: OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 14),
      foregroundColor: Colors.red[700],
      side: BorderSide(color: Colors.red[700]!,),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      textStyle: GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.bold,
      )
    ),
    icon: const Icon(Icons.logout),
    label: const Text("LOG OUT")),  
  );
}
