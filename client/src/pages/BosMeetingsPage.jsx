import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'BOS Meetings',
  description: 'Board of Studies meetings with academic year, date, and MOM links.',
  apiPath: 'bos-meetings',
  columns: [
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'dateOfMeeting', label: 'Date of Meeting' },
    { key: 'momLink', label: 'MOM Link' }
  ],
  getDefaultRow: () => ({
    academicYear: '',
    dateOfMeeting: new Date().toISOString().split('T')[0],
    momLink: ''
  })
});
