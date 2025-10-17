//
//  Pizza.swift
//  MidtermBryan
//
//  Created by Bryan Williams on 2025-10-17.
//  Student ID: 991706032
//

import Foundation

struct Pizza{
    var pizzaSize: Size
    var Pepperoni: Bool
    var Olives: Bool
    var Tips: Bool
    var numOfPizzas: Int
    var totalPrice: Double {
        get{
            var total = pizzaSize.rawValue * Double(numOfPizzas)
            if(Pepperoni && Olives){
                total += 2
            }
            else if(Pepperoni || Olives){
                total += 1
            }
            if(Tips){
                total += TipValue
            }
            return total
        }
    }
    var TipValue: Double{
        get{
            return pizzaSize.rawValue * 0.2
        }
    }
    
    init(pizzaSize: Size, Pepperoni: Bool, Olives: Bool, Tips: Bool, numOfPizzas: Int) {
        self.pizzaSize = pizzaSize
        self.Pepperoni = Pepperoni
        self.Tips = Tips
        self.Olives = Olives
        self.numOfPizzas = numOfPizzas
    }
}
enum Size: Double{
    case Small = 10.00
    case Medium = 12.00
    case Large = 15.00
}
