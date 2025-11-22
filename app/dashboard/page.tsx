"use client"

import { useState } from "react"
import Header from "@/components/header"
import BottomNav from "@/components/bottom-nav"
import HeroSection from "@/components/home/hero-section"
import QuickActions from "@/components/home/quick-actions"
import PricesTicker from "@/components/home/prices-ticker"
import StatisticsSection from "@/components/home/statistics-section"
import AppCTA from "@/components/home/app-cta"

export default function Dashboard() {
  const [language, setLanguage] = useState<"en" | "ur">("en")

  return (
    <div className="min-h-screen bg-background pb-24">
      <Header language={language} setLanguage={setLanguage} />

      <main className="container mx-auto max-w-4xl px-4">
        <HeroSection language={language} />
        <QuickActions language={language} />
        <PricesTicker language={language} />
        <StatisticsSection language={language} />
        <AppCTA language={language} />
      </main>

      <BottomNav language={language} />
    </div>
  )
}
