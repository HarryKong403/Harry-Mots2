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
                .frame(width: 730, height: 730)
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
//            sliderVals.updateSliderValues(comprehensionSliderValue: comprehensionSlider.sliderValue, problemSolvingSliderValue: problemSolvingSlider.sliderValue, intelligibilitySliderValue: intelligibilitySlider.sliderValue)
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
            Slider(value: $sliderValue, in: 1...10, step: 1,  minimumValueLabel: Text("1"),
                   maximumValueLabel: Text("10")) {
                Text("Rating")
            }
                .accentColor(.orange)
            Text("Current slider value: \(sliderValue, specifier: "%.0f")")
        }
        
    }
    
}

//struct ChangeRatingPopupView_Previews: PreviewProvider {
//    static var previews: some View {
//        ChangeRatingPopupView()
//    }
//}
