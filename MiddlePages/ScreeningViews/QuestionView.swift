////
////  QuestionView.swift
////  MiddlePages
////
////  Created by Manu Bhat on 11/16/22.
////
import SwiftUI
import AVKit

extension URL: Identifiable {
    public var id: URL {
        self
    }
}

struct QuestionView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    private var report: ScreeningReport? {
       return self.sessionViewModel.report
    }
    
    @State var getAgeAppropriateIQuestions: [String] = []
    @State private var choices: [String] = []
    @State private var targets: [CGFloat] = [];
    @State private var imageFocused: UIImage? = nil
    
    @State private var showingVideoNotes = false
//    @State private var showingRecording: URL? = nil
    @State private var recording = false
    @State private var showingPhoto = false
    @State private var takingPhoto = false
    @State private var showingPrompt = false
    @State private var showingProcedure = false
    @State private var showingNotes = false
    @State private var showingChildView = false
    

    @State private var startTime: Date = Date()
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    @State private var homeConfirm = false

    var header: some View {
        VStack(alignment: .center) {
            HStack {
                Spacer()
             //   Text("ID #\(sessionViewModel.activeQuestion.id)")
                if let model = sessionViewModel.model {
                    HStack {
                        Text("ID # ")
                        let questionIndex = sessionViewModel.questionIndex
                        if questionIndex > 0 {
                            Text("\(model.questions[questionIndex].id)")
                        }
                    }
                    Spacer()
                    Text("\(sessionViewModel.questionIndex + 1) of \(model.questions.count)")
                    Spacer()
                }
            }.padding(.horizontal)
            .foregroundColor(.gray)
            .toolbar {
                Button {
                    homeConfirm = true;
                } label: { Image(systemName: "house")
                }
                .popover(isPresented: $homeConfirm) {
                    VStack {
                        VStack {
                            Text("Confirm Exit Session")
                        }
                        Button("Go Home") {
                            if let showingScreening = sessionViewModel.showingScreening {
                                showingScreening.wrappedValue.toggle()
                            }
                        }
                        Button("Cancel") {
                            homeConfirm = false
                        }
                    }
                    .padding()
                }
            }
            .font(.inriaSmall)
            .padding([.leading, .top])
            .ignoresSafeArea()
         
            Text(self.sessionViewModel.activeQuestion.question)
                .font(.system(size: 35))
                .font(.inria)
                .fontWeight(.regular)
                .padding(.horizontal)
     
        }.onAppear {
            if let report = sessionViewModel.report {
                if report.questionResults.isEmpty {
                    sessionViewModel.loadData(bundleName: "modular")
                }
            }
        }
    }
    
    var category: some View {
        HStack(spacing: 0) {
            Text("Category: \(sessionViewModel.activeQuestion.category)")
                .font(.system(size: 25))
                .font(.inria)
                .padding(.leading)
            Text("Sub-category: \(sessionViewModel.activeQuestion.subCategory)")
                .font(.system(size: 25))
                .font(.inria)
                .padding(.leading)
        }
    }

    var image: some View {
        HStack{
            if let model = sessionViewModel.model {
                if !model.questions.isEmpty {
                    CyclicProgressView(progress: Double(sessionViewModel.questionIndex) / Double(model.questions.count), label: String(format: "%d%%", Int(Double(sessionViewModel.questionIndex) / Double(model.questions.count) * 100)), color: .green)
                        .padding()
                }
            } else {
                Text("Model is empty")
            }
            
            Spacer()
            
            VStack {
                HStack {
                    if sessionViewModel.activeQuestion.childViewImage != "" {
                        Text("Tap for Child View: ")
                            .font(.inria)
                        
                        Button {
                            showingChildView = true
                        } label: {
                            Image(sessionViewModel.activeQuestion.childViewImage)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 100)
                        }
                        .popover(isPresented: $showingChildView) {
                            Image(sessionViewModel.activeQuestion.childViewImage)
                                .resizable()
                                .scaledToFit()
                        }
                    }
                }
                
                Spacer()
                
                Image(sessionViewModel.activeQuestion.image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                //                .onTapGesture {
                //                    withAnimation {
                //                        self.imageFocused = UIImage(named: sessionViewModel.activeQuestion.image);
                //                    }
                //                }
            }
            Spacer()
                        
            CyclicProgressView(secondsStart: sessionViewModel.activeQuestion.maxTime, secondsLeft: sessionViewModel.activeQuestion.maxTime - sessionViewModel.activeReport.time)
                                .onAppear {
                                    self.startTime = Date();
                                }
                                .onChange(of: sessionViewModel.questionIndex) { _ in
                                    self.startTime = Date();
                                }
                                .onReceive(timer) { time in
                                    sessionViewModel.activeReport.time = time.timeIntervalSince(self.startTime);
                                }
                                .onDisappear {
                                    self.timer.upstream.connect().cancel()
                                }
                                .padding()
        }
        .padding(20)
    }

    var reportNotes: some View {
        
        VStack {
            TextField("Type Your Notes...", text: $sessionViewModel.activeReport.notes)
                .padding(30)
                .padding(.horizontal)
                .font(.inria)
            HStack{
                Button {
                    homeConfirm = false
                } label: {
                    Image(systemName: "xmark")
                    Text("Cancel")
                }
                .frame(maxWidth: 100)
                .font(.inriaSmall)
                .fontWeight(.bold)
                .padding(.vertical)
                .foregroundColor(.red)
                .cornerRadius(10)
                .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.red, lineWidth: 3)
                            
                    )
                .padding(.bottom)
                .padding(.leading)
                
                Spacer()
                
                Button {
                    homeConfirm = false
                } label: {
                    Image(systemName: "checkmark")
                    //Image(systemName: "checkmark.circle")
                    //Image(systemName: "checkmark.circle.fill")
                    Text("Save")
                #warning("TODO -> Change it so that it saves in the backend")
                }
                .frame(maxWidth: 100)
                .font(.inriaSmall)
                .fontWeight(.bold)
                .padding(.vertical)
                .foregroundColor(.green)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.green, lineWidth: 3)
                    )
                .padding(.trailing)
                .padding(.bottom)
                
            }
           
        }
    }

    var mainControls: some View {
        HStack {
            //notes/media
          
         
            Group {
                Button {
                    self.sessionViewModel.activeReport.score = false
                    self.sessionViewModel.activeReport.status = -1
                    
                    sessionViewModel.correct[sessionViewModel.questionIndex] = 0
                    sessionViewModel.incorrect[sessionViewModel.questionIndex] = 1
                    sessionViewModel.skip[sessionViewModel.questionIndex] = 0
                    

                    //Create the category if it does not exist in the array
                    if let currentCategory = sessionViewModel.scores[sessionViewModel.activeQuestion.category] {

                        
                        sessionViewModel.categoryCount[sessionViewModel.activeQuestion.category]! += 1
                        
                    } else {
                        sessionViewModel.scores[sessionViewModel.activeQuestion.category] = 0
                        sessionViewModel.categoryCount[sessionViewModel.activeQuestion.category] = 1
                    }
                    
                    self.sessionViewModel.nextQuestion()
                } label: {
                    Text("0")
                        .font(.inriaBoldSubtitle)
                        .foregroundColor(.red)
                        .padding(.horizontal, 50)
                        .padding(.vertical, 5)
                }
            }
             .overlay{
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.red, lineWidth: 3)
            }
             .padding(.leading, 25)
            
            Spacer()
            HStack {
                Group {
                    QuestionControl(systemName: "camera") {
                        self.showingVideoNotes = true;
                    }.padding(.horizontal, -10)
                        .popover(isPresented: $showingVideoNotes) {
                            VStack {
                                Text("Media Notes")
                                    .font(.inriaBoldSubtitle)
                                
                                HStack {
//                                    if let url = sessionViewModel.activeReport.videoURL {
//                                        Button("View Recording") {
//                                            showingRecording = url as URL;
//                                            showingVideoNotes = false;
//                                        }
//                                        .padding()
//                                        
//                                        Button("Rerecord") {
//                                            self.showingVideoNotes = false;
//                                            self.recording = true;
//                                        }
//                                        .padding()
//                                    } else {
//                                        Button("Record") {
//                                            self.showingVideoNotes = false
//                                            self.recording = true;
//                                        }
//                                        .padding()
//                                    }
                                    
                                    if sessionViewModel.activeReport.photo != nil {
                                        Button("View Photo") {
                                            showingPhoto = true;
                                            showingVideoNotes = false;
                                        }
                                        .padding()
                                        
                                        Button("Retake Photo") {
                                            self.showingVideoNotes = false;
                                            self.takingPhoto = true;
                                        }
                                        .padding()
                                    } else {
                                        Button("Take Photo") {
                                            self.showingVideoNotes = false
                                            self.takingPhoto = true;
                                        }
                                        
                                    }
                                }
                                .font(.inria)
                            }
                            .padding()
                        }
//                        .sheet(item: $showingRecording) { url in
//                            VideoPlayer(player: AVPlayer(url: url as URL))
//                        }
                        .fullScreenCover(isPresented: $recording) {
                            ScreeningVideoRecorder(recording: $recording, movieDump: $sessionViewModel.activeReport.videoURL)
                        }
                        .sheet(isPresented: $showingPhoto) {
                            Image(uiImage: sessionViewModel.activeReport.photo!)
                        }
                        .fullScreenCover(isPresented: $takingPhoto) {
                            ScreeningPhotoRecorder(takingPhoto: $takingPhoto, dump: $sessionViewModel.activeReport.photo)
                        }
                    
                    QuestionControl(systemName: "pencil") {
                        showingNotes = true;
                    }.padding(.horizontal, -10)
                        .popover(isPresented: $showingNotes) {
                            self.reportNotes
                        }
                    
                    //test info  hints / repeat
                    QuestionControl(systemName: "lightbulb.fill") {
                        showingPrompt = true
                    }.padding(.horizontal, -10)
                        .popover(isPresented: $showingPrompt) {
                            Text(self.sessionViewModel.activeQuestion.prompt)
                                .onAppear {
                                    self.sessionViewModel.activeReport.prompts = 1
                                }
                                .font(.inriaSmall)
                                .multilineTextAlignment(.center)
                                .padding(10)
                        }
                    
                    QuestionControl(systemName: "info.circle.fill") {
                        showingProcedure = true
                    }.padding(.horizontal, -10)
                        .popover(isPresented: $showingProcedure) {
                            Text(self.sessionViewModel.activeQuestion.procedure)
                                .font(.inriaSmall)
                                .multilineTextAlignment(.center)
                                .padding(10)
                        }
                }
            }.padding(.horizontal, 10)
            // By skipping a question, it is counted as incorrect
            Spacer()

            Group {
                Button {
                    self.sessionViewModel.activeReport.score = true
                    self.sessionViewModel.activeReport.status = 1
                    
                    sessionViewModel.correct[sessionViewModel.questionIndex] = 1
                    sessionViewModel.incorrect[sessionViewModel.questionIndex] = 0
                    sessionViewModel.skip[sessionViewModel.questionIndex] = 0
                    
                    self.sessionViewModel.nextQuestion()
                    
                    print("Category: \(sessionViewModel.activeQuestion.category) +1")
                    //Create the category if it does not exist in the array, add 1 to the score
                    if let currentCategory = sessionViewModel.scores[sessionViewModel.activeQuestion.category] {
                        sessionViewModel.scores[sessionViewModel.activeQuestion.category]! += 1
                        
                        sessionViewModel.categoryCount[sessionViewModel.activeQuestion.category]! += 1
                        
                    } else {
                        sessionViewModel.scores[sessionViewModel.activeQuestion.category] = 1
                        sessionViewModel.categoryCount[sessionViewModel.activeQuestion.category] = 1
                    }
                    
                } label: {
                    Text("+1")
                        .font(.inriaBoldSubtitle)
                        .foregroundColor(.green)
                        .padding(.horizontal, 45)
                        .padding(.vertical, 4)
                }
            }
            .overlay{
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.green, lineWidth: 3)
            }.padding(.trailing, 25)
    
        
            
        }.padding(.vertical, 10)
           
    }
    
    var imageFocus: some View {
        Group {
            if let image = imageFocused {
                Rectangle()
                    .fill(.gray.opacity(0.9))
                    .ignoresSafeArea()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .transition(.opacity)

                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .offset(y: imageOffset)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                self.imageOffset = max(0, value.translation.height)
                                if value.translation.height > 500 {
                                    imageFocused = nil;
                                    imageOffset = 0;
                                }
                            }
                            .onEnded { value in
                                if (value.translation.height > 250) {
                                    withAnimation {
                                        imageFocused = nil;
                                        imageOffset = 0;
                                    }
                                } else {
                                    withAnimation {
                                        imageOffset = 0;
                                    }
                                }
                            }
                    )
                    .padding()

            }
        }
        .opacity(1 - (Double(imageOffset) / 500))
    }

    var helpers: some View {
        
            HStack {
                ForEach(sessionViewModel.activeQuestion.helpers, id: \.self) { helper in
                    Button(helper) {
                        sessionViewModel.activeReport.notes = helper
                    }
                    .font(.inria)
                    .padding(10)
                    .background(Color.gray.opacity(0.2))
                    .foregroundColor(.black)
                    .cornerRadius(10)
               
                }
            }
        }

    /* For image transition */
    @State private var imageOffset: CGFloat = 0;
    
    @State private var selectedVideo: VideoClip = .guardian1_ComeHere
    @State private var playVideo = false
    @State private var showVideoNote = false
    @State private var player: AVPlayer?
    
    enum VideoClip: String {
        case guardian1_ComeHere = "Guardian 1: Come Here"
        case guardian1_Stop = "Guardian 1: Stop"
        case guardian1_TryAgain = "Guardian 1: Try Again"
        case guardian1_Congratulate = "Guardian 1: Congratulate"
        case guardian2_ComeHere = "Guardian 2: Come Here"
        case guardian2_Stop = "Guardian 2: Stop"
        case guardian2_TryAgain = "Guardian 2: Try Again"
        case guardian2_Congratulate = "Guardian 2: Congratulate"
        
        static let entries: [VideoClip] = [.guardian1_ComeHere, .guardian1_Stop, .guardian1_TryAgain, .guardian1_Congratulate, .guardian2_ComeHere, .guardian2_Stop, .guardian2_TryAgain, .guardian2_Congratulate]
    }
    
    func getVideoClip(clip: VideoClip) -> URL? {
        if clip == .guardian1_ComeHere {
            return sessionViewModel.profile.parentGuardian1RecordingComeHere
        } else if clip == .guardian1_Stop {
            return sessionViewModel.profile.parentGuardian1RecordingStop
        } else if clip == .guardian1_TryAgain {
            return sessionViewModel.profile.parentGuardian1RecordingTryAgain
        } else if clip == .guardian1_Congratulate {
            return sessionViewModel.profile.parentGuardian1RecordingCongratulate
        } else if clip == .guardian2_ComeHere {
            return sessionViewModel.profile.parentGuardian2RecordingComeHere
        } else if clip == .guardian2_Stop {
            return sessionViewModel.profile.parentGuardian2RecordingStop
        } else if clip == .guardian2_TryAgain {
            return sessionViewModel.profile.parentGuardian2RecordingTryAgain
        } else if clip == .guardian2_Congratulate {
            return sessionViewModel.profile.parentGuardian2RecordingCongratulate
        } else {
            return nil
        }
    }
    
    var body: some View {
        VStack {
            ZStack {
                Color.background.ignoresSafeArea()

                VStack {
                    self.header
                    Spacer()
                    
                    self.image
                    Spacer()
                    
                    self.category
                    
                    self.helpers
                    
                    HStack {
                        Button {
                            self.sessionViewModel.previousQuestion()
                        } label: {
                            Image(systemName: "arrow.backward.square.fill")
                                .font(.system(size: 60))
                                .fontWeight(.bold)
                        }.padding(.leading)
                        
                        Button {
                            self.sessionViewModel.activeReport.repeats += 1
                        } label: {
                            Text("Repeat")
                                .foregroundColor(.black)
                                .padding(.horizontal)
                                .padding(.vertical, 7)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(10)
                                .font(.inria)
                        }

                        Spacer()
                        
                        
                        //Skip counts as incorrect
                        if let currentCategory = sessionViewModel.scores[sessionViewModel.activeQuestion.category] {

                            
                            sessionViewModel.categoryCount[sessionViewModel.activeQuestion.category]! += 1
                            
                        } else {
                            sessionViewModel.scores[sessionViewModel.activeQuestion.category] = 0
                            sessionViewModel.categoryCount[sessionViewModel.activeQuestion.category] = 1
                        }
                        
                        
                        
                        self.sessionViewModel.nextQuestion()
                    } label: {
                        Text("Skip")
                            .foregroundColor(.black)
                            .padding(.horizontal)
                            .padding(.vertical, 7)
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(10)
                            .font(.inria)
                    }
                    
                    Button {
                        // If no response was given then count it as a skipped question
                        if sessionViewModel.correct[sessionViewModel.questionIndex] == nil && sessionViewModel.incorrect[sessionViewModel.questionIndex] == nil &&  sessionViewModel.skip[sessionViewModel.questionIndex] == nil {
                            sessionViewModel.correct[sessionViewModel.questionIndex] = 0
                            sessionViewModel.incorrect[sessionViewModel.questionIndex] = 0
                            sessionViewModel.skip[sessionViewModel.questionIndex] = 1

                        Picker("Audio clips", selection: $selectedVideo) {
                            ForEach(VideoClip.entries, id: \.self) { video in
                                Text(video.rawValue)
                                    .tag(video.rawValue)
                            }
                        }
                        .frame(width: 250)
                        
                        Button {
                            if let url = getVideoClip(clip: selectedVideo) {
                                player = AVPlayer(url: url)
                                playVideo = true
                            } else {
                                showVideoNote = true
                            }
                        } label: {
                            Image(systemName: "play.circle")
                                .font(.title)
                        }
                        .buttonStyle(.bordered)
                        .sheet(isPresented: $playVideo) {
                            VideoPlayer(player: player)
                                .onAppear() {
                                    player?.play()
                                    NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: nil, queue: .main) { _ in
                                        player?.seek(to: .zero)
                                        player?.play()
                                    }
                                }
                        }
                        .popover(isPresented: $showVideoNote) {
                            Text("No video available")
                                .padding()
                        }
                        
                        Spacer()
                        
                        Button {
                            self.sessionViewModel.activeReport.score = false
                            self.sessionViewModel.activeReport.status = 0
                            
                            sessionViewModel.correct[ sessionViewModel.questionIndex] = 0
                            sessionViewModel.incorrect[ sessionViewModel.questionIndex] = 0
                            sessionViewModel.skip[ sessionViewModel.questionIndex] = 1
                            
                            self.sessionViewModel.nextQuestion()
                        } label: {
                            Text("Skip")
                                .foregroundColor(.black)
                                .padding(.horizontal)
                                .padding(.vertical, 7)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(10)
                                .font(.inria)
                        }
                        
                        Button {
                            // If no response was given then count it as a skipped question
                            if sessionViewModel.correct[sessionViewModel.questionIndex] == nil && sessionViewModel.incorrect[sessionViewModel.questionIndex] == nil &&  sessionViewModel.skip[sessionViewModel.questionIndex] == nil {
                                sessionViewModel.correct[sessionViewModel.questionIndex] = 0
                                sessionViewModel.incorrect[sessionViewModel.questionIndex] = 0
                                sessionViewModel.skip[sessionViewModel.questionIndex] = 1
                            }
                            
                            self.sessionViewModel.nextQuestion()
                        } label: {
                            Image(systemName: "arrow.forward.square.fill")
                                .font(.system(size: 60))
                                .fontWeight(.bold)
                        }.padding(.trailing)
                   
                    }.padding(.vertical)
                        
                        self.mainControls
                        
                    
                }

                self.imageFocus
            }

            NavigationLink(destination: CompletionView(), tag: SessionViewModel.ScreeningSection.finished, selection: $sessionViewModel.section) {
                EmptyView()
            }
        }
        .navigationTitle("Screening")
        .onAppear {
            self.sessionViewModel.section = .main;
        }
    }
    .navigationTitle("Screening")
    .onAppear {
        self.sessionViewModel.section = .main;
        
        
    }
}
}

#Preview {
    QuestionView()
        .environmentObject(SessionViewModel())
}
