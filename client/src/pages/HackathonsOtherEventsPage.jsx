import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'Hackathons & Other Events',
  description: 'Hackathons, ideathons, poster presentations, and coding competitions.',
  apiPath: 'hackathons-other-events',
  columns: [
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'eventType', label: 'Event Type' },
    { key: 'eventName', label: 'Event Name' },
    { key: 'dateConducted', label: 'Date Conducted' },
    { key: 'numberOfStudentsParticipated', label: 'Students Participated' },
    { key: 'documentLink', label: 'Document Link' }
  ],
  getDefaultRow: () => ({
    academicYear: '',
    eventType: '',
    eventName: '',
    dateConducted: new Date().toISOString().split('T')[0],
    numberOfStudentsParticipated: 0,
    documentLink: ''
  })
});
