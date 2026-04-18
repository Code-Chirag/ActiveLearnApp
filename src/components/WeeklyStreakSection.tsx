import { useEffect, useMemo, useRef, useState } from "react";
import { AnimatePresence, motion } from "framer-motion";
import { Flame, Shield, Star } from "lucide-react";
import {
  Bar,
  BarChart,
  Cell,
  CartesianGrid,
  ResponsiveContainer,
  Tooltip,
  XAxis,
  YAxis,
} from "recharts";
import { useAuth } from "@/context/AuthContext";
import { fetchMonthlyDailyActivity } from "@/services/api";
import { getCurrentLevel, getLevelProgress, getXPThresholdForLevel } from "@/lib/leveling";

const MONTHS = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];

function getDaysInMonth(month: number): number {
  // Use year 2026 (current year)
  return new Date(2026, month + 1, 0).getDate();
}

function ChartBarShape(props: {
  fill?: string;
  x?: number;
  y?: number;
  width?: number;
  height?: number;
  payload?: { isFuture?: boolean; isToday?: boolean };
}) {
  const { fill = "#8b5cf6", x = 0, y = 0, width = 0, height = 0, payload } = props;

  if (height <= 0 || width <= 0) {
    return null;
  }

  const stemWidth = Math.max(4, Math.min(width * 0.48, 8));
  const stemX = x + (width - stemWidth) / 2;
  const capRadius = Math.max(4, Math.min(width * 0.46, 7));
  const capCenterX = x + width / 2;
  const capCenterY = y + capRadius;
  const stemY = y + capRadius * 0.9;
  const stemHeight = Math.max(2, height - capRadius * 0.9);
  const glowRadius = capRadius + 2;
  const isToday = payload?.isToday;
  const isFuture = payload?.isFuture;

  return (
    <g>
      {!isFuture && (
        <circle
          cx={capCenterX}
          cy={capCenterY}
          r={glowRadius}
          fill={isToday ? "rgba(251,146,60,0.18)" : "rgba(139,92,246,0.12)"}
        />
      )}
      <rect
        x={stemX}
        y={stemY}
        width={stemWidth}
        height={stemHeight}
        rx={stemWidth / 2}
        ry={stemWidth / 2}
        fill={fill}
      />
      <circle cx={capCenterX} cy={capCenterY} r={capRadius} fill={fill} />
      <circle
        cx={capCenterX}
        cy={capCenterY - 1.25}
        r={Math.max(1.6, capRadius * 0.42)}
        fill="rgba(255,255,255,0.34)"
      />
      <circle
        cx={capCenterX}
        cy={capCenterY}
        r={Math.max(2, capRadius - 0.8)}
        fill="transparent"
        stroke={isFuture ? "rgba(255,255,255,0.18)" : "rgba(255,255,255,0.24)"}
        strokeWidth={1}
      />
    </g>
  );
}

interface WeeklyStreakSectionProps {
  streak: number;
  totalXp: number;
  monthlyGoal?: number;
}

