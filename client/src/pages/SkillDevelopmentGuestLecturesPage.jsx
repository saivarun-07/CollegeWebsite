import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'Skill Development / Guest Lectures',
  description: 'Skill development programs and guest lectures with certification details.',
  apiPath: 'skill-development-guest-lectures',
  columns: [
    { key: 'programType', label: 'Program Type' },
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'year', label: 'Year' },
    { key: 'semester', label: 'Semester' },
    { key: 'programName', label: 'Program Name' },
    { key: 'startDate', label: 'Start Date' },
    { key: 'endDate', label: 'End Date' },
    { key: 'facilitator', label: 'Facilitator' },
    { key: 'isCertified', label: 'Is Certified' },
    { key: 'numberCertified', label: 'Number Certified' },
    { key: 'documentLink', label: 'Document Link' }
  ],
  getDefaultRow: () => ({
    programType: '',
    academicYear: '',
    year: '',
    semester: '',
    programName: '',
    startDate: null,
    endDate: null,
    facilitator: '',
    isCertified: '',
    numberCertified: 0,
    documentLink: ''
  })
});
