//
//  EditMenu.swift
//  MiddlePages
//
//  Created by Ashani Sinha on 6/17/24.
//
import SwiftUI

struct EditMenu : View {
    @State private var choiceMade = 0
    @State var GraspingLevelIndex = 0
    @State var ReflexLevelIndex = 0
    @State private var GraspingCheck = false
    @State private var ReflexCheck = false
    @State private var severity = ["Severe", "Needs Improvement", "Typical", "Above Typical"]
    @State private var GraspingOption = ["Thumb", "Index"]
    @State private var ReflexOption = ["Amygdala"]
    @State private var MotorSkills = ["Fine Motor Skills", "Gross Motor Skills"]
    @State private var currentIndex = 0
    var body: some View {
        VStack {
            HStack {
                 Button(action : {
                     if currentIndex > 0 {
                         currentIndex -= 1
                     }
                 }, label : {
                     Image(systemName: "arrowtriangle.left")
                 })
                 .foregroundColor(Color.black)
                 
                 Text(MotorSkills[currentIndex])
                     .font(.inria)
                     .foregroundColor(Color.black)
                 
                 Button(action : {
                     if currentIndex < MotorSkills.count - 1 {
                         currentIndex += 1
                     }
                 }, label : {
                     Image(systemName: "arrowtriangle.right")
                 })
                 .foregroundColor(Color.black)
             }
            
            HStack {
                Text("Weakest Category")
                    .font(.inriaSmall)
                Picker("", selection: $choiceMade) {
                    ForEach(1 ..< 4) { number in
                        Text("\(number)").tag(number)
                    }
                }
                .pickerStyle(MenuPickerStyle())
            }
            
            if (currentIndex == 0) {
            
            HStack{
                HStack {
                    //                Toggle(isOn : $GraspingCheck) {
                    //                    Text("")
                    //                }
                    Text("Grasping")
                        .font(.inriaSmall)
                }
                //    .toggleStyle(.checkbox)
                
                Picker("", selection: $GraspingLevelIndex) {
                    ForEach(0..<severity.count) { index in
                        Text(severity[index]).tag(index)
                    }
                }
                .pickerStyle(MenuPickerStyle())
            }
            

                HStack{
                    Image(systemName: "text.justify")
                    Text("Thumb")
                        .font(.inriaSmall)
                    Spacer()
                }
                .frame(width: 150, height: 20)
                
                HStack {
                    Image(systemName: "text.justify")
                    Text("Index")
                        .font(.inriaSmall)
                    Spacer()
                }
                .frame(width: 150, height: 20)
                HStack {
                    Image(systemName: "text.justify")
                    Text("Middle Finger")
                        .font(.inriaSmall)
                    Spacer()
                }
                .frame(width: 150, height: 20)
                HStack {
                    Image(systemName: "text.justify")
                    Text("Ring Finger")
                        .font(.inriaSmall)
                    Spacer()
                }
                .frame(width: 150, height: 20)
                HStack {
                    Image(systemName: "text.justify")
                    Text("Pinky Finger")
                        .font(.inriaSmall)
                    Spacer()
                }
                .frame(width: 150, height: 20)
            }
            
            if (currentIndex == 1) {

            HStack {
                Text("Reflexes")
                    .font(.inriaSmall)
                Picker("", selection: $ReflexLevelIndex) {
                    ForEach(0..<severity.count) { index in
                        Text(severity[index]).tag(index)
                    }
                }
                .pickerStyle(MenuPickerStyle())
            }
                HStack {
                    Image(systemName: "text.justify")
                    Text("Amygdala")
                        .font(.inriaSmall)
                    Spacer()
                    
                }
                .frame(width: 150, height: 20)
                
                HStack {
                    Image(systemName: "text.justify")
                    Text("Knee Jerk")
                        .font(.inriaSmall)
                    Spacer()
                    
                }
                .frame(width: 150, height: 20)
                HStack {
                    Image(systemName: "text.justify")
                    Text("Backward Tilt")
                        .font(.inriaSmall)
                    Spacer()
                }
                .frame(width: 150, height: 20)
            }
            
            Spacer()
            HStack {
                Text("Highest activities")
                    .font(.inriaSmall)
                
                Circle()
                    .frame(width: 10, height : 10)
                    .foregroundColor(.red)
            }
            .frame(width: 200, height: 20)
            .background(Color.lightGray)
            HStack {
                Text("Lowest activities")
                    .font(.inriaSmall)
                
                Circle()
                    .frame(width: 10, height : 10)
                    .foregroundColor(.red)
                    .padding()
            }
            .frame(width: 200, height: 20)
            .background(Color.lightGray)
            Button("Save") {
                //code to save
            }
            .frame(width: 60, height: 30)
            .background(Color.orange)
            .foregroundColor(.white)
            .cornerRadius(5)
        }
        
        .padding(32)
        .background(Color.gray.opacity(0.5))
        .edgesIgnoringSafeArea(.all)
        
    }
}

