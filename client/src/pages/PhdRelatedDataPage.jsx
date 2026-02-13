import { createModulePage } from '../utils/modulePageGenerator.jsx';

export default createModulePage({
  title: 'PhD Related Data',
  description: 'Monthly PhD registration, pursuing, and obtained data.',
  apiPath: 'phd-related-data',
  columns: [
    { key: 'month', label: 'Month' },
    { key: 'academicYear', label: 'Academic Year' },
    { key: 'registeredForPhd', label: 'Registered for PhD' },
    { key: 'phdPursuing', label: 'PhD Pursuing' },
    { key: 'phdObtainedThisMonth', label: 'PhD Obtained (This Month)' }
  ],
  getDefaultRow: () => ({
    month: '',
    academicYear: '',
    registeredForPhd: 0,
    phdPursuing: 0,
    phdObtainedThisMonth: 0
  })
});
