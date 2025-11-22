"use client"

import Link from "next/link"
import { ShoppingCart, AlertCircle, MapPin, TrendingDown } from "lucide-react"
import { Card } from "@/components/ui/card"

interface QuickActionsProps {
  language: "en" | "ur"
}

const QUICK_ACTIONS = [
  {
    icon: TrendingDown,
    label: { en: "Price List", ur: "نرخ فہرست" },
    desc: { en: "Today's rates", ur: "آج کی نرخیں" },
    href: "/prices",
    color: "from-primary to-primary/60",
  },
  {
    icon: AlertCircle,
    label: { en: "File Complaint", ur: "شکایت درج کریں" },
    desc: { en: "Report issue", ur: "مسئلہ رپورٹ کریں" },
    href: "/complaint",
    color: "from-orange-500 to-orange-600",
  },
  {
    icon: ShoppingCart,
    label: { en: "Order Now", ur: "اب آرڈر کریں" },
    desc: { en: "Home delivery", ur: "گھر ڈیلیوری" },
    href: "/order",
    color: "from-accent to-amber-500",
  },
  {
    icon: MapPin,
    label: { en: "Find Shops", ur: "دکانیں تلاش کریں" },
    desc: { en: "Verified stores", ur: "تصدیق شدہ دکانیں" },
    href: "/shops",
    color: "from-green-600 to-green-700",
  },
]

export default function QuickActions({ language }: QuickActionsProps) {
  return (
    <section className="mb-8">
      <h3 className="text-lg font-bold mb-4">{language === "en" ? "Quick Actions" : "فوری کارنامے"}</h3>
      <div className="grid grid-cols-2 gap-4">
        {QUICK_ACTIONS.map((action, idx) => {
          const Icon = action.icon
          return (
            <Link key={idx} href={action.href}>
              <Card
                className={`bg-gradient-to-br ${action.color} text-white p-5 cursor-pointer hover:shadow-2xl transition-all transform hover:scale-105 active:scale-95 rounded-xl overflow-hidden relative group`}
                style={{
                  animation: `slideUp 0.6s ease-out ${idx * 0.1}s both`,
                }}
              >
                <div className="absolute inset-0 bg-white/0 group-hover:bg-white/10 transition-colors"></div>

                <div className="absolute top-0 left-0 right-0 h-1 bg-gradient-to-r from-green-400 via-white to-orange-400 opacity-60"></div>

                <div className="relative z-10">
                  <Icon className="w-7 h-7 mb-2 opacity-95 group-hover:scale-110 transition-transform" />
                  <h4 className="font-bold text-sm">{action.label[language]}</h4>
                  <p className="text-xs opacity-85">{action.desc[language]}</p>
                </div>

                <div className="absolute inset-0 rounded-lg bg-white/0 group-hover:animate-pulse opacity-0 group-hover:opacity-5"></div>
              </Card>
            </Link>
          )
        })}
      </div>

      <style>{`
        @keyframes slideUp {
          from {
            opacity: 0;
            transform: translateY(20px);
          }
          to {
            opacity: 1;
            transform: translateY(0);
          }
        }
      `}</style>
    </section>
  )
}
