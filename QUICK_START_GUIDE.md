# Quick Start: Next Steps for NeuroNavigate Implementation

## Current Status: 4/51 Screens Complete ✅

### What's Already Done
1. ✅ **LanguageView** - Language selection with radio buttons
2. ✅ **PermissionsView** - Location access request (Figma Screen 0.2a)
3. ✅ **NotificationsView** - Notifications request (Figma Screen 0.2b)
4. ✅ **ProfileSelectionView** - Empty and populated profile states (Figma Screens 1.0-1.1)
5. ✅ **CreateProfileFlowView** - Already exists with all profile creation steps
6. ✅ **Navigation Structure** - RootView has all routes set up

### How to Continue

The implementation follows a waterfall pattern through the app's main user flow:

```
PHASE 0: Initialization ✅ → PHASE 1: Profiles ✅ → PHASE 2: Discovery → PHASE 3: Itineraries
```

### Immediate Next Steps (Priority Order)

#### 1. **SavedPlacesView** (Screen 2.1) - MEDIUM COMPLEXITY
- **File:** Create `UI/SavedPlacesView.swift`
- **Time Estimate:** 2-3 hours
- **Key Features:**
  - Two sections: "Your Recent Stories" and "Saved Places"
  - Story cards with read button
  - Place cards with details button
  - FAB button for adding
  - Bottom navigation (reusable)
- **Data Flow:**
  - Load from `session.savedPlaces` (add to AppSession)
  - Navigate to PlaceDetailsView on tap

#### 2. **PlaceDetailsView** (Screen 2.1a) - HIGH COMPLEXITY
- **File:** Create `UI/PlaceDetailsView.swift`
- **Time Estimate:** 3-4 hours
- **Key Features:**
  - Hero image section
  - Sensory Insights card with 4 emoji indicators
  - Quiet Times expandable card
  - Contact info card (address, hours, phone)
  - 4 action buttons
- **Components to Create:**
  - SensoryFeatureBadge (emoji + label)
  - ContactInfoCard (reusable)
  - ActionButton (styled)

#### 3. **RestaurantDetailView** (Screen 3.1) - HIGH COMPLEXITY  
- **File:** Create `UI/RestaurantDetailView.swift`
- **Time Estimate:** 3-4 hours
- **Similar to PlaceDetailsView** but with:
  - Menu Analysis instead of attractions
  - Restaurant-specific sensory features
  - Reservation button
  - Different action buttons

#### 4. **ItineraryHubView** (Screens 8.0 & 8.1) - MEDIUM COMPLEXITY
- **File:** Create `UI/ItineraryHubView.swift`
- **Time Estimate:** 2-3 hours
- **Two states:**
  - Empty: Icon + heading + button
  - Populated: Upcoming/Past sections with cards
- **Data Flow:**
  - Load from `session.itineraries`
  - Show as Upcoming or Past based on date

#### 5. **ItineraryDetailView** (Screen 8.2) - MEDIUM COMPLEXITY
- **File:** Create `UI/ItineraryDetailView.swift`
- **Time Estimate:** 2-3 hours
- **Features:**
  - Timeline of activities
  - Expandable day sections
  - Activity cards with icons
  - Edit and view child version buttons

#### 6. **AIGeneratedItineraryView** (Screen 9.5) - HIGH COMPLEXITY
- **File:** Create `UI/AIGeneratedItineraryView.swift`
- **Time Estimate:** 3-4 hours
- **Features:**
  - AI-generated timeline
  - Activity cards with descriptions
  - Same action buttons as detail view
  - Backend integration needed

#### 7. **EditItineraryView** (Screen 9.6) - HIGHEST COMPLEXITY
- **File:** Create `UI/EditItineraryView.swift`
- **Time Estimate:** 4-5 hours
- **Challenging Features:**
  - Drag and drop to reorder
  - Activity CRUD operations
  - Multiple button actions for adding items
  - State management for unsaved changes

---

## 🔧 HOW TO IMPLEMENT A SCREEN

### Step 1: Create the View File
```bash
touch UI/ScreenNameView.swift
```

### Step 2: Follow This Template
```swift
import SwiftUI

struct YourScreenView: View {
    @ObservedObject var session: AppSession
    var onNavigationAction: () -> Void
    
    var body: some View {
        ZStack {
            // Background color
            Color(red: 0.956, green: 0.961, blue: 0.965) // #f3f4f6
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Status bar (reusable)
                StatusBar()
                
                // Main content
                ScrollView {
                    VStack(spacing: 16) {
                        // Your content here
                    }
                    .padding(.horizontal, 24)
                }
                
                // Navigation bar (reusable)
                NavigationBar()
            }
        }
        .navigationBarHidden(true)
    }
}
```

### Step 3: Add to Navigation
Edit `App/RootView.swift`:
```swift
enum AppRoute: Hashable {
    // ... existing cases
    case yourScreen  // Add this
}

// In navigationDestination switch:
case .yourScreen:
    YourScreenView(session: session) {
        path.append(.nextScreen)
    }
```

### Step 4: Test
- Run in Xcode simulator
- Compare with Figma design
- Check spacing, colors, fonts
- Test navigation

