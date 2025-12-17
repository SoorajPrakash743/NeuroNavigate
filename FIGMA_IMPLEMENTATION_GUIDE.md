# NeuroNavigate Figma Design Implementation Guide

**Figma File:** https://www.figma.com/design/6G2340sNBxMBbGdFPKgjm9/wirefrrames?node-id=3-90&m=dev

**Total Screens:** 51 screens across 8 major phases

---

## ✅ COMPLETED IMPLEMENTATIONS

### Phase 0: Initialization & Permissions (3 screens)
- **Screen 0.1: Language Initialization** ✅
  - File: `LanguageView.swift`
  - Status: Complete - Radio buttons with device language/parent language options
  - Features: Selected option state, Continue button, matching Figma design

- **Screen 0.2a: Location Permissions** ✅
  - File: `PermissionsView.swift`
  - Status: Complete - Location icon, heading, description, Allow/Not Now buttons
  - Features: Full Figma design match with colors and typography

- **Screen 0.2b: Notifications Permission** ✅
  - File: `NotificationsView.swift`
  - Status: Complete - Bell icon, heading, description, Allow/Not Now buttons
  - Features: Full Figma design match

### Phase 1: Child Profile Creation (1 screen - partial)
- **Screen 1.0 & 1.1: Profile Selection** ✅
  - File: `ProfileSelectionView.swift`
  - Status: Complete - Both empty and populated states
  - Features: Profile cards with edit buttons, "Plan for multiple children" checkbox, Add Profile button, bottom navigation

- **Screen 1.2-1.5: Create Profile Flow** ✅
  - File: `CreateProfileFlowView.swift`
  - Status: Already exists - Comprehensive multi-step form
  - Steps: Basic Info, Sensory Preferences, Food Preferences, Communication, Routine, Seating

---

## ❌ TO-DO IMPLEMENTATIONS

### Phase 2: Discovery & Saved Places (3-4 screens)

#### Screen 2.1: Saved Places (Screen 14 of 50)
**Status:** NOT STARTED
**File:** `SavedPlacesView.swift`

**Components:**
- Header: "Saved"
- "Your Recent Stories" section
  - Story cards: image, title, date, "Read Story" button
  - Example: "Visiting a New Restaurant" (Dec 10, 2024)
- "Saved Places" section  
  - Place cards: image, name, location, "View Details" button
  - Examples: "Coastal Aquarium", "Quiet Science Museum"
- FAB (floating action button)
- Bottom navigation (4 tabs)

**Data Model Needed:**
```swift
struct SavedStory {
    let id: UUID
    var title: String
    var date: Date
    var imageURL: URL
}

struct SavedPlace {
    let id: UUID
    var name: String
    var location: String
    var imageURL: URL
    var sensoryFeatures: [String]
}
```

---

#### Screen 2.1a: Place Details (Screen 15 of 51)
**Status:** NOT STARTED
**File:** `PlaceDetailsView.swift`

**Components:**
- Header with back button: Place name (e.g., "Coastal Aquarium")
- Hero image
- Card: "Sensory Insights" with emoji indicators:
  - 🔵 Calm, soothing lighting
  - 🔇 Quiet environment
  - ♿ Wheelchair accessible
  - 👥 Moderate crowd levels
- Card: "Quiet Times" (collapsible)
  - "Quietest: 10-11 AM weekdays"
- Card: "Location Details"
  - 📍 Address
  - 🕐 Hours (expandable)
  - 📞 Phone number
- Action buttons:
  - Predictability Planner
  - Create Social Story
  - Book Tickets
  - Add to Itinerary

