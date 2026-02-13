import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'PAC Meetings',
  description: 'Program Advisory Committee meetings with MOM and other documents.',
  apiPath: 'pac-meetings',
  columns: [
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'dateOfMeeting', label: 'Date' },
    { key: 'momLink', label: 'MOM Link' },
    { key: 'otherDocumentsLink', label: 'Other Documents Link' }
  ],
  getDefaultRow: () => ({
    academicYear: '',
    dateOfMeeting: new Date().toISOString().split('T')[0],
    momLink: '',
    otherDocumentsLink: ''
  })
});
