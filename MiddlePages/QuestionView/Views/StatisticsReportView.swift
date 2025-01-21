//
//  StatisticsReportView.swift
//  MiddlePages
//
//  Created by Marcus Grant on 10/22/22.
//

import SwiftUI

struct StatisticsReportView: View {
    @State private var checked1 = true
    @State private var checked2 = true
    @State private var checked3 = true
    @State private var checked4 = true
    @State private var checked5 = true
    @State private var checked6 = true
    @State private var checked7 = true
    @State private var checked8 = true
    @State private var checked9 = true
    @State private var checked10 = false
    @State private var checked11 = true
    @State private var checked12 = true
    @State private var checked13 = false
    @State private var checked14 = true
    @State private var checked15 = true
    @State private var checked16 = false
    @State private var checked17 = true
    @State private var checked18 = true
    @State private var checked19 = true
    @State private var checked20 = true
    @State private var checked21 = false
    @State private var checked22 = true
    @State private var checked23 = true
    @State private var checked24 = true
    @State private var checked25 = true
    @State private var checked26 = true
    @State private var checked27 = true
    @State private var checked28 = true
    @State private var checked29 = false
    @State private var checked30 = true
    @State private var checked31 = true
    @State private var checked32 = true
    @State private var checked33 = true
    @State var isOn1: Bool = true
    @State var isOn2: Bool = false
    @State var isOn3: Bool = false
    @State var isOn4: Bool = false
    @State var isOn5: Bool = false
    @State var isOn6: Bool = false
    @State var isOn7: Bool = false
    @State var isOn8: Bool = false
    @EnvironmentObject var sessionViewModel: SessionViewModel

    enum spanOptions: String, CaseIterable, Identifiable {
        case Daily, Weekly, Monthly, Quarterly, Annual
        var id: Self { self }
    }
    
    @State private var selectedFlavor: spanOptions = .Daily
    
    @State private var showingGenerate = false
    