**Styling:**
- Use red (#e7000b) for primary actions
- Gray borders (#d1d5dc)
- Light gray background (#f3f4f6)
- Dark gray text (#1e2939)

---

#### Screen 3.0: Find Restaurants
**Status:** NOT STARTED
**File:** `FindRestaurantView.swift`

**Components:**
- Search bar at top
- Filter/sort options
- Restaurant list with cards
- Bottom navigation

---

#### Screen 3.1: Restaurant Profile (Screen 19 of 51)
**Status:** NOT STARTED
**File:** `RestaurantDetailView.swift`

**Components:**
- Header: Restaurant name (e.g., "The Quiet Corner Café")
- Hero image
- Card: "Sensory Insights"
  - 🔇 Quiet atmosphere
  - 💡 Warm, low lighting
  - ⏱️ Short wait time (5-10 min)
- Card: "Menu Analysis" (collapsible)
  - "3 safe foods, 5 to try"
- Card: "Quiet Times"
  - "Quietest: 2-4 PM weekdays"
- Card: "Location & Hours"
  - 📍 Address
  - 🕐 Hours
  - 📞 Phone
- Action buttons:
  - Menu Analysis
  - Predictability Planner
  - Create Social Story
  - Reserve a Table
  - Add to Itinerary

---

### Phase 3: Itinerary Building (5+ screens)

#### Screen 8.0: Itineraries Hub - Empty State (Screen 40 of 51)
**Status:** NOT STARTED
**File:** `ItineraryHubView.swift` (part 1)

**Components:**
- Header: "Itineraries"
- Empty state illustration (book icon)
- Heading: "No Itineraries Yet"
- Description: "Build your first itinerary to plan predictable, sensory-friendly outings"
- "+ Build Your First Itinerary" button
- Bottom navigation

---

#### Screen 8.1: Itineraries Hub - Populated (Screen 41 of 51)
**Status:** NOT STARTED
**File:** `ItineraryHubView.swift` (part 2)

**Components:**
- Header: "Itineraries"
- "Upcoming" section with cards:
  - "Weekend Trip to Aquarium" (Dec 20-22, 2025, Planning for: Emma)
  - "Family Day Out" (Dec 18, 2025, Planning for: Emma + Lucas)
- "Past" section with cards:
  - "Saturday Lunch Outing" (Dec 10, 2025, Planning for: Emma)
- "+ Build New Itinerary" button
- Bottom navigation

**Data Model:**
```swift
struct Itinerary {
    let id: UUID
    var title: String
    var dateRange: DateRange
    var childrenInvolved: [String] // child names
    var activities: [ItineraryActivity]
    var isPast: Bool
}

struct DateRange {
    var startDate: Date
    var endDate: Date
}
```

---

#### Screen 8.2: Itinerary Detail - Parent View (Screen 42 of 51)
**Status:** NOT STARTED
**File:** `ItineraryDetailView.swift`

**Components:**
- Header with back: "Weekend Trip to the Aquarium"
- Subtitle: "Dec 20–22, 2025 • Planned for Emma"
- Day selector with expand/collapse buttons
- Timeline of activities in cards:
  - Icon + time + activity type + description
  - Expandable for details
- Action buttons:
  - Edit Itinerary
  - View Emma's Version
- Bottom navigation

**Child-Specific View:** Would be similar but with simplified language, more emoji, fewer details

---

#### Screen 9.0: Build Itinerary Entry (Screen 44 of 51)
**Status:** PARTIALLY STARTED
**File:** `BuildItineraryView.swift`

**Components:**
- Header: "Build Itinerary"
- Question: "Where are you going?"
- 2 option cards:
  - "Local Outing" - "Plan a visit nearby"
  - "Out-of-Town Trip" - "Plan a trip away from home"
- "Recently Looked At" section:
  - "Coastal Aquarium" (Seaside Town, CA • 2 hours away)
  - "Science Discovery Center" (Downtown • 30 min away)
- Bottom navigation

**Needs:** Better styling to match Figma, option card styling refinement

---

#### Screen 9.5: AI-Generated Itinerary (Screen 49 of 51)
**Status:** NOT STARTED
**File:** `AIGeneratedItineraryView.swift`

**Components:**
- Header: "Your Itinerary"
- Info card: "AI-generated itinerary for Emma's weekend trip to..."
- Day breakdown with timeline:
  - "9:00 AM - Travel" (Drive to Coastal Aquarium)
  - "11:30 AM - Early Lunch" (The Quiet Corner Café, Safe foods available)
  - "1:00 PM - Sensory Break" (15 min quiet time at hotel)
  - "2:00 PM - Aquarium Visit" (Sensory-friendly hours, Low crowd time)
- Action buttons:
  - Edit Itinerary
  - View Child-Friendly Version
  - Save Itinerary
- Bottom navigation

**AI Logic Needed:** Integration with backend to generate itinerary based on:
- Child's sensory preferences
- Food preferences
- Location selection
- Quiet times data
- Safe food availability

---

#### Screen 9.6: Edit Itinerary (Screen 50 of 51)
**Status:** NOT STARTED
**File:** `EditItineraryView.swift`

**Components:**
- Header: "Edit Itinerary"
- "Drag to reorder items" instruction
- Draggable activity cards (with reorder handles)
- Action buttons:
  - "+ Add an Activity"
  - "+ Add Sensory Break"
  - "+ Add a Restaurant"
  - "Save Changes"
- Bottom navigation

**Tech Requirements:**
- Drag and drop implementation
- Activity CRUD operations
- Persistent storage updates

---

### Phase 4: Additional Features

#### Features to implement (accessible from place/restaurant details):
1. **Predictability Planner** - Step-by-step visit breakdown
2. **Create Social Story** - Visual story generator
3. **Menu Analysis** - Food preference matching
4. **Reserve/Book** - Integration with reservation systems

---

## 📱 DESIGN SYSTEM

### Color Palette
- **Primary Red:** #e7000b (buttons, highlights)
- **Light Gray Background:** #f3f4f6
- **White:** #ffffff (cards, text backgrounds)
- **Border Gray:** #d1d5dc
- **Dark Text:** #1e2939 (body text)
- **Secondary Text:** #6a7282

### Typography
- **Headings:** System font, semibold, 16px
- **Body:** System font, regular, 14px
- **Small:** System font, regular, 12px

### Components to Create
1. **Card Component** - Reusable card with borders and shadows
2. **Button Component** - Primary (red), Secondary (white), Outlined variants
3. **Permission Prompt** - Reusable for location/notifications
4. **Empty State** - Icon + heading + description + CTA
5. **Activity Timeline** - For itinerary display
6. **Sensory Badge** - For displaying sensory features with emojis

### Standard Spacing
- Padding: 16px (standard), 24px (large), 12px (small)
- Gap between items: 12px-16px
- Border radius: 10px (cards, buttons)
- Status bar height: 44px
- Navigation bar height: 56px

---

## 🗺️ NAVIGATION FLOW

```
Splash Screen
    ↓
Language Selection (LanguageView) ✅
    ↓
Location Permissions (PermissionsView) ✅
    ↓
Notifications Permission (NotificationsView) ✅
    ↓
Home (Decision Point)
    ├─→ No profiles: Show empty state + Create Profile
    └─→ Profiles exist: Profile Selection (ProfileSelectionView) ✅
         ├─→ Create New Profile (CreateProfileFlowView) ✅
         └─→ Edit Profile (CreateProfileFlowView) ✅
    ↓
Home Screen
    ├─→ Saved Places (SavedPlacesView) ❌
    │   └─→ Place Details (PlaceDetailsView) ❌
    │       ├─→ Predictability Planner ❌
    │       ├─→ Create Social Story ❌
    │       └─→ Add to Itinerary
    ├─→ Find Restaurants (FindRestaurantView) ❌
    │   └─→ Restaurant Details (RestaurantDetailView) ❌
    │       ├─→ Menu Analysis ❌
    │       ├─→ Reserve Table ❌
    │       └─→ Add to Itinerary
    └─→ Build Itinerary (BuildItineraryView) ⚠️
        └─→ AI-Generated Itinerary (AIGeneratedItineraryView) ❌
            ├─→ Edit Itinerary (EditItineraryView) ❌
            └─→ View Child Version ❌

Settings
    └─→ Profile Management
    └─→ Permissions
    └─→ Language/Accessibility
```

---

## 📝 DATA MODELS NEEDED

```swift
struct Place {
    let id: UUID
    var name: String
    var type: PlaceType
    var address: String
    var phone: String
    var hours: [DayHours]
    var imageURL: URL
    var sensoryFeatures: [SensoryFeature]
    var quietTimes: TimeRange?
    var accessibilityFeatures: [String]
}

struct Restaurant: Place {
    var menu: [MenuItem]
    var safeForChild: [ChildProfile] -> [MenuItem]
    var averageWaitTime: Int // minutes
    var reservationURL: URL?
}

enum SensoryFeature {
    case quietEnvironment
    case calmLighting
    case wheelchairAccessible
    case moderateCrowds
    case warmLighting
    case shortWaitTime
    // etc.
}

struct Activity {
    let id: UUID
    var startTime: Date
    var endTime: Date
    var type: ActivityType
    var place: Place?
    var description: String
    var sensoryNotes: String?
}

enum ActivityType {
    case travel
    case meal
    case activity
    case sensoryBreak
    case other
}
```

---

## 🚀 RECOMMENDED IMPLEMENTATION ORDER

### Priority 1 (Critical Path)
1. ✅ LanguageView
2. ✅ PermissionsView
3. ✅ NotificationsView
4. ✅ ProfileSelectionView
5. Create SavedPlacesView (simple list)

### Priority 2 (Core Features)
6. Create PlaceDetailsView
7. Create RestaurantDetailView
8. Implement FindRestaurantView
9. Create ItineraryHubView

### Priority 3 (Advanced)
10. Create BuildItineraryView refinements
11. Create AIGeneratedItineraryView
12. Create EditItineraryView
13. Implement Predictability Planner
14. Implement Social Story Creator

---

## 🎨 COMPONENT LIBRARY TO CREATE

Create reusable components in a new `UI/Components/` folder:

```
Components/
├── Card.swift (border, shadow, padding)
├── Button.swift (primary, secondary, outlined)
├── EmptyState.swift (icon, heading, text, CTA)
├── PermissionPrompt.swift (icon, heading, description, buttons)
├── ActivityCard.swift (for timeline)
├── SensoryBadge.swift (emoji + label)
├── NavBar.swift (bottom navigation)
└── TimelineView.swift (for itineraries)
```

---

## ✅ VALIDATION CHECKLIST

For each screen implementation:
- [ ] Matches Figma design dimensions and spacing
- [ ] Uses correct color palette
- [ ] Correct typography (size, weight)
- [ ] All interactive elements functional
- [ ] Proper spacing (16px, 24px rules)
- [ ] Border radius applied correctly (10px for cards/buttons)
- [ ] Navigation transitions work smoothly
- [ ] Empty states implemented
- [ ] Loading states considered
- [ ] Error states handled
- [ ] Accessibility considered
- [ ] Data models integrated

---

## 📞 NOTES

- This is a sensory-friendly app designed for neurodivergent children
- All colors have been carefully chosen for accessibility
- Animations should be minimal to avoid sensory overload
- Consider haptic feedback toggle for accessibility
- All notifications should be customizable

---

**Last Updated:** December 16, 2025
**Total Progress:** 4/51 screens complete (8%)
