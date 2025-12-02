package main

import (
	"encoding/json"
	"math"
	"net/http"
	"time"
)

type ReportRequest struct {
	Items      []float64 `json:"items"`
	Iterations int       `json:"iterations"`
}

type ReportResponse struct {
	Sum        float64 `json:"sum"`
	Average    float64 `json:"average"`
	Max        float64 `json:"max"`
	Min        float64 `json:"min"`
	Count      int     `json:"count"`
	DurationMs int64   `json:"duration_ms"`
}

type HealthResponse struct {
	Status string `json:"status"`
}

func healthHandler(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(HealthResponse{Status: "ok"})
}

func reportHandler(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	start := time.Now()

	var req ReportRequest
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		http.Error(w, "Invalid JSON", http.StatusBadRequest)
		return
	}

	if len(req.Items) == 0 {
		http.Error(w, "Items array cannot be empty", http.StatusBadRequest)
		return
	}

	// Simulate heavy CPU work
	simulateHeavyComputation(req.Iterations)

	// Calculate statistics
	sum := 0.0
	max := req.Items[0]
	min := req.Items[0]

	for _, item := range req.Items {
		sum += item
		if item > max {
			max = item
		}
		if item < min {
			min = item
		}
	}

	average := sum / float64(len(req.Items))
	duration := time.Since(start).Milliseconds()

	response := ReportResponse{
		Sum:        sum,
		Average:    average,
		Max:        max,
		Min:        min,
		Count:      len(req.Items),
		DurationMs: duration,
	}

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(response)
}

func simulateHeavyComputation(iterations int) {
	result := 0.0
	for i := 0; i < iterations; i++ {
		result += math.Sqrt(float64(i))
		result = math.Sin(result) + math.Cos(result)
	}
}
