//
//  ContentView.swift
//  QuestionView
//
//  Created by mac on 11/5/21.
//

import SwiftUI

//the main view for question that has a picture and text choices

struct QuestionView: View {
    // Added for integration with middle pages
    @Environment(\.rootPresentationMode) private var rootPresentationMode: Binding<RootPresentationMode>
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    @EnvironmentObject var model: ContentModel  // this is the current data, need to be changed once we have the actual data retriving functions
    @EnvironmentObject var recentScreenings: RecentScreenings // to show recent screening
    
    //from previous version:
    @State var submitted = false
    @State var selectedAnswerIndex: Int?
    @State var numCorrect = 0
    @State private var isActive = true
    
    //Note popover:
    @State var showingNotesPopover = false  //change once user press the note button
    @State private var noteText:String = "" // this should be added to the answers report
    
    // recording:
    @ObservedObject var audioRecorder: AudioRecorder
    
    
    //playing audio record:
    @ObservedObject var audioPlayer = AudioPlayer()
    
    //playing controls:
    @State var audioAvilable = false    // if there is an audio, enable the play button
    @State var vedioAvilable = false    // if there is a vedio, enable the play button
    @State var vedioPlaying=false       //there is a vedio playing in the screen
    
    // Attach Photo or viedo :
    @State private var sourceType: UIImagePickerController.SourceType = .photoLibrary //  change if want tht option for camera to .camera, now only chose from the library
    @State private var selectedImage: UIImage?
    @State private var isImagePickerDisplay = false
    @State var showingAttachedMedia=false
    

    
    //Timer:
    @State var timeCounter: Int = 0
    var timerCountTo: Int = 60 //change this to be from the actual data once we have the data reterival
    let timer = Timer
        .publish(every: 1, on: .main, in: .common)
        .autoconnect()
    
    // Repeatetion:
    @State private var numberOfRepetation = 0
        // ** need to add code for the narative repeat once we have the sound data
    
    //info and hint text view popup:
    @State var showingInfoPopover = false
    @State var showingHintPopover = false
    
    //show the report
    @State var showReport = false
    
    //show the child profile
    @State var showProfileView = false
    @StateObject var profileData: ChildProfileViewModel
    
    //show recent screenings
    @State private var showScreenings = false
    
    //swipe actions
    @State private var offset = CGSize.zero
    @State var dragStartLocation = 0.0
    
