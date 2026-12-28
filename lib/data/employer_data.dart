import 'package:flutter/material.dart';

import '../models/learning_models.dart';

/// Employer Responsibilities module — six practical duty areas.
const List<EmployerResponsibility> employerResponsibilities =
    <EmployerResponsibility>[
  EmployerResponsibility(
    id: 'fair-treatment',
    title: 'Fair Treatment & Non-Discrimination',
    tagline: 'Hire, pay, promote and manage people on merit and respect.',
    icon: Icons.handshake_rounded,
    accent: Color(0xFF6D4AA6),
    overview:
        'A fair employer makes decisions about hiring, pay, training, promotion and exit based on the requirements of the job — not on gender, caste, religion, disability, age or personal dislike. Fairness also means giving employees a real chance to be heard before adverse decisions and making reasonable adjustments for employees with disabilities.',
    obligations: <String>[
      'Provide equal opportunity in recruitment, pay, training and promotion.',
      'Pay men and women equally for work of the same or similar nature.',
      'Do not discriminate on protected grounds and provide reasonable accommodations where required.',
      'Make performance and disciplinary decisions transparently, with evidence and a chance to respond.',
      'Provide a safe, respectful workplace free from harassment and retaliation.',
    ],
    practicalSteps: <String>[
      'Use structured, job-related interview questions and documented scoring.',
      'Run periodic pay-equity reviews across roles and genders.',
      'Train managers on unconscious bias and respectful conduct.',
      'Keep written reasons for promotion, appraisal and disciplinary decisions.',
    ],
    laws: <LawReference>[
      LawReference('Constitution of India', 'Articles 14, 15, 16 and 21 guide equality and dignity at work.'),
      LawReference('Code on Wages, 2019', 'Prohibits discrimination in wages on the ground of gender.'),
      LawReference('Rights of Persons with Disabilities Act, 2016', 'Requires equal opportunity and reasonable accommodation in employment.'),
      LawReference('POSH Act, 2013', 'Requires a safe workplace free from sexual harassment.'),
    ],
    example:
        'Two analysts with identical roles and experience are paid differently. The employer conducts a pay-equity review, corrects the gap and adopts a transparent salary band so future decisions are consistent.',
    relatedTermIds: <String>[
      'anti-discrimination',
      'equal-opportunity',
      'equal-pay',
      'posh-act',
      'code-of-conduct',
      'performance-appraisal',
    ],
  ),
  EmployerResponsibility(
    id: 'timely-wages',
    title: 'Timely Payment of Wages',
    tagline: 'Pay the right amount, at the right time, with a clear payslip.',
    icon: Icons.payments_rounded,
    accent: Color(0xFF9A7A16),
    overview:
        'Wages are the employee’s lifeline. An employer must pay at least the minimum wage where applicable, follow the agreed salary structure and pay deadlines, make only lawful deductions and provide a clear payslip. On exit, the employer must settle all dues promptly and issue the required documents.',
    obligations: <String>[
      'Pay agreed wages and statutory minimum wages on time and in full.',
      'Issue a payslip showing gross salary, allowances, deductions and net pay each cycle.',
      'Make only deductions authorised by law or the employment contract.',
      'Pay overtime, shift allowances and statutory bonus to eligible employees.',
      'Settle final dues, including leave encashment and gratuity, promptly on exit.',
    ],
    practicalSteps: <String>[
      'Automate payroll calendars and set a fixed credit date.',
      'Have payroll and finance sign off on salary registers before disbursement.',
      'Explain any variable pay, recovery or deduction in writing before it is applied.',
      'Reconcile PF, ESI, TDS and professional tax deposits every month.',
    ],
    laws: <LawReference>[
      LawReference('Code on Wages, 2019', 'Covers minimum wages, timely payment, deductions and equal remuneration.'),
      LawReference('Payment of Wages Act, 1936', 'Sets wage payment timelines and limits deductions.'),
      LawReference('Minimum Wages Act, 1948', 'Requires payment of notified minimum wages in scheduled employments.'),
      LawReference('Payment of Bonus Act, 1965', 'Requires statutory bonus for eligible employees in covered establishments.'),
    ],
    example:
        'Payroll discovers a software error that reduced 40 employees’ salaries by 1,500 rupees. The employer pays the shortfall in the next cycle with an apology and a clear note, rather than waiting for employees to complain.',
    relatedTermIds: <String>[
      'right-to-wages',
      'salary',
      'minimum-wages',
      'payslip',
      'overtime-pay',
      'full-and-final-settlement',
    ],
  ),
  EmployerResponsibility(
    id: 'safe-workplace',
    title: 'Workplace Safety & Health',
    tagline: 'Identify hazards, provide protection and prepare for emergencies.',
    icon: Icons.health_and_safety_rounded,
    accent: Color(0xFFB0523A),
    overview:
        'Employers have the primary duty to make the workplace safe. That means assessing risks, providing safe equipment and protective gear, training workers, maintaining fire and emergency arrangements, recording accidents and arranging insurance or compensation for work injuries.',
    obligations: <String>[
      'Provide and maintain safe premises, machinery, tools and work systems.',
      'Supply free personal protective equipment and train employees to use it.',
      'Display emergency exits, first-aid and fire safety arrangements and conduct drills.',
      'Report and investigate accidents and occupational illnesses.',
      'Provide medical care and compensation for work-related injuries as required by law.',
    ],
    practicalSteps: <String>[
      'Run regular hazard inspections and keep a risk register with owners and deadlines.',
      'Hold safety inductions for new joiners and refresher training for hazardous roles.',
      'Set up a simple, no-blame hazard reporting channel and act on reports quickly.',
      'Maintain first-aid kits, fire extinguishers and emergency contact lists.',
    ],
    laws: <LawReference>[
      LawReference('Occupational Safety, Health and Working Conditions Code, 2020', 'Consolidates safety, health and welfare duties for establishments.'),
      LawReference('Factories Act, 1948', 'Prescribes safety, health and welfare requirements for factories.'),
      LawReference('Employees’ Compensation Act, 1923', 'Requires compensation for employment-related injury and disease.'),
    ],
    example:
        'A food-processing plant introduces a daily pre-shift safety checklist, provides cut-resistant gloves and trains supervisors to stop the line when a hazard is reported. Recordable injuries fall sharply within six months.',
    relatedTermIds: <String>[
      'workplace-safety',
      'safe-working-environment',
      'health-and-safety-policy',
      'workers-compensation',
      'medical-insurance',
      'rest-break',
    ],
  ),
  EmployerResponsibility(
    id: 'benefits-compliance',
    title: 'Employee Benefits & Social Security',
    tagline: 'Register, contribute and pass on the benefits employees are owed.',
    icon: Icons.card_giftcard_rounded,
    accent: Color(0xFF0F766E),
    overview:
        'Statutory benefits are not optional extras. Covered employers must register with the EPFO and ESIC where applicable, deduct and deposit contributions on time, provide maternity benefits, pay gratuity and bonus to eligible employees and offer leave as required by law and policy.',
    obligations: <String>[
      'Register eligible employees for provident fund and deposit both shares on time.',
      'Register covered employees for ESI and contribute the employer share.',
      'Pay gratuity to eligible employees with five or more years of continuous service.',
      'Provide 26 weeks of paid maternity leave to eligible women employees and related facilities.',
      'Pay statutory bonus and provide leave and holidays as per applicable law and policy.',
    ],
    practicalSteps: <String>[
      'Keep UAN and ESI records accurate and share payslips every month.',
      'Set compliance calendars for monthly PF, ESI and TDS deposits.',
      'Explain the salary structure and retirement benefits during onboarding.',
      'Compute gratuity and final dues with a documented, checked formula.',
    ],
    laws: <LawReference>[
      LawReference('EPF & MP Act, 1952', 'Requires provident fund contributions and related schemes.'),
      LawReference('ESI Act, 1948', 'Provides health and cash benefits for covered employees.'),
      LawReference('Payment of Gratuity Act, 1972', 'Requires gratuity after five years of continuous service.'),
      LawReference('Maternity Benefit Act, 1961', 'Requires paid maternity leave and related benefits.'),
    ],
    example:
        'During a payroll audit, an employer finds 12 eligible employees were not enrolled in ESI. It registers them immediately, pays the employer contribution and updates its onboarding checklist so new joiners are enrolled within seven days.',
    relatedTermIds: <String>[
      'provident-fund',
      'esi',
      'gratuity',
      'maternity-leave',
      'bonus',
      'medical-insurance',
      'employer-pf-contribution',
    ],
  ),
  EmployerResponsibility(
    id: 'anti-harassment',
    title: 'Preventing Harassment & Ensuring Dignity',
    tagline: 'Prevent harassment, provide a safe complaint route and never retaliate.',
    icon: Icons.gavel_rounded,
    accent: Color(0xFF1B4B8F),
    overview:
        'Employers must actively prevent sexual harassment and other forms of harassment at work. Under the POSH Act, covered employers must adopt a policy, constitute an Internal Committee, display contact details, conduct awareness sessions, complete inquiries within 90 days and protect complainants and witnesses from retaliation.',
    obligations: <String>[
      'Adopt and publish a zero-tolerance anti-harassment and POSH policy.',
      'Constitute an Internal Committee with a woman presiding officer and an external member for 10+ workers.',
      'Display committee contact details and provide a confidential complaint mechanism.',
      'Complete inquiries within 90 days and act on recommendations within 60 days.',
      'Protect complainants and witnesses from retaliation and file annual reports where required.',
    ],
    practicalSteps: <String>[
      'Train every employee and manager on recognising harassment and bystander action.',
      'Give the Internal Committee administrative support and trained members.',
      'Track complaint timelines and report outcomes to leadership confidentially.',
      'Publish a simple guide on how to complain and what support is available.',
    ],
    laws: <LawReference>[
      LawReference('POSH Act, 2013', 'Mandates prevention, prohibition and redressal of sexual harassment at the workplace.'),
      LawReference('Bharatiya Nyaya Sanhita, 2023', 'Contains criminal provisions for sexual offences and harassment.'),
      LawReference('Code on Wages, 2019', 'Supports equal treatment and non-discrimination at work.'),
    ],
    example:
        'An employer launches mandatory POSH training, appoints an external member to its Internal Committee and displays committee contacts in every office. When a complaint is filed, the inquiry is completed in 60 days and the complainant remains in her role without retaliation.',
    relatedTermIds: <String>[
      'sexual-harassment',
      'posh-act',
      'posh-policy',
      'anti-harassment-policy',
      'harassment-free-workplace',
      'grievance-redressal',
    ],
  ),
  EmployerResponsibility(
    id: 'records-grievances',
    title: 'Records, Grievances & Fair Exit',
    tagline: 'Document fairly, listen seriously and part on lawful, respectful terms.',
    icon: Icons.fact_check_rounded,
    accent: Color(0xFF075985),
    overview:
        'Good employers keep accurate employment records, follow a fair disciplinary process and give employees a genuine way to raise grievances. When employment ends, they pay final dues on time and issue relieving and experience letters. Clear documentation protects both the employee and the employer.',
    obligations: <String>[
      'Issue written appointment letters and maintain accurate attendance, wage and leave records.',
      'Follow a fair disciplinary procedure with notice of allegations, a chance to respond and proportionate action.',
      'Operate a grievance mechanism that acknowledges complaints and responds within a stated time.',
      'Give required notice or pay in lieu before termination and follow applicable retrenchment rules.',
      'Pay full and final dues promptly and issue relieving and experience certificates.',
    ],
    practicalSteps: <String>[
      'Keep a single, secure employee file from joining to exit.',
      'Use an acknowledgement system for grievances and track closure dates.',
      'Train managers to document performance concerns and give feedback early.',
      'Prepare a standard exit checklist covering clearances, dues and letters.',
    ],
    laws: <LawReference>[
      LawReference('Industrial Disputes Act, 1947', 'Regulates retrenchment, layoff and unfair termination for covered workmen.'),
      LawReference('Code on Wages, 2019', 'Requires maintenance of registers and records of employees and wages.'),
      LawReference('Shops and Establishments Acts', 'Prescribe records, working conditions and termination notice for covered establishments.'),
      LawReference('POSH Act, 2013', 'Requires annual reporting and proper handling of complaints.'),
    ],
    example:
        'Before terminating a warehouse supervisor for repeated safety breaches, the employer issues a written show-cause notice, holds an inquiry, gives the supervisor a chance to reply and then issues a reasoned order with notice pay and a relieving letter.',
    relatedTermIds: <String>[
      'disciplinary-procedure',
      'grievance-policy',
      'termination-letter',
      'full-and-final-settlement',
      'relieving-letter',
      'experience-certificate',
    ],
  ),
];
