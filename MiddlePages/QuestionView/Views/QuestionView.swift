//
//  ContentView.swift
//  QuestionView
//
//  Created by mac on 11/5/21.
//

import SwiftUI

//the main view for question that has a picture and text choices

struct QuestionView: View {
    @EnvironmentObject var model: ContentModel  // this is the current data, need to be changed once we have the actual data retriving functions
    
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
    
    //screeing progress circle:
    @State private var totalNumberQuestions=40.00//change this to be from the actual data once we have the data reterival
    @State private var currentQouestionNumber=0.00
    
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
    
    var body: some View {
        
        NavigationLink(destination: ReportView(), isActive: $showReport) {
            EmptyView()
        }.isDetailLink(false)
        
        ScrollView{
            
            ZStack{
                Color(#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1))  //from previous version
                VStack {
                    
                  HStack(spacing: 50){
                    VStack() {
                        
                        // screening progress circle
                        
                        CircularProgressView(progress: Double(currentQouestionNumber / totalNumberQuestions) )
                        .animation(.linear)
                        }.padding(.top,25)
                       
                        
                        VStack(alignment: .leading) {
                            Text(model.currentModel!.category_name)
                                .font(.custom("LEXIA", fixedSize: 35))
                            Text("Sub-Category")
                                .font(.custom("LEXIA", fixedSize: 30))
                        }
                      // Timer view:
                        ZStack{
                            TimerProgressTrack()
                            TimerProgressBar(counter:self.timeCounter, countTo: self.timerCountTo)
                            Clock(counter: self.timeCounter, countTo: self.timerCountTo)
                                }.padding(.top,25)
                }
                
                //Question and category text:
                Text(model.currentModel!.question)
                    .font(.custom("LEXIA", fixedSize: 30))
                    .multilineTextAlignment(.center)
                    
                Spacer()
                    
                Text(model.currentModel!.question)
                    .font(.custom("LEXIA", fixedSize: 50))
                    .multilineTextAlignment(.center)
                    
                Spacer()
                
                // Question Image
                Image(model.currentModel!.image)
                    .resizable()
                    .frame(width: 500, height: 500, alignment: .center)
                    .aspectRatio(contentMode: .fit)
                    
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
                    
                
                    
                  // The action buttons :
                HStack(spacing:30){
                        
                        // Minus button: ( need to add incorret to the report)
                        Button {
                            // minus Button so count as incorrect answer and move to the next
                           self.moveNextQuestion()
                        } label: {
                            Image("questionView_zero").resizable().scaledToFit().frame(width: 80, height: 80)
                        }
                        
                        //Repeat button:  ( need to add play the naritive once we have the sound data)
                        Button {
                            //Update the number of repeatation
                            numberOfRepetation+=1
                            print("Number of repeataion:",numberOfRepetation)
                        } label: {
                            Image("questionView_repeat").resizable().scaledToFit().frame(width: 80, height: 80)
                            //Image("questionView_replay").resizable().scaledToFit().frame(width: 80, height: 80)
                            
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
                            Image( "questionView_videoBubble").resizable().scaledToFit().frame(width: 80, height: 80)
                        }.sheet(isPresented: self.$isImagePickerDisplay) {
                            ImagePickerView(selectedImage: self.$selectedImage, sourceType: self.sourceType)
                        }
                        
                        
                    // Child Profile:
                        Button {
                            //connect it to the child profile view once done
                            
                        } label: {
                            Image("questionView_profile").resizable().scaledToFit().frame(width: 80, height: 80)
                        }
                    
                    // Info Button:
                        Button {
                            self.showingInfoPopover=true
                            
                        } label: {
                            Image("questionView_info").resizable().scaledToFit().frame(width: 80, height: 80)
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
                            Image("questionView_notes").resizable().scaledToFit().frame(width: 80, height: 80).foregroundColor(.black)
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
                                Image("questionView_mic").resizable().scaledToFit().frame(width: 80, height: 80).foregroundColor(.blue)
                            }
                        }
                        else{  // if it's already recording, stop
                            Button {
                                print("---stop reco")
                                self.audioRecorder.stopRecording()
                                self.audioAvilable=true
                            
                            } label: {
                                Image("questionView_micFilled").resizable().scaledToFit().frame(width: 80, height: 80).foregroundColor(.red)
                           }
                        }
                        
                    
                        // Hint Button
                        Button {
                            self.showingHintPopover=true
                            
                        } label: {
                            Image("questionView_lightbulb").resizable().scaledToFit().frame(width: 80, height: 80)
                        }.popover(isPresented: $showingHintPopover){
                            HStack {
                                Text("Test Hint")
                            }.frame(width: 512, height: 150)
                              .padding()
                        
                          }
                       
                        
                        Button {
                            // Plus Button so count as Correct answer and move to the next
                            self.moveNextQuestion()
                            
                        } label: {
                            Image( "questionView_plus_one").resizable().scaledToFit().frame(width: 80, height: 80)
                        }
                        

                    }
                    .padding(.top, 50.0)
                    
                    
                 
                    
                    //Playing Controls Buttons:
                    
                HStack(spacing: 350){
                        
                    
                    //show attached media(phott or video)
                    Button {
                        print("there is video/photot to show")
                        self.showingAttachedMedia=true
                                    
                    }
                    label: {
                        Image("questionView_playRectangleFilled").resizable().scaledToFit().frame(width: 80, height: 80)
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
                            Image( "questionView_stopCircleFilled").resizable().scaledToFit().frame(width: 80, height: 80)
                            }
                    }
                    else{
                        Button {
                            print("there is audio to play")
                            audioPlayer.isPlaying=true
                            let audioName=String(model.currentModel?.id ?? -1)
                            self.audioPlayer.startPlayback(fileName: audioName)
                                        
                            } label: {
                                Image("questionView_playCircleFilled").resizable().scaledToFit().frame(width: 80, height: 80)
                            }
                            //  button is disabled when no audio available
                            .disabled(audioAvilable==false)
                            .opacity(audioAvilable ? 1 : 0.3)
                        }
                    }
                }
                
            }// end of z stack
            .ignoresSafeArea(.all)
            
        }.onReceive(timer) { time in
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
            ToolbarItem(placement: .navigationBarTrailing) {
                Button{
                    self.showReport = true
                } label: {
                    Text("Report")
                }
            }
        }// toolbar
        
    }
    
   
    
    
        
    var buttonText: String {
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
    }
    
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
        currentQouestionNumber=currentQouestionNumber+1
        timeCounter=0
        numberOfRepetation=0
        
    }
    
}


struct QuestionView_Previews: PreviewProvider {
    static var previews: some View {
        QuestionView(audioRecorder: AudioRecorder())
    }
}

//@available(iOS 15.0, *)
struct ImageOrVideoView: View {
    //@Environment(\.dismiss) var dismiss
    private var attachedImage: UIImage
    var body: some View {
        HStack{
        Image(uiImage: attachedImage)
            .resizable()
            .frame(width: 500, height: 500, alignment: .center)
            .aspectRatio(contentMode: .fit)
        }
    }
}





