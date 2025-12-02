import axios from "axios";
import type { Note, Stats } from "./types";

const API_BASE_URL =
  import.meta.env.VITE_API_BASE_URL || "http://localhost:8000";

const api = axios.create({
  baseURL: API_BASE_URL,
  headers: {
    "Content-Type": "application/json",
  },
});

export const fetchNotes = async (): Promise<Note[]> => {
  const { data } = await api.get("/notes");
  return data;
};

export const createNote = async (note: Partial<Note>): Promise<Note> => {
  const { data } = await api.post("/notes", note);
  return data;
};

export const updateNote = async (
  id: number,
  note: Partial<Note>
): Promise<Note> => {
  const { data } = await api.put(`/notes/${id}`, note);
  return data;
};

export const deleteNote = async (id: number): Promise<void> => {
  await api.delete(`/notes/${id}`);
};

export const fetchStats = async (): Promise<Stats> => {
  const { data } = await api.get("/stats");
  return data;
};
