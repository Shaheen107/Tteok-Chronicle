import SwiftUI
import Combine

// MARK: - 🎨 Color Theme
struct AppTheme {
    static let accentColor = Color(red: 0.85, green: 0.25, blue: 0.25) // Warm red for accent
    
    static let cardGradient = LinearGradient(
        gradient: Gradient(colors: [
            Color(red: 0.95, green: 0.55, blue: 0.55), // Soft red
            Color(red: 0.95, green: 0.75, blue: 0.55)  // To orange tint
        ]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let gradient1 = LinearGradient(
        gradient: Gradient(colors: [
            Color(red: 0.98, green: 0.88, blue: 0.92),
            Color(red: 0.95, green: 0.82, blue: 0.88)
        ]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let gradient2 = LinearGradient(
        gradient: Gradient(colors: [
            Color(red: 0.85, green: 0.95, blue: 0.88),
            Color(red: 0.75, green: 0.92, blue: 0.82)
        ]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let gradient3 = LinearGradient(
        gradient: Gradient(colors: [
            Color(red: 0.99, green: 0.93, blue: 0.80),
            Color(red: 0.98, green: 0.88, blue: 0.70)
        ]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let gradient4 = LinearGradient(
        gradient: Gradient(colors: [
            Color(red: 0.92, green: 0.85, blue: 0.97),
            Color(red: 0.88, green: 0.78, blue: 0.95)
        ]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let backgroundColor = Color(red: 0.96, green: 0.96, blue: 0.98) // Soft light background
    static let textColor = Color(red: 0.1, green: 0.1, blue: 0.1) // Dark text for readability
}

// MARK: - 📊 Models
struct RiceVarietyEntry: Identifiable, Codable {
    var id = UUID()
    var varietyName: String = ""
    var grainType: String = "Short"
    var grainColor: String = "White"
    var region: String = ""
    var harvestSeason: String = "Autumn"
    var moistureLevelPercent: Double = 0
    var stickinessLevel: Int = 5
    var scentNote: String = ""
    var grindLevel: String = "Medium"
    var millingMethod: String = "Stone-milled"
    var waterAbsorptionRate: Double = 0
    var yieldPerBatch: Double = 0
    var regionDialectName: String = ""
    var ceremonialUse: String = ""
    var historicalNote: String = ""
    var preservationMethod: String = "Cool storage"
    var storageDurationMonths: Int = 12
    var supplierName: String = ""
    var notes: String = ""
    var createdAt: Date = Date()
}

struct PreparationLogEntry: Identifiable, Codable {
    var id = UUID()
    var tteokName: String = ""
    var preparationDate: Date = Date()
    var riceVarietyUsed: String = ""
    var soakingHours: Double = 0
    var grindingMethod: String = "Hand mortar"
    var steamingDurationMinutes: Int = 20
    var moldType: String = "Flower"
    var fillingUsed: String = ""
    var textureNote: String = "Chewy"
    var soundOfPounding: String = ""
    var symbolicMeaning: String = ""
    var toolUsed: String = ""
    var batchWeightKG: Double = 0
    var artisanName: String = ""
    var environmentHumidity: Double = 65
    var moodWhileCooking: String = "Joyful"
    var failureNotes: String = ""
    var tastingImpression: String = ""
    var colorShade: String = "White"
    var createdAt: Date = Date()
}

struct CeremonialUseEntry: Identifiable, Codable {
    var id = UUID()
    var ceremonyName: String = ""
    var ceremonyDate: Date = Date()
    var tteokUsed: String = ""
    var ritualPurpose: String = ""
    var directionOfOffering: String = "East"
    var familyClan: String = ""
    var elderSupervisor: String = ""
    var participantCount: Int = 1
    var blessingWords: String = ""
    var altarSetupDescription: String = ""
    var festivalRegion: String = ""
    var symbolicColors: String = ""
    var songsOrChantsUsed: String = ""
    var offeringDurationMinutes: Int = 30
    var weatherCondition: String = "Clear"
    var storyMemory: String = ""
    var foodSharedAfter: Bool = true
    var culturalInsight: String = ""
    var artisanNote: String = ""
    var createdAt: Date = Date()
}

struct FlavorArchiveEntry: Identifiable, Codable {
    var id = UUID()
    var tteokType: String = ""
    var entryDate: Date = Date()
    var flavorProfile: String = ""
    var sweetnessLevel: Int = 5
    var saltinessLevel: Int = 2
    var textureQuality: String = "Soft"
    var colorPalette: String = ""
    var fusionStyle: String = ""
    var moldDesign: String = ""
    var decorationMaterial: String = ""
    var servingTemperature: String = "Room temperature"
    var occasionUsed: String = ""
    var tasteBalanceComment: String = ""
    var pairedTea: String = ""
    var artisanSignature: String = ""
    var culturalOriginRegion: String = ""
    var modernVariation: Bool = false
    var preservationMethod: String = "Air dry"
    var designInspiration: String = ""
    var notes: String = ""
    var createdAt: Date = Date()
}

// MARK: - 🗂️ Managers
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
class RiceVarietyManager: ObservableObject {
    @Published var items: [RiceVarietyEntry] = [] {
        didSet { saveData() }
    }
    
    private let key = "riceVariety"
    
    init() {
        loadData()
        if items.isEmpty {
            loadSampleData()
        }
    }
    
    func addItem(_ item: RiceVarietyEntry) {
        items.append(item)
    }
    
    func updateItem(_ item: RiceVarietyEntry) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index] = item
        }
    }
    
    func deleteItem(_ id: UUID) {
        items.removeAll { $0.id == id }
    }
    
    private func saveData() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    private func loadData() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([RiceVarietyEntry].self, from: data) {
            items = decoded
        }
    }
    
    private func loadSampleData() {
        items = [
            RiceVarietyEntry(
                varietyName: "Glutinous Rice",
                grainType: "Short",
                grainColor: "White",
                region: "Jeolla",
                harvestSeason: "Autumn",
                moistureLevelPercent: 14.5,
                stickinessLevel: 8,
                scentNote: "Floral",
                grindLevel: "Medium",
                millingMethod: "Stone-milled",
                waterAbsorptionRate: 2.1,
                yieldPerBatch: 5.0,
                regionDialectName: "Chapssal",
                ceremonialUse: "Chuseok",
                historicalNote: "Traditional harvest rice",
                supplierName: "Local Farmer Co-op"
            ),
            RiceVarietyEntry(
                varietyName: "Heukmi",
                grainType: "Medium",
                grainColor: "Black",
                region: "Gyeongsang",
                harvestSeason: "Summer",
                moistureLevelPercent: 13.0,
                stickinessLevel: 6,
                scentNote: "Nutty",
                grindLevel: "Fine",
                millingMethod: "Modern",
                waterAbsorptionRate: 1.8,
                yieldPerBatch: 4.2,
                regionDialectName: "Heukmi",
                ceremonialUse: "Weddings",
                historicalNote: "Used in festive dishes",
                supplierName: "Gyeong Farm"
            )
        ]
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
class PreparationLogManager: ObservableObject {
    @Published var items: [PreparationLogEntry] = [] {
        didSet { saveData() }
    }
    
    private let key = "preparationLog"
    
    init() {
        loadData()
        if items.isEmpty {
            loadSampleData()
        }
    }
    
    func addItem(_ item: PreparationLogEntry) {
        items.append(item)
    }
    
    func updateItem(_ item: PreparationLogEntry) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index] = item
        }
    }
    
    func deleteItem(_ id: UUID) {
        items.removeAll { $0.id == id }
    }
    
    private func saveData() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    private func loadData() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([PreparationLogEntry].self, from: data) {
            items = decoded
        }
    }
    
    private func loadSampleData() {
        items = [
            PreparationLogEntry(
                tteokName: "Baekseolgi",
                preparationDate: Date(),
                riceVarietyUsed: "Glutinous Rice",
                soakingHours: 2.0,
                grindingMethod: "Hand mortar",
                steamingDurationMinutes: 20,
                moldType: "Flower",
                fillingUsed: "Sweet red bean",
                textureNote: "Chewy",
                soundOfPounding: "Steady rhythm",
                symbolicMeaning: "Longevity",
                toolUsed: "Pestle",
                batchWeightKG: 3.5,
                artisanName: "Master Kim",
                environmentHumidity: 65.0,
                moodWhileCooking: "Joyful",
                tastingImpression: "Sweet and smooth",
                colorShade: "White"
            ),
            PreparationLogEntry(
                tteokName: "Songpyeon",
                preparationDate: Date(),
                riceVarietyUsed: "Heukmi",
                soakingHours: 3.0,
                grindingMethod: "Electric grinder",
                steamingDurationMinutes: 25,
                moldType: "Half-moon",
                fillingUsed: "Sesame & honey",
                textureNote: "Soft",
                soundOfPounding: "Lively",
                symbolicMeaning: "Prosperity",
                toolUsed: "Wooden mallet",
                batchWeightKG: 2.8,
                artisanName: "Chef Lee",
                environmentHumidity: 60.0,
                moodWhileCooking: "Focused",
                tastingImpression: "Fragrant and balanced",
                colorShade: "Pastel"
            )
        ]
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
class CeremonialUseManager: ObservableObject {
    @Published var items: [CeremonialUseEntry] = [] {
        didSet { saveData() }
    }
    
    private let key = "ceremonialUse"
    
    init() {
        loadData()
        if items.isEmpty {
            loadSampleData()
        }
    }
    
    func addItem(_ item: CeremonialUseEntry) {
        items.append(item)
    }
    
    func updateItem(_ item: CeremonialUseEntry) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index] = item
        }
    }
    
    func deleteItem(_ id: UUID) {
        items.removeAll { $0.id == id }
    }
    
    private func saveData() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    private func loadData() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([CeremonialUseEntry].self, from: data) {
            items = decoded
        }
    }
    
    private func loadSampleData() {
        items = [
            CeremonialUseEntry(
                ceremonyName: "Chuseok",
                ceremonyDate: Date(),
                tteokUsed: "Songpyeon",
                ritualPurpose: "Ancestral blessing",
                directionOfOffering: "East",
                familyClan: "Kim",
                elderSupervisor: "Grandmother Lee",
                participantCount: 8,
                blessingWords: "May harvest be abundant",
                altarSetupDescription: "North-facing altar",
                festivalRegion: "Seoul",
                symbolicColors: "White, pink",
                songsOrChantsUsed: "Traditional folk song",
                weatherCondition: "Clear",
                storyMemory: "Family gathering",
                culturalInsight: "Ancient harvest ritual"
            ),
            CeremonialUseEntry(
                ceremonyName: "Seollal",
                ceremonyDate: Date(),
                tteokUsed: "Tteokguk",
                ritualPurpose: "New Year blessing",
                directionOfOffering: "South",
                familyClan: "Lee",
                elderSupervisor: "Elder Park",
                participantCount: 12,
                blessingWords: "Health and fortune",
                altarSetupDescription: "South-facing table",
                festivalRegion: "Busan",
                symbolicColors: "White, gold",
                songsOrChantsUsed: "Folk chant",
                weatherCondition: "Sunny",
                storyMemory: "Children's bowing ceremony",
                culturalInsight: "Renewal and respect"
            )
        ]
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
class FlavorArchiveManager: ObservableObject {
    @Published var items: [FlavorArchiveEntry] = [] {
        didSet { saveData() }
    }
    
    private let key = "flavorArchive"
    
    init() {
        loadData()
        if items.isEmpty {
            loadSampleData()
        }
    }
    
    func addItem(_ item: FlavorArchiveEntry) {
        items.append(item)
    }
    
    func updateItem(_ item: FlavorArchiveEntry) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index] = item
        }
    }
    
    func deleteItem(_ id: UUID) {
        items.removeAll { $0.id == id }
    }
    
    private func saveData() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    private func loadData() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([FlavorArchiveEntry].self, from: data) {
            items = decoded
        }
    }
    
