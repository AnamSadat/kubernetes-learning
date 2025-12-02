<template>
  <div>
    <h1>Vue Notes</h1>

    <div v-if="error" class="error">{{ error }}</div>

    <div class="container">
      <div>
        <NoteForm
          :note="selectedNote"
          @save="handleSave"
          @cancel="handleCancel"
        />

        <div class="card" style="margin-top: 2rem">
          <Stats :stats="stats" />
        </div>
      </div>

      <div class="card">
        <NotesList :notes="notes" @edit="handleEdit" @delete="handleDelete" />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from "vue";
import NoteForm from "./components/NoteForm.vue";
import NotesList from "./components/NotesList.vue";
import Stats from "./components/Stats.vue";
import {
  fetchNotes,
  createNote,
  updateNote,
  deleteNote,
  fetchStats,
} from "./api";
import type { Note, Stats as StatsType } from "./types";

const notes = ref<Note[]>([]);
const stats = ref<StatsType | null>(null);
const selectedNote = ref<Note | null>(null);
const error = ref<string>("");

const loadNotes = async () => {
  try {
    notes.value = await fetchNotes();
    error.value = "";
  } catch (e) {
    error.value = "Failed to load notes";
  }
};

const loadStats = async () => {
  try {
    stats.value = await fetchStats();
  } catch (e) {
    console.error("Failed to load stats", e);
  }
};

const handleSave = async (note: Partial<Note>) => {
  try {
    if (selectedNote.value?.id) {
      await updateNote(selectedNote.value.id, note);
    } else {
      await createNote(note);
    }
    selectedNote.value = null;
    await loadNotes();
    await loadStats();
    error.value = "";
  } catch (e) {
    error.value = "Failed to save note";
  }
};

const handleEdit = (note: Note) => {
  selectedNote.value = note;
};

const handleCancel = () => {
  selectedNote.value = null;
};

const handleDelete = async (id: number) => {
  if (!confirm("Delete this note?")) return;

  try {
    await deleteNote(id);
    await loadNotes();
    await loadStats();
    if (selectedNote.value?.id === id) {
      selectedNote.value = null;
    }
    error.value = "";
  } catch (e) {
    error.value = "Failed to delete note";
  }
};

onMounted(() => {
  loadNotes();
  loadStats();
});
</script>
