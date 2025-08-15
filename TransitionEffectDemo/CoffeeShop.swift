//
//  CoffeeShop.swift
//  TransitionEffectDemo
//
//  Created by Aleksei Baryzhikov on 14.08.25.
//

import UIKit

struct CoffeeShop {
    let name: String
    let description: String
    let imageName: String // We'll use SF Symbols for simplicity.
    let walkingDistance: String
    let openHours: String
    let color: UIColor
}

let coffeeShops: [CoffeeShop] = [
    CoffeeShop(name: "The Grind House", description: "A classic spot for espresso lovers. Features a rustic interior and locally roasted beans.", imageName: "cup.and.saucer.fill", walkingDistance: "5 min walk", openHours: "7:00 AM - 6:00 PM", color: .brown),
    CoffeeShop(name: "Morning Brew", description: "Bright and airy cafe perfect for a morning pick-me-up. Offers a wide variety of pastries.", imageName: "sunrise.fill", walkingDistance: "12 min walk", openHours: "6:30 AM - 4:00 PM", color: .orange),
    CoffeeShop(name: "Late Night Java", description: "Open late for students and night owls. Cozy atmosphere with plenty of outlets.", imageName: "moon.stars.fill", walkingDistance: "8 min walk", openHours: "3:00 PM - 2:00 AM", color: .systemIndigo),
    CoffeeShop(name: "Steam & Foam", description: "Specializes in latte art and single-origin pour-overs. A true artisan experience.", imageName: "wand.and.stars", walkingDistance: "15 min walk", openHours: "8:00 AM - 5:00 PM", color: .systemTeal),
    CoffeeShop(name: "The Daily Bean", description: "A quick and friendly neighborhood coffee shop. Great for coffee on the go.", imageName: "bag.fill", walkingDistance: "3 min walk", openHours: "6:00 AM - 7:00 PM", color: .systemGreen),
    CoffeeShop(name: "Aroma Cafe", description: "Famous for its aromatic blends and comfortable seating. A perfect place to relax.", imageName: "wifi", walkingDistance: "10 min walk", openHours: "9:00 AM - 9:00 PM", color: .systemBlue),
    CoffeeShop(name: "The Book Nook", description: "A quiet place to read and enjoy a warm beverage. Thousands of books line the walls.", imageName: "books.vertical.fill", walkingDistance: "18 min walk", openHours: "10:00 AM - 8:00 PM", color: .systemRed),
    CoffeeShop(name: "Metropolis Coffee", description: "A modern, industrial-chic space with award-winning coffee.", imageName: "building.2.fill", walkingDistance: "7 min walk", openHours: "7:30 AM - 7:00 PM", color: .darkGray),
]
