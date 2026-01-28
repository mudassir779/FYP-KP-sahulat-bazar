"use client"

import { useState } from "react"
import Header from "@/components/header"
import BottomNav from "@/components/bottom-nav"
import { Card } from "@/components/ui/card"
import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"
import { Search, MapPin, Star, ShieldCheck, AlertTriangle, Truck } from "lucide-react"

const SHOPS_DATA = [
  {
    id: 1,
    name: "Fresh Market Peshawar",
    status: "verified",
    rating: 4.8,
    reviews: 234,
    delivery: true,
    distance: 0.5,
    violations: 0,
  },
  {
    id: 2,
    name: "Ali Grocery Store",
    status: "verified",
    rating: 4.5,
    reviews: 156,
    delivery: true,
    distance: 1.2,
    violations: 0,
  },
  {
    id: 3,
    name: "Bazaar General Store",
    status: "violator",
    rating: 2.1,
    reviews: 45,
    delivery: false,
    distance: 0.8,
    violations: 5,
  },
  {
    id: 4,
    name: "Quality Fruits & Veg",
    status: "verified",
    rating: 4.6,
    reviews: 189,
    delivery: true,
    distance: 2.1,
    violations: 0,
  },
  {
    id: 5,
    name: "Quick Grocery Hub",
    status: "pending",
    rating: 3.5,
    reviews: 78,
    delivery: true,
    distance: 1.5,
    violations: 1,
  },
]

export default function ShopsPage() {
  const [language, setLanguage] = useState<"en" | "ur">("en")
  const [searchTerm, setSearchTerm] = useState("")
  const [filterStatus, setFilterStatus] = useState("all")

  const filteredShops = SHOPS_DATA.filter((shop) => {
    const matchesSearch = shop.name.toLowerCase().includes(searchTerm.toLowerCase())
    const matchesFilter = filterStatus === "all" || shop.status === filterStatus
    return matchesSearch && matchesFilter
  })

  const getStatusColor = (status: string) => {
    if (status === "verified") return "text-green-600 bg-green-50"
    if (status === "violator") return "text-red-600 bg-red-50"
    return "text-amber-600 bg-amber-50"
  }

  const getStatusLabel = (status: string) => {
    if (status === "verified") return language === "en" ? "Verified" : "تصدیق شدہ"
    if (status === "violator") return language === "en" ? "Violator" : "خلاف ورز"
    return language === "en" ? "Pending" : "زیر التوا"
  }

  return (
    <div className="min-h-screen bg-background pb-24">
      <Header language={language} setLanguage={setLanguage} />

      <main className="container mx-auto max-w-4xl px-4 py-6">
        <h2 className="text-2xl font-bold mb-4">{language === "en" ? "Shop Directory" : "دکانوں کی فہرست"}</h2>

        {/* Search */}
        <div className="relative mb-4">
          <Search className="absolute left-3 top-3 w-4 h-4 text-muted-foreground" />
          <Input
            placeholder={language === "en" ? "Search shops..." : "دکانیں تلاش کریں..."}
            className="pl-10"
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
          />
        </div>

        {/* Filters */}
        <div className="flex gap-2 mb-4 overflow-x-auto pb-2">
          <Button
            variant={filterStatus === "all" ? "default" : "outline"}
            size="sm"
            onClick={() => setFilterStatus("all")}
          >
            {language === "en" ? "All" : "تمام"}
          </Button>
          <Button
            variant={filterStatus === "verified" ? "default" : "outline"}
            size="sm"
            onClick={() => setFilterStatus("verified")}
            className="bg-green-100 text-green-700 hover:bg-green-200"
          >
            <ShieldCheck className="w-4 h-4 mr-1" />
            {language === "en" ? "Verified" : "تصدیق شدہ"}
          </Button>
          <Button
            variant={filterStatus === "violator" ? "default" : "outline"}
            size="sm"
            onClick={() => setFilterStatus("violator")}
            className="bg-red-100 text-red-700 hover:bg-red-200"
          >
            <AlertTriangle className="w-4 h-4 mr-1" />
            {language === "en" ? "Violators" : "خلاف ورز"}
          </Button>
        </div>

        {/* Shop Cards */}
        <div className="space-y-3">
          {filteredShops.map((shop) => (
            <Card key={shop.id} className="p-4">
              <div className="flex items-start justify-between mb-2">
                <div className="flex-1">
                  <div className="flex items-center gap-2 mb-1">
                    <h3 className="font-bold">{shop.name}</h3>
                    {shop.status === "verified" && <ShieldCheck className="w-4 h-4 text-green-600" />}
                    {shop.status === "violator" && <AlertTriangle className="w-4 h-4 text-red-600" />}
                  </div>
                  <span className={`text-xs font-semibold px-2 py-1 rounded ${getStatusColor(shop.status)}`}>
                    {getStatusLabel(shop.status)}
                  </span>
                </div>
                <div className="text-right">
                  <div className="flex items-center gap-1">
                    <Star className="w-4 h-4 text-amber-500 fill-amber-500" />
                    <span className="font-bold">{shop.rating}</span>
                  </div>
                  <p className="text-xs text-muted-foreground">{shop.reviews} reviews</p>
                </div>
              </div>

              <div className="flex items-center gap-4 pt-3 border-t border-border text-xs text-muted-foreground">
                <div className="flex items-center gap-1">
                  <MapPin className="w-3 h-3" />
                  {shop.distance} km
                </div>
                {shop.delivery && (
                  <div className="flex items-center gap-1 text-green-600">
                    <Truck className="w-3 h-3" />
                    {language === "en" ? "Delivery" : "ڈیلیوری"}
                  </div>
                )}
                {shop.violations > 0 && (
                  <div className="text-red-600 font-semibold">
                    {shop.violations} {language === "en" ? "violations" : "خلاف ورزیاں"}
                  </div>
                )}
              </div>
            </Card>
          ))}
        </div>
      </main>

      <BottomNav language={language} />
    </div>
  )
}
