export interface Note {
  id: number;
  title: string;
  content: string;
  tags: string[];
}

export interface Stats {
  total_notes: number;
  notes_per_tag: Record<string, number>;
}
