"use client"

import { useState, useEffect } from "react"
import Header from "@/components/header"
import BottomNav from "@/components/bottom-nav"
import { Card } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { Button } from "@/components/ui/button"
import { Search, TrendingUp, TrendingDown, Mic, MicOff, LineChart, X } from "lucide-react"
import { LineChart as RechartsLineChart, Line, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer } from 'recharts'
import { Dialog, DialogContent, DialogHeader, DialogTitle } from "@/components/ui/dialog"

const PRICE_CATEGORIES = ["Vegetables", "Fruits", "Groceries", "Meat", "Dairy"]

const PRICES_DATA = [
  {
    category: "Vegetables",
    items: [
      { name: "Tomatoes", govt: 80, market: 95, unit: "kg", lastUpdated: "2 hours ago" },
      { name: "Onions", govt: 60, market: 70, unit: "kg", lastUpdated: "1 hour ago" },
      { name: "Potatoes", govt: 40, market: 50, unit: "kg", lastUpdated: "3 hours ago" },
      { name: "Cucumber", govt: 50, market: 65, unit: "kg", lastUpdated: "4 hours ago" },
    ],
  },
  {
    category: "Fruits",
    items: [
      { name: "Apples", govt: 200, market: 240, unit: "kg", lastUpdated: "1 hour ago" },
      { name: "Bananas", govt: 80, market: 100, unit: "dozen", lastUpdated: "2 hours ago" },
      { name: "Oranges", govt: 120, market: 150, unit: "kg", lastUpdated: "3 hours ago" },
    ],
  },
  {
    category: "Groceries",
    items: [
      { name: "Wheat Flour", govt: 45, market: 50, unit: "kg", lastUpdated: "5 hours ago" },
      { name: "Rice", govt: 100, market: 120, unit: "kg", lastUpdated: "4 hours ago" },
      { name: "Sugar", govt: 85, market: 95, unit: "kg", lastUpdated: "6 hours ago" },
    ],
  },
  {
    category: "Meat",
    items: [
      { name: "Chicken", govt: 280, market: 320, unit: "kg", lastUpdated: "1 hour ago" },
      { name: "Mutton", govt: 600, market: 700, unit: "kg", lastUpdated: "2 hours ago" },
    ],
  },
  {
    category: "Dairy",
    items: [
      { name: "Milk", govt: 120, market: 140, unit: "liter", lastUpdated: "1 hour ago" },
      { name: "Yogurt", govt: 80, market: 100, unit: "kg", lastUpdated: "3 hours ago" },
      { name: "Ghee", govt: 650, market: 750, unit: "kg", lastUpdated: "2 hours ago" },
    ],
  },
]

// Mock history data generator
const generateHistoryData = (basePrice: number) => {
  const data = []
  const days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
  for (let i = 0; i < 7; i++) {
    const variance = Math.floor(Math.random() * 20) - 10
    data.push({
      day: days[i],
      price: basePrice + variance
    })
  }
  return data
}

