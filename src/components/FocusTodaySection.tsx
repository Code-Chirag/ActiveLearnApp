import { Brain, Flame, PlayCircle, Sparkles } from "lucide-react";
import { motion } from "framer-motion";
import type { ReactNode } from "react";
import { SubjectFocusToday } from "@/services/api";

interface FocusTodaySectionProps {
  subjectOptions: Array<{ id: string; name: string }>;
  selectedSubjectId: string | null;
  onSelectSubject: (subjectId: string) => void;
  subjectName: string;
  focusData: SubjectFocusToday | null;
  isLoading: boolean;
  onLearnNew: () => void;
  onActiveRecall: () => void;
}

function FocusCard({
  icon,
  title,
  subtitle,
  detail,
  action,
  accent,
  onClick,
  disabled,
}: {
  icon: ReactNode;
  title: string;
  subtitle: string;
  detail: string;
  action: string;
  accent: "orange" | "amber";
  onClick: () => void;
  disabled?: boolean;
}) {
  const accentStyle =
    accent === "orange"
      ? {
          line: "bg-orange-400",
          iconWrap: "bg-orange-500/10 text-orange-500",
          pill: "bg-orange-500/10 text-orange-600 dark:text-orange-400",
        }
      : {
          line: "bg-amber-400",
          iconWrap: "bg-amber-500/10 text-amber-500",
          pill: "bg-amber-500/10 text-amber-600 dark:text-amber-400",
        };

  return (
    <motion.button
      whileHover={disabled ? {} : { y: -2 }}
      whileTap={disabled ? {} : { scale: 0.995 }}
      disabled={disabled}
      onClick={onClick}
      className={`relative w-full rounded-2xl border border-border bg-background p-3 text-left shadow-sm transition-all ${
        disabled ? "opacity-70 cursor-not-allowed" : "hover:border-primary hover:shadow-md"
      }`}
    >
      <div className={`absolute left-0 top-2 bottom-2 w-1 rounded-full ${accentStyle.line}`} />
      <div className="ml-2 flex items-center justify-between gap-3">
        <div className="flex min-w-0 items-center gap-2.5">
          <div className={`h-9 w-9 rounded-full ${accentStyle.iconWrap} flex items-center justify-center`}>
            {icon}
          </div>
          <div className="min-w-0">
            <p className="truncate text-base font-semibold text-foreground">{title}</p>
            <p className="truncate text-sm text-muted-foreground">{subtitle}</p>
          </div>
        </div>
        <span className={`shrink-0 rounded-full px-2.5 py-1 text-xs font-semibold ${accentStyle.pill}`}>
          {action}
        </span>
      </div>
      <p className="ml-11 mt-0.5 text-xs font-medium text-muted-foreground">{detail}</p>
    </motion.button>
  );
}

interface FocusTodaySectionProps {
  subjectOptions: Array<{ id: string; name: string }>;
  selectedSubjectId: string | null;
  onSelectSubject: (subjectId: string) => void;
  subjectName: string;
  focusData: SubjectFocusToday | null;
  isLoading: boolean;
  onLearnNew: () => void;
  onActiveRecall: () => void;
  srItems: any[];
  srStats: { dueToday: number; dueTomorrow: number; overdueCount: number };
  plannedChapters: Array<{ id: string; name: string; subjectName: string }>;
}

export default function FocusTodaySection({
  subjectOptions,
  selectedSubjectId,
  onSelectSubject,
  subjectName,
  focusData,
  isLoading,
  onLearnNew,
  onActiveRecall,
  srItems,
  srStats,
  plannedChapters,
}: FocusTodaySectionProps) {
  return (
    <section className="rounded-3xl border border-border bg-card p-4 shadow-sm">
      <div className="mb-3 flex items-center justify-between">
        <h3 className="text-2xl font-display font-black text-foreground">Focus Today</h3>
      </div>

      <div className="mb-3 flex flex-wrap gap-2">
        {subjectOptions.map((subject) => (
          <button
            key={subject.id}
            type="button"
            onClick={() => onSelectSubject(subject.id)}
            className={`rounded-full border px-3 py-1.5 text-xs font-semibold transition-colors ${
              subject.id === selectedSubjectId
                ? "border-primary bg-primary text-primary-foreground shadow-sm"
                : "border-border bg-card text-muted-foreground hover:border-primary hover:text-foreground"
            }`}
          >
            {subject.name}
          </button>
        ))}
      </div>

      {isLoading ? (
        <div className="space-y-2">
          <div className="h-16 animate-pulse rounded-2xl bg-muted" />
          <div className="h-16 animate-pulse rounded-2xl bg-muted" />
        </div>
      ) : (
        <div className="max-h-[320px] overflow-y-auto pr-1 space-y-2.5 scrollbar-thin scrollbar-thumb-muted-foreground/20">
          {plannedChapters.length > 0 && (
            <div className="mb-2">
              <p className="text-[10px] font-bold uppercase tracking-widest text-indigo-400 mb-2 ml-1">My Plan</p>
              {plannedChapters.map(ch => (
                 <div key={ch.id} className="rounded-xl border border-indigo-200 bg-indigo-50 px-3 py-2 text-xs text-indigo-900 font-semibold mb-1">
                   {ch.name} <span className="text-indigo-500 font-normal">({ch.subjectName})</span>
                 </div>
              ))}
            </div>
          )}
          
          {srStats.dueToday > 0 && (
             <div className="rounded-xl border border-border bg-purple-50 px-3 py-2 text-xs text-purple-900 font-semibold">
               {srStats.dueToday} reviews due today!
             </div>
          )}

          {srItems.length > 0 && (
             <FocusCard
               icon={<Brain className="h-5 w-5" />}
               title="Review Pending"
               subtitle="Spaced Repetition"
               detail={`${srItems.length} items waiting for review`}
               action="Recall"
               accent="amber"
               onClick={onActiveRecall}
             />
          )}

          <FocusCard
            icon={<Sparkles className="h-5 w-5" />}
            title={focusData?.learnNewConcept?.chapterName ?? "No new concept available"}
            subtitle="Learn new concept"
            detail={
              focusData?.learnNewConcept
                ? `New • ${focusData.learnNewConcept.minutes} min • ${focusData.learnNewConcepts.length} queued`
                : "You have already started every chapter in this subject"
            }
            action="Learn"
            accent="orange"
            disabled={!focusData?.learnNewConcept}
            onClick={onLearnNew}
          />

          <FocusCard
            icon={<Brain className="h-5 w-5" />}
            title={focusData?.activeRecall?.chapterName ?? "No active recall suggestion"}
            subtitle="Active recall"
            detail={
              focusData?.activeRecall
                ? `Mixed quiz • ${focusData.activeRecall.minutes} min • ${focusData.pendingRecallCount} pending`
                : "Once you attempt chapters, this will suggest weak areas"
            }
            action="Recall"
            accent="amber"
            disabled={!focusData?.activeRecall}
            onClick={onActiveRecall}
          />
        </div>
      )}

      <div className="mt-3 flex items-center gap-2 rounded-xl border border-border bg-muted/50 px-3 py-2 text-xs text-muted-foreground">
        <Flame className="h-3.5 w-3.5 text-orange-500" />
        <span>Tip: switch subject here to change recommendations without affecting quiz navigation cards.</span>
        <PlayCircle className="h-3.5 w-3.5 text-indigo-500" />
      </div>
    </section>
  );
}
