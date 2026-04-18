import { motion } from "framer-motion";

interface SubjectCardProps {
  name: string;
  icon: string;
  className?: string;
  xp?: number | null;
  completionPercent?: number | null;
  onClick: () => void;
  index: number;
}

const subjectStyles: Record<
  string,
  {
    card: string;
    border: string;
    ring: string;
    ringTrack: string;
    ringCenter: string;
    pillBg: string;
    textMain: string;
    textMuted: string;
    footerBg: string;
    footerText: string;
  }
> = {
  Chemistry: {
    card: "#dff1e6",
    border: "#c8e4d2",
    ring: "#76b388",
    ringTrack: "#bcdcc8",
    ringCenter: "#5f8f74",
    pillBg: "#f1f7f3",
    textMain: "#4f725d",
    textMuted: "#7a9a87",
    footerBg: "#eef7f2",
    footerText: "#6ea985",
  },
  Physics: {
    card: "#f7e6d3",
    border: "#edd3b8",
    ring: "#d39a54",
    ringTrack: "#e8c8a3",
    ringCenter: "#b87a35",
    pillBg: "#fbf1e6",
    textMain: "#8c673f",
    textMuted: "#ab8760",
    footerBg: "#fcf1e7",
    footerText: "#c89458",
  },
  Biology: {
    card: "#e2f3dc",
    border: "#cfe8c5",
    ring: "#68ad5d",
    ringTrack: "#bfe0b4",
    ringCenter: "#4f8a47",
    pillBg: "#eff8eb",
    textMain: "#4f7448",
    textMuted: "#73936b",
    footerBg: "#edf8e8",
    footerText: "#629958",
  },
  Mathematics: {
    card: "#e6def7",
    border: "#d7caf1",
    ring: "#7a5cc7",
    ringTrack: "#c8bae8",
    ringCenter: "#5a3ea6",
    pillBg: "#f1ebfb",
    textMain: "#5d4a95",
    textMuted: "#7f70ae",
    footerBg: "#f4effd",
    footerText: "#735fba",
  },
  English: {
    card: "#deebf9",
    border: "#ccdef3",
    ring: "#5a97d7",
    ringTrack: "#b9d3ee",
    ringCenter: "#3f78b5",
    pillBg: "#edf4fd",
    textMain: "#4d739c",
    textMuted: "#7494b8",
    footerBg: "#edf5fe",
    footerText: "#5f91c3",
  },
  "Physical Education": {
    card: "#e4f3ee",
    border: "#cfe7df",
    ring: "#4fa88d",
    ringTrack: "#b9ddd0",
    ringCenter: "#3b866f",
    pillBg: "#eef8f4",
    textMain: "#3f6f61",
    textMuted: "#699787",
    footerBg: "#edf8f3",
    footerText: "#4d9b84",
  },
  "Computer Programming": {
    card: "#e8ebf8",
    border: "#d6dcf0",
    ring: "#6b78c9",
    ringTrack: "#c2caea",
    ringCenter: "#4f5ca8",
    pillBg: "#f1f4fd",
    textMain: "#4b5c95",
    textMuted: "#7381b1",
    footerBg: "#eef2fc",
    footerText: "#6171b4",
  },
};

