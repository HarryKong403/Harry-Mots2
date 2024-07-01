//
//  CompareSimilar.swift
//  MiddlePages
//
//  Created by Ashani Sinha on 5/15/24.
//

import SwiftUI
import SwiftUICharts
import Charts

struct SchoolDistrictChildren: Identifiable {
    var id = UUID().uuidString
    var NumberChildren: Int
    var DistrictName: String
}

struct ZipCodeChildren: Identifiable {
    var id = UUID().uuidString
    var NumberChildren: Int
    var ZipCode: String
}


struct CityChildren: Identifiable {
    var id = UUID().uuidString
    var NumberChildren: Int
    var CityName: String
}

struct SchoolChildren: Identifiable {
    var id = UUID().uuidString
    var NumberChildren: Int
    var SchoolName: String
}

func percentages(from data: [CityChildren]) -> [Double] {
    let totalChildren = data.reduce(0) { $0 + $1.NumberChildren }
    return data.map { Double($0.NumberChildren) / Double(totalChildren) }
}

func percentages(from data: [SchoolChildren]) -> [Double] {
    let totalChildren = data.reduce(0) { $0 + $1.NumberChildren }
    return data.map { Double($0.NumberChildren) / Double(totalChildren) }
    
}

func percentages(from data: [ZipCodeChildren]) -> [Double] {
    let totalChildren = data.reduce(0) { $0 + $1.NumberChildren }
    return data.map { Double($0.NumberChildren) / Double(totalChildren) }
}

func percentages(from data: [SchoolDistrictChildren]) -> [Double] {
    let totalChildren = data.reduce(0) { $0 + $1.NumberChildren }
    return data.map { Double($0.NumberChildren) / Double(totalChildren) }
}

struct CompareSimilar: View {
    @State private var showConstantMenu = false
    @State private var showComparisonSettings = false
    
    @State private var cityData = [
        CityChildren(NumberChildren: 10, CityName: "Costa Mesa"),
        CityChildren(NumberChildren: 20, CityName: "Newport Beach"),
        CityChildren(NumberChildren: 30, CityName: "Laguna Beach")
    ]
    
    @State private var schoolData = [
        SchoolChildren(NumberChildren: 15, SchoolName: "Elementary A"),
        SchoolChildren(NumberChildren: 25, SchoolName: "Elementary B"),
        SchoolChildren(NumberChildren: 35, SchoolName: "Elementary C")
    ]
    
    @State private var districtData = [
        SchoolDistrictChildren(NumberChildren: 40, DistrictName: "District 1"),
        SchoolDistrictChildren(NumberChildren: 50, DistrictName: "District 2"),
        SchoolDistrictChildren(NumberChildren: 60, DistrictName: "District 3")
    ]
    
    @State private var zipCodeData = [
        ZipCodeChildren(NumberChildren: 70, ZipCode: "92626"),
        ZipCodeChildren(NumberChildren: 80, ZipCode: "92627"),
        ZipCodeChildren(NumberChildren: 90, ZipCode: "92628")
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack {
                    Text("Compare Similar Children Or Locations")
                        .font(.inriaBold)
                    
                    HStack {
                        Button(" Child Selection    ") {}
                            .font(.system(size: 25))
                            .background(Color.orange)
                            .foregroundColor(Color.black)
                            .cornerRadius(20)
                            .padding()
                        
                        Button(" Comparison Settings   ") {
                            showComparisonSettings = true
                        }
                            .font(.system(size: 25))
                            .background(Color.orange)
                            .foregroundColor(Color.black)
                            .cornerRadius(20)
                            .padding()
                        
                        Button(" Constants   ") {
                            showConstantMenu.toggle()
                        }
                        .font(.system(size: 25))
                        .background(Color.orange)
                        .foregroundColor(Color.black)
                        .cornerRadius(20)
                        .padding()
                    }
                    
                    TabView {
                        CityChartView(cityData: cityData)
                            .tabItem {
                                Label("City", systemImage: "building.2")
                            }
                        
                        SchoolChartView(schoolData: schoolData)
                            .tabItem {
                                Label("School", systemImage: "books.vertical")
                            }
                        
                        DistrictChartView(districtData: districtData)
                            .tabItem {
                                Label("School District", systemImage: "building.2.crop.circle")
                            }
                        
                        ZipCodeChartView(zipCodeData: zipCodeData)
                            .tabItem {
                                Label("Zip Code", systemImage: "map")
                            }
                    }
                    .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
                    
                    Spacer()
                }
                
                if showConstantMenu {
                    Color.black.opacity(0.5)
                        .ignoresSafeArea()
                        .onTapGesture {
                            // Dismiss the menu when tapping outside of it
                            showConstantMenu = false
                        }
                    
                    VStack {
                        ConstantMenu()
                            .frame(width: 280, height: 500)
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(radius: 10)
                    }
                }
            }
        }
        .navigationDestination(isPresented: $showComparisonSettings) {
            ComparisonSettings()
        }
    }
}

struct DistrictChartView: View {
    var districtData: [SchoolDistrictChildren]
    
