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

    @ObservedObject var session: SessionModel

    @State private var choices: [String] = []
    @State private var targets: [CGFloat] = [];
    @State private var imageFocused: UIImage? = nil

    @State private var startTime: Date = Date()
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    @State private var homeConfirm = false

    var header: some View {
        VStack(alignment: .center) {
            HStack {
                Text("ID #\(self.session.activeQuestion.id)")

                Text("\(session.questionIndex.description) of \(session.model.questions.count)")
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
                            self.session.showingScreening.wrappedValue.toggle()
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
//                CyclicProgressView(progress: Double(session.questionIndex) / Double(session.model.questions.count), label: String(format: "%d%%", Int(Double(session.questionIndex) / Double(session.model.questions.count) * 100)), color: .green)
//                    .padding()

//                Spacer()
                
                VStack{
                    HStack {
                        Button {
                            if session.activeReport.correct == true {
                                session.correct -= 1
                            } else if session.activeReport.incorrect == true {
                                session.incorrect -= 1
                            } else if session.activeReport.skip == true {
                                session.skips -= 1
                            }
                            
                            self.session.previousQuestion()
                        } label: {
                            Text("Previous Question")
                                .foregroundColor(.black)
                                .padding(.horizontal, 40)
                                .padding(.vertical, 15)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(20)
                        }
                        .font(.inria)
                        .fontWeight(.bold)
                        
                        Spacer()
                        
                        // By skipping a question, it is counted as incorrect
                        Button {
                            self.session.activeReport.score = false
                            
                            if session.activeReport.skip == false {
                                self.session.activeReport.skip = true
                                session.skips += 1

                                if session.activeReport.correct == true {
                                    self.session.activeReport.correct = false
                                    session.correct -= 1
                                } else if session.activeReport.incorrect == true {
                                    self.session.activeReport.incorrect = false
                                    session.incorrect -= 1
                                }
                            }
                            
                            self.session.nextQuestion()
                        } label: {
                            Text("Skip Question")
                                .foregroundColor(.black)
                                .padding(.horizontal, 40)
                                .padding(.vertical, 15)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(20)
                        }
                        .font(.inria)
                        .fontWeight(.bold)
                    }
                    
                    Text(self.session.activeQuestion.question)
                        .font(.inriaBold)
                        .fontWeight(.bold)
                    
                    HStack {
                        Button {
                            self.session.activeReport.repeats += 1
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
//                Spacer()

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
        }
    }
    
    var category: some View{
        HStack(spacing: 0) {
            Text("Category: \(self.session.activeQuestion.category)")
                .font(.inria)
                .padding(.leading)
            Text("Sub-category: \(self.session.activeQuestion.subCategory)")
                .font(.inria)
                .padding(.leading)
        }
        
    }

    var image: some View {
        HStack{
            CyclicProgressView(progress: Double(session.questionIndex) / Double(session.model.questions.count), label: String(format: "%d%%", Int(Double(session.questionIndex) / Double(session.model.questions.count) * 100)), color: .green)
                                .padding()
            Spacer()
            Image(self.session.activeQuestion.image)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .onTapGesture {
                    withAnimation {
                        self.imageFocused = UIImage(named: self.session.activeQuestion.image);
                    }
                }
            Spacer()
            CyclicProgressView(secondsStart: session.activeQuestion.maxTime, secondsLeft: session.activeQuestion.maxTime - session.activeReport.time)
                                .onAppear {
                                    self.startTime = Date();
                                }
                                .onChange(of: self.session.questionIndex) { _ in
                                    self.startTime = Date();
                                }
                                .onReceive(timer) { time in
                                    session.activeReport.time = time.timeIntervalSince(self.startTime);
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
            TextField("Type Your Notes...", text: self.$session.activeReport.notes)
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
//                .padding(.horizontal)
//                .padding(.leading)
//                .padding(.bottom)
                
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
            Group {
                Button {
                    self.session.activeReport.score = false

                    if session.activeReport.incorrect == false {
                        self.session.activeReport.incorrect = true
                        session.incorrect += 1

                        if session.activeReport.correct == true {
                            self.session.activeReport.correct = false
                            session.correct -= 1
                        } else if session.activeReport.skip == true {
                            self.session.activeReport.skip = false
                            session.skips -= 1
                        }
                    }
                    
                    self.session.nextQuestion()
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
                            if let url = self.session.activeReport.videoURL {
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

                            if self.session.activeReport.photo != nil {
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
                    ScreeningVideoRecorder(recording: $recording, movieDump: self.$session.activeReport.videoURL)
                }
                .sheet(isPresented: $showingPhoto) {
                    Image(uiImage: self.session.activeReport.photo!)
                }
                .fullScreenCover(isPresented: $takingPhoto) {
                    ScreeningPhotoRecorder(takingPhoto: $takingPhoto, dump: self.$session.activeReport.photo)
                }
                
                QuestionControl(systemName: "pencil") {
                    showingNotes = true;
                }.popover(isPresented: $showingNotes) {
                    self.reportNotes
                }
                
                QuestionControl(systemName: "lightbulb.fill") {
                    showingPrompt = true
                }.popover(isPresented: $showingPrompt) {
                    Text(self.session.activeQuestion.prompt)
                        .onAppear {
                            self.session.activeReport.prompts = 1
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
                    self.session.activeReport.score = true
                    
                    if session.activeReport.correct == false {
                        self.session.activeReport.correct = true
                        session.correct += 1

                        if session.activeReport.incorrect == true {
                            self.session.activeReport.incorrect = false
                            session.incorrect -= 1
                        } else if session.activeReport.skip == true {
                            self.session.activeReport.skip = false
                            session.skips -= 1
                        }
                    }
                    
                    self.session.nextQuestion()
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
                
                ForEach(self.session.activeQuestion.helpers, id: \.self) { helper in
                    Button(helper) {
                        self.session.activeReport.notes = helper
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

            NavigationLink(destination: CompletionView(session: session), tag: SessionModel.ScreeningSection.finished, selection: $session.section) {
                EmptyView()
            }
        }
        .navigationTitle("Screening")
        .onAppear {
            self.session.section = .main;
        }
    }
}

struct QuestionView_Previews: PreviewProvider {
    static var main: some View {
        let sesion = SessionModel()
        sesion.loadData(bundleName: "modular")
        return QuestionView(session: sesion)
    }

    static var previews: some View {
        Group {
            if #available(iOS 15.0, *) {
                Group {
                    self.main
                    self.main
                        .preferredColorScheme(.dark)
                }
               // .previewInterfaceOrientation(.landscapeLeft)
            } else {
                // Fallback on earlier versions
            };
            if #available(iOS 15.0, *) {
                Group {
                    self.main
                    self.main
                        .preferredColorScheme(.dark)
                }
                //.previewInterfaceOrientation(.portrait)
            } else {
                // Fallback on earlier versions
            }
        }
    }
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
