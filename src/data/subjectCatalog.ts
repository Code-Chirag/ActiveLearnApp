import { classLevels } from "./seed";
import type { ClassLevel, Concept, Subject, Topic } from "./types";

export interface SubjectChapter {
  concept: Concept;
  group: Topic;
  chapterNumber: number;
}

function getFallbackClassLevel(): ClassLevel {
  return (
    classLevels.find((classLevel) => classLevel.id === "class-11") ||
    classLevels[0]
  );
}

export function getClassLevelById(classId?: string): ClassLevel {
  return (
    classLevels.find((classLevel) => classLevel.id === classId) ||
    getFallbackClassLevel()
  );
}

export function getSubjectById(
  subjectId: string,
  classId?: string
): Subject | null {
  const selectedClass = getClassLevelById(classId);
  return (
    selectedClass.subjects.find((subject) => subject.id === subjectId) || null
  );
}

export function getSubjectChapters(
  subjectId: string,
  classId?: string
): SubjectChapter[] {
  const subject = getSubjectById(subjectId, classId);

  if (!subject) {
    return [];
  }

  return subject.topics.flatMap((group) =>
    group.concepts.map((concept, index) => ({
      concept,
      group,
      chapterNumber: index + 1,
    }))
  );
}

export function findConceptBySubject(
  subjectId: string,
  conceptId: string,
  classId?: string
): SubjectChapter | null {
  return (
    getSubjectChapters(subjectId, classId).find(
      (chapter) => chapter.concept.id === conceptId
    ) || null
  );
}
