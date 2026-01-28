"use client"

import { useEffect, useState } from "react"
import { motion } from "framer-motion"

export default function SplashScreen({ onFinish }: { onFinish: () => void }) {
    useEffect(() => {
        const timer = setTimeout(() => {
            onFinish()
        }, 4000) // 4 seconds duration

        return () => clearTimeout(timer)
    }, [onFinish])

    return (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-green-700">
            <div className="relative w-full h-full flex items-center justify-center overflow-hidden">
                {/* Flag Pattern Background */}
                <div className="absolute inset-0 flex">
                    <div className="w-1/3 h-full bg-white" />
                    <div className="w-2/3 h-full bg-green-700" />
                </div>

                {/* Animated Content */}
                <motion.div
                    initial={{ scale: 0.5, opacity: 0 }}
                    animate={{ scale: 1, opacity: 1 }}
                    transition={{ duration: 0.5, type: "spring" }}
                    className="relative z-10 flex flex-col items-center"
                >
                    {/* Crescent and Star */}
                    <div className="relative w-48 h-48">
                        <motion.div
                            initial={{ rotate: -45, opacity: 0 }}
                            animate={{ rotate: 0, opacity: 1 }}
                            transition={{ delay: 0.3, duration: 0.8 }}
                            className="absolute inset-0 flex items-center justify-center"
                        >
                            {/* Crescent */}
                            <div className="w-32 h-32 rounded-full bg-white relative -left-4">
                                <div className="absolute top-2 right-2 w-28 h-28 rounded-full bg-green-700" />
                            </div>
                            {/* Star */}
                            <div className="absolute top-10 right-8 text-white text-6xl transform rotate-12">
                                ★
                            </div>
                        </motion.div>
                    </div>

                    {/* Text */}
                    <motion.h1
                        initial={{ y: 20, opacity: 0 }}
                        animate={{ y: 0, opacity: 1 }}
                        transition={{ delay: 0.8 }}
                        className="mt-8 text-3xl font-bold text-white tracking-wider"
                    >
                        KP SAHULAT
                    </motion.h1>
                </motion.div>
            </div>
        </div>
    )
}