    //repeat button tts
    @StateObject var questionviewViewModel = QuestionViewViewModel()
    
    
    var body: some View {
        
        NavigationLink(destination: ReportView(), isActive: $showReport) {
            EmptyView()
        }.isDetailLink(false)
        
        NavigationLink(destination: ChildProfile(ageLimitImage: profileData.ageImage, timeLimitImage: profileData.ageImage, show: $showProfileView, screeningAdded: true, profileData: profileData, mode: EditMode.inactive), isActive: $showProfileView) {
            EmptyView()
        }
        .isDetailLink(false)
        
        
        if showScreenings {
            RecentScreeningView(showScreenings: $showScreenings)
        }
        else {
        ScrollView{
            
            ZStack{
                Color(#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1))  //from previous version
                //start of vstack 1
                VStack {
                  //start of hstack 1
                  HStack(spacing: 50){
                      //start of vstack 2
                    VStack() {
                        
                        // screening progress circle
                        //CircularProgressView(progress: Double(currentQuestionNumber / totalNumberQuestions) )
                        CircularProgressView()
                        .animation(.linear)
                        }//end of vstack 2
                    .padding(.top,25)
                       
                        // category text
                        VStack(alignment: .leading) {
                            Text(model.currentModel!.category_name)
                                .font(.custom("LEXIA", fixedSize: 35))
                            Text("Sub-Category")
                                .font(.custom("LEXIA", fixedSize: 30))
                        }//end of category text
                      
                      // Timer view:
                        ZStack{
                            TimerProgressTrack()
                            TimerProgressBar(counter:self.timeCounter, countTo: self.timerCountTo)
                            Clock(counter: self.timeCounter, countTo: self.timerCountTo)
                                }.padding(.top,25)
                }// end of hstack 1
                // Question text & Image
                    HStack{
                        Spacer()
                        VStack{
                            //Question text:
                            Text(model.currentModel!.question)
                                .font(.custom("LEXIA", fixedSize: 50))
                                .multilineTextAlignment(.center)
                                
                            Spacer()
                            
                            // Question Image
                            Image(model.currentModel!.image)
                                .resizable()
                                .frame(width: 500, height: 500, alignment: .center)
                                .aspectRatio(contentMode: .fit)
                            
                        }
                        Spacer()
                    }
                    //to provide tappable area for the gesture
                    .background(Color.white.opacity(0.0001))
                    .gesture(
                        DragGesture()
                            .onChanged { gesture in
                                //offset width to identify if right or left swipe
                                offset = gesture.translation
                                // to know location of swipe action
                                dragStartLocation = gesture.startLocation.x
                            }
                            .onEnded { _ in
                                if offset.width > 100 && dragStartLocation < 200.0 {
                                    //swipe right - skip question
                                    // Same as Zero button: ( need to add incorret to the report)
                                    self.moveNextQuestion()
                                }
                                else if offset.width < 100 && dragStartLocation > 824.0 {
                                    //swipe left - next question
                                    //Same as Plus One Button so count as Correct answer and move to the next
                                    self.moveNextQuestion()
                                }
                                else {
                                    offset = .zero
                                    
                                }}
                                )// end of gesture
                    // end of Question text & Image
                    
                // The choices buttons:
                HStack(spacing: 30){
                        
                    ForEach(0..<model.currentQuestion!.answers.count){ index in
                            
                        Button {
                              selectedAnswerIndex = index
                          } label: {
                              ZStack{
                                  RectangleCard(color: index == selectedAnswerIndex ? .gray : .white)
                                  Text(model.currentQuestion!.answers[index])
                                   .padding()
                                   .font(.title)
                                   }
                            }
                        }
                       }.padding()
                     .accentColor(.black)
                  //end of the choices button
                
                    
                  // The action buttons :
                HStack(spacing:30){
                        
                        // Zero button: ( need to add incorret to the report)
                        Button {
                            // Zero Button so count as incorrect answer and move to the next
                           self.moveNextQuestion()
                            model.numberOfWrongAnswers += 1
                        } label: {
                            qvButtonLabelImageView(imageName: "questionView_zero")
                        }
                        
                        //Repeat button:  ( need to add play the naritive once we have the sound data)
                        Button {
                            // read the current question
                            questionviewViewModel.textToSpeech(textToRead: model.currentModel!.question)
                            //questionviewViewModel.textToSpeech(textToRead: "Hello World")
                            //Update the number of repeatation
                            numberOfRepetation+=1
                            print("Number of repeataion:",numberOfRepetation)
                        } label: {
                            qvButtonLabelImageView(imageName: "questionView_repeat")
                        }
                        
                        // Attach photo or vedio: (Now only from library, need to add option to take live ones)
                        Button {
                            //show photo library to select from: this should be the result: Image(uiImage: selectedImage!)
                            self.sourceType = .photoLibrary
                            self.isImagePickerDisplay.toggle()
                            
                            //show camera: Need To test by actual device
                            //self.sourceType = .camera
                            //self.isImagePickerDisplay.toggle()
                            
                        } label: {
                            qvButtonLabelImageView(imageName: "questionView_videoBubble")
                        }.sheet(isPresented: self.$isImagePickerDisplay) {
                            ImagePickerView(selectedImage: self.$selectedImage, sourceType: self.sourceType)
                        }
                        
                        
                    // Child Profile:
                        Button {
                            //connect it to the child profile view once done
                            self.showProfileView = true
                            
                        } label: {
                            qvButtonLabelImageView(imageName: "questionView_profile")
                        }
                    
                    // Info Button:
                        Button {
                            self.showingInfoPopover=true
                            
                        } label: {
                            qvButtonLabelImageView(imageName: "questionView_info")
                        }.popover(isPresented: $showingInfoPopover){
                            HStack {
                                Text("Test Info")
                            }.frame(width: 512, height: 150)
                              .padding()
                            
                        }
                        
                    // Add Notes Button:
                        Button {
                            self.showingNotesPopover = true
                        } label: {
                            qvButtonLabelImageView(imageName: "questionView_notes")
                        }
                        .popover(isPresented: $showingNotesPopover){
                              HStack {
                                  TextEditor(text:$noteText)
                              }.frame(width: 512, height: 150)
                                .padding()
                                .background(Color(UIColor.lightGray))
                            }
                        
                        //Mic Recording Button:
                        //if not alreay recording:
                        if audioRecorder.recording == false {
                            Button {
                                print("--start reco")
                                self.audioAvilable=false
                                let audioName=String(model.currentModel?.id ?? -1)
                                self.audioRecorder.startRecording(fileName: audioName)
                            } label: {
                                qvButtonLabelImageView(imageName: "questionView_mic")
                            }
                        }
                        else{  // if it's already recording, stop
                            Button {
                                print("---stop reco")
                                self.audioRecorder.stopRecording()
                                self.audioAvilable=true
                            
                            } label: {
                                qvButtonLabelImageView(imageName: "questionView_micFilled")
                           }
                        }
                        
                    
                        // Hint Button
                        Button {
                            self.showingHintPopover=true
                            
                        } label: {
                            qvButtonLabelImageView(imageName: "questionView_lightbulb")
                        }.popover(isPresented: $showingHintPopover){
                            HStack {
                                Text("Test Hint")
                            }.frame(width: 512, height: 150)
                              .padding()
                        
                          }
                       
                        
                        Button {
                            // Plus One Button so count as Correct answer and move to the next
                            if selectedAnswerIndex != nil{
                                model.verifyTheSelectedAnswer(selectedAnswerIndex: selectedAnswerIndex!)
                            }
                            else {
                                // what happens when no answer is selected
                                model.numberOfWrongAnswers += 1
                                
                                
                            }
                            
                            self.moveNextQuestion()
                            
                        } label: {
                            qvButtonLabelImageView(imageName: "questionView_plus_one")
                        }
                        

                    }
                    .padding(.top, 50.0)
                    // end of action buttons
                    
                 
                    
                    //Playing Controls Buttons:
                    
                HStack(spacing: 350){
                        
                    
                    //show attached media(phott or video)
                    Button {
                        print("there is video/photot to show")
                        self.showingAttachedMedia=true
                                    
                    }
                    label: {
                        qvButtonLabelImageView(imageName: "questionView_playRectangleFilled")
                        }
                        .popover(isPresented: $showingAttachedMedia){
                            HStack{
                            Image(uiImage: selectedImage!)
                                .resizable()
                                .frame(width: 500, height: 500, alignment: .center)
                                .aspectRatio(contentMode: .fit)
                              
                            }
                            }
                    // button is disabled when image is not selected
                        .disabled(selectedImage==nil)
                        .opacity((selectedImage != nil) ? 1 : 0.3)
                            
                            
                        
                       
                        
                    
                    // Play Audio Button:
                    if(audioPlayer.isPlaying==true){
                        Button {
                            //change this to pause function
                            audioPlayer.isPlaying=false
                            self.audioPlayer.stopPlayback()
                            //pause function is not yet working
                            
                        } label: {
                            qvButtonLabelImageView(imageName: "questionView_stopCircleFilled")
                            }
                    }
                    else{
                        Button {
                            print("there is audio to play")
                            audioPlayer.isPlaying=true
                            let audioName=String(model.currentModel?.id ?? -1)
                            self.audioPlayer.startPlayback(fileName: audioName)
                                        
                            } label: {
                                qvButtonLabelImageView(imageName: "questionView_playCircleFilled")
                            }
                            //  button is disabled when no audio available
                            .disabled(audioAvilable==false)
                            .opacity(audioAvilable ? 1 : 0.3)
                        }
                    
                    }// end of playing controls button
                }// end of vstack 1
                
            }// end of z stack
            .ignoresSafeArea(.all)
            .navigationBarBackButtonHidden(true)
            
        }// end of scroll view
        .onReceive(timer) { time in
            guard self.isActive else {return}
            if (self.timeCounter<self.timerCountTo) {
                self.timeCounter += 1}
            
        }
        
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.willResignActiveNotification)) { _ in
            self.isActive = false
            
        }
        
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.willEnterForegroundNotification)) { _ in
            self.isActive = true
            
        }
        //Add link to view report
        .toolbar{
            ToolbarItem(placement: .navigationBarLeading) {
                Button{
                    //save current quiz progress
                    
                    //show recent screening
                    // Came directly from RecentScreeningView
                    if self.rootPresentationMode.wrappedValue == false {
                        // Make RecentScreeningsView update to reflect any changes to the profile page by changing recentScreenings
                        recentScreenings.validateChildScreenings()
                        recentScreenings.curProfile = profileData
                        
                        self.presentationMode.wrappedValue.dismiss()
                    } else {
                        // Came from SelectCategoriesView
                        self.rootPresentationMode.wrappedValue.dismiss()
                    }
                    self.showScreenings = true
                } label : {
                    Text("Save & Exit")}
            }
            
            ToolbarItem(placement: .navigationBarTrailing) {
                Button{
                    self.showReport = true
                } label: {
                    Text("Report")
                }
            }
        }// toolbar
        }// end of else
    }// end of view body
   
    
    
     //unused definition to be checked if its needed
   /* var buttonText: String {
        // check if answer has been submitted
        if submitted == true {
            // This is the last question
            if model.currentQuestionIndex + 1  == model.currentModel?.content.answers.count {
                return "Finish"
            }
            else {
                return "Next"
            }
        }
        else {
            return "Submit"
        }
    }*/
    
    func moveNextQuestion(){
       
        
        // Now this only reset the variables and update the question
        // Need to: 1. add the answers to the report and send to the server, 2.Retrive the next qouestion from the actual data
        
        model.nextQuestion()
        // Reset properties
        submitted = false
        selectedAnswerIndex = nil
        noteText = ""
        audioPlayer.isPlaying=false
        vedioPlaying=false
        audioAvilable=false
        vedioAvilable=false
        audioRecorder.recording=false
        audioPlayer.isPlaying=false
        selectedImage=nil
        isImagePickerDisplay=false
        showingAttachedMedia=false
        timeCounter=0
        numberOfRepetation=0
        
    } //end of func moveNextQuestion
    
}// end of QuestionView


struct QuestionView_Previews: PreviewProvider {
    static var previews: some View {
        QuestionView(audioRecorder: AudioRecorder(), profileData: ChildProfileViewModel())
    }
}








