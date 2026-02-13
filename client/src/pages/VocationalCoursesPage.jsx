import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'Vocational Courses',
  description: 'Vocational courses with event details, duration, and facilitator information.',
  apiPath: 'vocational-courses',
  columns: [
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'year', label: 'Year' },
    { key: 'semester', label: 'Semester' },
    { key: 'eventName', label: 'Event Name' },
    { key: 'duration', label: 'Duration' },
    { key: 'facilitator', label: 'Facilitator' },
    { key: 'documentLink', label: 'Document Link' }
  ],
  getDefaultRow: () => ({
    academicYear: '',
    year: '',
    semester: '',
    eventName: '',
    duration: '',
    facilitator: '',
    documentLink: ''
  })
});
