"use client"

import { useState } from "react"
import { useCart } from "@/lib/cart-context"
import Header from "@/components/header"
import BottomNav from "@/components/bottom-nav"
import CartSheet from "@/components/cart-sheet"
import { Card } from "@/components/ui/card"
import { Button } from "@/components/ui/button"
import { Plus, Minus, ShoppingCart, Truck } from "lucide-react"

const PRODUCTS = [
  { id: 1, name: "Tomatoes", price: 80, unit: "kg", img: "🍅" },
  { id: 2, name: "Onions", price: 60, unit: "kg", img: "🧅" },
  { id: 3, name: "Potatoes", price: 40, unit: "kg", img: "🥔" },
  { id: 4, name: "Chicken", price: 280, unit: "kg", img: "🍗" },
  { id: 5, name: "Milk", price: 120, unit: "liter", img: "🥛" },
  { id: 6, name: "Eggs", price: 240, unit: "dozen", img: "🥚" },
]

export default function OrderPage() {
  const [language, setLanguage] = useState<"en" | "ur">("en")
  const { addToCart, cart, updateQuantity } = useCart()

  const subtotal = cart.reduce((sum, item) => sum + item.price * item.quantity, 0)
  const deliveryFee = subtotal > 0 ? 50 : 0
  const total = subtotal + deliveryFee

  return (
    <div className="min-h-screen bg-background pb-24">
      <Header language={language} setLanguage={setLanguage} />

      <main className="container mx-auto max-w-4xl px-4 py-6">
        <h2 className="text-2xl font-bold mb-4">{language === "en" ? "Order Now" : "اب آرڈر کریں"}</h2>

        <div className="grid grid-cols-2 gap-3 mb-6">
          {PRODUCTS.map((product) => (
            <Card key={product.id} className="p-4 hover:shadow-lg transition-shadow">
              <div className="text-4xl mb-2">{product.img}</div>
              <h3 className="font-bold text-sm mb-1">{product.name}</h3>
              <p className="text-xs text-muted-foreground mb-3">
                Rs {product.price}/{product.unit}
              </p>
              <Button
                size="sm"
                onClick={() => addToCart({ ...product, quantity: 1 })}
                className="w-full bg-green-600 hover:bg-green-700"
              >
                {language === "en" ? "Add" : "شامل کریں"}
              </Button>
            </Card>
          ))}
        </div>

        {/* Cart Summary */}
        {cart.length > 0 && (
          <Card className="p-4 mb-6">
            <h3 className="font-bold mb-3">{language === "en" ? "Your Order" : "آپ کا آرڈر"}</h3>
            <div className="space-y-2 mb-4">
              {cart.map((item) => (
                <div key={item.id} className="flex items-center justify-between">
                  <div className="flex-1">
                    <p className="font-semibold text-sm">{item.name}</p>
                    <p className="text-xs text-muted-foreground">
                      Rs {item.price}/{item.unit}
                    </p>
                  </div>
                  <div className="flex items-center gap-2">
                    <Button
                      size="icon"
                      variant="outline"
                      className="h-6 w-6 bg-transparent"
                      onClick={() => updateQuantity(item.id, item.quantity - 1)}
                    >
                      <Minus className="w-3 h-3" />
                    </Button>
                    <span className="w-6 text-center font-semibold">{item.quantity}</span>
                    <Button
                      size="icon"
                      variant="outline"
                      className="h-6 w-6 bg-transparent"
                      onClick={() => updateQuantity(item.id, item.quantity + 1)}
                    >
                      <Plus className="w-3 h-3" />
                    </Button>
                  </div>
                  <div className="text-right font-bold">Rs {item.price * item.quantity}</div>
                </div>
              ))}
            </div>

            <div className="border-t border-border pt-3 space-y-2">
              <div className="flex justify-between text-sm">
                <span>{language === "en" ? "Subtotal" : "کل رقم"}</span>
                <span className="font-semibold">Rs {subtotal}</span>
              </div>
              <div className="flex justify-between text-sm">
                <span className="flex items-center gap-1">
                  <Truck className="w-4 h-4" />
                  {language === "en" ? "Delivery" : "ڈیلیوری"}
                </span>
                <span className="font-semibold">Rs {deliveryFee}</span>
              </div>
              <div className="flex justify-between text-base font-bold pt-2 border-t">
                <span>{language === "en" ? "Total" : "کل"}</span>
                <span className="text-primary">Rs {total}</span>
              </div>
            </div>

            <Button className="w-full mt-4">
              <ShoppingCart className="w-4 h-4 mr-2" />
              {language === "en" ? "Checkout" : "ادائیگی"}
            </Button>
          </Card>
        )}

        {cart.length === 0 && (
          <Card className="p-12 text-center">
            <ShoppingCart className="w-12 h-12 text-muted-foreground mx-auto mb-4 opacity-50" />
            <p className="text-muted-foreground">{language === "en" ? "Cart is empty" : "ڈبہ خالی ہے"}</p>
          </Card>
        )}
      </main>

      <CartSheet language={language} />
      <BottomNav language={language} />
    </div>
  )
}
