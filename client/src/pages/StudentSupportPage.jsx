import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'Student Support',
  description: 'Weak students and advanced/fast learners support programs.',
  apiPath: 'student-support',
  columns: [
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'year', label: 'Year' },
    { key: 'semester', label: 'Semester' },
    { key: 'studentType', label: 'Student Type' },
    { key: 'numberOfStudents', label: 'Number of Students' },
    { key: 'programInvolved', label: 'Program Involved' }
  ],
  getDefaultRow: () => ({
    academicYear: '',
    year: '',
    semester: '',
    studentType: '',
    numberOfStudents: 0,
    programInvolved: ''
  })
});
