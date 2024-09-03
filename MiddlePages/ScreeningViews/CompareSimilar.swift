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
    let Color: Color
}

struct ZipCodeChildren: Identifiable {
    var id = UUID().uuidString
    var NumberChildren: Int
    var ZipCode: String
    let Color: Color

}


struct CityChildren: Identifiable {
    var id = UUID().uuidString
    var NumberChildren: Int
    var CityName: String
    let Color: Color

}

struct SchoolChildren: Identifiable {
    var id = UUID().uuidString
    var NumberChildren: Int
    var SchoolName: String
    let Color: Color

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

func extractNumberChildren(from data: [SchoolDistrictChildren]) -> [Int] {
    return data.map { $0.NumberChildren }
}

func extractNumberChildren(from data: [ZipCodeChildren]) -> [Int] {
    return data.map { $0.NumberChildren }
}

func extractNumberChildren(from data: [CityChildren]) -> [Int] {
    return data.map { $0.NumberChildren }
}

func extractNumberChildren(from data: [SchoolChildren]) -> [Int] {
    return data.map { $0.NumberChildren }
}


struct CompareSimilar: View {
    @State private var showConstantMenu = false
    @State private var showComparisonSettings = false
    
    @State private var cityData = [
        CityChildren(NumberChildren: 10, CityName: "Costa Mesa", Color: .orange),
        CityChildren(NumberChildren: 20, CityName: "Newport Beach", Color: .blue),
        CityChildren(NumberChildren: 30, CityName: "Laguna Beach", Color: .green)
    ]
    
    @State private var schoolData = [
        SchoolChildren(NumberChildren: 15, SchoolName: "Elementary A", Color: .orange),
        SchoolChildren(NumberChildren: 25, SchoolName: "Elementary B", Color: .blue),
        SchoolChildren(NumberChildren: 35, SchoolName: "Elementary C", Color: .green)
    ]
    
    @State private var districtData = [
        SchoolDistrictChildren(NumberChildren: 40, DistrictName: "District 1", Color: .orange),
        SchoolDistrictChildren(NumberChildren: 50, DistrictName: "District 2", Color: .green),
        SchoolDistrictChildren(NumberChildren: 60, DistrictName: "District 3", Color: .blue)
    ]
    
    @State private var zipCodeData = [
        ZipCodeChildren(NumberChildren: 70, ZipCode: "92626", Color: .orange),
        ZipCodeChildren(NumberChildren: 80, ZipCode: "92627", Color: .blue),
        ZipCodeChildren(NumberChildren: 90, ZipCode: "92628", Color: .green)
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
                    
//                    Button(action: {
//                        generatePDF()
//                    }, label: {
//                        Text(" Print as PDF ")
//                    })
//                    .font(.system(size: 25))
//                    .background(Color.orange)
//                    .foregroundColor(Color.black)
//                    .cornerRadius(20)
//                    .padding()

                    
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
                            .frame(width: 280, height: 450)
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
        ScrollView {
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
                .chartLegend(.hidden)
                .chartYAxis {
                    AxisMarks(position: .leading) { mark in
                        AxisValueLabel()
                            .font(.body)
                        AxisGridLine()
                    }
                }
                .chartXAxis{
                    AxisMarks(position: .bottom) { mark in
                        AxisValueLabel()
                            .font(.body)
                        AxisGridLine()
                    }
                }
                .frame(width: 800, height: 800)


                Group {
                           ZStack {
                                   RoundedRectangle(cornerRadius: 10)
                                       .fill(Color.white)
                                       .frame(maxWidth: 700, minHeight: 400)
                                   VStack {
                                       Text("Pie Chart")
                                           .font(.inria)
                                       Chart(districtData) { data in

                                           SectorMark(
                                            angle: .value("Pie Chart", data.NumberChildren), angularInset: 1.7
                                           )
                                           .foregroundStyle(data.Color)
                                           .cornerRadius(3)


                                       }.frame(maxWidth: 600, minHeight: 600, maxHeight: 600)
                                           .chartLegend(.hidden)
                                       HStack {
                                           ForEach(districtData, id: \.DistrictName) { data in
                                               HStack {
                                                   Circle()
                                                       .fill(data.Color)
                                                       .frame(width: 10, height: 10)
                                                   Text(data.DistrictName)
                                                       .font(.body)
                                               }
                                               .padding(.horizontal, 4)
                                           }
                                       }
                                       .padding(.top, 10)
                                   }
                           }
                       }

                    
                    .chartOverlay { chartProxy in
                        GeometryReader { geometry in
                            let frame = geometry[chartProxy.plotAreaFrame]
                        }
                    }
                    .padding()
                Text("Scatter Plot")
                    .font(.inria)
                
                let customData = extractNumberChildren(from: districtData)
                let barDataCompare = [400,150,330]

                scatController(
                    compare: false,
                    POLin: 100,
                    POLcomp: false,
                    POLin1: 200,
                    median: 30,
                    customData: customData
                )
                .frame(width: UIScreen.main.bounds.width - 50 - 160, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
//                Button(action: {
//                                compare.toggle()
//                            }) {
//                                Text("Toggle Compare")
//                                    .padding()
//                                    .background(Color.blue)
//                                    .foregroundColor(.white)
//                                    .cornerRadius(8)
//                            }

                
            }
            .padding()
        }
    }
}

struct ZipCodeChartView: View {
    var zipCodeData: [ZipCodeChildren]

    
    var body: some View {
        ScrollView {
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
                .chartLegend(.hidden)
                .chartYAxis {
                    AxisMarks(position: .leading) { mark in
                        AxisValueLabel()
                            .font(.body)
                        AxisGridLine()
                    }
                }
                .chartXAxis{
                    AxisMarks(position: .bottom) { mark in
                        AxisValueLabel()
                            .font(.body)
                        AxisGridLine()
                    }
                }
                .frame(width: 800, height: 800)
                Group {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.white)
                            .frame(maxWidth: 700, minHeight: 400)
                        VStack {
                            Text("Pie Chart")
                                .font(.inria)
                            Chart(zipCodeData) { data in
                                
                                SectorMark(
                                    angle: .value("Pie Chart", data.NumberChildren), angularInset: 1.7
                                )
                                .foregroundStyle(data.Color)
                                .cornerRadius(3)
                                
                                
                            }.frame(maxWidth: 600, minHeight: 600, maxHeight: 600)
                                .chartLegend(.hidden)
                            HStack {
                                ForEach(zipCodeData, id: \.ZipCode) { data in
                                    HStack {
                                        Circle()
                                            .fill(data.Color)
                                            .frame(width: 10, height: 10)
                                        Text(data.ZipCode)
                                            .font(.body)
                                    }
                                    .padding(.horizontal, 4)
                                }
                            }
                            .padding(.top, 10)

                             }
                           }
                       }
                    .padding()

