"use client"

import { useEffect, useRef } from "react"

interface Particle {
    x: number
    y: number
    vx: number
    vy: number
    size: number
    color: string
    life: number
}

export default function ConfettiBackground() {
    const canvasRef = useRef<HTMLCanvasElement>(null)
    const particlesRef = useRef<Particle[]>([])
    const mouseRef = useRef({ x: 0, y: 0 })
    const animationFrameRef = useRef<number | undefined>(undefined)

    useEffect(() => {
        const canvas = canvasRef.current
        if (!canvas) return

        const ctx = canvas.getContext("2d")
        if (!ctx) return

        // Set canvas size
        const resizeCanvas = () => {
            canvas.width = window.innerWidth
            canvas.height = window.innerHeight
        }
        resizeCanvas()
        window.addEventListener("resize", resizeCanvas)

        // Green color palette
        const colors = ["#22c55e", "#16a34a", "#4ade80", "#86efac", "#15803d"]

        // Mouse move handler - Create particles on move
        const handleMouseMove = (e: MouseEvent) => {
            mouseRef.current = { x: e.clientX, y: e.clientY }

            // Add new particles at mouse position
            for (let i = 0; i < 3; i++) {
                particlesRef.current.push({
                    x: e.clientX,
                    y: e.clientY,
                    vx: (Math.random() - 0.5) * 2, // Random horizontal spread
                    vy: (Math.random() - 0.5) * 2, // Random vertical spread
                    size: Math.random() * 4 + 2,
                    color: colors[Math.floor(Math.random() * colors.length)],
                    life: 1, // Full life
                })
            }
        }
        window.addEventListener("mousemove", handleMouseMove)

        // Animation loop
        const animate = () => {
            ctx.clearRect(0, 0, canvas.width, canvas.height)

            // Update and draw particles
            for (let i = 0; i < particlesRef.current.length; i++) {
                const p = particlesRef.current[i]

                // Move particle
                p.x += p.vx
                p.y += p.vy

                // Reduce life/size
                p.life -= 0.02
                p.size -= 0.05

                // Draw
                ctx.globalAlpha = p.life
                ctx.fillStyle = p.color
                ctx.beginPath()
                ctx.arc(p.x, p.y, Math.max(0, p.size), 0, Math.PI * 2)
                ctx.fill()

                // Remove dead particles
                if (p.life <= 0 || p.size <= 0) {
                    particlesRef.current.splice(i, 1)
                    i--
                }
            }
            ctx.globalAlpha = 1 // Reset alpha

            animationFrameRef.current = requestAnimationFrame(animate)
        }

        animate()

        // Pause when tab not visible
        const handleVisibilityChange = () => {
            if (document.hidden) {
                if (animationFrameRef.current) {
                    cancelAnimationFrame(animationFrameRef.current)
                }
            } else {
                animate()
            }
        }
        document.addEventListener("visibilitychange", handleVisibilityChange)

        // Cleanup
        return () => {
            window.removeEventListener("resize", resizeCanvas)
            window.removeEventListener("mousemove", handleMouseMove)
            document.removeEventListener("visibilitychange", handleVisibilityChange)
            if (animationFrameRef.current) {
                cancelAnimationFrame(animationFrameRef.current)
            }
        }
    }, [])

    return (
        <canvas
            ref={canvasRef}
            className="fixed inset-0 pointer-events-none"
            style={{ zIndex: 0 }}
        />
    )
}
