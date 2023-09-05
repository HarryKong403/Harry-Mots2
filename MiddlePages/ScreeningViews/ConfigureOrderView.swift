//
//  ConfigureOrderView.swift
//  MiddlePages
//
//  Created by Romaric Allahramadji on 8/24/23.
//

import SwiftUI

struct ConfigureOrderView: View {
    @ObservedObject var orderModel: ConfigureOrderViewModel
    @StateObject var session: SessionModel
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
                        ForEach(orderModel.OrderItems.indices, id: \.self) { index in
                            let item = orderModel.OrderItems[index]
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
                                CheckBoxViewModel(isChecked: $orderModel.OrderItems[index].isOptedOut)
                                    .padding(.trailing, 20)
                                    .onTapGesture {
                                        if orderModel.OrderItems[index].isOptedOut {
                                            if item.name == "Bar Chart" {
                                                session.barChartIsChecked.toggle()
                                            }
                                        }
                                    }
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
    static let orderItem: [ConfigureOrderModel] = [ConfigureOrderModel(name: "Run")]
    
    static var previews: some View {
        let session = SessionModel()
//        session.loadData(bundleName: "modular")
        ConfigureOrderView(orderModel: ConfigureOrderViewModel(OrderItems: orderItem ), session: session)
    }
}

