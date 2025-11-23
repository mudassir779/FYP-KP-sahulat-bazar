"use client"

import { Star } from "lucide-react"
import { useState } from "react"

interface RatingProps {
    rating: number
    onRate?: (rating: number) => void
    readonly?: boolean
    size?: "sm" | "md" | "lg"
}

export default function Rating({ rating, onRate, readonly = false, size = "md" }: RatingProps) {
    const [hoverRating, setHoverRating] = useState(0)

    const sizeClasses = {
        sm: "w-4 h-4",
        md: "w-5 h-5",
        lg: "w-6 h-6"
    }

    return (
        <div className="flex items-center gap-1">
            {[1, 2, 3, 4, 5].map((star) => (
                <button
                    key={star}
                    onClick={() => !readonly && onRate?.(star)}
                    onMouseEnter={() => !readonly && setHoverRating(star)}
                    onMouseLeave={() => !readonly && setHoverRating(0)}
                    disabled={readonly}
                    className={`${readonly ? "cursor-default" : "cursor-pointer hover:scale-110"} transition-transform`}
                >
                    <Star
                        className={`${sizeClasses[size]} ${star <= (hoverRating || rating)
                                ? "fill-yellow-400 text-yellow-400"
                                : "fill-gray-200 text-gray-200 dark:fill-gray-600 dark:text-gray-600"
                            }`}
                    />
                </button>
            ))}
        </div>
    )
}

interface ReviewCardProps {
    userName: string
    rating: number
    comment: string
    date: string
    language?: "en" | "ur"
}

export function ReviewCard({ userName, rating, comment, date, language = "en" }: ReviewCardProps) {
    return (
        <div className="bg-white dark:bg-gray-800 rounded-lg p-4 shadow-sm border border-gray-200 dark:border-gray-700">
            <div className="flex items-start justify-between mb-2">
                <div>
                    <h4 className="font-semibold text-gray-900 dark:text-white">{userName}</h4>
                    <Rating rating={rating} readonly size="sm" />
                </div>
                <span className="text-xs text-gray-500 dark:text-gray-400">{date}</span>
            </div>
            <p className="text-gray-700 dark:text-gray-300 text-sm" dir={language === "ur" ? "rtl" : "ltr"}>
                {comment}
            </p>
        </div>
    )
}
