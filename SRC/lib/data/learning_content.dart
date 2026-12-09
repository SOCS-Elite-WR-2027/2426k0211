import 'package:material_ui/material_ui.dart';

class EtiquetteTopic {
  const EtiquetteTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.scenarioIds,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<String> scenarioIds;
}

class WorkplaceScenario {
  const WorkplaceScenario({
    required this.id,
    required this.topicId,
    required this.title,
    required this.summary,
    required this.situation,
    required this.doList,
    required this.avoidList,
    required this.tip,
  });

  final String id;
  final String topicId;
  final String title;
  final String summary;
  final String situation;
  final List<String> doList;
  final List<String> avoidList;
  final String tip;
}

class QuizQuestion {
  const QuizQuestion({
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class EtiquetteContent {
  static const topics = <EtiquetteTopic>[
    EtiquetteTopic(
      id: 'communication',
      title: 'Clear communication',
      subtitle: 'Make your messages thoughtful and easy to act on.',
      icon: Icons.forum_outlined,
      color: Color(0xFFDDEBE3),
      scenarioIds: ['meeting-voice', 'email-tone'],
    ),
    EtiquetteTopic(
      id: 'meetings',
      title: 'Meetings that work',
      subtitle: 'Show up prepared, present, and respectful of time.',
      icon: Icons.groups_2_outlined,
      color: Color(0xFFF6E8CA),
      scenarioIds: ['late-meeting', 'sharing-airtime'],
    ),
    EtiquetteTopic(
      id: 'teamwork',
      title: 'Everyday teamwork',
      subtitle: 'Build trust through considerate daily habits.',
      icon: Icons.handshake_outlined,
      color: Color(0xFFE7E0F2),
      scenarioIds: ['shared-space', 'credit-work'],
    ),
    EtiquetteTopic(
      id: 'digital',
      title: 'Digital boundaries',
      subtitle: 'Use chat and email with care and good judgment.',
      icon: Icons.devices_outlined,
      color: Color(0xFFDCEAF4),
      scenarioIds: ['after-hours', 'chat-context'],
    ),
  ];

  static const scenarios = <WorkplaceScenario>[
    WorkplaceScenario(
      id: 'meeting-voice',
      topicId: 'communication',
      title: 'When you disagree in a meeting',
      summary: 'Share a different view without shutting anyone down.',
      situation: 'A teammate presents an idea you think may not work. The group is looking for your reaction.',
      doList: [
        'Ask a clarifying question before responding.',
        'Describe the concern and the impact you see.',
        'Offer an alternative or a way to test the idea.',
      ],
      avoidList: [
        'Calling the idea “obviously wrong.”',
        'Interrupting or speaking over the presenter.',
      ],
      tip: 'Challenge the idea, not the person. Curiosity keeps the discussion constructive.',
    ),
    WorkplaceScenario(
      id: 'email-tone',
      topicId: 'communication',
      title: 'A message that needs a reply',
      summary: 'Make requests clear, polite, and easy to answer.',
      situation: 'You need a colleague to review a document before tomorrow afternoon.',
      doList: [
        'Use a subject or first line that explains the request.',
        'Give a specific deadline and a brief reason.',
        'Include the document link and relevant context.',
      ],
      avoidList: [
        'Sending “URGENT” without explaining why.',
        'Following up repeatedly within a few minutes.',
      ],
      tip: 'A clear request respects the other person’s time and helps them prioritize.',
    ),
    WorkplaceScenario(
      id: 'late-meeting',
      topicId: 'meetings',
      title: 'You are running late',
      summary: 'Handle a delay while respecting the group’s time.',
      situation: 'A previous task is taking longer than expected and your team meeting starts in five minutes.',
      doList: [
        'Send a brief note as soon as you know you will be late.',
        'Share your expected arrival time.',
        'Review the notes afterward and follow up on your action items.',
      ],
      avoidList: [
        'Joining late without acknowledging the disruption.',
        'Asking everyone to repeat decisions already documented.',
      ],
      tip: 'A short heads-up is more considerate than leaving people to guess.',
    ),
    WorkplaceScenario(
      id: 'sharing-airtime',
      topicId: 'meetings',
      title: 'Making room for others',
      summary: 'Help the whole team contribute to the conversation.',
      situation:
          'You have several ideas, but a quieter teammate has not spoken yet.',
      doList: [
        'Pause and invite their perspective without putting them on the spot.',
        'Keep your point concise so the discussion can move forward.',
        'Acknowledge useful contributions from others.',
      ],
      avoidList: [
        'Filling every silence with another point.',
        'Assuming quiet means agreement.',
      ],
      tip: 'Good collaboration is not measured by how much one person speaks.',
    ),
    WorkplaceScenario(
      id: 'shared-space',
      topicId: 'teamwork',
      title: 'Using a shared workspace',
      summary: 'Leave common areas ready for the next person.',
      situation: 'You finish lunch in a shared kitchen while others are waiting to use the space.',
      doList: [
        'Clean your dishes and wipe up spills.',
        'Return shared items to where they belong.',
        'Keep calls and audio at a considerate volume.',
      ],
      avoidList: [
        'Leaving food or equipment for someone else to clean.',
        'Treating shared supplies as personal storage.',
      ],
      tip: 'Small habits shape whether a shared space feels welcoming to everyone.',
    ),
    WorkplaceScenario(
      id: 'credit-work',
      topicId: 'teamwork',
      title: 'Giving credit for work',
      summary: 'Recognize contributions accurately and generously.',
      situation: 'You are presenting a project update that several teammates helped create.',
      doList: [
        'Name the people who contributed and what they did.',
        'Be specific about shared decisions and outcomes.',
        'Thank collaborators directly when appropriate.',
      ],
      avoidList: [
        'Presenting team work as if you did it alone.',
        'Guessing at someone’s contribution if you are unsure.',
      ],
      tip: 'Giving accurate credit builds trust and makes teamwork visible.',
    ),
    WorkplaceScenario(
      id: 'after-hours',
      topicId: 'digital',
      title: 'A message after work hours',
      summary: 'Set expectations without assuming instant availability.',
      situation: 'You think of a non-urgent work question late in the evening.',
      doList: [
        'Schedule the message for working hours if your tools allow it.',
        'Make clear when a response is actually needed.',
        'Respect the team’s agreed working hours.',
      ],
      avoidList: [
        'Marking a non-urgent message as urgent.',
        'Expecting an immediate reply from someone who is off work.',
      ],
      tip: 'Sending a message does not create an expectation that the recipient is online.',
    ),
    WorkplaceScenario(
      id: 'chat-context',
      topicId: 'digital',
      title: 'Keeping team chat useful',
      summary: 'Choose the right channel and include enough context.',
      situation: 'You have a question that may affect a project decision and several people.',
      doList: [
        'Post in the channel where the relevant team already works.',
        'Include a short summary and what you need from others.',
        'Move sensitive or personal topics to an appropriate private channel.',
      ],
      avoidList: [
        'Tagging the whole company for a small request.',
        'Sharing confidential details in a public channel.',
      ],
      tip: 'The right channel helps people find information later and protects privacy.',
    ),
  ];

  static const quiz = <QuizQuestion>[
    QuizQuestion(
      prompt: 'A teammate’s idea concerns you. What is the best first move?',
      options: [
        'Ask a clarifying question, then explain your concern.',
        'Tell the group the idea will never work.',
        'Stay silent and complain afterward.',
      ],
      correctIndex: 0,
      explanation: 'A question helps you understand the idea before offering a constructive concern.',
    ),
    QuizQuestion(
      prompt: 'You will be late to a meeting. What should you do?',
      options: [
        'Wait until you arrive to explain.',
        'Send a short note with your expected arrival time.',
        'Ask the team to reschedule immediately.',
      ],
      correctIndex: 1,
      explanation: 'A timely note lets colleagues adjust and shows respect for their time.',
    ),
    QuizQuestion(
      prompt: 'A non-urgent question comes to mind after work. What is considerate?',
      options: [
        'Mark it urgent so it is seen first.',
        'Send repeated reminders until someone responds.',
        'Schedule it for working hours and state when you need an answer.',
      ],
      correctIndex: 2,
      explanation: 'Clear timing respects boundaries while still helping the work move forward.',
    ),
    QuizQuestion(
      prompt: 'You present work created with teammates. What should you do?',
      options: [
        'Describe the work as your own to keep the update short.',
        'Name contributors and explain their contributions accurately.',
        'Mention only the most senior person involved.',
      ],
      correctIndex: 1,
      explanation: 'Accurate credit recognizes shared effort and builds trust.',
    ),
  ];

  static EtiquetteTopic topicById(String id) =>
      topics.firstWhere((topic) => topic.id == id);

  static WorkplaceScenario scenarioById(String id) =>
      scenarios.firstWhere((scenario) => scenario.id == id);
}
