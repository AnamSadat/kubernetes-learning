"use client";

import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { getTasks, createTask, updateTask, deleteTask } from "@/lib/api";
import TaskList from "@/components/TaskList";
import TaskForm from "@/components/TaskForm";
import Navigation from "@/components/Navigation";

export interface Task {
  id: number;
  title: string;
  description: string;
  status: string;
}

export default function TasksPage() {
  const [tasks, setTasks] = useState<Task[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const router = useRouter();

  useEffect(() => {
    const token = localStorage.getItem("token");
    if (!token) {
      router.push("/login");
      return;
    }
    fetchTasks();
  }, [router]);

  const fetchTasks = async () => {
    try {
      const data = await getTasks();
      setTasks(data);
    } catch (err: any) {
      if (err.response?.status === 401) {
        localStorage.removeItem("token");
        router.push("/login");
      } else {
        setError("Failed to fetch tasks");
      }
    } finally {
      setLoading(false);
    }
  };

  const handleCreateTask = async (title: string, description: string) => {
    try {
      await createTask(title, description);
      await fetchTasks();
    } catch (err) {
      setError("Failed to create task");
    }
  };

  const handleUpdateStatus = async (id: number, status: string) => {
    try {
      await updateTask(id, status);
      await fetchTasks();
    } catch (err) {
      setError("Failed to update task");
    }
  };

  const handleDeleteTask = async (id: number) => {
    try {
      await deleteTask(id);
      await fetchTasks();
    } catch (err) {
      setError("Failed to delete task");
    }
  };

  if (loading) {
    return (
      <div className="min-h-screen flex items-center justify-center">
        Loading...
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gray-100">
      <Navigation />
      <div className="container mx-auto px-4 py-8">
        <h1 className="text-3xl font-bold mb-8">Tasks</h1>
        {error && (
          <div className="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
            {error}
          </div>
        )}
        <TaskForm onSubmit={handleCreateTask} />
        <TaskList
          tasks={tasks}
          onUpdateStatus={handleUpdateStatus}
          onDelete={handleDeleteTask}
        />
      </div>
    </div>
  );
}