                Text("Scatter Plot")
                    .font(.inria)
                
                let customData = extractNumberChildren(from: zipCodeData)
                let barDataCompare = [400,150,330]

                scatController(
                    compare: false,
                    POLin: 100,
                    POLcomp: false,
                    POLin1: 200,
                    median: 30,
                    customData: customData
                )
                .frame(width: UIScreen.main.bounds.width - 50 - 160, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
//                Button(action: {
//                                compare.toggle()
//                            }) {
//                                Text("Toggle Compare")
//                                    .padding()
//                                    .background(Color.blue)
//                                    .foregroundColor(.white)
//                                    .cornerRadius(8)
//                            }

                
                
            }
            .padding()
        }
    }
}


struct CityChartView: View {
        var cityData: [CityChildren]

    var body: some View {
        ScrollView{
            VStack {
                Button(action: {
                    generatePDF()
                }, label: {
                    Text(" Print as PDF ")
                })
                .font(.system(size: 25))
                .background(Color.orange)
                .foregroundColor(Color.black)
                .cornerRadius(20)
                .padding()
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
                .chartLegend(.hidden)
                .chartYAxis {
                    AxisMarks(position: .leading) { mark in
                        AxisValueLabel()
                            .font(.body)
                        AxisGridLine()
                    }
                }
                .chartXAxis{
                    AxisMarks(position: .bottom) { mark in
                        AxisValueLabel()
                            .font(.body)
                        AxisGridLine()
                    }
                }
                .frame(width: 800, height: 800)
                Group {
                           ZStack {
                                   RoundedRectangle(cornerRadius: 10)
                                       .fill(Color.white)
                                       .frame(maxWidth: 700, minHeight: 400)
                                   VStack {
                                       Text("Pie Chart")
                                           .font(.inria)
                                       Chart(cityData) { data in

                                           SectorMark(
                                            angle: .value("Pie Chart", data.NumberChildren), angularInset: 1.7
                                           )
                                           .foregroundStyle(data.Color)
                                           .cornerRadius(3)


                                       }.frame(maxWidth: 600, minHeight: 600, maxHeight: 600)
                                           .chartLegend(.hidden)
                                       HStack {
                                           ForEach(cityData, id: \.CityName) { data in
                                               HStack {
                                                   Circle()
                                                       .fill(data.Color)
                                                       .frame(width: 10, height: 10)
                                                   Text(data.CityName)
                                                       .font(.body)
                                               }
                                               .padding(.horizontal, 4)
                                           }
                                       }
                                       .padding(.top, 10)

                                        
                                       
                                   }
                           }
                       }
                    .padding()
                Text("Scatter Plot")
                    .font(.inria)

                    
                
                let customData = extractNumberChildren(from: cityData)
                let barDataCompare = [400,150,330]

                scatController(
                    compare: false,
                    POLin: 100,
                    POLcomp: false,
                    POLin1: 200,
                    median: 30,
                    customData: customData
                )
                    .frame(width: UIScreen.main.bounds.width - 50 - 160, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
//                Button(action: {
//                                compare.toggle()
//                            }) {
//                                Text("Toggle Compare")
//                                    .padding()
//                                    .background(Color.blue)
//                                    .foregroundColor(.white)
//                                    .cornerRadius(8)
//                            }
                
            }
            .padding()
            
        }
    } // end scroll
    
}

struct SchoolChartView: View {
    var schoolData: [SchoolChildren]

    
    var body: some View {
        ScrollView {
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
                .chartLegend(.hidden)
                .chartYAxis {
                    AxisMarks(position: .leading) { mark in
                        AxisValueLabel()
                            .font(.body)
                        AxisGridLine()
                    }
                }
                .chartXAxis{
                    AxisMarks(position: .bottom) { mark in
                        AxisValueLabel()
                            .font(.body)
                        AxisGridLine()
                    }
                }
                .frame(width: 800, height: 800)

                
            Group {
                           ZStack {
                                   RoundedRectangle(cornerRadius: 10)
                                       .fill(Color.white)
                                       .frame(maxWidth: 700, minHeight: 400)
                                   VStack {
                                       Text("Pie Chart")
                                           .font(.inria)
                                       Chart(schoolData) { data in

                                           SectorMark(
                                            angle: .value("Pie Chart", data.NumberChildren), angularInset: 1.7
                                           )
                                           .foregroundStyle(data.Color)
                                           .cornerRadius(3)


                                       }.frame(maxWidth: 600, minHeight: 600, maxHeight: 600)
                                           .chartLegend(.hidden)
                                       HStack {
                                           ForEach(schoolData, id: \.SchoolName) { data in
                                               HStack {
                                                   Circle()
                                                       .fill(data.Color)
                                                       .frame(width: 10, height: 10)
                                                   Text(data.SchoolName)
                                                       .font(.body)
                                               }
                                               .padding(.horizontal, 4)
                                           }
                                       }
                                       .padding(.top, 10)
                                   }
                           }
                       }
                    .padding()

                Text("Scatter Plot")
                    .font(.inria)
                
                let customData = extractNumberChildren(from: schoolData)
                let barDataCompare = [400,150,330]

                scatController(
                    compare: false,
                    POLin: 100,
                    POLcomp: false,
                    POLin1: 200,
                    median: 30,
                    customData: customData
                )
                .frame(width: UIScreen.main.bounds.width - 50 - 160, height: (UIScreen.main.bounds.width - 50 - 160) / 2.0)
//                Button(action: {
//                                compare.toggle()
//                            }) {
//                                Text("Toggle Compare")
//                                    .padding()
//                                    .background(Color.blue)
//                                    .foregroundColor(.white)
//                                    .cornerRadius(8)
//                            }

            }
            .padding()
        }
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
                .font(.inria)
            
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
        .background(Color.gray.opacity(0.5))
        .edgesIgnoringSafeArea(.all)
        .cornerRadius(10)
        .shadow(radius: 10)
    }
}

