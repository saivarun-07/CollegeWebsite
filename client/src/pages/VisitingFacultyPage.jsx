import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'Visiting Faculty',
  description: 'Visiting faculty records with organization, event details, and hours spent.',
  apiPath: 'visiting-faculty',
  columns: [
    { key: 'name', label: 'Name' },
    { key: 'organization', label: 'Organization' },
    { key: 'event', label: 'Event' },
    { key: 'linkedinProfileLink', label: 'LinkedIn Profile' },
    { key: 'hoursSpent', label: 'Hours Spent' },
    { key: 'startDate', label: 'Start Date' },
    { key: 'endDate', label: 'End Date' },
    { key: 'eventDocumentLink', label: 'Event Document Link' }
  ],
  getDefaultRow: () => ({
    name: '',
    organization: '',
    event: '',
    linkedinProfileLink: '',
    hoursSpent: null,
    startDate: null,
    endDate: null,
    eventDocumentLink: ''
  })
});
