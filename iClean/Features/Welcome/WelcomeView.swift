/// A one-shot welcome card shown before the app, over the shared lime background.


import SwiftUI
    
struct WelcomeView: View {
    let onContinue: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "sparkles")
                .font(.system(size: 48))
                .foregroundColor(Color.white)
                .frame(width: 90, height: 90)
                .retroCircle(fill: AppTheme.plumPurple)
                .padding(.bottom, 5)

            Text("Welcome to iClean!")
                .font(.title.bold())
                .foregroundColor(AppTheme.forestGreen)

            Text("Let's clean up that camera roll :)")
                .font(.headline)
                .foregroundColor(Color.black.opacity(0.5))
                .multilineTextAlignment(.center)

            Button(action: onContinue) {
                Text("Continue")
                    .font(.headline)
                    .foregroundColor(Color.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .retroPanel(fill: AppTheme.oliveGreen, cornerRadius: 12)
            }
            .buttonStyle(.plain)
        }
        .padding(32)
        .retroPanel(fill: AppTheme.tangerineOrange, cornerRadius: 20)
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct WelcomeView_Previews: PreviewProvider {
    static var previews: some View {
        WelcomeView(onContinue: { })
    }
}
