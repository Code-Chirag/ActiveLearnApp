import { motion } from "framer-motion";
import { useDashboardData } from "@/hooks/useDashboardData";
import { Zap, Flame, Target, CheckCircle2, AlertCircle } from "lucide-react";

export default function Progress() {
  const { streak, totalXp, masteryPercent } = useDashboardData();

  const completedConcepts = [
    { name: "Periodic Table", accuracy: 92, xp: 50 },
    { name: "Chemical Bonding", accuracy: 78, xp: 35 },
    { name: "Newton's Laws", accuracy: 88, xp: 45 },
  ];

  const weakConcepts = [
    { name: "Limits & Continuity", accuracy: 55, xp: 20 },
    { name: "Hydrocarbons", accuracy: 62, xp: 15 },
  ];

  return (
    <div className="min-h-svh bg-gradient-to-b from-slate-50 via-blue-50 to-indigo-100 flex flex-col p-6 pb-24">
      <motion.h1 
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        className="text-4xl font-display font-black text-center mb-12 bg-gradient-to-r from-gray-900 to-slate-800 bg-clip-text text-transparent drop-shadow-lg"
      >
        My Progress
      </motion.h1>
      
      {/* Stats Cards */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-4 mb-12 max-w-2xl mx-auto">
        <motion.div initial={{ opacity: 0, y: 20 }} animate={{ opacity: 1, y: 0 }} transition={{ delay: 0.1 }}>
          <div className="p-6 bg-white/70 backdrop-blur-sm rounded-3xl shadow-xl border border-border/50 text-center">
            <Flame className="w-12 h-12 mx-auto mb-3 text-orange-500 drop-shadow-lg" />
            <div className="text-3xl font-black mb-1">{streak}</div>
            <p className="text-sm text-muted-foreground uppercase tracking-wide font-semibold">Day Streak</p>
          </div>
        </motion.div>
        
        <motion.div initial={{ opacity: 0, y: 20 }} animate={{ opacity: 1, y: 0 }} transition={{ delay: 0.2 }}>
          <div className="p-6 bg-white/70 backdrop-blur-sm rounded-3xl shadow-xl border border-border/50 text-center">
            <Zap className="w-12 h-12 mx-auto mb-3 text-blue-500 drop-shadow-lg" />
            <div className="text-3xl font-black mb-1">{totalXp.toLocaleString()}</div>
            <p className="text-sm text-muted-foreground uppercase tracking-wide font-semibold">XP Earned</p>
          </div>
        </motion.div>
        
        <motion.div initial={{ opacity: 0, y: 20 }} animate={{ opacity: 1, y: 0 }} transition={{ delay: 0.3 }}>
          <div className="p-6 bg-white/70 backdrop-blur-sm rounded-3xl shadow-xl border border-border/50 text-center relative overflow-hidden">
            <div className="absolute inset-0 bg-gradient-to-r from-emerald-400 to-green-500 opacity-[0.1]" />
            <div className="relative">
              <Target className="w-12 h-12 mx-auto mb-3 text-emerald-600 drop-shadow-lg" />
              <div className="text-3xl font-black mb-1 text-emerald-700">{masteryPercent}%</div>
              <p className="text-sm text-emerald-700 uppercase tracking-wide font-semibold">Overall Mastery</p>
            </div>
          </div>
        </motion.div>
      </div>

      {/* Completed Concepts */}
      <div className="max-w-3xl mx-auto space-y-6">
        <motion.div initial={{ opacity: 0 }} animate={{ opacity: 1 }} transition={{ delay: 0.4 }}>
          <h2 className="text-2xl font-display font-bold mb-6 flex items-center gap-2">
            <CheckCircle2 className="w-7 h-7 text-emerald-500" />
            Completed Concepts
          </h2>
          <div className="space-y-3">
            {completedConcepts.map((concept, i) => (
              <motion.div 
                key={concept.name}
                initial={{ opacity: 0, x: -20 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ delay: 0.5 + i * 0.1 }}
                className="p-5 bg-white/60 backdrop-blur-sm rounded-2xl border shadow-md hover:shadow-lg transition-shadow flex items-center justify-between"
              >
                <div>
                  <p className="font-semibold text-lg">{concept.name}</p>
                  <div className="flex items-center gap-4 text-sm mt-1">
                    <span className="px-2 py-1 bg-emerald-100 text-emerald-700 text-xs font-bold rounded-full">
                      {concept.accuracy}%
                    </span>
                  </div>
                </div>
                <div className="flex items-center gap-2">
                  <span className="px-2 py-1 bg-success text-success-foreground text-xs font-bold rounded-full">
                    +{concept.xp} XP
                  </span>
                </div>
              </motion.div>
            ))}
          </div>
        </motion.div>

        {/* Weak Concepts */}
        <motion.div initial={{ opacity: 0 }} animate={{ opacity: 1 }} transition={{ delay: 0.6 }}>
          <h2 className="text-2xl font-display font-bold mb-6 flex items-center gap-2 text-destructive">
            <AlertCircle className="w-7 h-7" />
            Needs Review
          </h2>
          <div className="space-y-3">
            {weakConcepts.map((concept, i) => (
              <motion.div 
                key={concept.name}
                initial={{ opacity: 0, x: 20 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ delay: 0.7 + i * 0.1 }}
                className="p-5 bg-gradient-to-r from-orange-50 to-red-50 border border-orange-200 rounded-2xl shadow-md hover:shadow-lg transition-all group"
              >
                <div className="flex items-center justify-between">
                  <div className="flex items-center gap-3">
                    <div className="w-10 h-10 bg-orange-100 rounded-xl flex items-center justify-center">
                      <AlertCircle className="w-5 h-5 text-orange-500" />
                    </div>
                    <div>
                      <p className="font-semibold">{concept.name}</p>
                      <span className="text-sm text-muted-foreground">{concept.accuracy}% accuracy</span>
                    </div>
                  </div>
                  <span className="px-3 py-1 bg-destructive/10 text-destructive text-xs font-bold rounded-full border border-destructive/30 group-hover:bg-destructive/20 transition-colors">
                    Practice
                  </span>
                </div>
              </motion.div>
            ))}
          </div>
        </motion.div>
      </div>
    </div>
  );
}


