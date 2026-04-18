import { useDashboardData } from "@/hooks/useDashboardDataWithDB";
import TopBar from "./TopBar";
import SidebarNav from "./SidebarNav";
import BottomNav from "./BottomNav";

import { ReactNode } from "react";
import { Outlet } from "react-router-dom";
import { useIsDesktop } from "@/hooks/useMedia";

interface LayoutProps {
  children?: ReactNode;
}

export default function Layout({ children }: LayoutProps) {
  const { streak, totalXp } = useDashboardData();
  const isDesktop = useIsDesktop();
  return (
    <>
      <TopBar xp={totalXp} streak={streak} />
      <div className={`pt-[72px] transition-all duration-300 ${isDesktop ? 'ml-20 md:ml-20' : 'pb-[100px]'} relative z-10 min-h-svh`}>
        {isDesktop && <SidebarNav />}
        {!isDesktop && <BottomNav />}
        <main className="px-0 py-3 md:px-3 md:py-4 min-h-[calc(100svh-72px)]">
          {children || <Outlet />}
        </main>
      </div>
    </>
  );
}
