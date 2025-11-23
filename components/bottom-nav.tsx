"use client"

import Link from "next/link"
import { usePathname } from "next/navigation"
import { Home, ShoppingBag, Store, FileWarning, TrendingDown, UserCircle } from "lucide-react"

interface BottomNavProps {
  language: "en" | "ur"
}

export default function BottomNav({ language }: BottomNavProps) {
  const pathname = usePathname()

  const navItems = [
    { icon: Home, label: language === "en" ? "Home" : "گھر", href: "/", color: "from-blue-500 to-blue-600", iconColor: "text-green-600" },
    { icon: ShoppingBag, label: language === "en" ? "Order" : "آرڈر", href: "/order", color: "from-blue-500 to-blue-600", iconColor: "text-green-600" },
    { icon: Store, label: language === "en" ? "Shops" : "دکانیں", href: "/shops", color: "from-blue-500 to-blue-600", iconColor: "text-green-600" },
    { icon: FileWarning, label: language === "en" ? "Complaint" : "شکایت", href: "/complaint", color: "from-blue-500 to-blue-600", iconColor: "text-green-600" },
    { icon: TrendingDown, label: language === "en" ? "Prices" : "نرخیں", href: "/prices", color: "from-blue-500 to-blue-600", iconColor: "text-green-600" },
    { icon: UserCircle, label: language === "en" ? "Profile" : "پروفائل", href: "/profile", color: "from-blue-500 to-blue-600", iconColor: "text-green-600" },
  ]

  return (
    <nav className="fixed bottom-0 left-0 right-0 bg-card border-t border-border shadow-lg">
      <div className="container mx-auto max-w-4xl px-0 py-2">
        <div className="flex items-center justify-around overflow-x-auto">
          {navItems.map((item, idx) => {
            const Icon = item.icon
            const isActive = pathname === item.href
            return (
              <Link
                key={idx}
                href={item.href}
                className={`flex flex-col items-center gap-1 px-3 py-2 rounded-lg transition-all transform ${isActive ? `text-white bg-gradient-to-br ${item.color} shadow-lg scale-105` : `${item.iconColor} hover:bg-muted`
                  }`}
              >
                <Icon className="w-5 h-5" />
                <span className="text-xs font-medium">{item.label}</span>
              </Link>
            )
          })}
        </div>
      </div>
    </nav>
  )
}
