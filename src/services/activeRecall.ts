import { WeakConcept } from "@/data/types";

const STORAGE_KEY = "catalyst_weak_concepts";
const WEAK_THRESHOLD = 60;
const MASTERY_THRESHOLD = 80;

function load(): WeakConcept[] {
  try {
    const raw = localStorage.getItem(STORAGE_KEY);
    return raw ? JSON.parse(raw) : [];
  } catch {
    return [];
  }
}

function save(concepts: WeakConcept[]) {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(concepts));
}

/** Evaluate a concept after a session and update weak list */
export function evaluateConcept(
  conceptId: string,
  conceptName: string,
  accuracy: number,
  incorrectQuestionIds: string[]
): void {
  const list = load();
  const existing = list.find((w) => w.conceptId === conceptId);

  if (accuracy < WEAK_THRESHOLD) {
    // Mark or update as weak
    if (existing) {
      existing.accuracy = accuracy;
      existing.incorrectQuestionIds = [
        ...new Set([...existing.incorrectQuestionIds, ...incorrectQuestionIds]),
      ];
      existing.lastAttempted = Date.now();
    } else {
      list.push({
        conceptId,
        conceptName,
        accuracy,
        incorrectQuestionIds,
        lastAttempted: Date.now(),
      });
    }
  } else if (accuracy >= MASTERY_THRESHOLD && existing) {
    // Remove from weak list — user has improved
    const idx = list.indexOf(existing);
    list.splice(idx, 1);
  } else if (existing) {
    // Update accuracy but keep in list
    existing.accuracy = accuracy;
    existing.lastAttempted = Date.now();
  }

  save(list);
}

/** Get all weak concepts sorted by oldest first (spaced repetition) */
export function getWeakConcepts(): WeakConcept[] {
  return load().sort((a, b) => a.lastAttempted - b.lastAttempted);
}

/** Check if a concept is weak */
export function isConceptWeak(conceptId: string): boolean {
  return load().some((w) => w.conceptId === conceptId);
}

/** Get weak concept data */
export function getWeakConceptData(conceptId: string): WeakConcept | undefined {
  return load().find((w) => w.conceptId === conceptId);
}

/** Remove a concept from weak list */
export function removeWeakConcept(conceptId: string): void {
  const list = load().filter((w) => w.conceptId !== conceptId);
  save(list);
}