    private func loadSampleData() {
        items = [
            FlavorArchiveEntry(
                tteokType: "Injeolmi",
                entryDate: Date(),
                flavorProfile: "Nutty-sweet",
                sweetnessLevel: 7,
                saltinessLevel: 2,
                textureQuality: "Soft",
                colorPalette: "White, ivory",
                fusionStyle: "Traditional",
                moldDesign: "Flower stamp",
                decorationMaterial: "Sesame seeds",
                servingTemperature: "Room temperature",
                occasionUsed: "Tea ceremony",
                tasteBalanceComment: "Perfect balance",
                pairedTea: "Green tea",
                artisanSignature: "Master Park",
                culturalOriginRegion: "Jeju",
                designInspiration: "Nature"
            ),
            FlavorArchiveEntry(
                tteokType: "Songpyeon",
                entryDate: Date(),
                flavorProfile: "Fragrant-sweet",
                sweetnessLevel: 6,
                saltinessLevel: 3,
                textureQuality: "Chewy",
                colorPalette: "Pastel green, pink",
                fusionStyle: "Matcha",
                moldDesign: "Half-moon",
                decorationMaterial: "Pine needles",
                servingTemperature: "Warm",
                occasionUsed: "Harvest festival",
                tasteBalanceComment: "Aromatically sweet",
                pairedTea: "Barley tea",
                artisanSignature: "Chef Han",
                culturalOriginRegion: "Gangwon",
                designInspiration: "Pine forest"
            )
        ]
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
// MARK: - 🧩 Reusable Components
struct FormField: View {
    let label: String
    @Binding var value: String
    let placeholder: String
    var isTextEditor: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.gray)
            
            if isTextEditor {
                TextEditor(text: $value)
                    .frame(height: 80)
                    .padding(8)
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.2)))
            } else {
                TextField(placeholder, text: $value)
                    .textFieldStyle(.roundedBorder)
            }
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct PickerField: View {
    let label: String
    @Binding var value: String
    let options: [String]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.gray)
            
            Picker(label, selection: $value) {
                ForEach(options, id: \.self) { option in
                    Text(option).tag(option)
                }
            }
            .pickerStyle(.menu)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 4)
            .padding(.horizontal, 8)
            .background(Color(.systemGray6))
            .cornerRadius(8)
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct NumberField: View {
    let label: String
    @Binding var value: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.gray)
            
            TextField("0", value: $value, format: .number)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.decimalPad)
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct IntField: View {
    let label: String
    @Binding var value: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.gray)
            
            TextField("0", value: $value, format: .number)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.numberPad)
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct DateField: View {
    let label: String
    @Binding var value: Date
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.gray)
            
            DatePicker(label, selection: $value, displayedComponents: .date)
                .datePickerStyle(.compact)
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct EntryCard: View {
    let title: String
    let subtitle: String
    let details: [String: String] // Dictionary for key-value pairs of additional details
    let chips: [String]
    let footer: String?
    let onDelete: () -> Void
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            // Background with adjusted gradient opacity
            AppTheme.cardGradient.opacity(0.9)
            
            // Semi-transparent overlay for better text contrast
            Color.black.opacity(0.05)
            
            VStack(alignment: .leading, spacing: 12) {
                // Title
                Text(title)
                    .font(.system(.headline, design: .rounded))
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 10)
                
                // Subtitle
                Text(subtitle)
                    .font(.system(.subheadline, design: .rounded))
                    .foregroundColor(.white.opacity(0.95))
                    .lineLimit(2)
                    .padding(.horizontal, 10)
                
                // Additional Details
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(details.sorted(by: { $0.key < $1.key }), id: \.key) { key, value in
                        HStack(alignment: .top) {
                            Text("\(key):")
                                .font(.system(.caption, design: .rounded))
                                .fontWeight(.semibold)
                                .foregroundColor(.white.opacity(0.9))
                                .frame(width: 120, alignment: .leading)
                            Text(value)
                                .font(.system(.caption, design: .rounded))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .padding(.horizontal, 10)
                    }
                }
                
                // Chips
                HStack(spacing: 8) {
                    ForEach(chips.prefix(5), id: \.self) { chip in
                        Text(chip)
                            .font(.system(.caption2, design: .rounded))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.white.opacity(0.25))
                            .foregroundColor(.white)
                            .clipShape(Capsule())
                    }
                }
                .padding(.horizontal, 10)
                
                // Footer
                if let footer = footer, !footer.isEmpty {
                    HStack(spacing: 8) {
                        Image(systemName: "calendar")
                            .font(.system(.caption2, design: .rounded))
                            .foregroundColor(.white.opacity(0.95))
                        Text(footer)
                            .font(.system(.caption2, design: .rounded))
                            .foregroundColor(.white.opacity(0.95))
                    }
                    .padding(.top, 6)
                    .padding(.horizontal, 10)
                }
                
                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20) // Increased overall padding around the content
            
            // Menu for delete action
            Menu {
                Button(role: .destructive, action: onDelete) {
                    Label("Delete", systemImage: "trash.fill")
                }
            } label: {
                Image(systemName: "ellipsis.circle.fill")
                    .font(.system(size: 22))
                    .foregroundColor(.white)
                    .padding(14)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 280) // Increased height for more details
        .cornerRadius(16)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.black.opacity(0.08), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.2), radius: 6, x: 0, y: 3)
    }
}

