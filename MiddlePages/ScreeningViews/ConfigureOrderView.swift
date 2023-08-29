//
//  ConfigureOrderView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/24/23.
//

import SwiftUI

struct ConfigureOrderView: View {
    @ObservedObject var orderModel: ConfigureOrderViewModel

   @State var isChecked  = false
   
    var body: some View {
            ZStack {
                Color.background.ignoresSafeArea()
                VStack(alignment: .leading, spacing: 20) {
                    Text("Configure Order")
                        .font(.inriaBold)
                    Text("""
                        The following items will appear in the report.
                        You can tap and hold to drag items to customize the order of items to display:
                        """)
                        .font(.custom("InriaSans-regular", size: 34))
                        .padding(.bottom, 40)
                    Text("Opt-out")
                        .font(.custom("InriaSans-bold", size: 30))
                        .frame(maxWidth: .infinity, alignment: .trailing)
                    List {
                        ForEach(orderModel.OrderItems) { item in
                            HStack {
                                Image(systemName: "line.3.horizontal")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 25, height: 25)
                                    .foregroundColor(.gray)
                                    .offset(y: -3)
                                    .padding(.trailing, 20)
                                Text(item.name)
                                    .font(.custom("InriaSans-regular", size: 30))
                                    .padding(.bottom, 10)
                                Spacer()
                               CheckBoxViewModel(isChecked: $isChecked)
                                    .padding(.trailing, 20)

                            }
                        }.onMove(perform: orderModel.moveItem)
                         .listRowSeparator(.hidden)
                         .listRowBackground(Color.background)
                    }.listStyle(PlainListStyle())
                }.padding()
            }
        }
    
}

struct ConfigureOrderView_previews: PreviewProvider {
    static var previews: some View {
            ConfigureOrderView(orderModel: ConfigureOrderViewModel())
    }
}

