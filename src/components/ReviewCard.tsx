import { motion } from "framer-motion";
import { AlertCircle, Play, Clock } from "lucide-react";
import { useNavigate } from "react-router-dom";

interface ReviewCardProps {
  conceptName: string;
  topicPath: string;
  accuracy: number;
  lastAttempted: string;
  onPractice: () => void;
  index: number;
}

export default function ReviewCard({ conceptName, topicPath, accuracy, lastAttempted, onPractice, index }: ReviewCardProps) {
  const navigate = useNavigate();

  const handlePractice = () => {
    navigate(`/learn/${conceptName.toLowerCase().replace(/ /g, "-")}`);
    onPractice();
  };

  return (
    <motion.div
      initial={{ opacity: 0, x: 20 }}
      animate={{ opacity: 1, x: 0 }}
      transition={{ delay: index * 0.05 }}
      className="group relative rounded-[28px] border border-orange-200/60 bg-[linear-gradient(135deg,rgba(251,146,60,0.12),rgba(255,255,255,0.92)_64%,rgba(244,247,255,0.98)_100%)] p-5 shadow-[0_24px_45px_rgba(251,191,36,0.12)] transition-all duration-400 dark:border-orange-300/14 dark:bg-[linear-gradient(135deg,rgba(251,146,60,0.16),rgba(30,41,59,0.9)_64%,rgba(15,23,42,0.98)_100%)] dark:shadow-[inset_0_1px_0_rgba(255,255,255,0.1),0_24px_45px_rgba(15,23,42,0.22)]"
    >
      <div className="flex items-start gap-4">
        <div className="flex-shrink-0 pt-1">
          <div className="w-12 h-12 bg-gradient-to-br from-orange-300/35 to-red-300/22 rounded-2xl flex items-center justify-center shadow-md border border-white/80 dark:from-orange-400/22 dark:to-red-400/18 dark:border-white/10">
            <AlertCircle className="w-6 h-6 text-orange-600 drop-shadow-sm dark:text-orange-200" />
          </div>
        </div>
        
        <div className="flex-1 min-w-0">
          <div className="flex items-start justify-between mb-2">
            <h4 className="font-display font-bold text-lg text-slate-900 dark:text-white leading-tight truncate pr-4">
              {conceptName}
            </h4>
            <span className="px-3 py-1 bg-orange-100 text-orange-700 text-xs font-bold rounded-full border border-orange-200 uppercase tracking-wide dark:bg-orange-300/10 dark:text-orange-100 dark:border-orange-200/20">
              Needs Review
            </span>
          </div>
          
          <p className="text-sm text-slate-500 dark:text-slate-300 mb-3 line-clamp-1">
            {topicPath}
          </p>
          
          <div className="flex items-center gap-4 mb-3">
            <div className="flex items-center gap-1.5 text-sm text-slate-500 dark:text-slate-300">
              <div className="w-16 h-1.5 bg-slate-200 rounded-full overflow-hidden dark:bg-white/12">
                <motion.div 
                  className="h-full bg-gradient-to-r from-orange-400 to-red-500 rounded-full shadow-sm" 
                  initial={{ width: 0 }}
                  animate={{ width: `${accuracy}%` }}
                  transition={{ duration: 1 }}
                />
              </div>
              <span className="font-mono text-xs font-bold">{accuracy}%</span>
            </div>
            <div className="flex items-center gap-1 text-xs text-slate-500 dark:text-slate-300">
              <Clock className="w-3 h-3" />
              <span>{lastAttempted}</span>
            </div>
          </div>
        </div>
        
        <motion.button
          onClick={handlePractice}
          whileHover={{ scale: 1.05 }}
          whileTap={{ scale: 0.95 }}
          className="ml-2 p-3 bg-gradient-to-br from-orange-500 to-red-500 hover:from-orange-600 hover:to-red-600 text-white rounded-xl shadow-lg hover:shadow-xl transition-all duration-200 flex-shrink-0"
        >
          <Play className="w-5 h-5" />
        </motion.button>
      </div>
    </motion.div>
  );
}