// MARK: - 📋 Rice Variety Views
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct RiceVarietyListView: View {
    @StateObject private var manager = RiceVarietyManager()
    @State private var showAdd = false
    @State private var editingItem: RiceVarietyEntry?
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.backgroundColor.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    HStack {
                        Text("Rice Varieties")
                            .font(.system(.title2, design: .rounded))
                            .fontWeight(.bold)
                            .foregroundColor(AppTheme.textColor)
                        Spacer()
                        Button(action: { showAdd = true }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 28))
                                .foregroundColor(AppTheme.accentColor)
                        }
                    }
                    .padding()
                    
                    if manager.items.isEmpty {
                        VStack(spacing: 16) {
                            Spacer()
                            Image(systemName: "leaf.fill")
                                .font(.system(size: 48))
                                .foregroundColor(AppTheme.accentColor)
                            Text("No Rice Varieties")
                                .font(.headline)
                                .foregroundColor(AppTheme.textColor)
                            Text("Add your first rice variety")
                                .font(.caption)
                                .foregroundColor(.gray)
                            Spacer()
                        }
                    } else {
                        List {
                            ForEach(manager.items) { item in
                                Button(action: { editingItem = item }) {
                                    EntryCard(
                                        title: item.varietyName,
                                        subtitle: "\(item.grainType) • \(item.region)",
                                        details: [
                                            "Scent": item.scentNote,
                                            "Moisture": String(format: "%.1f%%", item.moistureLevelPercent),
                                            "Stickiness": "\(item.stickinessLevel)",
                                            "Ceremonial Use": item.ceremonialUse,
                                            "Supplier": item.supplierName,
                                            "Historical Note": item.historicalNote
                                        ],
                                        chips: [item.grainColor, item.harvestSeason, item.millingMethod, item.grindLevel, item.preservationMethod],
                                        footer: item.createdAt.formatted(date: .abbreviated, time: .omitted),
                                        onDelete: { manager.deleteItem(item.id) }
                                    )
                                }
                                .buttonStyle(PlainButtonStyle())
                                .padding(.horizontal, 16)
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                            }
                            .onDelete { indexSet in
                                indexSet.forEach { manager.deleteItem(manager.items[$0].id) }
                            }
                        }
                        .listStyle(.plain)
                    }
                }
            }
            .sheet(item: $editingItem) { item in
                RiceVarietyAddEditView(manager: manager, item: item, isEditing: true)
            }
            .sheet(isPresented: $showAdd) {
                RiceVarietyAddEditView(manager: manager, item: RiceVarietyEntry(), isEditing: false)
            }
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct RiceVarietyAddEditView: View {
    @ObservedObject var manager: RiceVarietyManager
    @Environment(\.dismiss) var dismiss
    @State var item: RiceVarietyEntry
    let isEditing: Bool
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Basics") {
                    TextField("Variety Name", text: $item.varietyName)
                    TextField("Region", text: $item.region)
                    TextField("Supplier Name", text: $item.supplierName)
                    TextField("Regional Dialect Name", text: $item.regionDialectName)
                }
                Section("Attributes") {
                    Picker("Grain Type", selection: $item.grainType) {
                        ForEach(["Short", "Medium", "Long"], id: \.self) { Text($0) }
                    }
                    Picker("Grain Color", selection: $item.grainColor) {
                        ForEach(["White", "Brown", "Black"], id: \.self) { Text($0) }
                    }
                    Picker("Harvest Season", selection: $item.harvestSeason) {
                        ForEach(["Spring", "Summer", "Autumn", "Winter"], id: \.self) { Text($0) }
                    }
                    TextField("Scent Note", text: $item.scentNote)
                    Picker("Grind Level", selection: $item.grindLevel) {
                        ForEach(["Coarse", "Medium", "Fine"], id: \.self) { Text($0) }
                    }
                    Picker("Milling Method", selection: $item.millingMethod) {
                        ForEach(["Stone-milled", "Modern", "Water-grind"], id: \.self) { Text($0) }
                    }
                }
                Section("Cultural") {
                    TextField("Ceremonial Use", text: $item.ceremonialUse)
                    TextField("Historical Note", text: $item.historicalNote, axis: .vertical)
                    Picker("Preservation Method", selection: $item.preservationMethod) {
                        ForEach(["Cool storage", "Freezer", "Vacuum", "Traditional"], id: \.self) { Text($0) }
                    }
                }
                Section("Metrics") {
                    TextField("Moisture (%)", value: $item.moistureLevelPercent, format: .number)
                        .keyboardType(.decimalPad)
                    TextField("Stickiness", value: $item.stickinessLevel, format: .number)
                        .keyboardType(.numberPad)
                    TextField("Water Absorption", value: $item.waterAbsorptionRate, format: .number)
                        .keyboardType(.decimalPad)
                    TextField("Yield (kg)", value: $item.yieldPerBatch, format: .number)
                        .keyboardType(.decimalPad)
                    TextField("Storage Duration (months)", value: $item.storageDurationMonths, format: .number)
                        .keyboardType(.numberPad)
                }
                Section("Notes") {
                    TextField("Notes", text: $item.notes, axis: .vertical)
                }
            }
            .navigationTitle(isEditing ? "Edit Rice Variety" : "Add Rice Variety")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if isEditing {
                            manager.updateItem(item)
                        } else {
                            manager.addItem(item)
                        }
                        dismiss()
                    }
                }
            }
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
// MARK: - 📝 Preparation Log Views
struct PreparationLogListView: View {
    @StateObject private var manager = PreparationLogManager()
    @State private var showAdd = false
    @State private var editingItem: PreparationLogEntry?
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.backgroundColor.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    HStack {
                        Text("Preparation Logs")
                            .font(.system(.title2, design: .rounded))
                            .fontWeight(.bold)
                            .foregroundColor(AppTheme.textColor)
                        Spacer()
                        Button(action: { showAdd = true }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 28))
                                .foregroundColor(AppTheme.accentColor)
                        }
                    }
                    .padding()
                    
                    if manager.items.isEmpty {
                        VStack(spacing: 16) {
                            Spacer()
                            Image(systemName: "book.fill")
                                .font(.system(size: 48))
                                .foregroundColor(AppTheme.accentColor)
                            Text("No Preparation Logs")
                                .font(.headline)
                                .foregroundColor(AppTheme.textColor)
                            Text("Start documenting your first tteok")
                                .font(.caption)
                                .foregroundColor(.gray)
                            Spacer()
                        }
                    } else {
                        List {
                            ForEach(manager.items) { item in
                                Button(action: { editingItem = item }) {
                                    EntryCard(
                                        title: item.tteokName,
                                        subtitle: "By \(item.artisanName)",
                                        details: [
                                            "Rice Used": item.riceVarietyUsed,
                                            "Filling": item.fillingUsed,
                                            "Mood": item.moodWhileCooking,
                                            "Taste": item.tastingImpression,
                                            "Symbolic": item.symbolicMeaning,
                                            "Tool": item.toolUsed
                                        ],
                                        chips: ["\(item.steamingDurationMinutes) min", item.textureNote, item.moldType, item.colorShade, item.grindingMethod],
                                        footer: item.preparationDate.formatted(date: .abbreviated, time: .omitted),
                                        onDelete: { manager.deleteItem(item.id) }
                                    )
                                }
                                .buttonStyle(PlainButtonStyle())
                                .padding(.horizontal, 16)
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                            }
                            .onDelete { indexSet in
                                indexSet.forEach { manager.deleteItem(manager.items[$0].id) }
                            }
                        }
                        .listStyle(.plain)
                    }
                }
            }
            .sheet(item: $editingItem) { item in
                PreparationLogAddEditView(manager: manager, item: item, isEditing: true)
            }
            .sheet(isPresented: $showAdd) {
                PreparationLogAddEditView(manager: manager, item: PreparationLogEntry(), isEditing: false)
            }
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct PreparationLogAddEditView: View {
    @ObservedObject var manager: PreparationLogManager
    @Environment(\.dismiss) var dismiss
    @State var item: PreparationLogEntry
    let isEditing: Bool
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Basics") {
                    TextField("Tteok Name", text: $item.tteokName)
                    TextField("Rice Variety Used", text: $item.riceVarietyUsed)
                    TextField("Artisan Name", text: $item.artisanName)
                    DatePicker("Preparation Date", selection: $item.preparationDate, displayedComponents: .date)
                }
                Section("Process") {
                    Picker("Grinding Method", selection: $item.grindingMethod) {
                        ForEach(["Hand mortar", "Electric grinder", "Traditional"], id: \.self) { Text($0) }
                    }
                    Picker("Mold Type", selection: $item.moldType) {
                        ForEach(["Flower", "Half-moon", "Square", "Round"], id: \.self) { Text($0) }
                    }
                    TextField("Filling Used", text: $item.fillingUsed)
                    Picker("Texture Note", selection: $item.textureNote) {
                        ForEach(["Chewy", "Soft", "Sticky", "Dense"], id: \.self) { Text($0) }
                    }
                    TextField("Sound of Pounding", text: $item.soundOfPounding)
                }
                Section("Meaning") {
                    TextField("Symbolic Meaning", text: $item.symbolicMeaning)
                    TextField("Tool Used", text: $item.toolUsed)
                    Picker("Mood While Cooking", selection: $item.moodWhileCooking) {
                        ForEach(["Joyful", "Focused", "Nostalgic", "Peaceful"], id: \.self) { Text($0) }
                    }
                }
                Section("Appearance & Taste") {
                    TextField("Color Shade", text: $item.colorShade)
                    TextField("Tasting Impression", text: $item.tastingImpression)
                }
                Section("Metrics") {
                    TextField("Soaking Hours", value: $item.soakingHours, format: .number)
                        .keyboardType(.decimalPad)
                    TextField("Steaming (min)", value: $item.steamingDurationMinutes, format: .number)
                        .keyboardType(.numberPad)
                    TextField("Batch Weight (kg)", value: $item.batchWeightKG, format: .number)
                        .keyboardType(.decimalPad)
                    TextField("Humidity (%)", value: $item.environmentHumidity, format: .number)
                        .keyboardType(.decimalPad)
                }
                Section("Notes") {
                    TextField("Failure Notes", text: $item.failureNotes, axis: .vertical)
                }
            }
            .navigationTitle(isEditing ? "Edit Log" : "Add Log")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if isEditing {
                            manager.updateItem(item)
                        } else {
                            manager.addItem(item)
                        }
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - 🎭 Ceremonial Use Views
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct CeremonialUseListView: View {
    @StateObject private var manager = CeremonialUseManager()
    @State private var showAdd = false
    @State private var editingItem: CeremonialUseEntry?
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.backgroundColor.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    HStack {
                        Text("Ceremonies")
                            .font(.system(.title2, design: .rounded))
                            .fontWeight(.bold)
                            .foregroundColor(AppTheme.textColor)
                        Spacer()
                        Button(action: { showAdd = true }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 28))
                                .foregroundColor(AppTheme.accentColor)
                        }
                    }
                    .padding()
                    
                    if manager.items.isEmpty {
                        VStack(spacing: 16) {
                            Spacer()
                            Image(systemName: "hands.sparkles")
                                .font(.system(size: 48))
                                .foregroundColor(AppTheme.accentColor)
                            Text("No Ceremonies")
                                .font(.headline)
                                .foregroundColor(AppTheme.textColor)
                            Text("Document your first ceremonial use")
                                .font(.caption)
                                .foregroundColor(.gray)
                            Spacer()
                        }
                    } else {
                        List {
                            ForEach(manager.items) { item in
                                Button(action: { editingItem = item }) {
                                    EntryCard(
                                        title: item.ceremonyName,
                                        subtitle: "Region: \(item.festivalRegion)",
                                        details: [
                                            "Purpose": item.ritualPurpose,
                                            "Elder": item.elderSupervisor,
                                            "Blessing": item.blessingWords,
                                            "Colors": item.symbolicColors,
                                            "Participants": "\(item.participantCount)",
                                            "Insight": item.culturalInsight
                                        ],
                                        chips: [item.weatherCondition, "Tteok: \(item.tteokUsed)", item.directionOfOffering, item.familyClan, item.songsOrChantsUsed],
                                        footer: item.ceremonyDate.formatted(date: .abbreviated, time: .omitted),
                                        onDelete: { manager.deleteItem(item.id) }
                                    )
                                }
                                .buttonStyle(PlainButtonStyle())
                                .padding(.horizontal, 16)
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                            }
                            .onDelete { indexSet in
                                indexSet.forEach { manager.deleteItem(manager.items[$0].id) }
                            }
                        }
                        .listStyle(.plain)
                    }
                }
            }
            .sheet(item: $editingItem) { item in
                CeremonialUseAddEditView(manager: manager, item: item, isEditing: true)
            }
            .sheet(isPresented: $showAdd) {
                CeremonialUseAddEditView(manager: manager, item: CeremonialUseEntry(), isEditing: false)
            }
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct CeremonialUseAddEditView: View {
    @ObservedObject var manager: CeremonialUseManager
    @Environment(\.dismiss) var dismiss
    @State var item: CeremonialUseEntry
    let isEditing: Bool
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Basics") {
                    TextField("Ceremony Name", text: $item.ceremonyName)
                    DatePicker("Ceremony Date", selection: $item.ceremonyDate, displayedComponents: .date)
                    TextField("Tteok Used", text: $item.tteokUsed)
                    TextField("Ritual Purpose", text: $item.ritualPurpose)
                }
                Section("Details") {
                    Picker("Direction of Offering", selection: $item.directionOfOffering) {
                        ForEach(["East", "West", "North", "South", "Center"], id: \.self) { Text($0) }
                    }
                    TextField("Family Clan", text: $item.familyClan)
                    TextField("Elder Supervisor", text: $item.elderSupervisor)
                    TextField("Participant Count", value: $item.participantCount, format: .number)
                        .keyboardType(.numberPad)
                    TextField("Festival Region", text: $item.festivalRegion)
                }
                Section("Atmosphere") {
                    TextField("Blessing Words", text: $item.blessingWords)
                    TextField("Symbolic Colors", text: $item.symbolicColors)
                    Picker("Weather Condition", selection: $item.weatherCondition) {
                        ForEach(["Clear", "Cloudy", "Rainy", "Foggy", "Sunny"], id: \.self) { Text($0) }
                    }
                    TextField("Songs or Chants", text: $item.songsOrChantsUsed)
                    TextField("Offering Duration (min)", value: $item.offeringDurationMinutes, format: .number)
                        .keyboardType(.numberPad)
                }
                Section("Narrative") {
                    TextField("Altar Setup", text: $item.altarSetupDescription, axis: .vertical)
                    TextField("Story Memory", text: $item.storyMemory, axis: .vertical)
                    Toggle("Food Shared After", isOn: $item.foodSharedAfter)
                    TextField("Cultural Insight", text: $item.culturalInsight)
                    TextField("Artisan Note", text: $item.artisanNote)
                }
            }
            .navigationTitle(isEditing ? "Edit Ceremony" : "Add Ceremony")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if isEditing {
                            manager.updateItem(item)
                        } else {
                            manager.addItem(item)
                        }
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - 🎨 Flavor Archive Views
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct FlavorArchiveListView: View {
    @StateObject private var manager = FlavorArchiveManager()
    @State private var showAdd = false
    @State private var editingItem: FlavorArchiveEntry?
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.backgroundColor.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    HStack {
                        Text("Flavor Archive")
                            .font(.system(.title2, design: .rounded))
                            .fontWeight(.bold)
                            .foregroundColor(AppTheme.textColor)
                        Spacer()
                        Button(action: { showAdd = true }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 28))
                                .foregroundColor(AppTheme.accentColor)
                        }
                    }
                    .padding()
                    
                    if manager.items.isEmpty {
                        VStack(spacing: 16) {
                            Spacer()
                            Image(systemName: "paintpalette.fill")
                                .font(.system(size: 48))
                                .foregroundColor(AppTheme.accentColor)
                            Text("No Flavor Archive")
                                .font(.headline)
                                .foregroundColor(AppTheme.textColor)
                            Text("Create your first flavor profile")
                                .font(.caption)
                                .foregroundColor(.gray)
                            Spacer()
                        }
                    } else {
                        List {
                            ForEach(manager.items) { item in
                                Button(action: { editingItem = item }) {
                                    EntryCard(
                                        title: item.tteokType,
                                        subtitle: item.flavorProfile,
                                        details: [
                                            "Tea Pairing": item.pairedTea,
                                            "Occasion": item.occasionUsed,
                                            "Region": item.culturalOriginRegion,
                                            "Inspiration": item.designInspiration,
                                            "Fusion": item.fusionStyle,
                                            "Comment": item.tasteBalanceComment
                                        ],
                                        chips: ["Sweet: \(item.sweetnessLevel)", "Salt: \(item.saltinessLevel)", item.textureQuality, item.servingTemperature, item.moldDesign],
                                        footer: item.entryDate.formatted(date: .abbreviated, time: .omitted),
                                        onDelete: { manager.deleteItem(item.id) }
                                    )
                                }
                                .buttonStyle(PlainButtonStyle())
                                .padding(.horizontal, 16)
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                            }
                            .onDelete { indexSet in
                                indexSet.forEach { manager.deleteItem(manager.items[$0].id) }
                            }
                        }
                        .listStyle(.plain)
                    }
                }
            }
            .sheet(item: $editingItem) { item in
                FlavorArchiveAddEditView(manager: manager, item: item, isEditing: true)
            }
            .sheet(isPresented: $showAdd) {
                FlavorArchiveAddEditView(manager: manager, item: FlavorArchiveEntry(), isEditing: false)
            }
        }
    }
}

