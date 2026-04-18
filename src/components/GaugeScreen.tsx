import { motion } from "framer-motion";
import { Zap, Brain } from "lucide-react";

interface GaugeScreenProps {
  onSelect: (level: "low" | "medium" | "high") => void;
}

export default function GaugeScreen({ onSelect }: GaugeScreenProps) {
  const levels = [
    {
      id: "low" as const,
      label: "Low",
      title: "Build Foundation",
      desc: "Start with easy questions",
      icon: "📚",
      color: "from-orange-500 to-red-500",
      bgColor: "from-orange-50 to-red-50",
      iconBg: "bg-orange-100",
      textColor: "text-orange-700",
    },
    {
      id: "medium" as const,
      label: "Medium",
      title: "Balanced Challenge",
      desc: "Mix of easy and medium",
      icon: "⚡",
      color: "from-yellow-500 to-orange-500",
      bgColor: "from-yellow-50 to-orange-50",
      iconBg: "bg-yellow-100",
      textColor: "text-yellow-700",
    },
    {
      id: "high" as const,
      label: "High",
      title: "Expert Mode",
      desc: "Challenge me with harder questions",
      icon: "🚀",
      color: "from-emerald-500 to-green-500",
      bgColor: "from-emerald-50 to-green-50",
      iconBg: "bg-emerald-100",
      textColor: "text-emerald-700",
    },
  ];

  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0, y: -20 }}
      className="w-full max-w-2xl mx-auto px-4"
    >
      <motion.div
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        transition={{ delay: 0.1 }}
        className="mb-8 text-center"
      >
        <h2 className="text-4xl font-display font-bold bg-gradient-to-r from-gray-900 via-purple-900 to-indigo-900 bg-clip-text text-transparent mb-3">
          How confident are you?
        </h2>
        <p className="text-lg text-gray-700">
          Choose your starting difficulty. We'll adapt based on your answers.
        </p>
      </motion.div>

      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        {levels.map((level, index) => (
          <motion.button
            key={level.id}
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ delay: 0.1 * (index + 1) }}
            whileHover={{ scale: 1.05, y: -8 }}
            whileTap={{ scale: 0.98 }}
            onClick={() => onSelect(level.id)}
            className={`group relative overflow-hidden rounded-2xl p-6 text-left transition-all duration-500 shadow-lg hover:shadow-2xl border border-white/20 bg-gradient-to-br ${level.bgColor} backdrop-blur-sm`}
          >
            {/* Animated gradient overlay */}
            <div
              className={`absolute inset-0 opacity-5 bg-gradient-to-br ${level.color}`}
            />

            <div className="relative z-10 flex flex-col h-full">
              {/* Icon */}
              <div className={`w-12 h-12 rounded-xl ${level.iconBg} flex items-center justify-center text-xl mb-4 group-hover:scale-110 transition-transform`}>
                {level.icon}
              </div>

              {/* Content */}
              <h3 className="text-2xl font-bold text-gray-900 mb-1">
                {level.title}
              </h3>
              <p className={`text-sm font-semibold ${level.textColor} mb-3`}>
                {level.label} Difficulty
              </p>
              <p className="text-gray-700 text-sm flex-1 mb-4">{level.desc}</p>

              {/* Footer badge */}
              <div className="flex items-center gap-2 text-xs font-semibold text-gray-600 group-hover:text-gray-900 transition-colors">
                <span>Select</span>
                <span className="group-hover:translate-x-1 transition-transform">→</span>
              </div>
            </div>
          </motion.button>
        ))}
      </div>

      {/* Info text */}
      <motion.div
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        transition={{ delay: 0.5 }}
        className="mt-8 p-4 rounded-xl bg-blue-50 border border-blue-200/50"
      >
        <div className="flex items-start gap-3">
          <Brain className="w-5 h-5 text-blue-700 flex-shrink-0 mt-0.5" />
          <p className="text-sm text-blue-900">
            <span className="font-semibold">Pro tip:</span> Our adaptive engine will automatically increase or decrease difficulty based on your performance.
          </p>
        </div>
      </motion.div>
    </motion.div>
  );
}

