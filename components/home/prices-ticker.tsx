"use client"

import { TrendingUp, TrendingDown } from "lucide-react"
import { Card } from "@/components/ui/card"

interface PricesTickerProps {
  language: "en" | "ur"
}

const FEATURED_PRICES = [
  { item: { en: "Tomatoes", ur: "ٹماٹر" }, govt: 80, market: 95, unit: "kg", trend: "up" },
  { item: { en: "Onions", ur: "پیاز" }, govt: 60, market: 70, unit: "kg", trend: "down" },
  { item: { en: "Wheat Flour", ur: "میدہ" }, govt: 45, market: 50, unit: "kg", trend: "stable" },
  { item: { en: "Chicken", ur: "مرغی" }, govt: 280, market: 320, unit: "kg", trend: "up" },
  { item: { en: "Eggs", ur: "انڈے" }, govt: 240, market: 280, unit: "dozen", trend: "down" },
]

export default function PricesTicker({ language }: PricesTickerProps) {
  return (
    <section className="mb-8">
      <h3 className="text-lg font-bold mb-4">{language === "en" ? "Today's Prices" : "آج کی نرخیں"}</h3>
      <div className="space-y-2 overflow-x-auto">
        {FEATURED_PRICES.map((price, idx) => (
          <Card key={idx} className="p-3 flex items-center justify-between">
            <div className="flex-1">
              <p className="font-semibold text-sm">{price.item[language]}</p>
              <p className="text-xs text-muted-foreground">
                Govt: Rs {price.govt}/{price.unit}
              </p>
            </div>
            <div className="text-right space-y-1">
              <p className="text-sm font-bold text-primary">Rs {price.govt}</p>
              <div className="flex items-center gap-1 justify-end">
                {price.trend === "up" && <TrendingUp className="w-3 h-3 text-destructive" />}
                {price.trend === "down" && <TrendingDown className="w-3 h-3 text-green-600" />}
                <span className="text-xs text-muted-foreground">vs {price.market}</span>
              </div>
            </div>
          </Card>
        ))}
      </div>
    </section>
  )
}
