//
//  OrderView.swift
//  MidtermBryan
//
//  Created by Bryan Williams on 2025-10-17.
//  Student ID: 991706032
//

import SwiftUI

struct OrderView: View {
    @State var customerName: String = ""
    @State var pepperoni: Bool = false
    @State var olives: Bool = false
    @State var size: Size = Size.Medium
    @State var pizzaCountString: String = "1";
    @State var addTips: Bool = false
    @State var pizzaCount: Int? = 1;
    @State var validData: String = ""
    @State var canNavigate: Bool = false
    var body: some View {
        NavigationView{
            VStack {
                Text("PizzaOrderView").font(.largeTitle)
                TextField("Customer Name", text: $customerName)
                Picker("Pizza Size", selection: $size){
                    Text("Small").tag(Size.Small)
                    Text("Medium").tag(Size.Medium)
                    Text("Large").tag(Size.Large)
                    
                }.pickerStyle(.segmented)
                Text("Toppings").font(.title2)
                Toggle(isOn: $pepperoni) {
                    Text("Pepperoni")
                }
                Toggle(isOn: $olives) {
                    Text("Olives")
                }
                Toggle(isOn: $addTips) {
                    Text("Add Tips")
                }
                TextField("1", text: $pizzaCountString).keyboardType(.numberPad)
                if(validData != ""){
                    Text(validData)
                        .foregroundStyle(.red)
                }
                Spacer()
                Button("Submit Order"){
                    pizzaCount = Int(pizzaCountString) ?? 0
                    if(pizzaCount != nil){
                        if(customerName == "" || pizzaCount! < 1){
                            validData = "Please Enter Valid Data"
                        }else{
                            validData = ""
                            canNavigate = true
                            
                        }
                    }else{
                        validData = "Please Enter Valid Data"
                    }
                }
                NavigationLink( destination: DetailsView(pizza: Pizza(pizzaSize: size, Pepperoni: pepperoni, Olives: olives,
                                                                      Tips: addTips,numOfPizzas: pizzaCount!), customer: customerName), isActive: $canNavigate){
                    Text("")
                }
            }
            .toolbar{
                
            }
        }
        .padding()
        
    }
}

func getDestination(){
    
}

#Preview {
    OrderView()
}
