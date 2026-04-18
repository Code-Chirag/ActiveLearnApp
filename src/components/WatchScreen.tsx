import { motion } from "framer-motion";
import { Play, Volume2 } from "lucide-react";

interface WatchScreenProps {
  topic: string;
  description: string;
  videoUrl?: string;
  videoDuration: number;
  onSkip: () => void;
  onContinue: () => void;
}

export default function WatchScreen({
  topic,
  description,
  videoUrl,
  videoDuration,
  onSkip,
  onContinue,
}: WatchScreenProps) {
  const durationBadge = `${videoDuration} sec`;
  const durationUnit = "seconds";

  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0, y: -20 }}
      className="w-full max-w-2xl mx-auto px-4"
    >
      {/* Video Card */}
      <motion.div
        whileHover={{ scale: 1.02 }}
        className="relative mb-8 group cursor-pointer"
      >
        <div className="relative w-full aspect-video rounded-2xl overflow-hidden shadow-2xl border border-white/20 bg-slate-950">
          {videoUrl ? (
            <iframe
              className="h-full w-full"
              src={videoUrl}
              title="YouTube video player"
              frameBorder="0"
              allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
              referrerPolicy="strict-origin-when-cross-origin"
              allowFullScreen
            />
          ) : (
            <>
              <div className="absolute inset-0 bg-gradient-to-br from-purple-900 via-indigo-900 to-blue-900 opacity-80" />
              <div className="absolute inset-0 flex items-center justify-center">
                <motion.div
                  animate={{ scale: [1, 1.1, 1] }}
                  transition={{ duration: 2, repeat: Infinity }}
                  className="w-20 h-20 bg-gradient-to-br from-orange-400 to-orange-500 rounded-full flex items-center justify-center shadow-lg"
                >
                  <Play className="w-10 h-10 text-white fill-white ml-1" />
                </motion.div>
              </div>
            </>
          )}

          <div className="absolute bottom-4 right-4 bg-black/60 backdrop-blur-sm px-3 py-1 rounded-full flex items-center gap-2">
            <Volume2 className="w-4 h-4 text-white" />
            <span className="text-sm font-semibold text-white">
              {durationBadge}
            </span>
          </div>
        </div>
      </motion.div>

      {/* Content */}
      <motion.div
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        transition={{ delay: 0.2 }}
        className="mb-8"
      >
        <h2 className="text-3xl font-display font-bold text-gray-900 mb-3">
          {topic}
        </h2>
        <p className="text-lg text-gray-700 leading-relaxed mb-6">
          {description}
        </p>

        {/* Info Cards */}
        <div className="grid grid-cols-2 gap-3 mb-8">
          <div className="bg-gradient-to-br from-blue-50 to-indigo-50 rounded-xl p-4 border border-blue-200/50">
            <p className="text-xs font-semibold text-blue-700 uppercase tracking-widest">
              Duration
            </p>
            <p className="text-2xl font-bold text-blue-900 mt-1">
              {videoDuration}
            </p>
            <p className="text-xs text-blue-700">{durationUnit}</p>
          </div>
          <div className="bg-gradient-to-br from-green-50 to-emerald-50 rounded-xl p-4 border border-green-200/50">
            <p className="text-xs font-semibold text-green-700 uppercase tracking-widest">
              XP Reward
            </p>
            <p className="text-2xl font-bold text-green-900 mt-1">+10</p>
            <p className="text-xs text-green-700">on completion</p>
          </div>
        </div>
      </motion.div>

      {/* Action Buttons */}
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.3 }}
        className="flex gap-3 w-full"
      >
        <motion.button
          whileHover={{ scale: 1.02 }}
          whileTap={{ scale: 0.98 }}
          onClick={onSkip}
          className="flex-1 py-3 px-4 rounded-xl font-semibold text-gray-700 bg-gray-100 hover:bg-gray-200 transition-colors border border-gray-200"
        >
          Skip Video
        </motion.button>
        <motion.button
          whileHover={{ scale: 1.02 }}
          whileTap={{ scale: 0.98 }}
          onClick={onContinue}
          className="flex-1 py-3 px-4 rounded-xl font-semibold text-white bg-gradient-to-r from-purple-600 to-indigo-600 hover:shadow-lg hover:shadow-purple-500/25 transition-all"
        >
          Continue
        </motion.button>
      </motion.div>
    </motion.div>
  );
}

