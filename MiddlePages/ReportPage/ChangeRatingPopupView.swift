//
//  ChangeRatingPopupView.swift
//  ReportPage
//
//  Created by Luke Wangsness on 8/24/21.
//

import SwiftUI

struct ChangeRatingPopupView: View {
    @Binding var showPopUp: Bool
    @ObservedObject var sliderVals: SliderValues //= SliderValues()
//    private let comprehensionSlider: ChangeRatingSlider
//    private let problemSolvingSlider: ChangeRatingSlider
//    private let intelligibilitySlider: ChangeRatingSlider
    
//    init(showPopUp: Binding<Bool>) {
//        sliderVals = SliderValues()
//        comprehensionSlider = ChangeRatingSlider(ratingCategory: "Comprehension", sliderValue: $sliderVals.comprehensionSliderValue)
//        problemSolvingSlider = ChangeRatingSlider(ratingCategory: "Problem Solving", sliderValue: $sliderVals.problemSolvingSliderValue)
//        intelligibilitySlider = ChangeRatingSlider(ratingCategory: "Intelligibility", sliderValue: $sliderVals.intelligibilitySliderValue)
//        self._showPopUp = showPopUp
//    }
    
    var body: some View {
        ZStack {
            if showPopUp {
                Color.black.opacity(0.3).edgesIgnoringSafeArea(.all)
                VStack() {
                    Text("Compared to other children this age, how would you rate" +
                            " this child for below categories?")
                        .font(.title)
                        .padding()
                        .multilineTextAlignment(.center)
                    Text("Please move the slider button right or left on a 10-graded scale" +
                            " to rate the child's overall development based on your own" +
                            "experience and understanding.")
                        .font(.title2)
                        .padding()
                    comprehensionSlider
                    problemSolvingSlider
                    intelligibilitySlider
                    Spacer()
                    done
                }
                .padding()
                .frame(width: 950, height: 950)
                .background(Color.white)
                .cornerRadius(20)
                .shadow(radius: 20)
            }
        }
       
    }
    
    private var comprehensionSlider: ChangeRatingSlider {
        ChangeRatingSlider(ratingCategory: "Comprehension", sliderValue: $sliderVals.comprehensionSliderValue)
    }
    private var problemSolvingSlider: ChangeRatingSlider {
        ChangeRatingSlider(ratingCategory: "Problem Solving", sliderValue: $sliderVals.problemSolvingSliderValue)
    }
    private var intelligibilitySlider: ChangeRatingSlider {
        ChangeRatingSlider(ratingCategory: "Intelligibility", sliderValue: $sliderVals.intelligibilitySliderValue)
    }
    
    private var done : some View {
        Button {
           // sliderVals.updateSliderValues(comprehensionSliderValue: comprehensionSlider.sliderValue, problemSolvingSliderValue: problemSolvingSlider.sliderValue, intelligibilitySliderValue: intelligibilitySlider.sliderValue)
            withAnimation {
                self.showPopUp = false
             }
        } label: {
            Text("Done")
        }
    }
    
}

struct ChangeRatingSlider : View {
    let ratingCategory: String
    @Binding var sliderValue: Double
    
    var body: some View {
        VStack {
            HStack {
                Text(ratingCategory).padding()
                Spacer()
            }
            ZStack{
                
                //Slider color
                HStack(spacing : 0){
                    Rectangle()
                        .fill(Color.black)
                        .frame(width : 70)
                    Rectangle()
                        .fill(Color.red)
                    Rectangle()
                        .fill(Color.orange)
                    Rectangle()
                        .fill(Color.yellow)
                        .frame(width : 140)
                    Rectangle()
                        .fill(Color.green)
                        .frame(width : 70)
                    
                }
                .frame(height: 3)
                
                //the Slider markings
                HStack{
                    VStack{
                        Rectangle()
                            .fill(.green)
                            .frame(width: 2, height: 45, alignment: .bottom)
                    }
                    
                    ForEach(0..<10){i in
                        VStack{
                            HStack{
                                Spacer()
                                Rectangle()
                                    .fill(.green)
                                    .frame(width: 2, height: 50, alignment: .bottom)
                            }
                        }
                        
                    }// ForEach - for the slider marking
                    
                }// HStack - for the slider marking
                
                //Slider View
                Slider(value: $sliderValue, in: 0...10, step: 1)
                    .accentColor(.clear)
                
            }
            
            
            // slider labels N/A , 0 ... 10
            HStack{

                Text("N/A")
                    .padding(.trailing, -10)
                
                ForEach(1..<11){i in
                    Spacer()
                    Text("\(i)")
                        .frame(alignment: .trailing)
                }
            }
            .frame(width: 720)
            .padding()
            
            
            // the selected value
            sliderValue == 0 ? Text("Current slider value: N/A") : Text("Current slider value: \(sliderValue, specifier: "%.0f")")
            
        }//VStack
        .frame(width: 700)
        
    }
    
}

struct ChangeRatingPopupView_Previews: PreviewProvider {
    static var previews: some View {
        ChangeRatingPopupView(showPopUp: .constant(true), sliderVals: SliderValues.init() )
    }
}
