import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'Partial Delivery (Industry / External Faculty)',
  description: 'Partial course delivery by industry or external faculty members.',
  apiPath: 'partial-delivery',
  columns: [
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'year', label: 'Year' },
    { key: 'semester', label: 'Semester' },
    { key: 'course', label: 'Course' },
    { key: 'facilitatorName', label: 'Facilitator Name' },
    { key: 'qualification', label: 'Qualification' },
    { key: 'organization', label: 'Organization' },
    { key: 'durationHours', label: 'Duration (Hours)' },
    { key: 'startDate', label: 'Start Date' },
    { key: 'endDate', label: 'End Date' },
    { key: 'documentLink', label: 'Document Link' }
  ],
  getDefaultRow: () => ({
    academicYear: '',
    year: '',
    semester: '',
    course: '',
    facilitatorName: '',
    qualification: '',
    organization: '',
    durationHours: null,
    startDate: null,
    endDate: null,
    documentLink: ''
  })
});
