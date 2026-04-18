import { useState, useCallback, useMemo, useEffect } from "react";
import { classLevels } from "@/data/seed";
import { useNavigate } from "react-router-dom";
import { getWeakConcepts } from "@/services/activeRecall";
import { WeakConcept } from "@/data/types";

type Level = "class" | "subject" | "topic" | "concept";

interface NavState {
  level: Level;
  classId?: string;
  subjectId?: string;
  topicId?: string;
}

export function useHierarchyNavigation() {
  const navigate = useNavigate();
  const [nav, setNav] = useState<NavState>({ level: "class" });
  const [weakConcepts, setWeakConcepts] = useState<WeakConcept[]>([]);

  useEffect(() => {
    setWeakConcepts(getWeakConcepts());
  }, []);

  const selectedClass = useMemo(
    () => classLevels.find((c) => c.id === nav.classId),
    [nav.classId]
  );
  const selectedSubject = useMemo(
    () => selectedClass?.subjects.find((s) => s.id === nav.subjectId),
    [selectedClass, nav.subjectId]
  );
  const selectedTopic = useMemo(
    () => selectedSubject?.topics.find((t) => t.id === nav.topicId),
    [selectedSubject, nav.topicId]
  );

  const goBack = useCallback(() => {
    if (nav.level === "subject") setNav({ level: "class" });
    else if (nav.level === "topic") setNav({ level: "subject", classId: nav.classId });
    else if (nav.level === "concept") setNav({ level: "topic", classId: nav.classId, subjectId: nav.subjectId });
  }, [nav]);

  const title = nav.level === "class"
    ? "Choose your Class"
    : nav.level === "subject"
      ? selectedClass?.name
      : nav.level === "topic"
        ? selectedSubject?.name
        : selectedTopic?.name;

  const subtitle = nav.level === "subject"
    ? "Select a subject"
    : nav.level === "topic"
      ? "Select a topic"
      : nav.level === "concept"
        ? "Start learning"
        : undefined;

  return {
    nav,
    setNav,
    weakConcepts,
    selectedClass,
    selectedSubject,
    selectedTopic,
    goBack,
    title,
    subtitle,
  };
}

