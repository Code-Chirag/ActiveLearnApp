import { motion } from "framer-motion";
import { useEffect, useMemo, useState } from "react";

import ContinueCard from "@/components/ContinueCard";
import SubjectCard from "@/components/SubjectCard";
import FocusTodaySection from "@/components/FocusTodaySection";
import WeeklyStreakSection from "../components/WeeklyStreakSection";
import BottomNav from "@/components/BottomNav";
import { useDashboardData } from "@/hooks/useDashboardDataWithDB";
import { useNavigate } from "react-router-dom";
import { useAuth } from "@/context/AuthContext";
import { fetchSubjectFocusToday, SubjectFocusToday } from "@/services/api";

const DAILY_TOPIC_GOAL = 3;

export default function Dashboard() {
  const navigate = useNavigate();
  const { user } = useAuth();
  const [focusSubjectSlug, setFocusSubjectSlug] = useState<string | null>(null);
  const [focusData, setFocusData] = useState<SubjectFocusToday | null>(null);
  const [isFocusLoading, setIsFocusLoading] = useState(false);
  const { streak, totalXp, lastConceptData, subjects } = useDashboardData();

  const allSubjects = subjects ?? [];

  useEffect(() => {
    if (!allSubjects.length) {
      setFocusSubjectSlug(null);
      setFocusData(null);
      return;
    }

    if (!focusSubjectSlug || !allSubjects.some((s) => s.id === focusSubjectSlug)) {
      setFocusSubjectSlug(allSubjects[0].id);
    }
  }, [allSubjects, focusSubjectSlug]);

  useEffect(() => {
    if (!user?.id || !focusSubjectSlug) {
      setFocusData(null);
      return;
    }

    let cancelled = false;
    setIsFocusLoading(true);

    fetchSubjectFocusToday(user.id, focusSubjectSlug, {
      dailyGoal: DAILY_TOPIC_GOAL,
      activeSubjectsCount: allSubjects.length,
    })
      .then((result) => {
        if (!cancelled) setFocusData(result);
      })
      .catch((error) => {
        console.error("[Dashboard] fetchSubjectFocusToday", error);
        if (!cancelled) setFocusData(null);
      })
      .finally(() => {
        if (!cancelled) setIsFocusLoading(false);
      });

    return () => {
      cancelled = true;
    };
  }, [user?.id, focusSubjectSlug, allSubjects.length]);

  const selectedSubjectName = useMemo(() => {
    if (!focusSubjectSlug) return "Subject";
    return allSubjects.find((subject) => subject.id === focusSubjectSlug)?.name ?? "Subject";
  }, [allSubjects, focusSubjectSlug]);

  const handleContinue = () => { /* track event */ };

  const handleSubjectClick = (subjectSlug: string) => {
    navigate(`/learn/subject/${subjectSlug}?mode=quiz`);
  };

  const handleLearnNew = () => {
    if (!focusData?.learnNewConcept) return;
    navigate(`/learn/${focusData.subjectSlug}/${focusData.learnNewConcept.chapterSlug}/content`, {
      state: {
        intent: "learn-new",
        chapterId: focusData.learnNewConcept.chapterId,
      },
    });
  };

  const handleActiveRecall = () => {
    if (!focusData?.activeRecall) return;
    navigate(`/learn/${focusData.subjectSlug}/${focusData.activeRecall.chapterSlug}/quiz`, {
      state: {
        intent: "active-recall",
        chapterId: focusData.activeRecall.chapterId,
      },
    });
  };

  return (
    <div className="min-h-svh bg-gradient-to-b from-indigo-50 via-purple-50 to-pink-50 flex flex-col relative pb-[100px]">

      <div className="flex-1 flex flex-col px-4 py-6 w-full max-w-5xl mx-auto space-y-6 lg:px-6 lg:py-8">

        {/* Continue Learning — only renders when there is an active session */}
        {lastConceptData ? (
          <div className="mt-2 mb-2">
            <ContinueCard
              topicId={lastConceptData.id}
              conceptName={lastConceptData.name}
              subjectPath={lastConceptData.path}
              progress={lastConceptData.progress}
              onContinue={handleContinue}
            />
          </div>
        ) : null}

        {/* Subjects */}
        <motion.div
          initial={{ opacity: 0, y: 14 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.1, duration: 0.35 }}
        >
          <FocusTodaySection
            subjectOptions={allSubjects.map((subject) => ({ id: subject.id, name: subject.name }))}
            selectedSubjectId={focusSubjectSlug}
            onSelectSubject={setFocusSubjectSlug}
            subjectName={selectedSubjectName}
            focusData={focusData}
            isLoading={isFocusLoading}
            onLearnNew={handleLearnNew}
            onActiveRecall={handleActiveRecall}
          />
        </motion.div>

        {/* Subjects */}
        <div>
          <div className="flex items-center justify-between mb-4">
            <motion.h2
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              className="text-2xl sm:text-3xl font-display font-black flex items-center gap-2 sm:gap-3 bg-gradient-to-r from-indigo-900 to-purple-900 bg-clip-text text-transparent drop-shadow-xl"
            >
              Your Subjects
              <span className="text-xs bg-gradient-to-r from-indigo-500 to-purple-500 text-white px-2.5 py-1 sm:px-3 sm:py-1.5 rounded-full font-mono font-bold shadow-lg">
                Class 11
              </span>
            </motion.h2>
          </div>

          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            className="overflow-x-auto overflow-y-hidden pb-2 [scrollbar-width:none]"
            style={{
              WebkitOverflowScrolling: "touch",
              scrollBehavior: "smooth",
              msOverflowStyle: "none",
            }}
          >
            <div className="flex w-max gap-4 md:gap-4.5 xl:gap-5 pr-3 md:pr-4">
              {allSubjects.map((subject, i) => (
                <motion.div
                  key={subject.id}
                  initial={{ opacity: 0, x: 20 }}
                  animate={{ opacity: 1, x: 0 }}
                  transition={{ delay: i * 0.08 }}
                  className="flex-shrink-0 w-48 md:w-[15.5rem] xl:w-64"
                >
                  <SubjectCard
                    {...subject}
                    onClick={() => handleSubjectClick(subject.id)}
                    index={i}
                  />
                </motion.div>
              ))}
            </div>
          </motion.div>
        </div>

        <motion.div
          initial={{ opacity: 0, y: 14 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.15, duration: 0.35 }}
        >
          <WeeklyStreakSection streak={streak} totalXp={totalXp} />
        </motion.div>

      </div>

      <BottomNav />
    </div>
  );
}
