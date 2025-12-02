<template>
  <div class="card">
    <h2>{{ note ? "Edit Note" : "Create Note" }}</h2>

    <form @submit.prevent="handleSubmit">
      <div class="form-group">
        <label>Title</label>
        <input v-model="form.title" type="text" required />
      </div>

      <div class="form-group">
        <label>Content</label>
        <textarea v-model="form.content" required></textarea>
      </div>

      <div class="form-group">
        <label>Tags (comma-separated)</label>
        <input
          v-model="form.tagsString"
          type="text"
          placeholder="work, personal, ideas"
        />
      </div>

      <div>
        <button type="submit" class="btn-primary">
          {{ note ? "Update" : "Create" }}
        </button>
        <button
          v-if="note"
          type="button"
          class="btn-secondary"
          @click="$emit('cancel')"
        >
          Cancel
        </button>
      </div>
    </form>
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from "vue";
import type { Note } from "../types";

const props = defineProps<{
  note: Note | null;
}>();

const emit = defineEmits<{
  save: [note: Partial<Note>];
  cancel: [];
}>();

const form = ref({
  title: "",
  content: "",
  tagsString: "",
});

watch(
  () => props.note,
  (newNote) => {
    if (newNote) {
      form.value = {
        title: newNote.title,
        content: newNote.content,
        tagsString: newNote.tags.join(", "),
      };
    } else {
      form.value = {
        title: "",
        content: "",
        tagsString: "",
      };
    }
  },
  { immediate: true }
);

const handleSubmit = () => {
  const tags = form.value.tagsString
    .split(",")
    .map((t) => t.trim())
    .filter((t) => t.length > 0);

  emit("save", {
    title: form.value.title,
    content: form.value.content,
    tags,
  });

  if (!props.note) {
    form.value = {
      title: "",
      content: "",
      tagsString: "",
    };
  }
};
</script>
