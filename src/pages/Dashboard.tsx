import { useState, useCallback, useMemo } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { ArrowLeft } from "lucide-react";
import { classLevels } from "@/data/seed";
import { ClassLevel, Subject, Topic, Concept } from "@/data/types";
import TopBar from "@/components/TopBar";
import HierarchyCard from "@/components/HierarchyCard";
import { useNavigate } from "react-router-dom";

type Level = "class" | "subject" | "topic" | "concept";

interface NavState {
  level: Level;
  classId?: string;
  subjectId?: string;
  topicId?: string;
}

export default function Dashboard() {
  const navigate = useNavigate();
  const [nav, setNav] = useState<NavState>({ level: "class" });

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

  return (
    <div className="min-h-svh bg-background flex flex-col">
      <TopBar xp={0} streak={0} />

      <div className="flex-1 flex flex-col p-4 max-w-lg mx-auto w-full">
        {/* Header */}
        <div className="flex items-center gap-3 mb-6">
          {nav.level !== "class" && (
            <button onClick={goBack} className="p-2 -ml-2 rounded-lg hover:bg-muted">
              <ArrowLeft className="w-5 h-5 text-foreground" />
            </button>
          )}
          <div>
            <h1 className="text-2xl font-display font-bold text-foreground">{title}</h1>
            {subtitle && <p className="text-sm text-muted-foreground">{subtitle}</p>}
          </div>
        </div>

        {/* Content */}
        <AnimatePresence mode="wait">
          <motion.div
            key={nav.level + (nav.classId || "") + (nav.subjectId || "") + (nav.topicId || "")}
            initial={{ opacity: 0, x: 20 }}
            animate={{ opacity: 1, x: 0 }}
            exit={{ opacity: 0, x: -20 }}
            transition={{ duration: 0.25 }}
            className="space-y-3"
          >
            {nav.level === "class" &&
              classLevels.map((cl, i) => (
                <HierarchyCard
                  key={cl.id}
                  icon="📚"
                  title={cl.name}
                  subtitle={`${cl.subjects.length} subjects`}
                  index={i}
                  onClick={() => setNav({ level: "subject", classId: cl.id })}
                />
              ))}

            {nav.level === "subject" &&
              selectedClass?.subjects.map((sub, i) => (
                <HierarchyCard
                  key={sub.id}
                  icon={sub.icon}
                  title={sub.name}
                  subtitle={`${sub.topics.length} topics`}
                  index={i}
                  onClick={() => setNav({ level: "topic", classId: nav.classId, subjectId: sub.id })}
                />
              ))}

            {nav.level === "topic" &&
              selectedSubject?.topics.map((topic, i) => (
                <HierarchyCard
                  key={topic.id}
                  title={topic.name}
                  subtitle={`${topic.concepts.length} concepts`}
                  index={i}
                  onClick={() =>
                    setNav({ level: "concept", classId: nav.classId, subjectId: nav.subjectId, topicId: topic.id })
                  }
                />
              ))}

            {nav.level === "concept" &&
              selectedTopic?.concepts.map((concept, i) => (
                <HierarchyCard
                  key={concept.id}
                  title={concept.name}
                  subtitle={concept.description}
                  index={i}
                  variant="concept"
                  mastered={concept.mastered}
                  onClick={() => navigate(`/learn/${concept.id}`)}
                />
              ))}
          </motion.div>
        </AnimatePresence>
      </div>
    </div>
  );
}
