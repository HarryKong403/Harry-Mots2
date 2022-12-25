//
//  ScreeningQuestionView.swift
//  MiddlePages
//
//  Created by Manu Bhat on 11/16/22.
//

import SwiftUI
import AVKit

extension URL: Identifiable {
    public var id: URL {
        self
    }
}

struct ScreeningQuestionView: View {
    
    @ObservedObject var session: ScreeningSession
        
    @State private var choices: [String] = []
    @State private var targets: [CGFloat] = [];
    @State private var imageFocused: UIImage? = nil
  
    @State private var startTime: Date = Date()
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 0) {
                Text("Q\(self.session.questionIndex + 1) " + self.session.activeQuestion.prompt)
                    .font(.title)
                    .fontWeight(.bold)
                Text("Category: \(self.session.activeQuestion.category) ID:\(self.session.activeQuestion.id): ")
                    .padding(.leading)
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
        }
        .padding()
    }
    
    var image: some View {
        Image(self.session.activeQuestion.image)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .onTapGesture {
                withAnimation {
                    self.imageFocused = UIImage(named: self.session.activeQuestion.image);
                }
            }
            .padding(20)
    }
   
    @State private var showingVideoNotes = false;
    @State private var showingRecording: URL? = nil
    @State private var recording = false
    @State private var showingPhoto = false;
    @State private var takingPhoto = false
    @State private var showingInfo = false;
    @State private var showingNotes = false;
    
    var reportNotes: some View {
        VStack {
            TextField("Notes", text: self.$session.activeReport.notes)
                .padding()
        }
    }
    
    var mainControls: some View {
        HStack {
            //notes/media
            Group {
                QuestionControl(systemName: "xmark") {
                    self.session.activeReport.score = false;
                    self.session.nextQuestion()
                }
            }

            Spacer()
            
            Group {
                QuestionControl(systemName: "camera") {
                    self.showingVideoNotes = true;
                }
                .popover(isPresented: $showingVideoNotes) {
                    VStack {
                        Text("Media Notes")
                        
                        if let url = self.session.activeReport.videoURL {
                            Button("View Recording") {
                                showingRecording = url as URL;
                                showingVideoNotes = false;
                            }
                            
                            Button("Rerecord") {
                                self.showingVideoNotes = false;
                                self.recording = true;
                            }
                        } else {
                            Button("Record") {
                                self.showingVideoNotes = false
                                self.recording = true;
                            }
                        }
                        
                        if self.session.activeReport.photo != nil {
                            Button("View Photo") {
                                showingPhoto = true;
                                showingVideoNotes = false;
                            }
                            
                            Button("Retake Photo") {
                                self.showingVideoNotes = false;
                                self.takingPhoto = true;
                            }
                        } else {
                            Button("Take Photo") {
                                self.showingVideoNotes = false
                                self.takingPhoto = true;
                            }
                        }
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
                
                //test info  hints / repeat
                QuestionControl(systemName: "info") {
                   showingInfo = true
                }.popover(isPresented: $showingInfo) {
                    Text(self.session.activeQuestion.hint)
                        .padding()
                        .onAppear {
                            self.session.activeReport.hints += 1
                        }
                }
                
                QuestionControl(systemName: "repeat") {
                    
                }
            }
            
            Spacer()
            
            Group {
                QuestionControl(systemName: "checkmark") {
                    self.session.activeReport.score = true;
                    self.session.nextQuestion()
                }
            }
        }
        .padding()
    }
    
    //poly fill
    var controls: some View {
        if #available(iOS 16.0, *) {
            return self.mainControls
                .background(Color.gray.opacity(0.2))
        } else {
            return self.mainControls
                .background(Color.gray.opacity(0.2))
        }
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
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(4)
            }
        }
    }
    
    /* For image transition */
    @State private var imageOffset: CGFloat = 0;
    
    var body: some View {
        VStack {
            ZStack {
                VStack {
                    self.header
                    Spacer()
                    
                    self.image
                    Spacer()
                    
                    self.helpers
                    
                    self.controls
                }
                
                self.imageFocus
            }
            
            NavigationLink(destination: ScreeningCompletionView(session: session), tag: ScreeningSession.ScreeningSection.finished, selection: $session.section) {
                EmptyView()
            }
        }
        .navigationTitle("Screening")
        .onAppear {
            self.session.section = .main;
        }
    }
}

struct ScreeningQuestionView_Previews: PreviewProvider {
    static var main: some View {
        let sesion = ScreeningSession()
        sesion.loadData(bundleName: "modular")
        return ScreeningQuestionView(session: sesion)
    }
    
    static var previews: some View {
        Group {
            if #available(iOS 15.0, *) {
                Group {
                    self.main
                    self.main
                        .preferredColorScheme(.dark)
                }
                .previewInterfaceOrientation(.landscapeLeft)
            } else {
                // Fallback on earlier versions
            };
            if #available(iOS 15.0, *) {
                Group {
                    self.main
                    self.main
                        .preferredColorScheme(.dark)
                }
                .previewInterfaceOrientation(.portrait)
            } else {
                // Fallback on earlier versions
            }
        }
    }
}
