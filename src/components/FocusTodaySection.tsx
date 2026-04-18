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
          iconWrap: "bg-orange-50 text-orange-500",
          pill: "bg-orange-100 text-orange-700",
        }
      : {
          line: "bg-amber-300",
          iconWrap: "bg-amber-50 text-amber-500",
          pill: "bg-amber-100 text-amber-700",
        };

  return (
    <motion.button
      whileHover={disabled ? {} : { y: -2 }}
      whileTap={disabled ? {} : { scale: 0.995 }}
      disabled={disabled}
      onClick={onClick}
      className={`relative w-full rounded-2xl border border-slate-200 bg-white/85 p-3 text-left shadow-sm transition-all ${
        disabled ? "opacity-70 cursor-not-allowed" : "hover:border-indigo-200 hover:shadow-md"
      }`}
    >
      <div className={`absolute left-0 top-2 bottom-2 w-1 rounded-full ${accentStyle.line}`} />
      <div className="ml-2 flex items-center justify-between gap-3">
        <div className="flex min-w-0 items-center gap-2.5">
          <div className={`h-9 w-9 rounded-full ${accentStyle.iconWrap} flex items-center justify-center`}>
            {icon}
          </div>
          <div className="min-w-0">
            <p className="truncate text-base font-semibold text-slate-700">{title}</p>
            <p className="truncate text-sm text-slate-500">{subtitle}</p>
          </div>
        </div>
        <span className={`shrink-0 rounded-full px-2.5 py-1 text-xs font-semibold ${accentStyle.pill}`}>
          {action}
        </span>
      </div>
      <p className="ml-11 mt-0.5 text-xs font-medium text-slate-400">{detail}</p>
    </motion.button>
  );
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
}: FocusTodaySectionProps) {
  return (
    <section className="rounded-3xl border border-indigo-100/80 bg-[linear-gradient(180deg,rgba(255,255,255,0.94),rgba(248,244,255,0.92))] p-4 shadow-[0_14px_36px_rgba(99,102,241,0.1)]">
      <div className="mb-3 flex items-center justify-between">
        <h3 className="text-2xl font-display font-black text-slate-800">Focus Today</h3>
        <span className="rounded-full bg-indigo-100 px-2.5 py-1 text-xs font-semibold text-indigo-700">
          {subjectName}
        </span>
      </div>

      <div className="mb-3 flex flex-wrap gap-2">
        {subjectOptions.map((subject) => (
          <button
            key={subject.id}
            type="button"
            onClick={() => onSelectSubject(subject.id)}
            className={`rounded-full border px-3 py-1.5 text-xs font-semibold transition-colors ${
              subject.id === selectedSubjectId
                ? "border-indigo-300 bg-indigo-600 text-white shadow-sm"
                : "border-slate-200 bg-white text-slate-600 hover:border-indigo-200 hover:text-indigo-700"
            }`}
          >
            {subject.name}
          </button>
        ))}
      </div>

      {isLoading ? (
        <div className="space-y-2">
          <div className="h-16 animate-pulse rounded-2xl bg-slate-100" />
          <div className="h-16 animate-pulse rounded-2xl bg-slate-100" />
        </div>
      ) : (
        <div className="space-y-2.5">
          <div className="rounded-xl border border-indigo-100 bg-indigo-50/75 px-3 py-2 text-xs text-indigo-700">
            <span className="font-semibold">Plan:</span>{" "}
            Goal {focusData?.dailyGoal ?? 3}/day • New {focusData?.newTargetCount ?? 1} • Recall {focusData?.recallTargetCount ?? 1}
            {typeof focusData?.pendingRecallCount === "number" ? ` • ${focusData.pendingRecallCount} recall pending` : ""}
          </div>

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

      <div className="mt-3 flex items-center gap-2 rounded-xl border border-slate-100 bg-slate-50 px-3 py-2 text-xs text-slate-500">
        <Flame className="h-3.5 w-3.5 text-orange-500" />
        <span>Tip: switch subject here to change recommendations without affecting quiz navigation cards.</span>
        <PlayCircle className="h-3.5 w-3.5 text-indigo-500" />
      </div>
    </section>
  );
}