extension View {
    func asImage() -> UIImage {
        let controller = UIHostingController(rootView: self)
        let view = controller.view

        let targetSize = controller.view.intrinsicContentSize
        view?.bounds = CGRect(origin: .zero, size: targetSize)
        view?.backgroundColor = .clear

        let renderer = UIGraphicsImageRenderer(size: targetSize)

        return renderer.image { _ in
            view?.drawHierarchy(in: controller.view.bounds, afterScreenUpdates: true)
        }
    }
}

func generatePDF() {
    let image = CompareSimilar().asImage()
    
    if let documentDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
        let outputFileURL = documentDirectory.appendingPathComponent("GeneratedPDF.pdf")
        let pdfRenderer = UIGraphicsPDFRenderer(bounds: CGRect(origin: .zero, size: image.size))
        
        do {
            try pdfRenderer.writePDF(to: outputFileURL) { (context) in
                context.beginPage()
                image.draw(at: CGPoint.zero)
            }
            print("PDF saved at: \(outputFileURL)")
        } catch {
            print("Could not save PDF: \(error)")
        }
    }
}

func presentShareSheet(data: Data, fileName: String) {
    let temporaryURL = FileManager.default.temporaryDirectory.appendingPathComponent(fileName)

    do {
        try data.write(to: temporaryURL)
        let activityController = UIActivityViewController(activityItems: [temporaryURL], applicationActivities: nil)

        if let currentVC = UIApplication.shared.windows.first?.rootViewController {
            currentVC.present(activityController, animated: true, completion: nil)
        }
    } catch {
        print("Could not write file to temporary location: \(error)")
    }
}

func generateAndSharePDF() {
    let image = CompareSimilar().asImage()
    let pdfRenderer = UIGraphicsPDFRenderer(bounds: CGRect(origin: .zero, size: image.size))
    let pdfData = pdfRenderer.pdfData { context in
        context.beginPage()
        image.draw(at: .zero)
    }
    print("got here")
        presentShareSheet(data: pdfData, fileName: "GeneratedPDF.pdf")
}

