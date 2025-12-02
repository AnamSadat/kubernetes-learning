"use client";

import { Task } from "@/app/tasks/page";

interface TaskListProps {
  tasks: Task[];
  onUpdateStatus: (id: number, status: string) => Promise<void>;
  onDelete: (id: number) => Promise<void>;
}

export default function TaskList({
  tasks,
  onUpdateStatus,
  onDelete,
}: TaskListProps) {
  if (tasks.length === 0) {
    return (
      <div className="bg-white p-6 rounded-lg shadow-md text-center text-gray-500">
        No tasks yet. Create one above!
      </div>
    );
  }

  return (
    <div className="space-y-4">
      {tasks.map((task) => (
        <div key={task.id} className="bg-white p-6 rounded-lg shadow-md">
          <div className="flex justify-between items-start">
            <div className="flex-1">
              <h3 className="text-lg font-semibold">{task.title}</h3>
              <p className="text-gray-600 mt-2">{task.description}</p>
              <div className="mt-4">
                <label className="text-sm font-medium text-gray-700 mr-2">
                  Status:
                </label>
                <select
                  value={task.status}
                  onChange={(e) => onUpdateStatus(task.id, e.target.value)}
                  className="px-3 py-1 border border-gray-300 rounded-md focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="pending">Pending</option>
                  <option value="in-progress">In Progress</option>
                  <option value="completed">Completed</option>
                </select>
              </div>
            </div>
            <button
              onClick={() => onDelete(task.id)}
              className="ml-4 bg-red-600 text-white px-4 py-2 rounded-md hover:bg-red-700"
            >
              Delete
            </button>
          </div>
        </div>
      ))}
    </div>
  );
}
