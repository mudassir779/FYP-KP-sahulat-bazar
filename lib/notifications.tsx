"use client"

import { toast } from "sonner"
import { Bell, CheckCircle, AlertCircle, Info, X } from "lucide-react"

export const notify = {
    success: (message: string, description?: string) => {
        toast.success(message, {
            description,
            icon: <CheckCircle className="w-5 h-5" />,
            duration: 4000,
        })
    },

    error: (message: string, description?: string) => {
        toast.error(message, {
            description,
            icon: <AlertCircle className="w-5 h-5" />,
            duration: 5000,
        })
    },

    info: (message: string, description?: string) => {
        toast.info(message, {
            description,
            icon: <Info className="w-5 h-5" />,
            duration: 4000,
        })
    },

    priceAlert: (product: string, price: string) => {
        toast.custom((t) => (
            <div className="bg-white dark:bg-gray-800 rounded-lg shadow-xl p-4 flex items-start gap-3 border-l-4 border-green-600">
                <Bell className="w-5 h-5 text-green-600 mt-0.5" />
                <div className="flex-1">
                    <h4 className="font-bold text-gray-900 dark:text-white">Price Alert!</h4>
                    <p className="text-sm text-gray-600 dark:text-gray-300">
                        {product} is now {price}
                    </p>
                </div>
                <button
                    onClick={() => toast.dismiss(t)}
                    className="text-gray-400 hover:text-gray-600 dark:hover:text-gray-200"
                >
                    <X className="w-4 h-4" />
                </button>
            </div>
        ))
    },

    orderUpdate: (orderId: string, status: string) => {
        toast.custom((t) => (
            <div className="bg-white dark:bg-gray-800 rounded-lg shadow-xl p-4 flex items-start gap-3 border-l-4 border-blue-600">
                <CheckCircle className="w-5 h-5 text-blue-600 mt-0.5" />
                <div className="flex-1">
                    <h4 className="font-bold text-gray-900 dark:text-white">Order Update</h4>
                    <p className="text-sm text-gray-600 dark:text-gray-300">
                        Order #{orderId} is now {status}
                    </p>
                </div>
                <button
                    onClick={() => toast.dismiss(t)}
                    className="text-gray-400 hover:text-gray-600 dark:hover:text-gray-200"
                >
                    <X className="w-4 h-4" />
                </button>
            </div>
        ))
    },
}
