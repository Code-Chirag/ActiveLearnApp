import { useState, useEffect, useRef } from "react";
import { motion } from "framer-motion";

interface VideoPlayerProps {
  url: string;
  onComplete: () => void;
}

export default function VideoPlayer({ url, onComplete }: VideoPlayerProps) {
  const videoRef = useRef<HTMLVideoElement>(null);
  const [showSkip, setShowSkip] = useState(false);
  const [progress, setProgress] = useState(0);

  useEffect(() => {
    const timer = setTimeout(() => setShowSkip(true), 3000);
    return () => clearTimeout(timer);
  }, []);

  useEffect(() => {
    const video = videoRef.current;
    if (!video) return;
    const handleTime = () => {
      if (video.duration) setProgress((video.currentTime / video.duration) * 100);
    };
    const handleEnd = () => onComplete();
    video.addEventListener("timeupdate", handleTime);
    video.addEventListener("ended", handleEnd);
    return () => {
      video.removeEventListener("timeupdate", handleTime);
      video.removeEventListener("ended", handleEnd);
    };
  }, [onComplete]);

  return (
    <motion.div
      initial={{ opacity: 0, scale: 0.95 }}
      animate={{ opacity: 1, scale: 1 }}
      className="flex flex-col items-center gap-6 px-4"
    >
      <h2 className="text-xl font-display font-semibold text-foreground text-center">
        Quick Icebreaker 🎬
      </h2>
      <div className="w-full max-w-md rounded-lg overflow-hidden bg-foreground/5 border-2 border-border">
        <video
          ref={videoRef}
          src={url}
          autoPlay
          playsInline
          className="w-full aspect-video object-cover"
        />
      </div>

      {/* Progress bar */}
      <div className="w-full max-w-md h-2 bg-muted rounded-full overflow-hidden">
        <motion.div
          className="h-full bg-primary rounded-full"
          style={{ width: `${progress}%` }}
          transition={{ duration: 0.1 }}
        />
      </div>

      {showSkip && (
        <motion.button
          initial={{ opacity: 0, y: 8 }}
          animate={{ opacity: 1, y: 0 }}
          onClick={onComplete}
          className="btn-press px-6 py-3 bg-primary text-primary-foreground font-display font-semibold rounded-lg"
        >
          Keep Going →
        </motion.button>
      )}
    </motion.div>
  );
}
