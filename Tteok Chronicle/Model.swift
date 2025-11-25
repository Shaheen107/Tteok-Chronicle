//import Foundation
//import SwiftUI
//
//// MARK: - 1️⃣ RiceVarietyEntry
//// Tracks types of rice grains, their characteristics, and heritage context
//struct RiceVarietyEntry: Identifiable, Codable {
//    var id = UUID()
//    var varietyName: String               // e.g., “Glutinous Rice”, “Heukmi”
//    var grainType: String                 // Short, medium, long
//    var grainColor: String                // White, brown, black
//    var region: String                    // “Jeolla”, “Gyeongsang”, etc.
//    var harvestSeason: String             // “Autumn”, “Spring”
//    var moistureLevelPercent: Double      // Moisture content %
//    var stickinessLevel: Int              // 1–10 tactile index
//    var scentNote: String                 // Floral, earthy, nutty
//    var grindLevel: String                // Coarse, medium, fine
//    var millingMethod: String             // Stone-milled, modern, water-grind
//    var waterAbsorptionRate: Double       // g/ml ratio
//    var yieldPerBatch: Double             // in kilograms
//    var regionDialectName: String         // Local dialect term for variety
//    var ceremonialUse: String             // Festival or event linked to this rice
//    var historicalNote: String            // Cultural or lineage background
//    var preservationMethod: String        // Storage type
//    var storageDurationMonths: Int        // Expected shelf life
//    var supplierName: String              // Local farmer or co-op
//    var notes: String                     // Any artisan remarks
//    var createdAt: Date                   // Entry creation date
//}
//
//
//// MARK: - 2️⃣ PreparationLogEntry
//// Records detailed logs of tteok preparation process
//struct PreparationLogEntry: Identifiable, Codable {
//    var id = UUID()
//    var tteokName: String                 // “Baekseolgi”, “Songpyeon”, etc.
//    var preparationDate: Date             // Date prepared
//    var riceVarietyUsed: String           // Cross-reference to RiceVarietyEntry
//    var soakingHours: Double              // Hours soaked
//    var grindingMethod: String            // “Hand mortar”, “Electric grinder”
//    var steamingDurationMinutes: Int      // Steam time
//    var moldType: String                  // “Flower”, “Half-moon”, etc.
//    var fillingUsed: String               // “Sweet red bean”, “Sesame-honey”
//    var textureNote: String               // “Chewy”, “Soft”, “Sticky”
//    var soundOfPounding: String           // Descriptive (“steady rhythm”, “sharp tone”)
//    var symbolicMeaning: String           // e.g., “Longevity”, “Unity”
//    var toolUsed: String                  // Pestle, bamboo mat, steamer
//    var batchWeightKG: Double             // Output
//    var artisanName: String               // Maker’s name
//    var environmentHumidity: Double       // %
//    var moodWhileCooking: String          // “Joyful”, “Focused”, “Nostalgic”
//    var failureNotes: String              // Learning notes
//    var tastingImpression: String         // Flavor profile
//    var colorShade: String                // “White”, “Pastel pink”
//    var createdAt: Date                   // Record creation
//}
//
//
//// MARK: - 3️⃣ CeremonialUseEntry
//// Logs traditional and ritual uses of tteok in Korean culture
//struct CeremonialUseEntry: Identifiable, Codable {
//    var id = UUID()
//    var ceremonyName: String              // “Chuseok”, “Dol”, “Baek-il”
//    var ceremonyDate: Date                // When observed
//    var tteokUsed: String                 // “Songpyeon”, “Baekseolgi”
//    var ritualPurpose: String             // Blessing, offering, ancestral rite
//    var directionOfOffering: String       // East, South, Center
//    var familyClan: String                // Optional lineage info
//    var elderSupervisor: String           // Who led the ritual
//    var participantCount: Int             // Number of people
//    var blessingWords: String             // “May harvest be abundant”
//    var altarSetupDescription: String     // Layout notes
//    var festivalRegion: String            // Local town, village
//    var symbolicColors: String            // White, pink, green
//    var songsOrChantsUsed: String         // Traditional lines or melodies
//    var offeringDurationMinutes: Int      // Ritual duration
//    var weatherCondition: String          // “Clear”, “Foggy”, “Rain”
//    var storyMemory: String               // Memory or emotional reflection
//    var foodSharedAfter: Bool             // Whether tteok was shared after
//    var culturalInsight: String           // Anthropological or spiritual note
//    var artisanNote: String               // Maker reflection
//    var createdAt: Date                   // Record creation
//}
//
//
//// MARK: - 4️⃣ FlavorArchiveEntry
//// Stores details of tteok flavor, design, and creative variations
//struct FlavorArchiveEntry: Identifiable, Codable {
//    var id = UUID()
//    var tteokType: String                 // “Injeolmi”, “Hwajeon”, etc.
//    var entryDate: Date                   // When recorded
//    var flavorProfile: String             // “Nutty-sweet”, “Mild”, “Fragrant”
//    var sweetnessLevel: Int               // 1–10
//    var saltinessLevel: Int               // 1–10
//    var textureQuality: String            // “Soft”, “Dense”, “Elastic”
//    var colorPalette: String              // “Jade green, ivory, gold”
//    var fusionStyle: String               // “Matcha-infused”, “Mango”, etc.
//    var moldDesign: String                // Pattern shape or stamp type
//    var decorationMaterial: String        // Flower petals, nuts, seeds
//    var servingTemperature: String        // Warm, chilled, room temp
//    var occasionUsed: String              // “Wedding”, “Tea Ceremony”
//    var tasteBalanceComment: String       // e.g., “Sweetness overpowers sesame”
//    var pairedTea: String                 // “Barley tea”, “Green tea”
//    var artisanSignature: String          // Maker’s mark or initials
//    var culturalOriginRegion: String      // e.g., “Jeju”, “Busan”
//    var modernVariation: Bool             // Fusion or modern twist
//    var preservationMethod: String        // Refrigeration, air dry
//    var designInspiration: String         // Nature, heritage, pattern
//    var notes: String                     // Free notes
//    var createdAt: Date                   // Record creation
//}
