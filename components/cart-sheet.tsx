"use client"

import { useCart } from "@/lib/cart-context"
import { useState } from "react"
import { Sheet, SheetContent, SheetHeader, SheetTitle, SheetTrigger } from "@/components/ui/sheet"
import { Button } from "@/components/ui/button"
import { Plus, Minus, ShoppingCart, Trash2 } from "lucide-react"
import Link from "next/link"

export default function CartSheet({ language }: { language: "en" | "ur" }) {
  const { cart, updateQuantity, removeFromCart, subtotal, cartCount } = useCart()
  const [isOpen, setIsOpen] = useState(false)
  const deliveryFee = subtotal > 0 ? 50 : 0
  const total = subtotal + deliveryFee

  return (
    <Sheet open={isOpen} onOpenChange={setIsOpen}>
      <SheetTrigger asChild>
        <button className="fixed bottom-24 right-4 bg-green-600 text-white rounded-full p-4 shadow-lg hover:bg-green-700 transition-colors z-40 flex items-center justify-center w-14 h-14 md:bottom-32">
          <ShoppingCart className="w-6 h-6" />
          {cartCount > 0 && (
            <span className="absolute -top-2 -right-2 bg-red-500 text-white text-xs font-bold rounded-full w-6 h-6 flex items-center justify-center">
              {cartCount}
            </span>
          )}
        </button>
      </SheetTrigger>

      <SheetContent side="bottom" className="h-[90vh] rounded-t-2xl">
        <SheetHeader className="mb-4">
          <SheetTitle>{language === "en" ? "Shopping Cart" : "شاپنگ کارٹ"}</SheetTitle>
        </SheetHeader>

        {cart.length > 0 ? (
          <div className="flex flex-col h-full">
            <div className="flex-1 overflow-y-auto space-y-3 mb-4">
              {cart.map((item) => (
                <div key={item.id} className="flex items-center gap-3 p-3 bg-muted rounded-lg">
                  <div className="text-2xl">{item.img}</div>
                  <div className="flex-1">
                    <p className="font-semibold text-sm">{item.name}</p>
                    <p className="text-xs text-muted-foreground">
                      Rs {item.price}/{item.unit}
                    </p>
                  </div>
                  <div className="flex items-center gap-1">
                    <Button
                      size="icon"
                      variant="outline"
                      className="h-6 w-6 bg-transparent"
                      onClick={() => updateQuantity(item.id, item.quantity - 1)}
                    >
                      <Minus className="w-3 h-3" />
                    </Button>
                    <span className="w-4 text-center text-sm font-semibold">{item.quantity}</span>
                    <Button
                      size="icon"
                      variant="outline"
                      className="h-6 w-6 bg-transparent"
                      onClick={() => updateQuantity(item.id, item.quantity + 1)}
                    >
                      <Plus className="w-3 h-3" />
                    </Button>
                  </div>
                  <Button
                    size="icon"
                    variant="ghost"
                    className="h-6 w-6 text-red-500"
                    onClick={() => removeFromCart(item.id)}
                  >
                    <Trash2 className="w-3 h-3" />
                  </Button>
                </div>
              ))}
            </div>

            <div className="border-t pt-3 space-y-2 mb-4">
              <div className="flex justify-between text-sm">
                <span>{language === "en" ? "Subtotal" : "کل رقم"}</span>
                <span className="font-semibold">Rs {subtotal}</span>
              </div>
              <div className="flex justify-between text-sm">
                <span>{language === "en" ? "Delivery" : "ڈیلیوری"}</span>
                <span className="font-semibold">Rs {deliveryFee}</span>
              </div>
              <div className="flex justify-between font-bold pt-2 border-t">
                <span>{language === "en" ? "Total" : "کل"}</span>
                <span className="text-green-600">Rs {total}</span>
              </div>
            </div>

            <Link href="/checkout" className="w-full" onClick={() => setIsOpen(false)}>
              <Button className="w-full bg-green-600 hover:bg-green-700">
                {language === "en" ? "Proceed to Checkout" : "چیکاؤٹ جاری رکھیں"}
              </Button>
            </Link>
          </div>
        ) : (
          <div className="flex flex-col items-center justify-center h-full">
            <ShoppingCart className="w-12 h-12 text-muted-foreground mb-3 opacity-50" />
            <p className="text-muted-foreground">{language === "en" ? "Your cart is empty" : "آپ کا کارٹ خالی ہے"}</p>
          </div>
        )}
      </SheetContent>
    </Sheet>
  )
}
