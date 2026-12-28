import 'package:flutter/material.dart';

import '../models/learning_models.dart';

/// Employee Rights module — simple explanations of protections in India.
const List<RightsTopic> rightsTopics = <RightsTopic>[
  RightsTopic(
    id: 'wages-rights',
    title: 'Wages & Salary Rights',
    tagline: 'Fair pay, on time, with every deduction explained.',
    icon: Icons.payments_rounded,
    accent: Color(0xFF9A7A16),
    overview:
        'Your salary is not a favour — it is your legal entitlement for the work you do. Indian wage law and your employment contract together protect the amount you are paid, the time of payment and the deductions that can be made. Understanding the difference between CTC, gross salary and take-home pay helps you check every payslip with confidence.',
    keyPoints: <String>[
      'You are entitled to the agreed salary and a clear salary structure in writing.',
      'Wages should be paid on time — typically by the 7th or 10th of the following month for covered establishments.',
      'Deductions like PF, professional tax and TDS must be authorised and shown on your payslip.',
      'Eligible workers must receive at least the notified minimum wage, and overtime must be paid at the prescribed higher rate.',
      'Men and women must receive equal pay for equal work of a similar nature.',
    ],
    laws: <LawReference>[
      LawReference('Code on Wages, 2019', 'Consolidates minimum wages, timely payment, bonus and equal remuneration rules.'),
      LawReference('Payment of Wages Act, 1936', 'Regulates wage payment timelines and permitted deductions.'),
      LawReference('Minimum Wages Act, 1948', 'Requires notified minimum wages for scheduled employments (now subsumed in the Code on Wages).'),
    ],
    example:
        'Priya notices her payslip shows a 2,000 rupee "miscellaneous deduction" that nobody explained. She asks HR for the breakdown in writing. Under wage rules, deductions must be authorised and recorded, so HR reverses the amount.',
    relatedTermIds: <String>[
      'right-to-wages',
      'minimum-wages',
      'overtime-pay',
      'payslip',
      'equal-pay',
      'professional-tax',
      'tds',
    ],
  ),
  RightsTopic(
    id: 'working-hours-rest',
    title: 'Working Hours & Rest',
    tagline: 'Your time is limited by law, and rest is part of the job.',
    icon: Icons.schedule_rounded,
    accent: Color(0xFF1B4B8F),
    overview:
        'Long hours without rest harm health, safety and family life. Labour laws therefore set normal working hours, weekly holidays, rest intervals and overtime rules for covered workplaces. Even where your role is not covered by a specific statute, your contract and company policy should define working hours and a weekly off.',
    keyPoints: <String>[
      'For many covered factories and shops, normal hours are around 8–9 hours a day and 48 hours a week.',
      'You are entitled to a weekly holiday and rest intervals during long shifts.',
      'Overtime should be voluntary where possible, recorded and paid at the legal or contractual rate.',
      'Night shifts and continuous operations should include extra rest, transport and health safeguards.',
      'Excessive forced overtime can be raised as a safety and grievance concern.',
    ],
    laws: <LawReference>[
      LawReference('Factories Act, 1948', 'Sets daily and weekly hour limits, rest intervals and overtime for factories.'),
      LawReference('Shops and Establishments Acts', 'State laws set opening hours, weekly holidays and overtime for shops and commercial establishments.'),
      LawReference('Occupational Safety, Health and Working Conditions Code, 2020', 'Modernises working-hour, welfare and safety duties across establishments.'),
    ],
    example:
        'A factory worker is rostered for 10 hours on six days. His supervisor refuses to pay overtime. He records his punch timings and raises a complaint — the extra two hours a day must be treated as overtime under the applicable law.',
    relatedTermIds: <String>[
      'working-hours',
      'weekly-holiday',
      'rest-break',
      'overtime-pay',
      'shift-allowance',
      'health-and-safety-policy',
    ],
  ),
  RightsTopic(
    id: 'leave-holidays',
    title: 'Leave & Holidays',
    tagline: 'Time to rest, recover and care for family.',
    icon: Icons.beach_access_rounded,
    accent: Color(0xFF0F766E),
    overview:
        'Leave is not lost salary — it is protected time away from work for rest, illness and family responsibilities. Leave rules come from a mix of statute, state shops and establishments laws and company policy. Knowing your leave types and how to apply helps you use them without losing pay or facing avoidable disputes.',
    keyPoints: <String>[
      'Employees typically receive annual or earned leave, sick leave, casual leave and public holidays as per policy.',
      'Eligible women employees are entitled to 26 weeks of paid maternity leave for the first two surviving children.',
      'Paternity and adoptive leave depend largely on company policy in India.',
      'Apply for planned leave in advance and submit medical proof for longer sick leave.',
      'Unused earned leave may be carried forward or encashed according to policy limits.',
    ],
    laws: <LawReference>[
      LawReference('Maternity Benefit Act, 1961', 'Provides 26 weeks of paid maternity leave and related benefits for eligible women.'),
      LawReference('Factories Act, 1948', 'Provides annual leave with wages for factory workers.'),
      LawReference('State Shops and Establishments Acts', 'Set leave entitlements and working conditions for shops and commercial establishments.'),
    ],
    example:
        'Meera applies for three days of sick leave and uploads her doctor’s note. Her manager approves it in the HR portal and her salary is unaffected. When she later needs two hours for a personal errand, she uses casual leave.',
    relatedTermIds: <String>[
      'annual-leave',
      'earned-leave',
      'sick-leave',
      'casual-leave',
      'maternity-leave',
      'paternity-leave',
      'public-holiday',
      'leave-policy',
      'leave-encashment',
    ],
  ),
  RightsTopic(
    id: 'safety-health',
    title: 'Safety & Health at Work',
    tagline: 'You have the right to go home safe, every single day.',
    icon: Icons.health_and_safety_rounded,
    accent: Color(0xFFB0523A),
    overview:
        'Every employer must provide a safe working environment, and every employee has a duty to follow safety rules. This includes safe premises and machines, protective equipment, training, emergency arrangements and compensation when a work injury happens. If something at work looks dangerous, you can and should report it.',
    keyPoints: <String>[
      'Employers must provide safe premises, equipment, lighting, ventilation and fire safety measures.',
      'Free personal protective equipment and safety training must be provided where hazards exist.',
      'You should report unsafe conditions or accidents immediately and record the complaint in writing.',
      'In immediate danger, stop work and move to safety, then inform your supervisor.',
      'Workers injured in the course of employment may be entitled to medical care and compensation.',
    ],
    laws: <LawReference>[
      LawReference('Occupational Safety, Health and Working Conditions Code, 2020', 'Sets employer duties for safe workplaces, welfare and working conditions.'),
      LawReference('Factories Act, 1948', 'Requires safety measures, trained personnel and accident reporting in factories.'),
      LawReference('Employees’ Compensation Act, 1923', 'Provides compensation for employment-related injury and occupational disease.'),
    ],
    example:
        'A warehouse worker notices a frayed conveyor belt and reports it on the safety app. The shift supervisor stops the line, arranges repairs and records the hazard. No one is injured and the report protects the whole team.',
    relatedTermIds: <String>[
      'workplace-safety',
      'safe-working-environment',
      'health-and-safety-policy',
      'workers-compensation',
      'medical-insurance',
      'dress-code',
    ],
  ),
  RightsTopic(
    id: 'equality-dignity',
    title: 'Equality & Dignity at Work',
    tagline: 'Respect, fair treatment and a harassment-free workplace.',
    icon: Icons.balance_rounded,
    accent: Color(0xFF6D4AA6),
    overview:
        'Every employee deserves to be treated with dignity. The Constitution and workplace statutes protect against discrimination and sexual harassment, and require equal pay for equal work. Workplaces with ten or more employees must have an Internal Committee to handle sexual harassment complaints under the POSH Act.',
    keyPoints: <String>[
      'Do not discriminate in hiring, pay, promotion or exit on grounds such as sex, caste, religion or disability.',
      'Equal work of a similar nature should receive equal remuneration.',
      'Sexual harassment includes unwanted physical contact, comments, messages or requests for favours.',
      'Employers with 10 or more workers must set up an Internal Committee and adopt a POSH policy.',
      'Complaints should be confidential, time-bound and free from retaliation.',
    ],
    laws: <LawReference>[
      LawReference('Constitution of India', 'Guarantees equality, non-discrimination, freedom of profession and life with dignity.'),
      LawReference('POSH Act, 2013', 'Mandates prevention, prohibition and redressal of sexual harassment at the workplace.'),
      LawReference('Code on Wages, 2019', 'Prohibits gender-based wage discrimination for same or similar work.'),
    ],
    example:
        'An intern receives repeated inappropriate messages from a senior colleague. She files a written complaint with the Internal Committee, which investigates confidentially and recommends action. She is protected from retaliation.',
    relatedTermIds: <String>[
      'anti-discrimination',
      'equal-pay',
      'harassment-free-workplace',
      'sexual-harassment',
      'posh-act',
      'posh-policy',
      'grievance-redressal',
    ],
  ),
  RightsTopic(
    id: 'social-security',
    title: 'Social Security & Benefits',
    tagline: 'Protection for today’s health and tomorrow’s retirement.',
    icon: Icons.shield_rounded,
    accent: Color(0xFF1B8A5A),
    overview:
        'Social security schemes pool small regular contributions to protect workers against illness, injury, maternity and old age. If you are covered, your employer must register you, deposit contributions on time and pass on the benefits. Check your provident fund passbook and ESI records regularly.',
    keyPoints: <String>[
      'Covered employees and employers each contribute 12% of basic salary to the Employees’ Provident Fund.',
      'Employees earning up to the prescribed wage limit are covered by ESI for medical and cash benefits.',
      'Gratuity is payable after five years of continuous service at 15 days’ basic salary per year, subject to limits.',
      'Eligible women employees can claim 26 weeks of paid maternity leave.',
      'Eligible establishments must pay statutory bonus and maintain proper employment records.',
    ],
    laws: <LawReference>[
      LawReference('Employees’ Provident Funds and Miscellaneous Provisions Act, 1952', 'Establishes the EPF, pension and insurance schemes.'),
      LawReference('Employees’ State Insurance Act, 1948', 'Provides medical, sickness and maternity benefits for covered employees.'),
      LawReference('Payment of Gratuity Act, 1972', 'Requires gratuity for eligible employees after five years of service.'),
      LawReference('Payment of Bonus Act, 1965', 'Requires bonus for eligible employees in covered establishments.'),
    ],
    example:
        'Rahul activates his UAN and checks his EPF passbook. He notices his employer has not deposited contributions for two months. He raises it with payroll in writing and the missing deposits are credited with interest.',
    relatedTermIds: <String>[
      'provident-fund',
      'epf',
      'employer-pf-contribution',
      'esi',
      'gratuity',
      'medical-insurance',
      'bonus',
      'maternity-leave',
    ],
  ),
];
