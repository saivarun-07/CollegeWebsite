import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'Industrial Visits',
  description: 'Industrial visits with place, date, and student participation details.',
  apiPath: 'industrial-visits',
  columns: [
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'year', label: 'Year' },
    { key: 'semester', label: 'Semester' },
    { key: 'placeOfVisit', label: 'Place of Visit' },
    { key: 'visitDate', label: 'Visit Date' },
    { key: 'numberOfStudents', label: 'Number of Students' },
    { key: 'documentLink', label: 'Document Link' }
  ],
  getDefaultRow: () => ({
    academicYear: '',
    year: '',
    semester: '',
    placeOfVisit: '',
    visitDate: new Date().toISOString().split('T')[0],
    numberOfStudents: 0,
    documentLink: ''
  })
});
