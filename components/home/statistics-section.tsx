"use client"

import { CheckCircle2, Store, Users } from "lucide-react"
import { Card } from "@/components/ui/card"

interface StatisticsSectionProps {
  language: "en" | "ur"
}

const STATS = [
  { icon: CheckCircle2, value: "2,543", label: { en: "Complaints Resolved", ur: "شکایات حل" } },
  { icon: Store, value: "856", label: { en: "Verified Shops", ur: "تصدیق شدہ دکانیں" } },
  { icon: Users, value: "45.2K", label: { en: "Active Users", ur: "فعال صارفین" } },
]

export default function StatisticsSection({ language }: StatisticsSectionProps) {
  return (
    <section className="mb-8">
      <h3 className="text-lg font-bold mb-4">{language === "en" ? "Impact" : "اثرات"}</h3>
      <div className="grid grid-cols-3 gap-3">
        {STATS.map((stat, idx) => {
          const Icon = stat.icon
          return (
            <Card key={idx} className="p-4 text-center">
              <Icon className="w-6 h-6 text-primary mx-auto mb-2" />
              <p className="font-bold text-lg">{stat.value}</p>
              <p className="text-xs text-muted-foreground">{stat.label[language]}</p>
            </Card>
          )
        })}
      </div>
    </section>
  )
}
