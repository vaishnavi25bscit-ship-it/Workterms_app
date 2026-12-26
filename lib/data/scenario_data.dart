import 'package:flutter/material.dart';

import '../models/learning_models.dart';

/// Real-Life Workplace Scenarios — twelve interactive situations.
const List<WorkScenario> workplaceScenarios = <WorkScenario>[
  WorkScenario(
    id: 'unpaid-overtime',
    title: 'The Missing Overtime',
    category: 'Salary & Pay',
    difficulty: 'Easy',
    icon: Icons.more_time_rounded,
    accent: Color(0xFF9A7A16),
    situation:
        'Arjun works as a machine operator in a factory. His normal shift is 8 hours, but for the last three weeks his supervisor has asked him to stay 2 extra hours every day. His payslip shows no overtime payment.',
    question: 'What is Arjun’s best first step?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Ignore it — staying late shows dedication.'),
      ScenarioOption(
        text: 'Record the extra hours worked, check the overtime policy, and make a written request to his supervisor and HR for overtime pay.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Stop going to work without informing anyone.'),
      ScenarioOption(text: 'Ask a friend to shout at the supervisor.'),
    ],
    explanation:
        'Work beyond normal hours should be recorded and paid at the prescribed overtime rate in covered establishments. Punch records, shift rosters and messages are useful evidence. A calm written request to the supervisor and HR is the right first step.',
    relatedTermIds: <String>['overtime-pay', 'working-hours', 'right-to-wages', 'payslip'],
  ),
  WorkScenario(
    id: 'resignation-notice',
    title: 'Notice Period Nerves',
    category: 'Termination',
    difficulty: 'Medium',
    icon: Icons.exit_to_app_rounded,
    accent: Color(0xFFB0523A),
    situation:
        'Riya wants to join a new company in 30 days. Her appointment letter says her notice period is 60 days. Her manager casually says, “Don’t worry, just leave whenever you want.”',
    question: 'What should Riya do?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Resign verbally and give 30 days’ notice, hoping HR agrees.'),
      ScenarioOption(
        text: 'Submit a written resignation, confirm the 60-day requirement, and ask HR in writing whether an early release or notice buyout is possible.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Stop attending office after 30 days.'),
      ScenarioOption(text: 'Ask a colleague to mark her attendance for the remaining days.'),
    ],
    explanation:
        'A manager’s informal comment may not override HR records. A written resignation and written confirmation of the last working day, early release or buyout protects Riya from a notice-shortfall recovery and helps secure her relieving letter.',
    relatedTermIds: <String>['notice-period', 'resignation', 'notice-pay', 'relieving-letter'],
  ),
  WorkScenario(
    id: 'probation-extension',
    title: 'Probation Without End',
    category: 'Employment Contracts',
    difficulty: 'Medium',
    icon: Icons.hourglass_bottom_rounded,
    accent: Color(0xFF1B4B8F),
    situation:
        'Neel’s appointment letter says his probation is six months. In month six, his manager says verbally, “We are extending your probation for another six months, with the same salary.” No reasons, targets or written review are given.',
    question: 'What is the most appropriate response?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Accept it verbally and do nothing.'),
      ScenarioOption(
        text: 'Ask for the extension in writing, with clear reasons, the extension period, measurable targets, review dates and confirmation that other terms are unchanged.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Stop coming to work until he is confirmed.'),
      ScenarioOption(text: 'Argue loudly with the manager in front of the team.'),
    ],
    explanation:
        'Probation extensions affect your employment status and should be documented. Check whether your contract allows an extension and ask for specific, measurable goals and review dates so you know exactly what “improvement” means.',
    relatedTermIds: <String>['probation-period', 'probation-extension', 'performance-improvement-plan', 'confirmation-letter'],
  ),
  WorkScenario(
    id: 'holiday-work',
    title: 'The Weekly Off Call',
    category: 'Employee Rights',
    difficulty: 'Easy',
    icon: Icons.weekend_rounded,
    accent: Color(0xFF1B8A5A),
    situation:
        'Farah works in a retail store and has Sunday as her weekly off. Her manager calls her almost every Sunday to cover shifts “for just a few hours” without extra pay or a replacement day off.',
    question: 'What should Farah do?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Keep working every Sunday — it is only a few hours.'),
      ScenarioOption(
        text: 'Check the weekly-off and compensatory-leave policy, note the Sundays worked, and ask in writing for a compensatory off or overtime pay.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Ignore the calls without telling anyone.'),
      ScenarioOption(text: 'Ask a customer to complain to the manager.'),
    ],
    explanation:
        'A weekly holiday is a protected rest day. If you agree to work on it, your contract or policy may provide compensatory leave or extra pay. Recording dates and hours makes the request clear and verifiable.',
    relatedTermIds: <String>['weekly-holiday', 'overtime-pay', 'working-hours', 'attendance-policy'],
  ),
  WorkScenario(
    id: 'unsafe-equipment',
    title: 'The Wobbly Ladder',
    category: 'Workplace Safety',
    difficulty: 'Easy',
    icon: Icons.health_and_safety_rounded,
    accent: Color(0xFFB0523A),
    situation:
        'At a warehouse, the only ladder available to reach high racks is bent and shakes when climbed. Samir has reported it twice, but his supervisor says, “Just be careful, we’re busy.”',
    question: 'What is the safest and most effective action?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Climb carefully and hope nothing happens.'),
      ScenarioOption(
        text: 'Refuse to use the unsafe ladder, report the hazard in writing to the safety officer or HR, and ask for safe equipment before continuing the task.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Climb the rack shelves instead.'),
      ScenarioOption(text: 'Post about it on social media and keep working.'),
    ],
    explanation:
        'Employers must provide safe equipment and a safe workplace. You should not use equipment that risks injury; escalate the hazard in writing to the safety officer or HR and record your report. Use of unsafe equipment can lead to serious accidents and compensation claims.',
    relatedTermIds: <String>['workplace-safety', 'safe-working-environment', 'health-and-safety-policy', 'workers-compensation'],
  ),
  WorkScenario(
    id: 'inappropriate-messages',
    title: 'Messages After Hours',
    category: 'Equality & Dignity',
    difficulty: 'Medium',
    icon: Icons.gavel_rounded,
    accent: Color(0xFF6D4AA6),
    situation:
        'During her internship, Aisha’s team lead repeatedly sends personal messages at night, comments on her appearance and asks her to meet him alone outside work. She has told him to stop, but the messages continue.',
    question: 'What should Aisha do?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Stay silent because he is a senior employee.'),
      ScenarioOption(
        text: 'Save the messages as evidence, report the conduct to the Internal Committee under the POSH policy, and ask for confidentiality and protection from retaliation.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Delete all the messages so nobody finds out.'),
      ScenarioOption(text: 'Confront him alone at night to settle the matter.'),
    ],
    explanation:
        'Unwelcome sexual conduct at the workplace falls under the POSH Act, 2013. Employers with ten or more workers must have an Internal Committee to receive and inquire into complaints. Preserve evidence, report in writing and remember that retaliation against a complainant is prohibited.',
    relatedTermIds: <String>['sexual-harassment', 'posh-act', 'posh-policy', 'harassment-free-workplace', 'grievance-redressal'],
  ),
  WorkScenario(
    id: 'role-mismatch',
    title: 'The Job That Changed',
    category: 'Employment Contracts',
    difficulty: 'Medium',
    icon: Icons.swap_horiz_rounded,
    accent: Color(0xFF1B4B8F),
    situation:
        'Vikram was hired as a Data Analyst with a clear job description. After two months, he is told to do tele-sales calls full time, and his designation is changed on the intranet without any discussion.',
    question: 'What is the best step for Vikram?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Accept it silently — roles always change.'),
      ScenarioOption(
        text: 'Review the duties clause and job description, then raise the mismatch in writing with his manager and HR, asking for clarity or a fair discussion before the change is finalised.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Refuse to do any work at all.'),
      ScenarioOption(text: 'Ask a colleague to change the intranet page back.'),
    ],
    explanation:
        'A significant, permanent change in role or duties should follow a fair process and usually needs your consent. Compare the job description and any “other duties” clause, and document your concerns and the discussion in writing.',
    relatedTermIds: <String>['job-description', 'designation', 'appointment-letter', 'employment-contract'],
  ),
  WorkScenario(
    id: 'bond-pressure',
    title: 'The Training Bond',
    category: 'Employment Contracts',
    difficulty: 'Medium',
    icon: Icons.link_rounded,
    accent: Color(0xFF9A7A16),
    situation:
        'Kavya is offered a job and asked to sign a bond promising to pay ₹2,00,000 if she leaves within two years. Nobody explains what training cost the amount represents or how it was calculated.',
    question: 'What should Kavya do before signing?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Sign immediately without asking — it must be standard.'),
      ScenarioOption(
        text: 'Ask for the bond terms in writing, the actual training cost and how the amount is calculated, and keep a signed copy before agreeing.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Sign a blank bond and fill in the details later.'),
      ScenarioOption(text: 'Agree verbally and refuse to sign anything later.'),
    ],
    explanation:
        'Employment bonds can create real financial liability. Their enforceability depends on reasonableness and a genuine link to training expenses. Ask for the amount, duration and calculation in writing before signing, and never sign a blank document.',
    relatedTermIds: <String>['employment-bond', 'employment-contract', 'notice-period', 'resignation'],
  ),
  WorkScenario(
    id: 'sick-leave-denied',
    title: 'No Sick Leave Allowed',
    category: 'Leave & Holidays',
    difficulty: 'Easy',
    icon: Icons.sick_rounded,
    accent: Color(0xFF0F766E),
    situation:
        'Zoya has a high fever and a doctor’s note for three days. Her team lead says, “Everyone is busy — take it as unpaid leave,” and rejects her sick leave application in the HR portal.',
    question: 'What should Zoya do?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Go to work while sick and risk infecting the team.'),
      ScenarioOption(
        text: 'Upload the medical certificate, apply for sick leave under the leave policy, and politely ask HR to review the rejection in writing.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Take no leave at all and lose three days of pay.'),
      ScenarioOption(text: 'Resign immediately.'),
    ],
    explanation:
        'Sick leave is an entitlement under your contract or leave policy, and a valid medical certificate supports the absence. Escalating the rejection to HR in writing creates a record and lets the written policy decide.',
    relatedTermIds: <String>['sick-leave', 'leave-policy', 'medical-insurance', 'grievance-redressal'],
  ),
  WorkScenario(
    id: 'final-settlement-delay',
    title: 'Waiting for Final Dues',
    category: 'Termination',
    difficulty: 'Medium',
    icon: Icons.receipt_long_rounded,
    accent: Color(0xFFB0523A),
    situation:
        'Tabish resigned with the full notice period and completed all clearances two months ago. His pending salary and leave encashment are still unpaid, and HR keeps saying “accounts is processing”. He has the resignation acceptance, clearance and email trail.',
    question: 'What is the best next step?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Keep waiting silently — it will come eventually.'),
      ScenarioOption(
        text: 'Send a written reminder with a clear calculation of dues and a deadline; if still unpaid, escalate to senior HR and then to the labour commissioner.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Post threats about the company on social media.'),
      ScenarioOption(text: 'Ask a friend to recover the money informally.'),
    ],
    explanation:
        'Final dues should be paid promptly after clearance. A written reminder with documents and calculations creates a record, and escalation to labour authorities is a lawful remedy for delayed wages.',
    relatedTermIds: <String>['full-and-final-settlement', 'resignation', 'right-to-wages', 'grievance-redressal'],
  ),
  WorkScenario(
    id: 'missing-pf',
    title: 'Missing PF Deposit',
    category: 'Salary & Benefits',
    difficulty: 'Medium',
    icon: Icons.savings_rounded,
    accent: Color(0xFF9A7A16),
    situation:
        'Deepak checks his EPF passbook and notices that the PF amount deducted from his payslips has not been deposited for three months, and the employer share is also missing.',
    question: 'What should Deepak do?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Ignore it, because PF is only for retirement.'),
      ScenarioOption(
        text: 'Collect payslips and passbook statements, ask payroll and HR in writing to deposit the missing contributions with interest, and if unresolved raise a complaint with the EPFO.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Ask the employer to pay the PF amount to him in cash.'),
      ScenarioOption(text: 'Stop his own PF deductions.'),
    ],
    explanation:
        'Covered employers must deposit PF contributions on time. Your EPF passbook and payslips are evidence, and the EPFO can act on a grievance to recover missing deposits with interest.',
    relatedTermIds: <String>['provident-fund', 'epf', 'employer-pf-contribution', 'payslip'],
  ),
  WorkScenario(
    id: 'confidential-post',
    title: 'The Viral Screenshot',
    category: 'Workplace Policies',
    difficulty: 'Medium',
    icon: Icons.phone_iphone_rounded,
    accent: Color(0xFF6D4AA6),
    situation:
        'Naveen, a marketing intern, takes a screenshot of an unreleased pricing plan and wants to post it on LinkedIn “for engagement”.',
    question: 'What should Naveen do?',
    options: <ScenarioOption>[
      ScenarioOption(text: 'Post it — engagement always helps the company.'),
      ScenarioOption(
        text: 'Not share it, because it is confidential company information protected by confidentiality and social media policies, and check with the communications team before posting work-related content.',
        isCorrect: true,
      ),
      ScenarioOption(text: 'Send it to one friend only, so it stays private.'),
      ScenarioOption(text: 'Blur the company logo and post it anyway.'),
    ],
    explanation:
        'Confidential business information must not be posted publicly, and social media policies apply even to personal accounts. Sharing leaks can lead to disciplinary action and legal liability.',
    relatedTermIds: <String>['confidentiality-clause', 'social-media-policy', 'non-disclosure-agreement', 'it-acceptable-use-policy'],
  ),
];
