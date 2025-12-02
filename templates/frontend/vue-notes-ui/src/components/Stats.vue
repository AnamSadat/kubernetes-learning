<template>
  <div>
    <h2>Statistics</h2>

    <div v-if="!stats" class="loading">Loading stats...</div>

    <div v-else class="stats-grid">
      <div class="stat-item">
        <div class="stat-value">{{ stats.total_notes }}</div>
        <div class="stat-label">Total Notes</div>
      </div>

      <div v-if="Object.keys(stats.notes_per_tag).length > 0">
        <h3 style="margin-bottom: 0.5rem; font-size: 1rem">Notes per Tag</h3>
        <div
          v-for="(count, tag) in stats.notes_per_tag"
          :key="tag"
          class="stat-item"
        >
          <div class="stat-value" style="font-size: 1.5rem">{{ count }}</div>
          <div class="stat-label">{{ tag }}</div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { Stats } from "../types";

defineProps<{
  stats: Stats | null;
}>();
</script>