export default function PricesPage() {
  const [language, setLanguage] = useState<"en" | "ur">("en")
  const [selectedCategory, setSelectedCategory] = useState("Vegetables")
  const [searchTerm, setSearchTerm] = useState("")
  const [isListening, setIsListening] = useState(false)
  const [selectedItem, setSelectedItem] = useState<any>(null)
  const [historyData, setHistoryData] = useState<any[]>([])

  const currentCategory = PRICES_DATA.find((c) => c.category === selectedCategory)
  const filteredItems =
    currentCategory?.items.filter((item) => item.name.toLowerCase().includes(searchTerm.toLowerCase())) || []

  // Voice Search Logic
  const startListening = () => {
    if ('webkitSpeechRecognition' in window || 'SpeechRecognition' in window) {
      const SpeechRecognition = (window as any).webkitSpeechRecognition || (window as any).SpeechRecognition
      const recognition = new SpeechRecognition()
      recognition.lang = language === 'en' ? 'en-US' : 'ur-PK'
      recognition.continuous = false
      recognition.interimResults = false

      recognition.onstart = () => setIsListening(true)
      recognition.onend = () => setIsListening(false)
      recognition.onresult = (event: any) => {
        const transcript = event.results[0][0].transcript
        setSearchTerm(transcript)
      }

      recognition.start()
    } else {
      alert("Voice search is not supported in this browser.")
    }
  }

  const handleShowTrend = (item: any) => {
    setSelectedItem(item)
    setHistoryData(generateHistoryData(item.govt))
  }

  return (
    <div className="min-h-screen bg-background pb-24">
      <Header language={language} setLanguage={setLanguage} />

      <main className="container mx-auto max-w-4xl px-4 py-6">
        <div className="mb-6 bg-green-600 rounded-lg p-4 text-center">
          <h2 className="text-2xl font-bold text-white">
            {language === "en" ? "Daily Price List" : "روزانہ نرخ فہرست"}
          </h2>
          <p className="text-white/95 text-sm">Government Verified Rates • سرکاری تصدیق شدہ نرخیں</p>
        </div>

        {/* Search with Voice */}
        <div className="relative mb-4 flex gap-2">
          <div className="relative flex-1">
            <Search className="absolute left-3 top-3 w-4 h-4 text-muted-foreground" />
            <Input
              placeholder={language === "en" ? "Search items..." : "اشیاء تلاش کریں..."}
              className="pl-10 border-2 border-green-200 focus:border-green-600"
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
            />
          </div>
          <Button
            variant={isListening ? "destructive" : "outline"}
            size="icon"
            onClick={startListening}
            className={isListening ? "animate-pulse" : ""}
          >
            {isListening ? <MicOff className="w-4 h-4" /> : <Mic className="w-4 h-4" />}
          </Button>
        </div>

        {/* Category Tabs */}
        <div className="flex gap-2 mb-4 overflow-x-auto pb-2">
          {PRICE_CATEGORIES.map((cat) => (
            <Button
              key={cat}
              variant={selectedCategory === cat ? "default" : "outline"}
              size="sm"
              onClick={() => setSelectedCategory(cat)}
              className={`whitespace-nowrap transition-all ${selectedCategory === cat
                  ? "bg-gradient-to-r from-green-600 to-green-700 border-green-700"
                  : "border-green-300 hover:border-green-600"
                }`}
            >
              {cat}
            </Button>
          ))}
        </div>

        {/* Price Items */}
        <div className="space-y-3">
          {filteredItems.map((item, idx) => {
            const priceDiff = item.market - item.govt
            const percentDiff = ((priceDiff / item.govt) * 100).toFixed(1)

            return (
              <Card
                key={idx}
                className="p-4 border-l-4 border-l-green-600 hover:shadow-lg transition-shadow hover:bg-green-50/50 relative overflow-hidden group"
              >
                <div className="absolute inset-0 bg-gradient-to-r from-green-50 via-transparent to-orange-50 opacity-0 group-hover:opacity-100 transition-opacity pointer-events-none"></div>

                <div className="relative z-10 flex items-start justify-between">
                  <div className="flex-1">
                    <h3 className="font-bold text-base">{item.name}</h3>
                    <p className="text-xs text-muted-foreground">{item.lastUpdated}</p>
                  </div>
                  <div className="text-right">
                    <p className="font-bold text-lg text-green-700">Rs {item.govt}</p>
                    <p className="text-xs text-muted-foreground">per {item.unit}</p>
                  </div>
                </div>

                <div className="relative z-10 mt-3 pt-3 border-t border-border flex items-center justify-between">
                  <div className="flex items-center gap-2">
                    <Button
                      variant="ghost"
                      size="sm"
                      className="h-6 px-2 text-xs text-blue-600 hover:text-blue-700 hover:bg-blue-50"
                      onClick={() => handleShowTrend(item)}
                    >
                      <LineChart className="w-3 h-3 mr-1" />
                      {language === "en" ? "View Trend" : "رجحان دیکھیں"}
                    </Button>
                  </div>
                  <div className="flex items-center gap-1">
                    {priceDiff > 0 ? (
                      <>
                        <TrendingUp className="w-4 h-4 text-orange-600" />
                        <span className="text-xs font-semibold text-orange-600">+{percentDiff}%</span>
                      </>
                    ) : (
                      <>
                        <TrendingDown className="w-4 h-4 text-green-600" />
                        <span className="text-xs font-semibold text-green-600">{percentDiff}%</span>
                      </>
                    )}
                  </div>
                </div>
              </Card>
            )
          })}
        </div>
      </main>

      {/* Trend Graph Modal */}
      <Dialog open={!!selectedItem} onOpenChange={() => setSelectedItem(null)}>
        <DialogContent className="sm:max-w-md">
          <DialogHeader>
            <DialogTitle className="flex items-center gap-2">
              <LineChart className="w-5 h-5 text-green-600" />
              {selectedItem?.name} - {language === "en" ? "Price Trend" : "قیمت کا رجحان"}
            </DialogTitle>
          </DialogHeader>
          <div className="h-[300px] w-full mt-4">
            <ResponsiveContainer width="100%" height="100%">
              <RechartsLineChart data={historyData}>
                <CartesianGrid strokeDasharray="3 3" opacity={0.3} />
                <XAxis dataKey="day" fontSize={12} />
                <YAxis fontSize={12} />
                <Tooltip
                  contentStyle={{ borderRadius: '8px', border: 'none', boxShadow: '0 4px 6px -1px rgb(0 0 0 / 0.1)' }}
                />
                <Line
                  type="monotone"
                  dataKey="price"
                  stroke="#16a34a"
                  strokeWidth={3}
                  dot={{ fill: '#16a34a', strokeWidth: 2 }}
                  activeDot={{ r: 6 }}
                />
              </RechartsLineChart>
            </ResponsiveContainer>
          </div>
          <div className="text-center text-xs text-muted-foreground mt-2">
            {language === "en" ? "Last 7 Days History" : "پچھلے 7 دنوں کی تاریخ"}
          </div>
        </DialogContent>
      </Dialog>

      <BottomNav language={language} />
    </div>
  )
}
