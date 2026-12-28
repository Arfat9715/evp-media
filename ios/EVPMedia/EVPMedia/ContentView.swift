import SwiftUI

struct ContentView: View {
    var body: some View {
        WebPlayerView()
            .ignoresSafeArea(.container, edges: .bottom)
            .background(Color.black)
    }
}
