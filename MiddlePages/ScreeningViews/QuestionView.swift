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

    @State private var startTime: Date = Date()
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    @State private var homeConfirm = false

    
   
    var header: some View {
        VStack(alignment: .center) {
            HStack {
             //   Text("ID #\(sessionViewModel.activeQuestion.id)")
                if let model = sessionViewModel.model {
                    Text("\(sessionViewModel.questionIndex.description) of \(model.questions.count)")
                }
            }
            .foregroundColor(.gray)
            .toolbar {
                Button {
                    homeConfirm = true;
                } label: { Image(systemName: "house")
                }
                .popover(isPresented: $homeConfirm) {
                    VStack {
                        Text("Confirm Exit Session")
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

            HStack {
                Spacer()
                
                Button {
                    self.sessionViewModel.previousQuestion()
                } label: {
                    Image(systemName: "arrow.backward.square.fill")
                        .font(.system(size: 60))
                        .fontWeight(.bold)
                }
                
                Spacer()
                
                // By skipping a question, it is counted as incorrect
                Button {
                    self.sessionViewModel.activeReport.score = false
                    
                    sessionViewModel.correct[session.questionIndex] = 0
                    sessionViewModel.incorrect[session.questionIndex] = 0
                    sessionViewModel.skip[session.questionIndex] = 1
                    
                    self.sessionViewModel.nextQuestion()
                } label: {
                    Text("Skip Question")
                        .foregroundColor(.black)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 15)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(20)
                        .font(.inria)
                        .fontWeight(.bold)
                }
                
                Spacer()
                
                Button {
                    // If no response was given then count it as a skipped question
                    if sessionViewModel.correct[sessionViewModel.questionIndex] == nil && sessionViewModel.incorrect[sessionViewModel.questionIndex] == nil && session.skip[sessionViewModel.questionIndex] == nil {
                        sessionViewModel.correct[sessionViewModel.questionIndex] = 0
                        sessionViewModel.incorrect[sessionViewModel.questionIndex] = 0
                        sessionViewModel.skip[sessionViewModel.questionIndex] = 1
                    }
                    
                    self.sessionViewModel.nextQuestion()
                } label: {
                    Image(systemName: "arrow.forward.square.fill")
                        .font(.system(size: 60))
                        .fontWeight(.bold)
                }
                
                Spacer()
            }
            
            HStack {
//                CyclicProgressView(progress: Double(session.questionIndex) / Double(session.model.questions.count), label: String(format: "%d%%", Int(Double(session.questionIndex) / Double(session.model.questions.count) * 100)), color: .green)
//                    .padding()

//                Spacer()
                
                VStack{
                    Text(self.sessionViewModel.activeQuestion.question)
                        .font(.inriaBold)
                        .fontWeight(.bold)
                    
                    HStack {
                        Button {
                            self.sessionViewModel.activeReport.repeats += 1
                        } label: {
                            Text("Repeat Question")
                                .foregroundColor(.black)
                                .padding(.horizontal, 40)
                                .padding(.vertical, 15)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(20)
                        }
                        .font(.inria)
                        .fontWeight(.bold)
                        
                    }
                }
                
//

//                CyclicProgressView(secondsStart: session.activeQuestion.maxTime, secondsLeft: session.activeQuestion.maxTime - session.activeReport.time)
//                    .onAppear {
//                        self.startTime = Date();
//                    }
//                    .onChange(of: self.session.questionIndex) { _ in
//                        self.startTime = Date();
//                    }
//                    .onReceive(timer) { time in
//                        session.activeReport.time = time.timeIntervalSince(self.startTime);
//                    }
//                    .onDisappear {
//                        self.timer.upstream.connect().cancel()
//                    }
//                    .padding()
            }
            .padding()
        }.onAppear {
            sessionViewModel.loadData(bundleName: "modular")
           // sessionViewModel.getAgeAppropriatePrompts()
        }
    }
    

    
//    func getQuestion(_ question: ScreeningQuestionDescriptor) -> some View {
//        return Text(question.prompt)
//    }
    
    var category: some View{
        HStack(spacing: 0) {
            Text("Category: \(sessionViewModel.activeQuestion.category)")
                .font(.inria)
                .padding(.leading)
            Text("Sub-category: \(sessionViewModel.activeQuestion.subCategory)")
                .font(.inria)
                .padding(.leading)
        }
    }

    var image: some View {
        HStack{
            if let model = sessionViewModel.model {
                CyclicProgressView(progress: Double(sessionViewModel.questionIndex) / Double(model.questions.count), label: String(format: "%d%%", Int(Double(sessionViewModel.questionIndex) / Double(model.questions.count) * 100)), color: .green)
                    .padding()
            } else {
                Text("Model is empty")
            }
            
            Spacer()
            Image(sessionViewModel.activeQuestion.image)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .onTapGesture {
                    withAnimation {
                        self.imageFocused = UIImage(named: sessionViewModel.activeQuestion.image);
                    }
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

    @State private var showingVideoNotes = false;
    @State private var showingRecording: URL? = nil
    @State private var recording = false
    @State private var showingPhoto = false;
    @State private var takingPhoto = false;
    @State private var showingPrompt = false;
    @State private var showingProcedure = false;
    @State private var showingNotes = false;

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
                .cornerRadius(30)
                .overlay(
                        RoundedRectangle(cornerRadius: 30)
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
                .cornerRadius(30)
                
                .overlay(
                        RoundedRectangle(cornerRadius: 30)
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
            VStack {
                
                
                Group {
                    Button {
                        self.sessionViewModel.activeReport.score = false

                        sessionViewModel.correct[session.questionIndex] = 0
                        sessionViewModel.incorrect[session.questionIndex] = 1
                        sessionViewModel.skip[session.questionIndex] = 0
                        
                        self.sessionViewModel.nextQuestion()
                    } label: {
                        Text("0")
                            .font(.inriaBoldSubtitle)
                            .foregroundColor(.red)
                            .padding(.horizontal, 40)
                            .padding(.vertical, 10)
                    }
                }
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.red, lineWidth: 3)
                )
            }
        
            Spacer()

            Group {
                QuestionControl(systemName: "camera") {
                    self.showingVideoNotes = true;
                }
                .popover(isPresented: $showingVideoNotes) {
                    VStack {
                        Text("Media Notes")
                            .font(.inriaBoldSubtitle)

                        HStack {
                            if let url = sessionViewModel.activeReport.videoURL {
                                Button("View Recording") {
                                    showingRecording = url as URL;
                                    showingVideoNotes = false;
                                }
                                .padding()

                                Button("Rerecord") {
                                    self.showingVideoNotes = false;
                                    self.recording = true;
                                }
                                .padding()
                            } else {
                                Button("Record") {
                                    self.showingVideoNotes = false
                                    self.recording = true;
                                }
                                .padding()
                            }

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
                .sheet(item: $showingRecording) { url in
                    VideoPlayer(player: AVPlayer(url: url as URL))
                }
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
                }.popover(isPresented: $showingNotes) {
                    self.reportNotes
                }

                //test info  hints / repeat
                QuestionControl(systemName: "info.circle.fill") {
                   showingInfo = true
                }.popover(isPresented: $showingPrompt) {
                    Text(sessionViewModel.activeQuestion.prompt)
                        .onAppear {
                            sessionViewModel.activeReport.prompts = 1
                        }
                        .font(.inriaSmall)
                        .multilineTextAlignment(.center)
                        .padding(10)
                }

                QuestionControl(systemName: "info.circle.fill") {
                    showingProcedure = true
                }.popover(isPresented: $showingProcedure) {
                    Text(self.session.activeQuestion.procedure)
                        .font(.inriaSmall)
                        .multilineTextAlignment(.center)
                        .padding(10)
                }
            }

            Spacer()

            Group {
                Button {
                    self.sessionViewModel.activeReport.score = true
                    
                    sessionViewModel.correct[session.questionIndex] = 1
                    sessionViewModel.incorrect[session.questionIndex] = 0
                    sessionViewModel.skip[session.questionIndex] = 0
                    
                    self.sessionViewModel.nextQuestion()
                } label: {
                    Text("+1")
                        .font(.inriaBoldSubtitle)
                        .foregroundColor(.green)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 10)
                }
            }
            .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.green, lineWidth: 3)
                )
            
        }
        .padding()
        .padding(.horizontal)
    }

    //poly fill
    var controls: some View {
        self.mainControls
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
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .foregroundColor(.black)
                    .cornerRadius(20)
               
                }
                .font(.inria)
                .padding()
                .background(Color.gray.opacity(0.2))
                .foregroundColor(.black)
                .cornerRadius(20)
           
            }
        }
    }

    /* For image transition */
    @State private var imageOffset: CGFloat = 0;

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

                    self.controls
                }

                self.imageFocus
            }

            NavigationLink(destination: CompletionView(), tag: SessionViewModel.ScreeningSection.finished, selection: $sessionViewModel.section) {
                EmptyView()
            }
        }
        .navigationTitle("Screening")
        .onAppear {
            sessionViewModel.section = .main;
        }
    }
}

