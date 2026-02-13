import React from 'react';
import { useAuth } from '../state/AuthContext.jsx';

const EditableTable = ({
  columns,
  rows,
  onChangeCell,
  onAddRow,
  onSaveDraft,
  onFinalize,
  loading
}) => {
  const { user } = useAuth();
  const canEdit = user && (user.role === 'EDITOR' || user.role === 'ADMIN');

  return (
    <div className="card">
      <div className="table-actions">
        {canEdit && (
          <button type="button" onClick={onAddRow}>
            Add Row
          </button>
        )}
      </div>
      <table className="data-table">
        <thead>
          <tr>
            <th>S.No</th>
            {columns.map((col) => (
              <th key={col.key}>{col.label}</th>
            ))}
            <th>Status</th>
            <th>Last Edited</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          {rows.length === 0 && (
            <tr>
              <td colSpan={columns.length + 4}>
                <span className="muted">No records yet.</span>
              </td>
            </tr>
          )}
          {rows.map((row, idx) => (
            <tr key={row.id ?? idx}>
              <td>{idx + 1}</td>
              {columns.map((col) => {
                const isDateField = col.key.toLowerCase().includes('date');
                const value = row[col.key];
                let displayValue = value ?? '';
                
                // Format date for display
                if (isDateField && value) {
                  try {
                    const date = new Date(value);
                    if (!isNaN(date.getTime())) {
                      displayValue = date.toISOString().split('T')[0];
                    }
                  } catch (e) {
                    // Keep original value if parsing fails
                  }
                }
                
                return (
                  <td key={col.key}>
                    {canEdit && row.status !== 'FINAL' && col.editable !== false ? (
                      <input
                        type={isDateField ? 'date' : 'text'}
                        value={displayValue}
                        onChange={(e) => onChangeCell(row, col.key, e.target.value)}
                      />
                    ) : (
                      displayValue
                    )}
                  </td>
                );
              })}
              <td>
                <span
                  className={`status-badge ${
                    row.status === 'FINAL' ? 'status-final' : 'status-draft'
                  }`}
                >
                  {row.status}
                </span>
              </td>
              <td>
                {row.lastEditedAt
                  ? new Date(row.lastEditedAt).toLocaleString()
                  : '—'}
                <br />
                <span className="muted">
                  {row.lastEditedBy?.name || row.lastEditedBy?.email || ''}
                </span>
              </td>
              <td>
                {canEdit && row.status !== 'FINAL' && (
                  <>
                    <button
                      type="button"
                      disabled={loading}
                      onClick={() => onSaveDraft(row)}
                    >
                      Save as Draft
                    </button>
                    <button
                      type="button"
                      disabled={loading}
                      onClick={() => onFinalize(row)}
                    >
                      Upload (Final)
                    </button>
                  </>
                )}
                {user?.role === 'VIEWER' && <span className="muted">View only</span>}
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
};

export default EditableTable;