---

## 🎨 REUSABLE COMPONENTS TO CREATE FIRST

Create these in `UI/Components/` to speed up development:

### 1. **StatusBar.swift** (Easy - 15 min)
```swift
struct StatusBar: View {
    var body: some View {
        HStack {
            Text("9:41")
            Spacer()
            // Signal indicators
        }
        .frame(height: 44)
        .background(Color.white)
    }
}
```

### 2. **NavigationBar.swift** (Easy - 20 min)
```swift
struct NavigationBar: View {
    var tabs = ["Home", "Saved", "Itineraries", "Settings"]
    var body: some View {
        // Tab navigation
    }
}
```

### 3. **CardView.swift** (Easy - 10 min)
```swift
struct CardView<Content: View>: View {
    let content: () -> Content
    
    var body: some View {
        content()
            .background(Color.white)
            .border(Color(...))
            .cornerRadius(10)
    }
}
```

### 4. **EmptyStateView.swift** (Easy - 20 min)
```swift
struct EmptyStateView: View {
    let icon: String
    let title: String
    let description: String
    let buttonText: String
    let action: () -> Void
    
    var body: some View {
        VStack {
            // Icon, title, description, button
        }
    }
}
```

### 5. **SensoryBadge.swift** (Easy - 15 min)
```swift
struct SensoryBadge: View {
    let emoji: String
    let text: String
    
    var body: some View {
        HStack {
            Text(emoji)
            Text(text)
        }
    }
}
```

---

## 📊 COLOR & TYPOGRAPHY QUICK REFERENCE

### Colors
```swift
// Use these constants everywhere
let primaryRed = Color(red: 0.902, green: 0, blue: 0.043)      // #e7000b
let lightGrayBg = Color(red: 0.956, green: 0.961, blue: 0.965) // #f3f4f6
let borderGray = Color(red: 0.82, green: 0.84, blue: 0.86)     // #d1d5dc
let darkText = Color(red: 0.118, green: 0.161, blue: 0.224)    // #1e2939
```

### Fonts
```swift
// Headings
.font(.system(size: 16, weight: .semibold))

// Body
.font(.system(size: 14, weight: .regular))

// Small
.font(.system(size: 12, weight: .regular))

// Buttons
.font(.system(size: 12, weight: .regular))
```

### Common Sizes
```swift
// Button heights
let buttonHeight: CGFloat = 24   // Small buttons
let largeButtonHeight: CGFloat = 32 // Large buttons

// Corner radius
let cornerRadius: CGFloat = 10

// Padding
let standardPadding: CGFloat = 24
let smallPadding: CGFloat = 12
let largePadding: CGFloat = 32
```

---

## 🧪 TESTING CHECKLIST FOR EACH SCREEN

- [ ] **Visual Design**
  - Spacing matches Figma (16px/24px rules)
  - Colors are exact RGB values
  - Text sizes and weights correct
  - Border radius is 10px

- [ ] **Functionality**
  - All buttons respond to taps
  - Navigation transitions work
  - Data displays correctly
  - Empty states show appropriately

- [ ] **Accessibility**
  - Text is readable (sufficient contrast)
  - Buttons are large enough (min 44x44)
  - No flashing or rapid animations
  - VoiceOver compatible

- [ ] **Data Integration**
  - Session data flows correctly
  - State updates reflect in UI
  - Navigation passes correct data
  - No memory leaks

---

## 🚨 COMMON ISSUES & SOLUTIONS

### Issue: Colors don't match Figma
**Solution:** Use exact RGB decimals. Figma shows hex (#e7000b), convert to 0-1 scale:
- RGB 231, 0, 11 → 231/255, 0/255, 11/255 → 0.902, 0, 0.043

### Issue: Spacing looks off
**Solution:** Use consistent padding (24px horizontal, 16px vertical, 12px gaps)

### Issue: Navigation not working
**Solution:** Check RootView has route in AppRoute enum and navigationDestination switch

### Issue: Data not updating
**Solution:** Ensure using `@ObservedObject var session: AppSession` and calling `@Published` properties

### Issue: Button text cut off
**Solution:** Use `.lineLimit(1)` for single line or check font size/button frame

---

## 💡 TIPS

1. **Screenshot compare:** Put Figma next to Xcode simulator, compare pixel-perfect
2. **Use helpers:** Create small, reusable components to avoid duplication
3. **Color constants:** Define colors once in AppSession or a theme file
4. **Test on device:** Always test on actual iPhone to check spacing/readability
5. **Git commits:** Commit after each screen for easy rollback
6. **Documentation:** Add comments explaining complex logic

---

## 📞 ARCHITECTURE NOTES

- **AppSession** manages app-wide state (profiles, preferences, etc.)
- **RootView** handles navigation with NavigationStack
- **Each screen** is a separate View that receives `session` and callbacks
- **No network yet** - design assumes local data; add API layer later
- **Bottom nav** will need to persist active tab across navigation

---

**Start with SavedPlacesView next!** It's medium complexity and uses reusable patterns you'll see in other screens.