#Preview {
    QuestionView()
        .environmentObject(SessionViewModel())
}


//import SwiftUI
//import AVKit
//
//extension URL: Identifiable {
//    public var id: URL {
//        self
//    }
//}
//
//struct QuestionView: View {
//
//    @ObservedObject var session: SessionModel
//
//    @State private var choices: [String] = []
//    @State private var targets: [CGFloat] = [];
//    @State private var imageFocused: UIImage? = nil
//
//    @State private var startTime: Date = Date()
//    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
//
//    @State private var homeConfirm = false
//
//    var header: some View {
//        VStack(alignment: .center) {
//            HStack {
//                Text("ID #\(self.session.activeQuestion.id)")
//
//                Text("\(session.questionIndex.description) of \(session.model.questions.count)")
//            }
//            .foregroundColor(.gray)
//            .toolbar {
//                Button {
//                    homeConfirm = true;
//                } label: { Image(systemName: "house")
//                }
//                .popover(isPresented: $homeConfirm) {
//                    VStack {
//                        Text("Confirm Exit Session")
//                        Button("Go Home") {
//                            self.session.showingScreening.wrappedValue.toggle()
//                        }
//
//                        Button("Cancel") {
//                            homeConfirm = false
//                        }
//                    }
//                    .padding()
//                }
//            }
//            .font(.inriaSmall)
//            .padding([.leading, .top])
//            .ignoresSafeArea()
//
//            HStack {
//                CyclicProgressView(progress: Double(session.questionIndex) / Double(session.model.questions.count), label: String(format: "%d%%", Int(Double(session.questionIndex) / Double(session.model.questions.count) * 100)), color: .green)
//                    .padding()
//
//                Spacer()
//
//                VStack(spacing: 0) {
//                    Text("Q\(self.session.questionIndex + 1) " + self.session.activeQuestion.prompt)
//                        .font(.inriaBold)
//                        .fontWeight(.bold)
//                    Text("Category: \(self.session.activeQuestion.category)")
//                        .font(.inria)
//                        .padding(.leading)
//                    Text("Sub-category: \(self.session.activeQuestion.subCategory)")
//                        .font(.inria)
//                        .padding(.leading)
//                }
//
//                Spacer()
//
//                CyclicProgressView(secondsStart: session.activeQuestion.maxTime, secondsLeft: session.activeQuestion.maxTime - session.activeReport.time)
//                    .onAppear {
//                        self.startTime = Date();
//                    }
//                    .onChange(of: self.session.questionIndex) { _ in
//                        self.startTime = Date();
//                    }
//                    .onReceive(timer) { time in
//                        session.activeReport.time = time.timeIntervalSince(self.startTime);
//                    }
//                    .onDisappear {
//                        self.timer.upstream.connect().cancel()
//                    }
//                    .padding()
//            }
//            .padding()
//        }
//    }
//
//    var image: some View {
//        Image(self.session.activeQuestion.image)
//            .resizable()
//            .aspectRatio(contentMode: .fit)
//            .onTapGesture {
//                withAnimation {
//                    self.imageFocused = UIImage(named: self.session.activeQuestion.image);
//                }
//            }
//            .padding(20)
//    }
//
//    @State private var showingVideoNotes = false;
//    @State private var showingRecording: URL? = nil
//    @State private var recording = false
//    @State private var showingPhoto = false;
//    @State private var takingPhoto = false
//    @State private var showingInfo = false;
//    @State private var showingNotes = false;
//
//    var reportNotes: some View {
//        VStack {
//            TextField("Notes", text: self.$session.activeReport.notes)
//                .padding()
//                .font(.inriaSmall)
//        }
//    }
//
//    var mainControls: some View {
//        HStack {
//            //notes/media
//            Group {
//                Button("Incorrect") {
//                    self.session.activeReport.score = false;
//                    self.session.nextQuestion()
//                }
//                .font(.inriaBoldSubtitle)
//                .foregroundColor(.red)
//            }
//
//            Spacer()
//
//            Group {
//                QuestionControl(systemName: "camera") {
//                    self.showingVideoNotes = true;
//                }
//                .popover(isPresented: $showingVideoNotes) {
//                    VStack {
//                        Text("Media Notes")
//                            .font(.inriaBoldSubtitle)
//
//                        HStack {
//                            if let url = self.session.activeReport.videoURL {
//                                Button("View Recording") {
//                                    showingRecording = url as URL;
//                                    showingVideoNotes = false;
//                                }
//                                .padding()
//
//                                Button("Rerecord") {
//                                    self.showingVideoNotes = false;
//                                    self.recording = true;
//                                }
//                                .padding()
//                            } else {
//                                Button("Record") {
//                                    self.showingVideoNotes = false
//                                    self.recording = true;
//                                }
//                                .padding()
//                            }
//
//                            if self.session.activeReport.photo != nil {
//                                Button("View Photo") {
//                                    showingPhoto = true;
//                                    showingVideoNotes = false;
//                                }
//                                .padding()
//
//                                Button("Retake Photo") {
//                                    self.showingVideoNotes = false;
//                                    self.takingPhoto = true;
//                                }
//                                .padding()
//                            } else {
//                                Button("Take Photo") {
//                                    self.showingVideoNotes = false
//                                    self.takingPhoto = true;
//                                }
//
//                            }
//                        }
//                        .font(.inria)
//                    }
//                    .padding()
//                }
//                .sheet(item: $showingRecording) { url in
//                    VideoPlayer(player: AVPlayer(url: url as URL))
//                }
//                .fullScreenCover(isPresented: $recording) {
//                    ScreeningVideoRecorder(recording: $recording, movieDump: self.$session.activeReport.videoURL)
//                }
//                .sheet(isPresented: $showingPhoto) {
//                    Image(uiImage: self.session.activeReport.photo!)
//                }
//                .fullScreenCover(isPresented: $takingPhoto) {
//                    ScreeningPhotoRecorder(takingPhoto: $takingPhoto, dump: self.$session.activeReport.photo)
//                }
//
//                QuestionControl(systemName: "pencil") {
//                    showingNotes = true;
//                }.popover(isPresented: $showingNotes) {
//                    self.reportNotes
//                }
//
//                //test info  hints / repeat
//                QuestionControl(systemName: "info") {
//                   showingInfo = true
//                }.popover(isPresented: $showingInfo) {
//                    Text(self.session.activeQuestion.hint)
//                        .padding()
//                        .onAppear {
//                            self.session.activeReport.hints += 1
//                        }
//                        .font(.inriaSmall)
//                }
//
//                QuestionControl(systemName: "repeat") {
//
//                }
//            }
//
//            Spacer()
//
//            Group {
//                Button("Correct") {
//                    self.session.activeReport.score = true;
//                    self.session.nextQuestion()
//                }
//                .font(.inriaBoldSubtitle)
//                .foregroundColor(.green)
//            }
//        }
//        .padding()
//        .padding(.horizontal)
//    }
//
//    //poly fill
//    var controls: some View {
//        self.mainControls
//    }
//
//    var imageFocus: some View {
//        Group {
//            if let image = imageFocused {
//                Rectangle()
//                    .fill(.gray.opacity(0.9))
//                    .ignoresSafeArea()
//                    .frame(maxWidth: .infinity, maxHeight: .infinity)
//                    .transition(.opacity)
//
//                Image(uiImage: image)
//                    .resizable()
//                    .aspectRatio(contentMode: .fit)
//                    .offset(y: imageOffset)
//                    .gesture(
//                        DragGesture()
//                            .onChanged { value in
//                                self.imageOffset = max(0, value.translation.height)
//                                if value.translation.height > 500 {
//                                    imageFocused = nil;
//                                    imageOffset = 0;
//                                }
//                            }
//                            .onEnded { value in
//                                if (value.translation.height > 250) {
//                                    withAnimation {
//                                        imageFocused = nil;
//                                        imageOffset = 0;
//                                    }
//                                } else {
//                                    withAnimation {
//                                        imageOffset = 0;
//                                    }
//                                }
//                            }
//                    )
//                    .padding()
//
//            }
//        }
//        .opacity(1 - (Double(imageOffset) / 500))
//    }
//
//    var helpers: some View {
//        HStack {
//            ForEach(self.session.activeQuestion.helpers, id: \.self) { helper in
//                Button(helper) {
//                    self.session.activeReport.notes = helper
//                }
//                .font(.inria)
//                .padding()
//                .background(Color.gray.opacity(0.2))
//                .foregroundColor(.black)
//                .cornerRadius(4)
//            }
//        }
//    }
//
//    /* For image transition */
//    @State private var imageOffset: CGFloat = 0;
//
//    var body: some View {
//        VStack {
//            ZStack {
//                Color.background.ignoresSafeArea()
//
//                VStack {
//                    self.header
//                    Spacer()
//
//                    self.image
//                    Spacer()
//
//                    self.helpers
//
//                    self.controls
//                }
//
//                self.imageFocus
//            }
//
//            NavigationLink(destination: ScreeningCompletionView(session: session), tag: SessionModel.ScreeningSection.finished, selection: $session.section) {
//                EmptyView()
//            }
//        }
//        .navigationTitle("Screening")
//        .onAppear {
//            self.session.section = .main;
//        }
//    }
//}
//
//struct QuestionView_Previews: PreviewProvider {
//    static var main: some View {
//        let sesion = SessionModel()
//        sesion.loadData(bundleName: "modular")
//        return QuestionView(session: sesion)
//    }
//
//    static var previews: some View {
//        Group {
//            if #available(iOS 15.0, *) {
//                Group {
//                    self.main
//                    self.main
//                        .preferredColorScheme(.dark)
//                }
//                .previewInterfaceOrientation(.landscapeLeft)
//            } else {
//                // Fallback on earlier versions
//            };
//            if #available(iOS 15.0, *) {
//                Group {
//                    self.main
//                    self.main
//                        .preferredColorScheme(.dark)
//                }
//                .previewInterfaceOrientation(.portrait)
//            } else {
//                // Fallback on earlier versions
//            }
//        }
//    }
//}
