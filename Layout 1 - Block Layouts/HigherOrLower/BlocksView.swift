import SwiftUI
 
struct BlocksView: View {
 
    // MARK: - Computed properties
 
    var body: some View {
        VStack {
            
            Text("score: 0")
 
            Rectangle()
                .fill(Color.teal)
            
            HStack {
                Rectangle()
                    .fill(Color.orange)
                
                Rectangle()
                    .fill(Color
                        .purple)
            }
            
        }
    }
}
 
#Preview {
    BlocksView()
}
