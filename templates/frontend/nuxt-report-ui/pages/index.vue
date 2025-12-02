<template>
  <div class="container">
    <h1>Report Generator</h1>

    <form @submit.prevent="handleSubmit">
      <div class="form-group">
        <label for="items">Items (comma-separated numbers):</label>
        <textarea
          id="items"
          v-model="formData.items"
          placeholder="1, 2, 3, 4, 5"
          rows="4"
          required
        ></textarea>
      </div>

      <div class="form-group">
        <label for="iterations">Iterations:</label>
        <input
          id="iterations"
          v-model.number="formData.iterations"
          type="number"
          min="1"
          required
        />
      </div>

      <button type="submit" :disabled="loading">
        {{ loading ? "Processing..." : "Generate Report" }}
      </button>
    </form>

    <div v-if="error" class="error"><strong>Error:</strong> {{ error }}</div>

    <div v-if="result" class="result">
      <h2>Report Results</h2>
      <div class="result-grid">
        <div class="result-item">
          <span class="label">Sum:</span>
          <span class="value">{{ result.sum }}</span>
        </div>
        <div class="result-item">
          <span class="label">Average:</span>
          <span class="value">{{ result.average?.toFixed(2) }}</span>
        </div>
        <div class="result-item">
          <span class="label">Max:</span>
          <span class="value">{{ result.max }}</span>
        </div>
        <div class="result-item">
          <span class="label">Min:</span>
          <span class="value">{{ result.min }}</span>
        </div>
        <div class="result-item">
          <span class="label">Duration:</span>
          <span class="value">{{ result.duration }}</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
const config = useRuntimeConfig();

interface ReportResponse {
  sum: number;
  average: number;
  max: number;
  min: number;
  duration: string;
}

const formData = ref({
  items: "",
  iterations: 1,
});

const loading = ref(false);
const error = ref<string | null>(null);
const result = ref<ReportResponse | null>(null);

const handleSubmit = async () => {
  loading.value = true;
  error.value = null;
  result.value = null;

  try {
    const itemsArray = formData.value.items
      .split(",")
      .map((item) => parseFloat(item.trim()))
      .filter((num) => !isNaN(num));

    if (itemsArray.length === 0) {
      throw new Error("Please enter valid numbers");
    }

    const response = await $fetch<ReportResponse>(
      `${config.public.apiBaseUrl}/report`,
      {
        method: "POST",
        body: {
          items: itemsArray,
          iterations: formData.value.iterations,
        },
      }
    );

    result.value = response;
  } catch (e: any) {
    error.value =
      e.message ||
      "Failed to generate report. Please check your backend service.";
  } finally {
    loading.value = false;
  }
};
</script>

<style scoped>
.container {
  max-width: 800px;
  margin: 0 auto;
  padding: 2rem;
  font-family: system-ui, -apple-system, sans-serif;
}

h1 {
  color: #2c3e50;
  margin-bottom: 2rem;
}

h2 {
  color: #2c3e50;
  margin-bottom: 1rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #34495e;
}

textarea,
input[type="number"] {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  font-family: inherit;
}

textarea:focus,
input[type="number"]:focus {
  outline: none;
  border-color: #42b983;
}

button {
  background-color: #42b983;
  color: white;
  padding: 0.75rem 2rem;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: background-color 0.2s;
}

button:hover:not(:disabled) {
  background-color: #359268;
}

button:disabled {
  background-color: #95a5a6;
  cursor: not-allowed;
}

.error {
  margin-top: 1.5rem;
  padding: 1rem;
  background-color: #fee;
  border-left: 4px solid #e74c3c;
  color: #c0392b;
  border-radius: 4px;
}

.result {
  margin-top: 2rem;
  padding: 1.5rem;
  background-color: #f8f9fa;
  border-radius: 8px;
  border: 1px solid #e9ecef;
}

.result-grid {
  display: grid;
  gap: 1rem;
}

.result-item {
  display: flex;
  justify-content: space-between;
  padding: 0.75rem;
  background-color: white;
  border-radius: 4px;
  border: 1px solid #e9ecef;
}

.label {
  font-weight: 600;
  color: #495057;
}

.value {
  color: #212529;
  font-family: monospace;
}
</style>
