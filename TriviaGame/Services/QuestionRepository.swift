import Foundation

class QuestionRepository: ObservableObject {
    private var questions: [Question] = []
    
    init() {
        loadQuestions()
    }
    
    private func loadQuestions() {
        guard let url = Bundle.main.url(forResource: "questions", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            // Fallback to hardcoded questions if JSON fails to load
            questions = getHardcodedQuestions()
            return
        }
        
        do {
            let decoder = JSONDecoder()
            let questionData = try decoder.decode([QuestionData].self, from: data)
            questions = questionData.map { data in
                Question(
                    id: UUID(uuidString: data.id) ?? UUID(),
                    text: data.text,
                    options: data.options,
                    correctIndex: data.correctIndex,
                    category: data.category,
                    difficulty: Difficulty(rawValue: data.difficulty) ?? .easy
                )
            }
        } catch {
            // Fallback to hardcoded questions if JSON parsing fails
            questions = getHardcodedQuestions()
        }
    }
    
    func allQuestions() -> [Question] {
        return questions
    }
    
    func questions(category: String?, difficulty: Difficulty?) -> [Question] {
        var filtered = questions
        
        if let category = category, category != "All" {
            filtered = filtered.filter { $0.category == category }
        }
        
        if let difficulty = difficulty {
            filtered = filtered.filter { $0.difficulty == difficulty }
        }
        
        return filtered
    }
    
    func availableCategories() -> [String] {
        let categories = Set(questions.map { $0.category })
        return ["All"] + categories.sorted()
    }
    