export default function WeeklyStreakSection({
  streak,
  totalXp,
  monthlyGoal = 1800,
}: WeeklyStreakSectionProps) {
  const { user } = useAuth();
  const today = new Date();
  const currentYear = today.getFullYear();
  const currentMonth = today.getMonth(); // 0-indexed
  const currentDay = today.getDate();

  const [selectedMonth, setSelectedMonth] = useState(currentMonth);
  const [activityMap, setActivityMap] = useState<Record<number, number>>({});
  const [celebrationLevel, setCelebrationLevel] = useState<number | null>(null);
  const previousLevelRef = useRef<number | null>(null);

  useEffect(() => {
    if (!user?.id) {
      setActivityMap({});
      return;
    }

    let cancelled = false;

    fetchMonthlyDailyActivity(user.id, currentYear, selectedMonth)
      .then((rows) => {
        if (cancelled) return;

        const mapped: Record<number, number> = {};
        for (const row of rows) {
          const date = new Date(`${row.activity_date}T00:00:00`);
          const day = date.getDate();
          mapped[day] = row.xp_earned ?? 0;
        }

        setActivityMap(mapped);
      })
      .catch((error) => {
        console.error("[WeeklyStreakSection] fetchMonthlyDailyActivity", error);
        if (!cancelled) setActivityMap({});
      });

    return () => {
      cancelled = true;
    };
  }, [user?.id, currentYear, selectedMonth]);

  useEffect(() => {
    const handleRefresh = () => {
      if (!user?.id) return;
      fetchMonthlyDailyActivity(user.id, currentYear, selectedMonth)
        .then((rows) => {
          const mapped: Record<number, number> = {};
          for (const row of rows) {
            const date = new Date(`${row.activity_date}T00:00:00`);
            const day = date.getDate();
            mapped[day] = row.xp_earned ?? 0;
          }
          setActivityMap(mapped);
        })
        .catch((error) => {
          console.error("[WeeklyStreakSection] refreshMonthlyDailyActivity", error);
        });
    };

    window.addEventListener("dashboard:refresh", handleRefresh);
    return () => window.removeEventListener("dashboard:refresh", handleRefresh);
  }, [user?.id, currentYear, selectedMonth]);

  const level = getCurrentLevel(totalXp);
  const nextLevelThreshold = getXPThresholdForLevel(level);
  const progressPercent =
    nextLevelThreshold > 0
      ? Math.min(100, Math.round((totalXp / nextLevelThreshold) * 100))
      : 0;

  useEffect(() => {
    if (previousLevelRef.current === null) {
      previousLevelRef.current = level;
      return;
    }

    if (level > previousLevelRef.current) {
      setCelebrationLevel(level);
    }

    previousLevelRef.current = level;
  }, [level]);

  useEffect(() => {
    if (celebrationLevel === null) return;

    const timer = window.setTimeout(() => {
      setCelebrationLevel(null);
    }, 3200);

    return () => window.clearTimeout(timer);
  }, [celebrationLevel]);

  const daysInMonth = getDaysInMonth(selectedMonth);
  const dailyPoints = useMemo(
    () =>
      Array.from({ length: daysInMonth }, (_, i) => {
        const day = i + 1;
        const isFuture =
          selectedMonth > currentMonth ||
          (selectedMonth === currentMonth && day > currentDay);
        const xp = isFuture ? 0 : activityMap[day] ?? 0;

        return {
          day: String(day),
          xp,
          isFuture,
          isToday: selectedMonth === currentMonth && day === currentDay,
        };
      }),
    [activityMap, currentDay, currentMonth, daysInMonth, selectedMonth]
  );

  // Show every 5th day label so X-axis isn't crowded (1, 5, 10, 15 …)
  const xAxisInterval = 4;
  const activeDays = dailyPoints.filter((point) => point.xp > 0).length;
  const bestDay = dailyPoints.reduce(
    (best, point) => (point.xp > best.xp ? point : best),
    dailyPoints[0],
  );
  const selectedMonthXp = dailyPoints.reduce((sum, point) => sum + point.xp, 0);
  const avgDayXp = activeDays > 0 ? Math.round(selectedMonthXp / activeDays) : 0;
  const consistencyPercent = Math.round((activeDays / daysInMonth) * 100);

  return (
    <section className="rounded-3xl border border-orange-100/80 bg-gradient-to-br from-[#fcf9ff] via-[#f8f3ff] to-[#f4efff] p-4 shadow-[0_12px_32px_rgba(76,29,149,0.12)] sm:p-5">
      {/* Header */}
      <div className="flex items-center justify-between gap-3">
        <div className="flex items-center gap-2.5">
          <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-[#8a69ff] to-[#b69dff] shadow-[0_8px_16px_rgba(124,58,237,0.25)]">
            <Shield className="h-4 w-4 text-white" />
          </div>
          <p className="text-lg font-semibold text-slate-700">
            {streak} Day Streak
          </p>
        </div>
      </div>

      {/* Level / XP card */}
      <div className="relative mt-3 rounded-2xl border border-orange-100 bg-white/70 p-3.5 shadow-[inset_0_1px_0_rgba(255,255,255,0.9),0_8px_18px_rgba(15,23,42,0.06)]">
        <AnimatePresence>
          {celebrationLevel !== null ? (
            <motion.div
              initial={{ opacity: 0, y: -10, scale: 0.96 }}
              animate={{ opacity: 1, y: 0, scale: 1 }}
              exit={{ opacity: 0, y: -10, scale: 0.98 }}
              transition={{ duration: 0.28 }}
              className="pointer-events-none absolute inset-x-3 top-3 z-10 overflow-hidden rounded-2xl border border-amber-200/80 bg-[linear-gradient(135deg,rgba(255,247,237,0.98),rgba(254,240,138,0.78)_42%,rgba(255,255,255,0.96))] px-4 py-3 shadow-[0_18px_36px_rgba(251,146,60,0.18)]"
            >
              <div className="absolute inset-0 opacity-80">
                {[0, 1, 2, 3, 4].map((index) => (
                  <motion.span
                    key={index}
                    className="absolute text-amber-400"
                    style={{
                      left: `${12 + index * 18}%`,
                      top: index % 2 === 0 ? "18%" : "54%",
                    }}
                    animate={{
                      y: [10, -18, -34],
                      opacity: [0, 1, 0],
                      rotate: [0, 18, -12],
                      scale: [0.7, 1, 0.8],
                    }}
                    transition={{
                      duration: 1.4,
                      repeat: 1,
                      delay: index * 0.1,
                    }}
                  >
                    ✦
                  </motion.span>
                ))}
              </div>
              <div className="relative flex items-center justify-between gap-3">
                <div>
                  <p className="text-[11px] font-bold uppercase tracking-[0.24em] text-amber-600">
                    Level Up
                  </p>
                  <p className="mt-1 text-sm font-semibold text-slate-800">
                    Congratulations, Level {celebrationLevel} unlocked.
                  </p>
                  <p className="mt-1 text-xs text-slate-600">
                    Level {celebrationLevel - 1} complete at {totalXp} XP.
                  </p>
                </div>
                <motion.div
                  animate={{ scale: [0.92, 1.12, 1] }}
                  transition={{ duration: 0.8, repeat: 1 }}
                  className="flex h-10 w-10 items-center justify-center rounded-full bg-gradient-to-br from-amber-400 to-orange-500 text-white shadow-[0_10px_22px_rgba(251,146,60,0.28)]"
                >
                  <Star className="h-5 w-5 fill-white" />
                </motion.div>
              </div>
            </motion.div>
          ) : null}
        </AnimatePresence>
        <div className="flex items-center justify-between gap-2">
          <div className="flex items-center gap-2 text-slate-700">
            <Flame className="h-4 w-4 text-orange-500" />
            <p className="text-xl font-semibold leading-none">
              Level {level}, <span className="text-orange-500">{totalXp} XP</span>
            </p>
          </div>
          <div className="flex items-center gap-1 text-amber-400">
            <Star className="h-3.5 w-3.5 fill-amber-400" />
            <span className="tracking-[0.18em] text-slate-300">IIIII</span>
          </div>
        </div>

        <div className="mt-3 h-1.5 w-full overflow-hidden rounded-full bg-slate-200">
          <div
            className="h-full rounded-full bg-gradient-to-r from-orange-400 via-amber-400 to-sky-400"
            style={{ width: `${progressPercent}%` }}
          />
        </div>

        <p className="mt-2 text-base text-slate-500">
          Level {level} Progress:{" "}
          <span className="font-semibold text-slate-700">{totalXp}</span> / {nextLevelThreshold} XP
        </p>
      </div>

      {/* Chart card */}
      <div className="mt-4 overflow-hidden rounded-[28px] border border-violet-100/80 bg-[radial-gradient(circle_at_top_left,_rgba(251,146,60,0.18),_transparent_24%),radial-gradient(circle_at_top_right,_rgba(96,165,250,0.16),_transparent_24%),linear-gradient(180deg,rgba(255,255,255,0.92),rgba(246,243,255,0.94))] p-3 shadow-[inset_0_1px_0_rgba(255,255,255,0.95),0_18px_34px_rgba(76,29,149,0.08)]">
        {/* Chart header + month selector */}
        <div className="mb-3 flex items-start justify-between gap-3">
          <div>
            <p className="text-[11px] font-semibold uppercase tracking-[0.28em] text-violet-400">
              Daily Activity
            </p>
            <p className="mt-1 text-base font-semibold text-slate-700">
              {MONTHS[selectedMonth]} learning graph
            </p>
            <p className="mt-1 text-sm text-slate-500">
              Averaging <span className="font-semibold text-violet-600">{avgDayXp} XP</span> on active days this month.
            </p>
          </div>
          <div className="rounded-full border border-violet-100 bg-white/90 px-3 py-1 text-xs font-semibold text-violet-500 shadow-sm">
            {daysInMonth} days
          </div>
        </div>

        {/* Month pill selector */}
        <div className="mb-4 flex gap-1.5 overflow-x-auto pb-1 scrollbar-hide">
          {MONTHS.map((m, idx) => {
            const isSelected = idx === selectedMonth;
            const isFutureMonth = idx > currentMonth;
            return (
              <button
                key={m}
                onClick={() => setSelectedMonth(idx)}
                disabled={isFutureMonth}
                className={[
                  "flex-shrink-0 rounded-full border px-3 py-1.5 text-xs font-semibold transition-all duration-200",
                  isSelected
                    ? "border-transparent bg-gradient-to-r from-[#7c3aed] via-[#8b5cf6] to-[#2563eb] text-white shadow-[0_10px_18px_rgba(109,40,217,0.25)]"
                    : isFutureMonth
                    ? "border-slate-200 bg-slate-100 text-slate-300 cursor-not-allowed"
                    : "border-white/90 bg-white/90 text-slate-500 hover:border-violet-200 hover:bg-violet-50 hover:text-violet-600",
                ].join(" ")}
              >
                {m}
              </button>
            );
          })}
        </div>

        {/* Bar chart — every day of selected month */}
        <div className="rounded-[24px] border border-white/80 bg-[linear-gradient(180deg,rgba(255,255,255,0.97),rgba(244,241,255,0.92))] p-3 shadow-[inset_0_1px_0_rgba(255,255,255,0.95)]">
          <div className="mb-2 flex items-center justify-between">
            <p className="text-xs font-semibold uppercase tracking-[0.18em] text-slate-400">
              Every day of {MONTHS[selectedMonth]}
            </p>
            <p className="text-xs font-medium text-slate-400">
              Peak: {MONTHS[selectedMonth]} {bestDay.day}
            </p>
          </div>

          <div className="mb-3 flex items-center justify-between gap-3 rounded-2xl border border-violet-100/70 bg-white/75 px-3 py-2 text-[11px] font-medium text-slate-400">
            <div className="flex items-center gap-4">
            <div className="flex items-center gap-1.5">
              <span className="h-2.5 w-2.5 rounded-full bg-violet-500" />
              Logged XP
            </div>
            <div className="flex items-center gap-1.5">
              <span className="h-2.5 w-2.5 rounded-full bg-slate-300" />
              Future day
            </div>
            </div>
            <span className="text-violet-500">Hover bars for details</span>
          </div>

        <div className="h-44 w-full">
          <ResponsiveContainer width="100%" height="100%">
            <BarChart data={dailyPoints} margin={{ top: 6, right: 2, left: -22, bottom: 0 }}>
              <defs>
                <linearGradient id="dailyXpBar" x1="0" y1="0" x2="0" y2="1">
                  <stop offset="0%" stopColor="#5b21b6" stopOpacity={1} />
                  <stop offset="48%" stopColor="#7c3aed" stopOpacity={0.98} />
                  <stop offset="100%" stopColor="#a78bfa" stopOpacity={0.95} />
                </linearGradient>
                <linearGradient id="todayXpBar" x1="0" y1="0" x2="0" y2="1">
                  <stop offset="0%" stopColor="#ea580c" stopOpacity={1} />
                  <stop offset="52%" stopColor="#f97316" stopOpacity={0.98} />
                  <stop offset="100%" stopColor="#fb7185" stopOpacity={0.96} />
                </linearGradient>
                <linearGradient id="futureXpBar" x1="0" y1="0" x2="0" y2="1">
                  <stop offset="0%" stopColor="#cbd5e1" stopOpacity={0.95} />
                  <stop offset="100%" stopColor="#e2e8f0" stopOpacity={0.85} />
                </linearGradient>
              </defs>

              <CartesianGrid strokeDasharray="4 4" stroke="#ece7ff" vertical={false} />
              <XAxis
                dataKey="day"
                tickLine={false}
                axisLine={false}
                interval={xAxisInterval}
                tick={{ fontSize: 10, fill: "#94a3b8", fontWeight: 700 }}
                tickMargin={10}
              />
              <YAxis hide domain={[0, "dataMax + 15"]} />
              <Tooltip
                cursor={{ fill: "rgba(167,139,250,0.08)" }}
                contentStyle={{
                  borderRadius: 16,
                  border: "1px solid #ede9fe",
                  backgroundColor: "rgba(255,255,255,0.97)",
                  boxShadow: "0 18px 30px rgba(76,29,149,0.12)",
                  fontSize: 12,
                  fontWeight: 600,
                  color: "#475569",
                }}
                formatter={(value: number) =>
                  value > 0 ? [`${value} XP`, "XP Earned"] : ["No data yet", ""]
                }
                labelFormatter={(label) => `${MONTHS[selectedMonth]} ${label}`}
              />

              <Bar
                dataKey="xp"
                shape={<ChartBarShape />}
                barSize={14}
                background={{ fill: "rgba(226,232,240,0.34)", radius: 999 }}
              >
                {dailyPoints.map((point) => {
                  let fill = "url(#dailyXpBar)";

                  if (point.isFuture) {
                    fill = "url(#futureXpBar)";
                  } else if (point.isToday) {
                    fill = "url(#todayXpBar)";
                  }

                  return (
                    <Cell
                      key={`${point.day}-${fill}`}
                      fill={fill}
                      stroke={point.isToday ? "#fdba74" : "transparent"}
                      strokeWidth={point.isToday ? 1.5 : 0}
                    />
                  );
                })}
              </Bar>
            </BarChart>
          </ResponsiveContainer>
        </div>

          <div className="mt-3 flex flex-wrap items-center gap-2">
            <span className="rounded-full bg-violet-50 px-3 py-1 text-xs font-semibold text-violet-600">
              Best day: {MONTHS[selectedMonth]} {bestDay.day}
            </span>
            <span className="rounded-full bg-amber-50 px-3 py-1 text-xs font-semibold text-amber-600">
              {avgDayXp} XP average
            </span>
            <span className="rounded-full bg-emerald-50 px-3 py-1 text-xs font-semibold text-emerald-600">
              {activeDays} active days
            </span>
          </div>
        </div>
      </div>
    </section>
  );
}
