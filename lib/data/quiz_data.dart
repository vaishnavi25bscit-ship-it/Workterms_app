import '../models/learning_models.dart';

/// Workplace Law Quiz — 20 multiple-choice questions.
const List<QuizQuestion> quizQuestions = <QuizQuestion>[
  QuizQuestion(
    id: 'q1',
    topic: 'Salary',
    question:
        'Which figure represents the total annual cost an employer spends on an employee, including benefits and employer contributions?',
    options: <String>[
      'Take-home pay',
      'Gross monthly salary',
      'Cost to Company (CTC)',
      'Basic salary',
    ],
    correctIndex: 2,
    explanation:
        'CTC is the total annual package the employer budgets, including fixed pay, allowances, employer PF, gratuity provisions, insurance and variable pay. Take-home pay is only what reaches your bank account.',
  ),
  QuizQuestion(
    id: 'q2',
    topic: 'Notice Period',
    question:
        'Rohan’s contract requires a 60-day notice period. He wants his last working day to be 31 July. By when should he submit his resignation, assuming no leave adjustment?',
    options: <String>['1 June', '1 July', '31 May', '15 July'],
    correctIndex: 0,
    explanation:
        'Sixty days before 31 July is 1 June. Always count from the date HR receives the written resignation and confirm the computed last working day.',
  ),
  QuizQuestion(
    id: 'q3',
    topic: 'Probation',
    question: 'What is the main purpose of a probation period?',
    options: <String>[
      'To pay employees below minimum wage permanently',
      'To assess the employee’s suitability for the role before confirmation',
      'To avoid giving any leave',
      'To replace the employment contract',
    ],
    correctIndex: 1,
    explanation:
        'Probation is a trial period to evaluate performance and fit before confirming the employee. It does not remove statutory rights or minimum wage obligations.',
  ),
  QuizQuestion(
    id: 'q4',
    topic: 'Provident Fund',
    question:
        'Under the EPF framework, what is the standard employee contribution rate on basic salary?',
    options: <String>['5%', '8%', '12%', '20%'],
    correctIndex: 2,
    explanation:
        'An eligible employee normally contributes 12% of basic salary to the EPF, and the employer also contributes 12%, part of which goes to the pension and insurance schemes.',
  ),
  QuizQuestion(
    id: 'q5',
    topic: 'Overtime',
    question: 'Which statement best describes overtime pay?',
    options: <String>[
      'Normal salary paid a few days early',
      'Extra pay for work beyond prescribed working hours, usually at a higher rate',
      'A bonus paid once a year',
      'Reimbursement for travel to client sites',
    ],
    correctIndex: 1,
    explanation:
        'Overtime pay compensates work done beyond normal daily or weekly hours. In covered establishments it is commonly payable at twice the ordinary rate, subject to applicable law and contract.',
  ),
  QuizQuestion(
    id: 'q6',
    topic: 'POSH',
    question:
        'An employer with 25 employees receives a complaint of sexual harassment. What must it have in place under the POSH Act?',
    options: <String>[
      'A sports committee',
      'An Internal Committee to inquire into complaints',
      'Only an anonymous suggestion box',
      'A police officer posted in the office',
    ],
    correctIndex: 1,
    explanation:
        'Employers with ten or more workers must constitute an Internal Committee with a woman presiding officer, at least half the members women and one external member. It inquires into complaints within 90 days.',
  ),
  QuizQuestion(
    id: 'q7',
    topic: 'Gratuity',
    question:
        'Under the Payment of Gratuity Act, gratuity is generally payable after how many years of continuous service?',
    options: <String>['1 year', '3 years', '5 years', '10 years'],
    correctIndex: 2,
    explanation:
        'Five years of continuous service is the general eligibility threshold for gratuity, with limited exceptions. It is calculated at 15 days’ basic salary for every completed year of service.',
  ),
  QuizQuestion(
    id: 'q8',
    topic: 'Leave',
    question:
        'Which type of leave is specifically intended for illness and usually requires a medical certificate for longer absences?',
    options: <String>[
      'Casual leave',
      'Sick leave',
      'Earned leave',
      'Compensatory off',
    ],
    correctIndex: 1,
    explanation:
        'Sick leave covers illness or injury. Employers usually ask for a doctor’s certificate when sick leave exceeds one or two days, depending on policy.',
  ),
  QuizQuestion(
    id: 'q9',
    topic: 'Termination',
    question:
        'Which term describes an employer ending employment immediately, without notice, usually for gross misconduct?',
    options: <String>[
      'Resignation',
      'Garden leave',
      'Summary dismissal',
      'Voluntary retirement',
    ],
    correctIndex: 2,
    explanation:
        'Summary dismissal means termination without notice or notice pay, typically for gross misconduct such as theft, violence or fraud, after a fair inquiry.',
  ),
  QuizQuestion(
    id: 'q10',
    topic: 'Contracts',
    question:
        'Which statement about post-employment non-compete clauses in India is most accurate?',
    options: <String>[
      'They are always valid for ten years',
      'They are generally difficult to enforce if they unreasonably restrain future employment, but can still lead to disputes',
      'They are completely illegal in every form',
      'They apply only to interns',
    ],
    correctIndex: 1,
    explanation:
        'Indian courts generally view post-employment restraints on trade as void under Section 27 of the Indian Contract Act unless reasonable exceptions apply. Even so, a broad clause can trigger notices and disputes, so read it before signing.',
  ),
  QuizQuestion(
    id: 'q11',
    topic: 'Wages',
    question: 'What is minimum wage?',
    options: <String>[
      'The salary a manager negotiates for a senior role',
      'The lowest wage an employer may legally pay in a scheduled employment',
      'The average salary in an industry',
      'The salary paid during a notice period',
    ],
    correctIndex: 1,
    explanation:
        'Minimum wages are the statutory floor rates notified by the appropriate government for scheduled employments. Employers cannot pay less than the applicable minimum wage.',
  ),
  QuizQuestion(
    id: 'q12',
    topic: 'Salary',
    question:
        'Which document shows your gross salary, deductions and net pay each month?',
    options: <String>[
      'Offer letter',
      'Payslip',
      'Relieving letter',
      'Experience certificate',
    ],
    correctIndex: 1,
    explanation:
        'A payslip or salary slip itemises gross earnings, allowances, deductions such as PF and TDS, and the net amount credited each pay period.',
  ),
  QuizQuestion(
    id: 'q13',
    topic: 'Social Security',
    question: 'What does ESI provide to eligible employees?',
    options: <String>[
      'Only housing loans',
      'Medical, sickness and maternity benefits under a social security scheme',
      'Company stock options',
      'Free meals at work',
    ],
    correctIndex: 1,
    explanation:
        'Employees’ State Insurance provides medical care, sickness benefit, maternity benefit and other cash benefits to insured workers and their families, funded by employer and employee contributions.',
  ),
  QuizQuestion(
    id: 'q14',
    topic: 'Policies',
    question:
        'An employee shares the company’s confidential pricing plan on a personal social media account. Which policies are most directly relevant?',
    options: <String>[
      'Dress code and attendance policy',
      'Confidentiality and social media policy',
      'Travel reimbursement policy',
      'Leave encashment policy',
    ],
    correctIndex: 1,
    explanation:
        'Confidentiality clauses and social media policies restrict sharing non-public business information, even from personal accounts. Breaches can lead to disciplinary action.',
  ),
  QuizQuestion(
    id: 'q15',
    topic: 'Employee Rights',
    question: 'What is a weekly holiday?',
    options: <String>[
      'A day when the employer may cut salary',
      'A paid day of rest in every week provided to workers',
      'A holiday only for managers',
      'A day when employees must work extra hours',
    ],
    correctIndex: 1,
    explanation:
        'A weekly holiday is a paid day of rest in each week, which covered establishments must provide so workers get adequate weekly rest.',
  ),
  QuizQuestion(
    id: 'q16',
    topic: 'Termination',
    question: 'At exit, what does Full and Final Settlement cover?',
    options: <String>[
      'Only the last month’s salary',
      'Pending dues such as salary, leave encashment and gratuity after adjusting recoveries',
      'Only the joining bonus',
      'The employee’s income tax refund',
    ],
    correctIndex: 1,
    explanation:
        'Full and final settlement calculates everything still owed at exit — pending salary, leave encashment, bonus, gratuity — minus recoveries such as loans, advances or notice shortfall.',
  ),
  QuizQuestion(
    id: 'q17',
    topic: 'Wages',
    question: 'Which of these deductions from salary is lawful?',
    options: <String>[
      'An arbitrary fine imposed without any policy',
      'Tax deducted at source (TDS) as required by law',
      'A deduction simply because the manager asked for it',
      'Deducting the entire salary as a security deposit',
    ],
    correctIndex: 1,
    explanation:
        'Deductions must be authorised by law or the contract and properly recorded. Statutory TDS, PF and professional tax are lawful; arbitrary or punitive deductions are not.',
  ),
  QuizQuestion(
    id: 'q18',
    topic: 'Leave',
    question:
        'Under the Maternity Benefit Act, 1961, how many weeks of paid maternity leave is available to an eligible woman employee for her first two surviving children?',
    options: <String>['12 weeks', '16 weeks', '26 weeks', '52 weeks'],
    correctIndex: 2,
    explanation:
        'The Maternity Benefit (Amendment) Act, 2017 increased paid maternity leave to 26 weeks for the first two surviving children, with at least 8 weeks before the expected delivery date.',
  ),
  QuizQuestion(
    id: 'q19',
    topic: 'Discipline',
    question:
        'Before dismissing an employee for alleged misconduct, what does a fair disciplinary procedure normally require?',
    options: <String>[
      'A written allegation, a fair investigation and a chance for the employee to respond',
      'An immediate termination message with no explanation',
      'A public announcement to colleagues',
      'Approval from the employee’s friends',
    ],
    correctIndex: 0,
    explanation:
        'Principles of natural justice require that the employee knows the allegation, sees the evidence, gets a fair opportunity to respond and receives a reasoned decision.',
  ),
  QuizQuestion(
    id: 'q20',
    topic: 'Safety',
    question:
        'Maya notices exposed electrical wiring near her workstation. What is the most appropriate action?',
    options: <String>[
      'Continue working and avoid touching the wires',
      'Report the hazard immediately, stay away from the area and ask for the power to be isolated or repaired',
      'Wait until the end of the month to mention it',
      'Take a photo and post it online',
    ],
    correctIndex: 1,
    explanation:
        'Unsafe electrical wiring is a serious hazard. Report it immediately, keep yourself and others away, and ask for it to be made safe. Employers have a duty to provide a safe workplace.',
  ),
];