    private func getHardcodedQuestions() -> [Question] {
        return [
            Question(text: "What is the chemical symbol for gold?", options: ["Go", "Au", "Gd", "Ag"], correctIndex: 1, category: "Science", difficulty: .easy),
            Question(text: "Which planet is known as the Red Planet?", options: ["Venus", "Mars", "Jupiter", "Saturn"], correctIndex: 1, category: "Science", difficulty: .easy),
            Question(text: "What is the speed of light in a vacuum?", options: ["299,792,458 m/s", "300,000,000 m/s", "299,000,000 m/s", "301,000,000 m/s"], correctIndex: 0, category: "Science", difficulty: .medium),
            Question(text: "What is the smallest unit of matter?", options: ["Molecule", "Atom", "Proton", "Quark"], correctIndex: 1, category: "Science", difficulty: .medium),
            Question(text: "Which element has the atomic number 1?", options: ["Helium", "Hydrogen", "Lithium", "Carbon"], correctIndex: 1, category: "Science", difficulty: .easy),
            Question(text: "What is the process by which plants make their own food?", options: ["Respiration", "Photosynthesis", "Digestion", "Fermentation"], correctIndex: 1, category: "Science", difficulty: .easy),
            Question(text: "What is the Heisenberg Uncertainty Principle?", options: ["Energy cannot be created or destroyed", "You cannot simultaneously know the exact position and momentum of a particle", "Matter and energy are equivalent", "Light behaves as both wave and particle"], correctIndex: 1, category: "Science", difficulty: .hard),
            Question(text: "Which year did World War II end?", options: ["1944", "1945", "1946", "1947"], correctIndex: 1, category: "History", difficulty: .easy),
            Question(text: "Who was the first President of the United States?", options: ["John Adams", "George Washington", "Thomas Jefferson", "Benjamin Franklin"], correctIndex: 1, category: "History", difficulty: .easy),
            Question(text: "In which year did the Berlin Wall fall?", options: ["1987", "1989", "1991", "1993"], correctIndex: 1, category: "History", difficulty: .medium),
            Question(text: "Which ancient wonder was located in Alexandria?", options: ["Hanging Gardens", "Colossus of Rhodes", "Lighthouse of Alexandria", "Temple of Artemis"], correctIndex: 2, category: "History", difficulty: .medium),
            Question(text: "Who wrote 'The Art of War'?", options: ["Confucius", "Sun Tzu", "Lao Tzu", "Mencius"], correctIndex: 1, category: "History", difficulty: .hard),
            Question(text: "Which empire was ruled by Julius Caesar?", options: ["Greek Empire", "Roman Empire", "Byzantine Empire", "Ottoman Empire"], correctIndex: 1, category: "History", difficulty: .easy),
            Question(text: "In which sport would you perform a slam dunk?", options: ["Tennis", "Basketball", "Volleyball", "Badminton"], correctIndex: 1, category: "Sports", difficulty: .easy),
            Question(text: "How many players are on a basketball team on the court?", options: ["4", "5", "6", "7"], correctIndex: 1, category: "Sports", difficulty: .easy),
            Question(text: "Which country won the 2018 FIFA World Cup?", options: ["Germany", "Brazil", "France", "Argentina"], correctIndex: 2, category: "Sports", difficulty: .medium),
            Question(text: "In tennis, what score comes after 40-40?", options: ["Game", "Deuce", "Advantage", "Match Point"], correctIndex: 1, category: "Sports", difficulty: .medium),
            Question(text: "Which athlete is known as 'The Greatest'?", options: ["Muhammad Ali", "Mike Tyson", "Floyd Mayweather", "Sugar Ray Robinson"], correctIndex: 0, category: "Sports", difficulty: .hard),
            Question(text: "How many rings does the Olympic symbol have?", options: ["4", "5", "6", "7"], correctIndex: 1, category: "Sports", difficulty: .easy),
            Question(text: "Which movie won the Academy Award for Best Picture in 2020?", options: ["Joker", "Parasite", "1917", "Once Upon a Time in Hollywood"], correctIndex: 1, category: "Pop Culture", difficulty: .medium),
            Question(text: "Who played Jack in Titanic?", options: ["Brad Pitt", "Leonardo DiCaprio", "Matt Damon", "Ryan Gosling"], correctIndex: 1, category: "Pop Culture", difficulty: .easy),
            Question(text: "Which TV show features the character Sheldon Cooper?", options: ["Friends", "The Big Bang Theory", "How I Met Your Mother", "Seinfeld"], correctIndex: 1, category: "Pop Culture", difficulty: .easy),
            Question(text: "Who directed the movie 'Pulp Fiction'?", options: ["Martin Scorsese", "Quentin Tarantino", "Steven Spielberg", "Christopher Nolan"], correctIndex: 1, category: "Pop Culture", difficulty: .medium),
            Question(text: "Which band released the album 'Dark Side of the Moon'?", options: ["The Beatles", "Led Zeppelin", "Pink Floyd", "The Rolling Stones"], correctIndex: 2, category: "Pop Culture", difficulty: .hard),
            Question(text: "What is the name of the streaming service that produced 'Stranger Things'?", options: ["Hulu", "Netflix", "Amazon Prime", "Disney+"], correctIndex: 1, category: "Pop Culture", difficulty: .easy),
            Question(text: "What does CPU stand for?", options: ["Central Processing Unit", "Computer Processing Unit", "Central Program Unit", "Computer Program Unit"], correctIndex: 0, category: "Tech", difficulty: .easy),
            Question(text: "Which programming language was created by Guido van Rossum?", options: ["Java", "Python", "C++", "JavaScript"], correctIndex: 1, category: "Tech", difficulty: .medium),
            Question(text: "What does API stand for?", options: ["Application Programming Interface", "Advanced Programming Interface", "Automated Programming Interface", "Application Process Interface"], correctIndex: 0, category: "Tech", difficulty: .medium),
            Question(text: "Which company developed the iPhone?", options: ["Samsung", "Google", "Apple", "Microsoft"], correctIndex: 2, category: "Tech", difficulty: .easy),
            Question(text: "What is the time complexity of binary search?", options: ["O(n)", "O(log n)", "O(n²)", "O(1)"], correctIndex: 1, category: "Tech", difficulty: .hard)
        ]
    }
}

private struct QuestionData: Codable {
    let id: String
    let text: String
    let options: [String]
    let correctIndex: Int
    let category: String
    let difficulty: String
}