    var body: some View {
        VStack {
            Text("School District")
                .font(.inriaBold)
                .padding()
            Text("Disability: ")
                .font(.inria)
            Text("Severity: ")
                .font(.inria)
            Text("Compare:")
                .font(.inria)
            Chart {
                ForEach(districtData) { d in
                    BarMark(x: PlottableValue.value("District", d.DistrictName), y: PlottableValue.value("Number of Children", d.NumberChildren
                        )
                    )
                    .foregroundStyle(by: PlottableValue.value("District", d.DistrictName)) // Add foregroundStyle
                    
                    
                }
                
            } // end chart
            .chartYAxis {
                AxisMarks(position: .leading) { mark in
                    AxisValueLabel()
                    AxisGridLine()
                }
            }

            .chartXAxis{}
            
            
            //adding in pie chart.
            // call pie chart view
            PieChartView(data: percentages(from: districtData), title: "District Children")
           //     .chartStyle(ChartStyle(backgroundColor: .white, foregroundColor: .red))
                .chartOverlay { chartProxy in
                    GeometryReader { geometry in
                        let frame = geometry[chartProxy.plotAreaFrame]
                    }
                }

            
        }
        .padding()
    }
}

struct ZipCodeChartView: View {
    var zipCodeData: [ZipCodeChildren]
    
    var body: some View {
        VStack {
            Text("Zip Code")
                .font(.inriaBold)
                .padding()
            Text("Disability: ")
                .font(.inria)
            Text("Severity: ")
                .font(.inria)
            Text("Compare:")
                .font(.inria)
            Chart {
                ForEach(zipCodeData) { d in
                    BarMark(x: PlottableValue.value("Zip Code", d.ZipCode), y: PlottableValue.value("Number of Children", d.NumberChildren))
                        .foregroundStyle(by: PlottableValue.value("Zip Code", d.ZipCode)) // Add foregroundStyle

                }
            }
            .chartYAxis {
                AxisMarks(position: .leading) { mark in
                    AxisValueLabel()
                    AxisGridLine()
                }
            }
            .chartXAxis{}
            PieChartView(data: percentages(from: zipCodeData), title: "Zipcode Children")

        }
        .padding()
    }
}


struct CityChartView: View {
        var cityData: [CityChildren]
    
    var body: some View {
        ScrollView{
            VStack {
                Text("City")
                    .font(.inriaBold)
                    .padding()
                Text("Disability: ")
                    .font(.inria)
                Text("Severity: ")
                    .font(.inria)
                Text("Compare:")
                    .font(.inria)
                Chart {
                    ForEach(cityData) { d in
                        BarMark(x: PlottableValue.value("City", d.CityName), y: PlottableValue.value("Number of Children", d.NumberChildren))
                            .foregroundStyle(by: PlottableValue.value("City", d.CityName)) // Add foregroundStyle
                        
                    }
                }
                .chartYAxis {
                    AxisMarks(position: .leading) { mark in
                        AxisValueLabel()
                        AxisGridLine()
                    }
                }
                .chartXAxis{}
                .frame(width: 800, height: 800)
                //call pie chart
                PieChartView(data: percentages(from: cityData), title: "City Children")
                
                scatController(
                    compare: false,
                    POLin: 100,
                    POLcomp: false,
                    POLin1: 200,
                    median: 30
                    // mean: 4,
                    // std: 5,
                    // vari: 6,
                    // magnify: true
                )
                .frame(width: UIScreen.main.bounds.width - 50 - 160, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
                
            }
            .padding()
            
        }
    } // end scroll
    
}

struct SchoolChartView: View {
    var schoolData: [SchoolChildren]
    
    var body: some View {
        VStack {
            Text("School")
                .font(.inriaBold)
                .padding()
            Text("Disability: ")
                .font(.inria)
            Text("Severity: ")
                .font(.inria)
            Text("Compare:")
                .font(.inria)
            Chart {
                ForEach(schoolData) { d in
                    BarMark(
                        x: PlottableValue.value("School", d.SchoolName),
                        y: PlottableValue.value("Number of Children", d.NumberChildren)
                    )
                    .foregroundStyle(by: PlottableValue.value("School", d.SchoolName)) // Add foregroundStyle
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading) { mark in
                    AxisValueLabel()
                    AxisGridLine()
                }
            }
            .chartXAxis{}
            
            PieChartView(data: percentages(from: schoolData), title: "School Children")
        }
        .padding()
    }
}

struct CompareSimilarPreview: PreviewProvider {
    static var previews: some View {
        CompareSimilar()
    }
}

struct ConstantMenu: View {
    var body: some View {
        VStack {
            Text("Constants")
                .font(.inriaSmall)
            
            HStack {
                Image(systemName: "text.justify")
                Text("Fundamental Awareness")
                    .font(.inriaSmall)
                Spacer()
            }
            .frame(height: 50)
            
            HStack {
                Image(systemName: "text.justify")
                Text("Idioms")
                    .font(.inriaSmall)
                Spacer()
            }
            .frame(height: 50)
            
            HStack {
                Image(systemName: "text.justify")
                Text("Typical")
                    .font(.inriaSmall)
                Spacer()
            }
            .frame(height: 50)
            
            HStack {
                Image(systemName: "text.justify")
                Text("Needs Improvement")
                    .font(.inriaSmall)
                Spacer()
            }
            .frame(height: 50)
            
            HStack {
                Image(systemName: "text.justify")
                Text("Above Typical")
                    .font(.inriaSmall)
                Spacer()
            }
            .frame(height: 50)
            
            HStack {
                Image(systemName: "text.justify")
                Text("Severe")
                    .font(.inriaSmall)
                Spacer()
            }
            .frame(height: 50)
        }
        .padding(32)
        .background(Color.white)
        .cornerRadius(10)
        .shadow(radius: 10)
    }
}
