import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'Student Participation in Hackathons',
  description: 'Student participation in hackathons hosted by self or others.',
  apiPath: 'student-participation-hackathons',
  columns: [
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'eventName', label: 'Event Name' },
    { key: 'hostedBy', label: 'Hosted By' },
    { key: 'collegeName', label: 'College Name' },
    { key: 'numberOfStudentsParticipated', label: 'Students Participated' },
    { key: 'numberOfStudentsAwarded', label: 'Students Awarded' },
    { key: 'documentLink', label: 'Document Link' }
  ],
  getDefaultRow: () => ({
    academicYear: '',
    eventName: '',
    hostedBy: '',
    collegeName: '',
    numberOfStudentsParticipated: 0,
    numberOfStudentsAwarded: 0,
    documentLink: ''
  })
});
