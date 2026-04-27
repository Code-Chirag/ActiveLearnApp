import { useDashboardData } from "@/hooks/useDashboardDataWithDB";
import TopBar from "./TopBar";

import { ReactNode } from "react";
import { Outlet } from "react-router-dom";

interface LayoutProps {
  children?: ReactNode;
}

export default function Layout({ children }: LayoutProps) {
  const { streak, totalXp } = useDashboardData();
  
  return (
    <div className="min-h-svh bg-background">
      <TopBar xp={totalXp} streak={streak} />
      <div className="pt-[72px] relative z-10 min-h-svh">
        <main className="mx-auto max-w-[1400px] px-3 py-3 md:px-6 md:py-6 min-h-[calc(100svh-72px)]">
          {children || <Outlet />}
        </main>
      </div>
    </div>
  );
}