    var body: some View {
        VStack(alignment: .center) {
            Text("Statistics Report Generator")
                .font(.title2)
                .fontWeight(.semibold)
            HStack {
                Button(action: showButtonsView) {
                    Text("Back")
                }
                .padding(.horizontal)
                VStack(alignment: .trailing) {
                    Button("Generate") {
                        showingGenerate = true
                    }
                    .padding(.horizontal)
                    .popover(isPresented: $showingGenerate) {
                        VStack {
                            Group {
                                Button("Save Local") {
                                    
                                }
                                Button("Email") {
                                    
                                }
                                Button("Upload to Server") {
                                    
                                }
                            }
                        }
                        .padding()
                    }
                    
                }
            }
            
            Form {
                Group {
                    Section(header: Text("Include Catagories")) {
                        HStack {
                            CheckBoxView(checked: $checked1)
                            Text("Receptive & Expressive Language")
                        }
                        HStack {
                            CheckBoxView(checked: $checked2)
                            Text("Grammatical Questions")
                        }
                        HStack {
                            CheckBoxView(checked: $checked3)
                            Text("Articulation Questions")
                        }
                    }
                    Section(header: Text("Span")) {
                        HStack {
                            Text("Span")
                            Picker("Span", selection: $selectedFlavor) {
                                Text("Daily").tag(spanOptions.Daily)
                                Text("Weekly").tag(spanOptions.Weekly)
                                Text("Monthly").tag(spanOptions.Monthly)
                                Text("Quarterly").tag(spanOptions.Quarterly)
                                Text("Annual").tag(spanOptions.Annual)
                            }
                        }
                        .pickerStyle(SegmentedPickerStyle())
                    }
                }
                Section(header: Text("Student's Name")) {
                    HStack {
                        Text("Search all names")
                        Toggle("", isOn: $isOn1)
                    }
                }
                Section(header: Text("Clinician's Name")) {
                    HStack {
                        Text("Search all clinician names")
                        Toggle("", isOn: $isOn2)
                    }
                }
                Section(header: Text("Teacher's Name")) {
                    HStack {
                        Text("Search all teacher names")
                        Toggle("", isOn: $isOn3)
                    }
                }
                Section(header: Text("Location")) {
                    HStack {
                        Text("Search all locations")
                        Toggle("", isOn: $isOn4)
                    }
                }
                Section(header: Text("Age Range")) {
                    HStack {
                        Text("Search all ages")
                        Toggle("", isOn: $isOn5)
                    }
                }
                Section(header: Text("Grade")) {
                    HStack {
                        Text("Search all grades")
                        Toggle("", isOn: $isOn6)
                    }
                }
                Section(header: Text("Native Language")) {
                    HStack {
                        Text("Search all languages")
                        Toggle("", isOn: $isOn7)
                    }
                }
                Section(header: Text("Ethnicity")) {
                    HStack {
                        Text("Search all ethnicities")
                        Toggle("", isOn: $isOn8)
                    }
                }
                Group {
                    Section(header: Text("Gender")) {
                        HStack {
                            CheckBoxView(checked: $checked4)
                            Text("Male")
                        }
                        HStack {
                            CheckBoxView(checked: $checked5)
                            Text("Female")
                        }
                        HStack {
                            CheckBoxView(checked: $checked6)
                            Text("Other")
                        }
                    }
                    Group {
                        Section(header: Text("GRAPHGENERATION")) {
                            HStack {
                                CheckBoxView(checked: $checked7)
                                Text("Graph 1. Average Completion Time by Age")
                            }
                            HStack {
                                CheckBoxView(checked: $checked8)
                                Text("Graph 2. Average Completion Time by Category")
                            }
                            HStack {
                                CheckBoxView(checked: $checked9)
                                Text("Graph 3. Average Comprehension Level by Age")
                            }
                            HStack {
                                CheckBoxView(checked: $checked10)
                                Text("Graph 4. Average Comprension Level by Ethnicity")
                            }
                            HStack {
                                CheckBoxView(checked: $checked11)
                                Text("Graph 5. Average Comprehension Level by Gender")
                            }
                            HStack {
                                CheckBoxView(checked: $checked12)
                                Text("Graph 6. Average Comprehension Level by Native Language")
                            }
                            Group {
                                HStack {
                                    CheckBoxView(checked: $checked13)
                                    Text("Graph 7. Average Intelligibility Level by Age")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked14)
                                    Text("Graph 8. Average Intelligibility Level by Ethnicity")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked15)
                                    Text("Graph 9. Average Intelligibility Level by Gender")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked16)
                                    Text("Graph 10. Intelligibility Level by Native Language")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked17)
                                    Text("Graph 11. Average Probleem Solving Level by Age")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked18)
                                    Text("Graph 12. Average Probleem Solving Level by Ethnicity")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked19)
                                    Text("Graph 13. Average Probleem Solving Level by Gender")
                                }
                            }
                            Group {
                                HStack {
                                    CheckBoxView(checked: $checked20)
                                    Text("Graph 14. Average Probleem Solving Level by Native Language")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked21)
                                    Text("Graph 15. Average Scores by Age")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked22)
                                    Text("Graph 16. Average Scores by Category")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked23)
                                    Text("Graph 17. Average Scores by Ethnicity")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked24)
                                    Text("Graph 18. Average Scores by Gender")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked25)
                                    Text("Graph 19. Average Scores by Grade")
                                }
                            }
                            Group {
                                HStack {
                                    CheckBoxView(checked: $checked26)
                                    Text("Graph 20. Average Scores by Native Language")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked27)
                                    Text("Graph 21. Average Scores per Location")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked28)
                                    Text("Graph 22. Number of Children per Age")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked29)
                                    Text("Graph 23. Number of Screenings per Grade")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked30)
                                    Text("Graph 24. Number of Screenings per Location")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked31)
                                    Text("Graph 25. Number of Screenings per Selected Time Period")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked32)
                                    Text("Graph 26. Number of children by Ethnicity")
                                }
                                HStack {
                                    CheckBoxView(checked: $checked33)
                                    Text("Graph 27. Number of children by Native Language")
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    func showButtonsView2() {
        if let window = UIApplication.shared.windows.first {
            window.rootViewController = UIHostingController(rootView: ButtonsView())
            window.makeKeyAndVisible()
        }
    }
}

struct StatisticsReportView_Previews: PreviewProvider {
    static var previews: some View {
        StatisticsReportView()
    }
}
