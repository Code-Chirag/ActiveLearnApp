/**
 * Leveling System
 * Cumulative XP thresholds: 450 XP per level
 * Level 1: 450 XP
 * Level 2: 900 XP
 * Level 3: 1350 XP
 * Level 4: 1800 XP
 */

const XP_PER_LEVEL = 450;

/**
 * Get the current level based on total XP
 * @param totalXP Total XP earned
 * @returns Current level (minimum 1)
 */
export function getCurrentLevel(totalXP: number): number {
  if (totalXP < XP_PER_LEVEL) return 1;
  return Math.floor(totalXP / XP_PER_LEVEL) + 1;
}

/**
 * Get the XP required to reach the next level
 * @param totalXP Total XP earned
 * @returns XP needed to reach next level
 */
export function getXPToNextLevel(totalXP: number): number {
  const nextLevelThreshold = (getCurrentLevel(totalXP)) * XP_PER_LEVEL;
  return Math.max(0, nextLevelThreshold - totalXP);
}

/**
 * Get the XP threshold for a specific level
 * @param level Level number
 * @returns Total XP required to reach that level
 */
export function getXPThresholdForLevel(level: number): number {
  return level * XP_PER_LEVEL;
}

/**
 * Get progress percentage toward next level
 * @param totalXP Total XP earned
 * @returns Progress percentage (0-100)
 */
export function getLevelProgress(totalXP: number): number {
  const currentLevel = getCurrentLevel(totalXP);
  const currentLevelStart = (currentLevel - 1) * XP_PER_LEVEL;
  const nextLevelThreshold = currentLevel * XP_PER_LEVEL;
  
  const currentLevelXP = totalXP - currentLevelStart;
  const xpNeededForLevel = nextLevelThreshold - currentLevelStart;
  
  return Math.round((currentLevelXP / xpNeededForLevel) * 100);
}

/**
 * Get all level information for a given XP amount
 */
export function getLevelInfo(totalXP: number) {
  const currentLevel = getCurrentLevel(totalXP);
  const nextLevelThreshold = getXPThresholdForLevel(currentLevel);
  const currentLevelThreshold = getXPThresholdForLevel(currentLevel - 1);
  const xpToNextLevel = getXPToNextLevel(totalXP);
  const progress = getLevelProgress(totalXP);

  return {
    currentLevel,
    totalXP,
    currentLevelThreshold,
    nextLevelThreshold,
    xpToNextLevel,
    progress,
  };
}