@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct FlavorArchiveAddEditView: View {
    @ObservedObject var manager: FlavorArchiveManager
    @Environment(\.dismiss) var dismiss
    @State var item: FlavorArchiveEntry
    let isEditing: Bool
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Basics") {
                    TextField("Tteok Type", text: $item.tteokType)
                    DatePicker("Entry Date", selection: $item.entryDate, displayedComponents: .date)
                    TextField("Flavor Profile", text: $item.flavorProfile)
                }
                Section("Taste & Texture") {
                    TextField("Sweetness (1-10)", value: $item.sweetnessLevel, format: .number)
                        .keyboardType(.numberPad)
                    TextField("Saltiness (1-10)", value: $item.saltinessLevel, format: .number)
                        .keyboardType(.numberPad)
                    Picker("Texture Quality", selection: $item.textureQuality) {
                        ForEach(["Soft", "Dense", "Elastic", "Chewy", "Crispy"], id: \.self) { Text($0) }
                    }
                }
                Section("Design") {
                    TextField("Color Palette", text: $item.colorPalette)
                    TextField("Fusion Style", text: $item.fusionStyle)
                    TextField("Mold Design", text: $item.moldDesign)
                    TextField("Decoration Material", text: $item.decorationMaterial)
                    Picker("Serving Temperature", selection: $item.servingTemperature) {
                        ForEach(["Warm", "Room temperature", "Chilled"], id: \.self) { Text($0) }
                    }
                }
                Section("Context") {
                    TextField("Occasion Used", text: $item.occasionUsed)
                    TextField("Taste Balance Comment", text: $item.tasteBalanceComment)
                    TextField("Paired Tea", text: $item.pairedTea)
                    TextField("Artisan Signature", text: $item.artisanSignature)
                    TextField("Cultural Origin Region", text: $item.culturalOriginRegion)
                    TextField("Design Inspiration", text: $item.designInspiration)
                    Picker("Preservation Method", selection: $item.preservationMethod) {
                        ForEach(["Refrigeration", "Air dry", "Freezer", "Vacuum"], id: \.self) { Text($0) }
                    }
                    Toggle("Modern Variation", isOn: $item.modernVariation)
                }
                Section("Notes") {
                    TextField("Notes", text: $item.notes, axis: .vertical)
                }
            }
            .navigationTitle(isEditing ? "Edit Flavor" : "Add Flavor")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if isEditing {
                            manager.updateItem(item)
                        } else {
                            manager.addItem(item)
                        }
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - 📱 Main Content View
@available(iOS 14.0, *)
@available(iOS 15.0, *)
@available(iOS 16.0, *)
struct ContentView: View {
    var body: some View {
        TabView {
            RiceVarietyListView()
                .tabItem {
                    Image(systemName: "leaf.fill")
                    Text("Rice")
                }
            
            PreparationLogListView()
                .tabItem {
                    Image(systemName: "book.fill")
                    Text("Logs")
                }
            
            CeremonialUseListView()
                .tabItem {
                    Image(systemName: "hands.sparkles")
                    Text("Ceremony")
                }
            
            FlavorArchiveListView()
                .tabItem {
                    Image(systemName: "paintpalette.fill")
                    Text("Flavors")
                }
        }
        .accentColor(AppTheme.accentColor)
    }
}
