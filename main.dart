import 'package:flutter/material.dart';

void main() => runApp(SkillPathApp());

class SkillPathApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkillPath - Learn by Year',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.blue[50],
      ),
      home: SkillPathHome(),
    );
  }
}

class SkillPathHome extends StatefulWidget {
  @override
  State<SkillPathHome> createState() => _SkillPathHomeState();
}

class _SkillPathHomeState extends State<SkillPathHome> {
  String? selectedYear;
  String? selectedInterest;

  final Map<String, List<String>> yearOptions = {
    '1st Year': ['Basics', 'Communication'],
    '2nd Year': ['Coding', 'Design'],
    '3rd Year': ['AI/ML', 'App Dev'],
    '4th Year': ['Placement', 'Career'],
  };

  final Map<String, Map<String, List<String>>> skills = {
    '1st Year': {
      'Basics': [
        '💻 Learn C/Python',
        '📘 Study Time Management',
        '🧠 Logical Thinking'
      ],
      'Communication': [
        '🗣️ Improve English Speaking',
        '📚 Read Articles',
        '🤝 Group Discussion'
      ],
    },
    '2nd Year': {
      'Coding': [
        '🧩 Learn DSA',
        '🌐 Build Web Project',
        '💬 Solve LeetCode Problems'
      ],
      'Design': [
        '🎨 Learn Canva/Figma',
        '📱 Design App UI',
        '🖌️ Understand Colors'
      ],
    },
    '3rd Year': {
      'AI/ML': [
        '🤖 Learn Python Libraries',
        '📊 Do Mini Project',
        '📈 Explore Kaggle'
      ],
      'App Dev': [
        '📱 Learn Flutter Basics',
        '🚀 Create Simple App',
        '🔧 Practice UI Design'
      ],
    },
    '4th Year': {
      'Placement': [
        '🎯 Practice Aptitude',
        '🧾 Resume Preparation',
        '💬 Mock Interviews'
      ],
      'Career': [
        '🚀 Research Companies',
        '📚 Build Portfolio',
        '🧠 Plan Career Path'
      ],
    },
  };

  final List<String> quotes = [
    "💡 Keep learning, keep growing!",
    "🌟 Step by step, success builds!",
    "📘 Learn something new every day!",
    "🚀 Your journey starts here!"
  ];

  String quote = "💡 Keep learning, keep growing!";

  String getRandomQuote() {
    quotes.shuffle();
    return quotes.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("🎓 SkillPath"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              quote,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.blue[800],
              ),
            ),
            SizedBox(height: 20),
            DropdownButtonFormField<String>(
              initialValue: selectedYear, 
              hint: Text('Select Year'),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: yearOptions.keys
                  .map((y) => DropdownMenuItem(value: y, child: Text(y)))
                  .toList(),
              onChanged: (v) {
                setState(() {
                  selectedYear = v;
                  selectedInterest = null;
                  quote = getRandomQuote();
                });
              },
            ),
            SizedBox(height: 12),
            if (selectedYear != null)
              DropdownButtonFormField<String>(
                initialValue: selectedInterest,
                hint: Text('Select Interest'),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                items: yearOptions[selectedYear]!
                    .map((i) => DropdownMenuItem(value: i, child: Text(i)))
                    .toList(),
                onChanged: (v) {
                  setState(() {
                    selectedInterest = v;
                    quote = getRandomQuote();
                  });
                },
              ),
            SizedBox(height: 20),
            Expanded(
              child: selectedInterest == null
                  ? Center(
                      child: Text(
                        "📘 Choose your year and interest",
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                    )
                  : ListView.builder(
                      itemCount:
                          skills[selectedYear]![selectedInterest]!.length,
                      itemBuilder: (context, i) {
                        final s =
                            skills[selectedYear]![selectedInterest]![i];
                        return Card(
                          elevation: 3,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          margin: EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(
                              s,
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                            trailing: Icon(Icons.star_border,
                                color: Colors.blueAccent),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}