import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'VAC Courses',
  description: 'Value Added Courses with student registration and certificate issuance data.',
  apiPath: 'vac-courses',
  columns: [
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'year', label: 'Year' },
    { key: 'semester', label: 'Semester' },
    { key: 'courseName', label: 'Course Name' },
    { key: 'numberOfStudents', label: 'Number of Students' },
    { key: 'studentsReceivedCertificates', label: 'Students Received Certificates' }
  ],
  getDefaultRow: () => ({
    academicYear: '',
    year: '',
    semester: '',
    courseName: '',
    numberOfStudents: 0,
    studentsReceivedCertificates: 0
  })
});
