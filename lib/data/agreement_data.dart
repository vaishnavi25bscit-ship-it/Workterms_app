import 'package:flutter/material.dart';

import '../models/learning_models.dart';

/// Work Agreement Learning module — twelve clauses decoded.
const List<AgreementClause> agreementClauses = <AgreementClause>[
  AgreementClause(
    id: 'parties-job-details',
    title: 'Parties & Job Details',
    tag: 'The basics',
    icon: Icons.badge_rounded,
    accent: Color(0xFF1B4B8F),
    plainMeaning:
        'This opening clause identifies who is hiring you and who you are. It states the employer’s legal name, your full name, your designation, the work location and the date your employment starts.',
    example:
        '“This Agreement is made between Acme Technologies Pvt. Ltd., Bengaluru, and Ms. Riya Sharma for the position of Product Designer, commencing 1 August 2026 at the Bengaluru office.”',
    keyPoints: <String>[
      'Check that the employer name matches the company that will pay your salary.',
      'Confirm your exact designation, department and base location.',
      'Make sure the date of joining and any probation start date are correct.',
      'Ensure your full legal name matches your identity documents.',
    ],
    watchOuts: <String>[
      'A different entity on the contract than the one you interviewed with — ask why.',
      'Vague locations such as “any company location in India” if you expect to stay in one city.',
    ],
    relatedTermIds: <String>['employment-contract', 'designation', 'date-of-joining', 'appointment-letter'],
  ),
  AgreementClause(
    id: 'role-duties-reporting',
    title: 'Role, Duties & Reporting',
    tag: 'What you will do',
    icon: Icons.assignment_ind_rounded,
    accent: Color(0xFF0F766E),
    plainMeaning:
        'This clause describes your responsibilities, who you report to and how your performance will be assessed. Many contracts add a line that you will perform “such other duties as may be assigned”, which gives the employer flexibility.',
    example:
        '“The Employee will report to the Head of Design, lead user research for mobile products, and perform other reasonable duties assigned by the Company from time to time.”',
    keyPoints: <String>[
      'Read the duties list alongside the job description you were given.',
      'Note the reporting manager or role you will report to.',
      'Check whether the contract allows a transfer to a different role, team or location.',
      'Understand how performance goals and appraisals will be set.',
    ],
    watchOuts: <String>[
      'Very broad duties that could justify assigning you to an unrelated role.',
      'No mention of how performance is measured, which makes expectations unclear.',
    ],
    relatedTermIds: <String>['job-description', 'performance-appraisal', 'designation', 'employment-contract'],
  ),
  AgreementClause(
    id: 'salary-benefits',
    title: 'Salary & Benefits',
    tag: 'Your pay',
    icon: Icons.payments_rounded,
    accent: Color(0xFF9A7A16),
    plainMeaning:
        'This clause explains how much you are paid, when, and what components make up your package. It should separate fixed pay from variable pay, list benefits such as insurance or PF, and state any bonus conditions.',
    example:
        '“The Employee will receive a fixed salary of ₹60,000 per month, a performance bonus of up to ₹60,000 per year subject to company policy, and group medical insurance for the Employee and two dependants.”',
    keyPoints: <String>[
      'Ask for the full salary breakup: basic, HRA, allowances, variable pay and retirals.',
      'Confirm the salary credit date and any probation pay difference.',
      'Check whether bonuses and incentives are guaranteed or discretionary.',
      'Review eligibility and waiting periods for medical insurance and PF.',
    ],
    watchOuts: <String>[
      'A big CTC that hides a large variable component or employer PF share.',
      'Clauses allowing the company to change the salary structure unilaterally.',
    ],
    relatedTermIds: <String>['salary', 'ctc', 'basic-salary', 'gross-salary', 'performance-bonus', 'medical-insurance'],
  ),
  AgreementClause(
    id: 'working-hours-leave',
    title: 'Working Hours & Leave',
    tag: 'Time at work',
    icon: Icons.schedule_rounded,
    accent: Color(0xFF075985),
    plainMeaning:
        'This clause sets your working days and hours, weekly offs, leave entitlements and whether overtime or shift work applies. It may also cover remote or hybrid work expectations.',
    example:
        '“Normal working hours are 9:30 am to 6:30 pm, Monday to Friday. The Employee is entitled to 24 days of annual leave, 12 days of sick leave and 12 days of casual leave per calendar year.”',
    keyPoints: <String>[
      'Note the daily, weekly and shift hours and the weekly off pattern.',
      'Understand how leave is earned, carried forward and approved.',
      'Check if overtime is paid or compensated with time off.',
      'Confirm any hybrid or remote working requirement and location.',
    ],
    watchOuts: <String>[
      'A clause that says hours are “as required” without any limit.',
      'Leave that is “as per policy” with the policy not shared before signing.',
    ],
    relatedTermIds: <String>['working-hours', 'annual-leave', 'sick-leave', 'leave-policy', 'weekly-holiday'],
  ),
  AgreementClause(
    id: 'probation-confirmation',
    title: 'Probation & Confirmation',
    tag: 'Trial period',
    icon: Icons.hourglass_bottom_rounded,
    accent: Color(0xFF6D4AA6),
    plainMeaning:
        'This clause explains the trial period at the start of your job, the shorter notice that may apply during it, the performance review and how you become a confirmed employee.',
    example:
        '“The Employee will be on probation for six months from the date of joining. On satisfactory performance, the Employee will be confirmed in writing. During probation, either party may terminate with 15 days’ notice.”',
    keyPoints: <String>[
      'Check the probation length and whether it can be extended in writing.',
      'Understand the notice period and benefits during probation.',
      'Ask what performance criteria will be used for confirmation.',
      'Keep a copy of your confirmation letter once probation ends.',
    ],
    watchOuts: <String>[
      'Open-ended probation with no review date or maximum duration.',
      'A probation clause that allows termination without any reason or notice.',
    ],
    relatedTermIds: <String>['probation-period', 'probation-extension', 'confirmation-letter', 'notice-period', 'performance-improvement-plan'],
  ),
  AgreementClause(
    id: 'confidentiality-data',
    title: 'Confidentiality & Data',
    tag: 'Keeping secrets',
    icon: Icons.lock_rounded,
    accent: Color(0xFF0F766E),
    plainMeaning:
        'This clause requires you to protect confidential business information, customer data and internal documents during and after your employment. It may also explain how personal data is handled.',
    example:
        '“The Employee shall not disclose customer lists, pricing, source code or internal strategies to any third party during employment or for three years after termination.”',
    keyPoints: <String>[
      'Note what information is treated as confidential and for how long.',
      'Use only company-approved tools when handling customer data.',
      'Return or delete company data and devices at exit.',
      'Remember confidentiality duties can continue after you leave.',
    ],
    watchOuts: <String>[
      'A definition of confidential information so broad that it covers your general skills.',
      'No carve-out for information you are legally required to disclose.',
    ],
    relatedTermIds: <String>['confidentiality-clause', 'non-disclosure-agreement', 'data-privacy-policy', 'social-media-policy'],
  ),
  AgreementClause(
    id: 'intellectual-property',
    title: 'Intellectual Property',
    tag: 'Who owns your work',
    icon: Icons.lightbulb_rounded,
    accent: Color(0xFF9A7A16),
    plainMeaning:
        'This clause says who owns the work you create during employment — such as code, designs, content or inventions. Usually the employer owns work created in the course of your job, and you may need to sign assignment documents.',
    example:
        '“All inventions, designs, code and materials created by the Employee in the course of employment shall be the sole property of the Company, and the Employee assigns all rights to the Company.”',
    keyPoints: <String>[
      'Understand whether the clause covers work created on your own time and equipment.',
      'Check if you are asked to assign rights in future inventions in your field.',
      'Ask how personal side projects, prior work and open-source contributions are treated.',
      'Confirm you will receive credit or records for work you are proud of.',
    ],
    watchOuts: <String>[
      'A clause claiming ownership of everything you create, even outside work.',
      'No carve-out for inventions made before joining or for open-source work.',
    ],
    relatedTermIds: <String>['intellectual-property-clause', 'confidentiality-clause', 'job-description', 'employment-contract'],
  ),
  AgreementClause(
    id: 'non-compete-non-solicit',
    title: 'Non-Compete & Non-Solicitation',
    tag: 'After you leave',
    icon: Icons.block_rounded,
    accent: Color(0xFFB0523A),
    plainMeaning:
        'These clauses restrict what you can do after leaving: a non-compete limits joining competitors, while a non-solicitation clause stops you from poaching clients or colleagues. They usually last for a stated period and geography.',
    example:
        '“For 12 months after termination, the Employee shall not join a listed competitor in India or solicit any Company client or employee with whom the Employee worked.”',
    keyPoints: <String>[
      'Note the duration, geographic area and exactly who counts as a competitor.',
      'Ask whether the clause applies during garden leave or is waived.',
      'Keep a copy and disclose it to a new employer when relevant.',
      'Understand that post-employment non-competes are often hard to enforce in India, but disputes are still costly.',
    ],
    watchOuts: <String>[
      'Very wide restrictions covering the entire industry or country.',
      'Automatic forfeiture of dues or bonds linked to the restriction.',
    ],
    relatedTermIds: <String>['non-compete-clause', 'non-solicitation-clause', 'garden-leave', 'resignation', 'confidentiality-clause'],
  ),
  AgreementClause(
    id: 'termination-notice',
    title: 'Termination & Notice Period',
    tag: 'How the job ends',
    icon: Icons.exit_to_app_rounded,
    accent: Color(0xFF1B4B8F),
    plainMeaning:
        'This clause explains how either you or the employer can end the contract, the notice period required, whether notice can be bought out, and when the company can terminate immediately for misconduct.',
    example:
        '“Either party may terminate this Agreement by giving 60 days’ written notice or salary in lieu thereof. The Company may terminate without notice for gross misconduct after a fair inquiry.”',
    keyPoints: <String>[
      'Confirm the notice period for both you and the employer.',
      'Check whether you can buy out notice and how notice pay is calculated.',
      'Note the rules for leave set-off during notice and the last working day.',
      'Understand what happens to final dues, gratuity and certificates at exit.',
    ],
    watchOuts: <String>[
      'A different, shorter notice period for the employer than for the employee.',
      'A clause allowing termination “without cause” with no notice or pay.',
    ],
    relatedTermIds: <String>['notice-period', 'termination', 'resignation', 'notice-pay', 'summary-dismissal', 'full-and-final-settlement'],
  ),
  AgreementClause(
    id: 'dispute-resolution',
    title: 'Dispute Resolution & Governing Law',
    tag: 'If things go wrong',
    icon: Icons.balance_rounded,
    accent: Color(0xFF6D4AA6),
    plainMeaning:
        'This clause explains how disputes about the contract will be resolved — through discussion, mediation, arbitration or a court — and which law and courts apply.',
    example:
        '“This Agreement is governed by the laws of India. Disputes shall first be referred to mediation and, if unresolved, to arbitration in Bengaluru under the Arbitration and Conciliation Act, 1996.”',
    keyPoints: <String>[
      'Check which state or country’s law applies and where disputes will be heard.',
      'Understand whether arbitration is mandatory and who pays for it.',
      'Keep written records of any dispute and the steps you took to resolve it.',
      'Statutory rights under labour law generally cannot be signed away by contract.',
    ],
    watchOuts: <String>[
      'A distant court or arbitration seat that makes it costly to enforce your rights.',
      'A clause that seems to waive your right to approach labour authorities.',
    ],
    relatedTermIds: <String>['employment-contract', 'grievance-redressal', 'grievance-policy', 'termination'],
  ),
  AgreementClause(
    id: 'changes-to-agreement',
    title: 'Changes to the Agreement',
    tag: 'When rules change',
    icon: Icons.edit_note_rounded,
    accent: Color(0xFF075985),
    plainMeaning:
        'This clause sets out how the contract can be changed. Some changes require written agreement between you and the employer, while some company policies can be updated from time to time.',
    example:
        '“The Company may amend its HR policies from time to time. Any change to the Employee’s salary, designation or location will be made in writing with the Employee’s consent.”',
    keyPoints: <String>[
      'Know which terms can change without your signature and which need written consent.',
      'Ask for written confirmation of any change in salary, role or location.',
      'Read updated policies when they are issued and note the effective date.',
      'Raise concerns in writing before accepting a material change.',
    ],
    watchOuts: <String>[
      'A broad right to amend salary or role without consent.',
      'Policy changes applied retrospectively without notice.',
    ],
    relatedTermIds: <String>['employment-contract', 'hr-policy', 'salary-revision', 'designation', 'appointment-letter'],
  ),
  AgreementClause(
    id: 'statutory-rights-severability',
    title: 'Statutory Rights & Severability',
    tag: 'The safety net',
    icon: Icons.verified_user_rounded,
    accent: Color(0xFF1B8A5A),
    plainMeaning:
        'This closing clause explains that your statutory rights under labour law are not taken away by the contract, and that if one clause is found invalid, the remaining clauses still apply.',
    example:
        '“Nothing in this Agreement shall derogate from any statutory rights of the Employee. If any provision is held invalid, the remaining provisions shall continue in full force.”',
    keyPoints: <String>[
      'A contract cannot reduce rights given by mandatory labour statutes.',
      'If a clause is invalid, the rest of the contract usually survives.',
      'Keep a signed copy of the contract and any subsequent amendments.',
      'Ask for clarification in writing whenever a clause is unclear.',
    ],
    watchOuts: <String>[
      'Clauses asking you to waive statutory protections or accept a private dispute forum for all matters.',
      'Unsigned or undated contract copies — always request an executed copy.',
    ],
    relatedTermIds: <String>['employment-contract', 'employee-rights', 'written-contract', 'grievance-redressal'],
  ),
];
