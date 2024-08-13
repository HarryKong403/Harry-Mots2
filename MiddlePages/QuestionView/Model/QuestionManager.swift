//
//  QuestionManager.swift
//  MiddlePages
//
//  Created by Sampson Ezieme on 7/8/24.
//

import Foundation

class QuestionManager: ObservableObject {
    @Published var categories: [Category] = []
    @Published var selectedTimeLimit: Int = 300 // Default to 5 minutes
    @Published var selectedAgeRanges: [ClosedRange<Double>] = [] //congnitive age
    let timeOptions = [300, 600, 1200, 1800, Int.max] // 5 mins, 10 mins, 20 mins, 30 mins, unlimited
    
    
    init() {
        loadData()
    }
    
    
    func loadData() {
            guard let path = Bundle.main.path(forResource: "modular", ofType: "json") else {
                print("The file modular.json does not exist.")
                return
            }

            let url = URL(fileURLWithPath: path)
            
            do {
                let data = try Data(contentsOf: url)
                let jsonData = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
                guard let questionsData = jsonData?["questions"] as? [[String: Any]] else {
                    print("Error extracting questions from JSON.")
                    return
                }
                
                var categoryDictionary = [String: Category]()

                for questionData in questionsData {
                    if let jsonData = try? JSONSerialization.data(withJSONObject: questionData, options: []),
                       let question = try? JSONDecoder().decode(Question.self, from: jsonData) {
                        if var category = categoryDictionary[question.category] {
                            category.questions.append(question)
                        } else {
                            categoryDictionary[question.category] = Category(name: question.category, questions: [question], isEnabled: true)
                        }
                    }
                }

                self.categories = Array(categoryDictionary.values)
            } catch {
                print("Error reading or parsing JSON file: \(error)")
            }
        }
    
    
    func generateQuestions() -> [Question] {
        let enabledCategories = categories.filter { $0.isEnabled }
        #warning ("TODO: make sure we are changing isEnabled in the view")
        
        var allQuestions: [Question] = []
        
        for category in enabledCategories {
            allQuestions.append(contentsOf: category.questions)
        }
        
        // Filter questions based on selected age ranges
        let filteredQuestions = allQuestions.filter { question in
            question.ageRange.contains { range in
                selectedAgeRanges.contains { $0.overlaps(range) }
            }
        }
        
        allQuestions = filteredQuestions
        allQuestions.sort { $0.maxTime < $1.maxTime }
        
        var selectedQuestions: [Question] = []
        var totalTime = 0
        
        if selectedTimeLimit == Int.max {
            // Unlimited time: ensure at least 3 questions per category
            for category in enabledCategories {
                var categoryQuestions = category.questions.filter { question in
                    question.ageRange.contains { range in
                        selectedAgeRanges.contains { $0.overlaps(range) }
                    }
                }
                categoryQuestions.shuffle()
                selectedQuestions.append(contentsOf: categoryQuestions.prefix(3))
                #warning ("TODO: remove so unlimited time comes with all the questions")
            }
            totalTime = selectedQuestions.reduce(0) { $0 + $1.maxTime }
        }
        
        // Add additional questions within the time limit
        for question in allQuestions {
            if selectedTimeLimit == Int.max || totalTime + question.maxTime <= selectedTimeLimit {
                selectedQuestions.append(question)
                totalTime += question.maxTime
            }
        }
        
        
        // Ensure balance of questions across categories
        let minQuestions = selectedQuestions.count / enabledCategories.count
        let remainder = selectedQuestions.count % enabledCategories.count
        var categoryQuestionCounts = [Int](repeating: minQuestions, count: enabledCategories.count)
        for i in 0..<remainder {
            categoryQuestionCounts[i] += 1
        }
        
        
        var balancedQuestions: [Question] = []
        var index = 0
        for category in enabledCategories {
            let count = categoryQuestionCounts[index]
            let categoryQuestions = selectedQuestions.filter { question in
                category.questions.contains { $0.id == question.id }
            }
            balancedQuestions.append(contentsOf: categoryQuestions.prefix(count))
            index += 1
        }
        
        return balancedQuestions
    }
}
