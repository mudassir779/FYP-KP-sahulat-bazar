"use client"

import Link from "next/link"
import { usePathname } from "next/navigation"
import { Home, ShoppingCart, MapPin, AlertCircle, BarChart3, User } from "lucide-react"

interface BottomNavProps {
  language: "en" | "ur"
}

export default function BottomNav({ language }: BottomNavProps) {
  const pathname = usePathname()

  const navItems = [
    { icon: Home, label: language === "en" ? "Home" : "گھر", href: "/" },
    { icon: ShoppingCart, label: language === "en" ? "Order" : "آرڈر", href: "/order" },
    { icon: MapPin, label: language === "en" ? "Shops" : "دکانیں", href: "/shops" },
    { icon: AlertCircle, label: language === "en" ? "Complaint" : "شکایت", href: "/complaint" },
    { icon: BarChart3, label: language === "en" ? "Prices" : "نرخیں", href: "/prices" },
    { icon: User, label: language === "en" ? "Profile" : "پروفائل", href: "/profile" },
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
                className={`flex flex-col items-center gap-1 px-3 py-2 rounded-lg transition-colors flex-shrink-0 ${
                  isActive ? "text-white bg-green-600" : "text-muted-foreground hover:text-foreground"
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