export default function SubjectCard({
  name,
  icon,
  className = "",
  xp,
  completionPercent,
  onClick,
  index,
}: SubjectCardProps) {
  const style = subjectStyles[name] || subjectStyles.English;
  const safePercent =
    typeof completionPercent === "number" && Number.isFinite(completionPercent)
      ? completionPercent
      : 0;
  const clampedPercent = Math.max(0, Math.min(100, safePercent));
  const hasProgress = clampedPercent > 0;
  const status = !hasProgress
    ? "Not Started"
    : clampedPercent < 33
      ? "Weak"
      : clampedPercent > 90
        ? "Strong"
        : "Medium";
  const safeXp = typeof xp === "number" && Number.isFinite(xp) ? Math.max(0, Math.round(xp)) : 0;

  return (
    <motion.button
      initial={{ opacity: 0, scale: 0.95 }}
      animate={{ opacity: 1, scale: 1 }}
      transition={{ delay: index * 0.1, duration: 0.4 }}
      onClick={onClick}
      className={`group relative flex h-[170px] w-full min-w-0 flex-col justify-between overflow-hidden rounded-2xl border p-3 shadow-[0_10px_20px_rgba(15,23,42,0.08)] transition-all duration-300 sm:p-3.5 ${className}`}
      style={{
        backgroundColor: style.card,
        borderColor: style.border,
        boxShadow:
          "0 16px 26px rgba(15,23,42,0.14), 0 5px 10px rgba(15,23,42,0.1), inset 0 1px 0 rgba(255,255,255,0.8), inset 0 -6px 12px rgba(15,23,42,0.06)",
      }}
      whileHover={{ scale: 1.025, y: -4 }}
    >
      <div
        className="pointer-events-none absolute inset-0"
        style={{
          background:
            "linear-gradient(160deg, rgba(255,255,255,0.55) 0%, rgba(255,255,255,0.16) 35%, rgba(255,255,255,0.02) 100%)",
        }}
      />
      <div
        className="pointer-events-none absolute inset-x-2 top-1 h-5 rounded-full"
        style={{ background: "rgba(255,255,255,0.55)", filter: "blur(4px)" }}
      />

      <div className="relative z-10 flex h-full flex-col justify-between">
        <div className="flex items-start gap-2 sm:gap-2.5">
          <div
            className="h-10 w-10 sm:h-12 sm:w-12 shrink-0 rounded-full p-[3px]"
            style={{
              background: `conic-gradient(${style.ring} ${clampedPercent * 3.6}deg, ${style.ringTrack} ${clampedPercent * 3.6}deg)`,
              boxShadow:
                "0 2px 4px rgba(15,23,42,0.12), inset 0 1px 0 rgba(255,255,255,0.8)",
            }}
          >
            <div
              className="h-full w-full rounded-full flex items-center justify-center text-[22px] font-black border-2"
              style={{
                backgroundColor: style.ringCenter,
                color: "#ffffff",
                borderColor: "rgba(255,255,255,0.95)",
                boxShadow:
                  "inset 0 1px 2px rgba(255,255,255,0.35), inset 0 -2px 4px rgba(15,23,42,0.18), 0 0 0 1px rgba(255,255,255,0.45)",
              }}
            >
              <span className="text-sm leading-none">{clampedPercent}%</span>
            </div>
          </div>
          <div className="min-w-0 text-left pt-0.5">
            <h3 className="text-lg sm:text-xl md:text-2xl leading-[1.05] font-semibold tracking-tight break-words whitespace-normal" style={{ color: style.textMain }}>
              {name}
            </h3>
            <p className="mt-1 text-sm sm:text-base font-medium" style={{ color: style.textMuted }}>
              {safeXp} XP
            </p>
          </div>
        </div>

        <div className="flex flex-col gap-2">
          <div
            className="h-7 w-full rounded-md border px-2.5 flex items-center gap-1.5 text-sm font-medium"
            style={{ backgroundColor: style.pillBg, borderColor: style.border, color: style.textMuted }}
          >
            <span className="text-xs">
              {!hasProgress ? "⚪" : status === "Weak" ? "🟠" : status === "Strong" ? "🟢" : "🟡"}
            </span>
            <span>{status}</span>
          </div>
          <div
            className="h-7 w-full rounded-full border px-2.5 flex items-center justify-between text-sm"
            style={{ backgroundColor: style.footerBg, borderColor: style.border, color: style.footerText }}
          >
            <span className="font-medium">{clampedPercent}% mastery</span>
            <span className="flex items-center gap-1.5 text-[10px]">
              <span>▼</span>
              <span>{icon}</span>
              <span>◔</span>
            </span>
          </div>
        </div>
      </div>
    </motion.button>
  );
}

