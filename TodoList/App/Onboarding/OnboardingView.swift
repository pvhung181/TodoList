import SwiftUI

struct OnboardingView: View {
    @State var notificationHandler = NotificationPermissionHandler()
    @State var selectedPage = 0
    var body: some View {
        TabView(selection: $selectedPage) {
            OnboardingTab(image: "checklist", title: "Welcomse to ToDoList", description: "A simple, beautiful way to manage your tasks and stay organized.", buttonLabel: "Continue"){
                withAnimation {
                    selectedPage = 1
                }
            }.tag(0)
            
            OnboardingTab(image: "bell.badge", title: "Stay on Track",
                          description: "Enable notiifcations to get reminded about your tasks and never miss a deadline.",
                          buttonLabel: "Enable Notifications", onClick: {
                Task {
                    await notificationHandler.requestPermission()
                }
            }, secondButtonLabel: "Skip") {
                withAnimation {
                    selectedPage = 2
                }
            }.tag(1)
            
            OnboardingTab(image: "checkmark.circle", title: "You're All Set",
                          description: "Start adding tasks and take control of your day.",
                          buttonLabel: "Get Started"){
               //TODO
            }.tag(2)
        }
        .tabViewStyle(.page)
        .indexViewStyle(.page(backgroundDisplayMode: .always))
    }
}

struct OnboardingTab: View {
    let image: String
    let title: String
    let description: String
    let buttonLabel: String
    let onClick: () -> Void
    
    var secondButtonLabel: String? = nil
    var onSecondButtonClick: (() -> Void)? = nil
    
    var body: some View {
        VStack {
            Spacer( )
            
            VStack(spacing: 16) {
                Image(systemName: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120,height: 120)
                    .foregroundStyle(.red)
                
                
                Text(title)
                    .font(.title.bold())
                
                Text(description)
                    .font(.body)
                    .multilineTextAlignment(.center)
                
            }
            
            Spacer()
            
            Button(action: onClick)  {
                Text(buttonLabel)
                    .font(.title3)
                    .foregroundStyle(.white)
                    .padding(.all)
                    .background(.red)
                    .clipShape(.capsule)
            }
            
            if let secondButtonLabel {
                Button(action: {
                    onSecondButtonClick?()
                    })  {
                    Text(secondButtonLabel)
                        .font(.title3)
                        .foregroundStyle(.red)
                        .padding(.all)
                }
            }
            
            Spacer().frame(height: 48)
            
        }
    }
}

#Preview {
    OnboardingTab(image: "checklist", title: "Welcome to ToDoList", description: "This is decription", buttonLabel: "Countinue") {
        
    }
}

#Preview {
    OnboardingView()
}
