//
//  DetailsView.swift
//  MidtermBryan
//
//  Created by Bryan Williams on 2025-10-17.
//  Student ID: 991706032
//

import SwiftUI

struct DetailsView: View {
    var pizza: Pizza
    var customer: String
    var body: some View {
        VStack{
            Text("Summary View").font(.title)
            Spacer()
            Text("Order Details:").font(.title2)
            Text("Hi \(customer)!")
            Text("Pizza Size: \(pizza.pizzaSize)")
            Text("Pizza Price: $\(pizza.pizzaSize.rawValue, specifier: "%.2f")")
            if(pizza.Olives || pizza.Pepperoni){
                Text("Toppings:")
                List{
                    if(pizza.Olives){
                        Text("Olives")
                    }
                    if(pizza.Pepperoni){
                        Text("Pepperoni")
                    }
                }.frame(height: 150)
            }
            if(pizza.Tips){
                Text("Tips: $\(pizza.TipValue, specifier: "%.2f")")
            }
            Text("Total Price: $\(pizza.totalPrice, specifier: "%.2f")")
            Spacer()
        }
        
    }
}
