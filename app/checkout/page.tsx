"use client"

import { useState } from "react"
import { useCart } from "@/lib/cart-context"
import Header from "@/components/header"
import BottomNav from "@/components/bottom-nav"
import { Card } from "@/components/ui/card"
import { Button } from "@/components/ui/button"
import { MapPin, CreditCard, CheckCircle } from "lucide-react"
import Link from "next/link"
import { useRouter } from "next/navigation"

export default function CheckoutPage() {
  const [language, setLanguage] = useState<"en" | "ur">("en")
  const { cart, subtotal, clearCart } = useCart()
  const [currentStep, setCurrentStep] = useState<"address" | "shop" | "payment" | "confirmation">("address")
  const [address, setAddress] = useState("")
  const [selectedShop, setSelectedShop] = useState<number | null>(null)
  const [selectedPayment, setSelectedPayment] = useState<string | null>(null)
  const router = useRouter()

  const deliveryFee = subtotal > 0 ? 50 : 0
  const total = subtotal + deliveryFee

  const SHOPS = [
    { id: 1, name: "Green Bazaar", rating: 4.8, distance: "0.5 km", time: "15 mins", verified: true },
    { id: 2, name: "Fresh Mart", rating: 4.5, distance: "1.2 km", time: "25 mins", verified: true },
    { id: 3, name: "Daily Groceries", rating: 4.2, distance: "2 km", time: "35 mins", verified: false },
  ]

  const PAYMENT_METHODS = [
    { id: "cod", name: language === "en" ? "Cash on Delivery" : "نقد رقم پر ڈیلیوری", icon: "💵" },
    { id: "jazz", name: "JazzCash", icon: "💳" },
    { id: "easy", name: "EasyPaisa", icon: "💳" },
    { id: "card", name: language === "en" ? "Debit/Credit Card" : "ڈیبٹ/کریڈٹ کارڈ", icon: "🏧" },
  ]

  const handleOrderComplete = () => {
    clearCart()
    setCurrentStep("confirmation")
  }

  if (cart.length === 0) {
    return (
      <div className="min-h-screen bg-background flex flex-col items-center justify-center pb-24">
        <h1 className="text-2xl font-bold mb-4">{language === "en" ? "Cart Empty" : "کارٹ خالی ہے"}</h1>
        <p className="text-muted-foreground mb-6">
          {language === "en" ? "Add items to checkout" : "چیکاؤٹ کے لیے اشیاء شامل کریں"}
        </p>
        <Link href="/order">
          <Button className="bg-green-600 hover:bg-green-700">
            {language === "en" ? "Continue Shopping" : "خریداری جاری رکھیں"}
          </Button>
        </Link>
      </div>
    )
  }

  return (
    <div className="min-h-screen bg-background pb-24">
      <Header language={language} setLanguage={setLanguage} />

      <main className="container mx-auto max-w-2xl px-4 py-6">
        {currentStep === "confirmation" ? (
          <div className="text-center py-12">
            <CheckCircle className="w-16 h-16 text-green-600 mx-auto mb-4" />
            <h1 className="text-2xl font-bold mb-2">{language === "en" ? "Order Confirmed!" : "آرڈر تصدیق شدہ!"}</h1>
            <p className="text-muted-foreground mb-6">
              {language === "en" ? "Your order has been placed successfully" : "آپ کا آرڈر کامیابی سے رکھا گیا ہے"}
            </p>

            <Card className="p-6 mb-6 text-left">
              <p className="text-sm text-muted-foreground mb-1">{language === "en" ? "Order ID" : "آرڈر ID"}</p>
              <p className="text-lg font-bold text-green-600 mb-4">
                ORD-{Math.random().toString(36).substr(2, 9).toUpperCase()}
              </p>

              <div className="space-y-3 mb-4 pb-4 border-b">
                {cart.map((item) => (
                  <div key={item.id} className="flex justify-between text-sm">
                    <span>
                      {item.name} x{item.quantity}
                    </span>
                    <span className="font-semibold">Rs {item.price * item.quantity}</span>
                  </div>
                ))}
              </div>

              <div className="space-y-2 text-sm">
                <div className="flex justify-between">
                  <span>{language === "en" ? "Total" : "کل"}</span>
                  <span className="font-bold text-green-600">Rs {total}</span>
                </div>
                <div className="flex justify-between">
                  <span>{language === "en" ? "Payment" : "ادائیگی"}</span>
                  <span className="font-semibold">{selectedPayment}</span>
                </div>
              </div>
            </Card>

            <Link href="/order-tracking">
              <Button className="w-full bg-green-600 hover:bg-green-700 mb-2">
                {language === "en" ? "Track Order" : "آرڈر ٹریک کریں"}
              </Button>
            </Link>
            <Link href="/order">
              <Button variant="outline" className="w-full bg-transparent">
                {language === "en" ? "Continue Shopping" : "خریداری جاری رکھیں"}
              </Button>
            </Link>
          </div>
        ) : (
          <>
            {/* Step Indicators */}
            <div className="flex gap-2 mb-6 overflow-x-auto">
              {[
                { id: "address", label: language === "en" ? "Address" : "پتہ" },
                { id: "shop", label: language === "en" ? "Shop" : "دکان" },
                { id: "payment", label: language === "en" ? "Payment" : "ادائیگی" },
              ].map((step, index) => (
                <button
                  key={step.id}
                  onClick={() => setCurrentStep(step.id as any)}
                  className={`px-4 py-2 rounded-full text-sm font-semibold whitespace-nowrap transition-all ${
                    currentStep === step.id ? "bg-green-600 text-white" : "bg-muted text-muted-foreground"
                  }`}
                >
                  {index + 1}. {step.label}
                </button>
              ))}
            </div>

            {/* Address Step */}
            {currentStep === "address" && (
              <Card className="p-6 mb-6">
                <h2 className="text-lg font-bold mb-4 flex items-center gap-2">
                  <MapPin className="w-5 h-5" />
                  {language === "en" ? "Delivery Address" : "ڈیلیوری پتہ"}
                </h2>
                <input
                  type="text"
                  placeholder={language === "en" ? "Enter your address" : "اپنا پتہ درج کریں"}
                  value={address}
                  onChange={(e) => setAddress(e.target.value)}
                  className="w-full p-3 border rounded-lg mb-4"
                />
                <Button
                  onClick={() => setCurrentStep("shop")}
                  disabled={!address}
                  className="w-full bg-green-600 hover:bg-green-700 disabled:opacity-50"
                >
                  {language === "en" ? "Next: Select Shop" : "اگلا: دکان منتخب کریں"}
                </Button>
              </Card>
            )}

            {/* Shop Step */}
            {currentStep === "shop" && (
              <Card className="p-6 mb-6">
                <h2 className="text-lg font-bold mb-4">{language === "en" ? "Select Shop" : "دکان منتخب کریں"}</h2>
                <div className="space-y-3 mb-4">
                  {SHOPS.map((shop) => (
                    <button
                      key={shop.id}
                      onClick={() => setSelectedShop(shop.id)}
                      className={`w-full p-4 rounded-lg border-2 transition-all text-left ${
                        selectedShop === shop.id ? "border-green-600 bg-green-50" : "border-muted"
                      }`}
                    >
                      <div className="flex justify-between items-start">
                        <div>
                          <p className="font-bold">{shop.name}</p>
                          <p className="text-sm text-muted-foreground">
                            {shop.distance} • {shop.time} {shop.verified && "• ✓ Verified"}
                          </p>
                        </div>
                        <span className="text-sm font-semibold">⭐ {shop.rating}</span>
                      </div>
                    </button>
                  ))}
                </div>
                <Button
                  onClick={() => setCurrentStep("payment")}
                  disabled={!selectedShop}
                  className="w-full bg-green-600 hover:bg-green-700 disabled:opacity-50"
                >
                  {language === "en" ? "Next: Payment" : "اگلا: ادائیگی"}
                </Button>
              </Card>
            )}

            {/* Payment Step */}
            {currentStep === "payment" && (
              <Card className="p-6 mb-6">
                <h2 className="text-lg font-bold mb-4 flex items-center gap-2">
                  <CreditCard className="w-5 h-5" />
                  {language === "en" ? "Payment Method" : "ادائیگی کا طریقہ"}
                </h2>
                <div className="space-y-3 mb-6">
                  {PAYMENT_METHODS.map((method) => (
                    <button
                      key={method.id}
                      onClick={() => setSelectedPayment(method.name)}
                      className={`w-full p-4 rounded-lg border-2 transition-all flex items-center gap-3 ${
                        selectedPayment === method.name ? "border-green-600 bg-green-50" : "border-muted"
                      }`}
                    >
                      <span className="text-2xl">{method.icon}</span>
                      <span className="font-semibold">{method.name}</span>
                    </button>
                  ))}
                </div>

                {/* Order Summary */}
                <Card className="bg-muted p-4 mb-4">
                  <div className="space-y-2 text-sm">
                    <div className="flex justify-between">
                      <span>{language === "en" ? "Subtotal" : "کل رقم"}</span>
                      <span>Rs {subtotal}</span>
                    </div>
                    <div className="flex justify-between">
                      <span>{language === "en" ? "Delivery" : "ڈیلیوری"}</span>
                      <span>Rs {deliveryFee}</span>
                    </div>
                    <div className="flex justify-between font-bold pt-2 border-t">
                      <span>{language === "en" ? "Total" : "کل"}</span>
                      <span className="text-green-600">Rs {total}</span>
                    </div>
                  </div>
                </Card>

                <Button
                  onClick={handleOrderComplete}
                  disabled={!selectedPayment}
                  className="w-full bg-green-600 hover:bg-green-700 disabled:opacity-50"
                >
                  {language === "en" ? "Place Order" : "آرڈر رکھیں"}
                </Button>
              </Card>
            )}
          </>
        )}
      </main>

      <BottomNav language={language} />
    </div>
  )
}
