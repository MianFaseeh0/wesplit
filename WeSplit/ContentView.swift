//
//  ContentView.swift
//  WeSplit
//
//  Created by Mian Faseeh on 23/10/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var noOfUser = 2
    @State private var tipPerc = 15
    @State private var checkAmount = 0.0
    @FocusState private var amountIsFocused: Bool
    let tipPercentages = [10, 15, 20,25,]
    

    var totalPerPerson: Double {
        guard noOfUser > 0 else { return 0 }

        let tipAmount = checkAmount * Double(tipPerc) / 100
        let grandTotal = checkAmount + tipAmount

        return grandTotal / Double(noOfUser)
    }

    let namesOfStudents = ["harry", "hermoinieee", "ron"]
    var body: some View {
        NavigationStack {
            Form{
                Section{
                    TextField("amount", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD")      ).keyboardType(.numberPad)
                        .focused($amountIsFocused)
                    Picker("NO. of People", selection: $noOfUser){
                        ForEach(1..<100, id: \.self){
                            Text("\($0) People")
                        }
                    }
                   
                    
                }
                Section("Enter tip percentage"){
                    
                    Picker("Tip Percentage", selection: $tipPerc) {
                        ForEach(tipPercentages, id: \.self) { percentage in
                            Text("\(percentage)%")
                                .tag(percentage)
                        }
                    }
                    .pickerStyle(.segmented)

                }
                Section{
                    Text(
                        totalPerPerson,
                        format: .currency(
                            code: Locale.current.currency?.identifier ?? "USD"
                        )
                    )
                }
            }
            .navigationTitle("display")
             .navigationBarTitleDisplayMode(.inline)
             
             .toolbar {
                 ToolbarItemGroup(placement: .topBarTrailing) {
                     if amountIsFocused {
                         Spacer()
                         Button("Done") {
                             amountIsFocused = false
                         }
                     }
                 }
             }

       }
    }
}


#Preview {
    ContentView()
}
