<template>
  <div>
    <h2>Notes</h2>

    <div v-if="notes.length === 0" class="loading">
      No notes yet. Create one!
    </div>

    <div v-for="note in notes" :key="note.id" class="note-item">
      <div class="note-header">
        <span class="note-title" @click="$emit('edit', note)">
          {{ note.title }}
        </span>
        <button class="btn-danger" @click="$emit('delete', note.id)">
          Delete
        </button>
      </div>

      <div class="note-tags">
        <span v-for="tag in note.tags" :key="tag" class="tag">
          {{ tag }}
        </span>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { Note } from "../types";

defineProps<{
  notes: Note[];
}>();

defineEmits<{
  edit: [note: Note];
  delete: [id: number];
}>();
</script>
