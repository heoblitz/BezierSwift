//
//  ContentView.swift
//  SwiftUIExample
//
//  Created by Tom on 2023/06/28.
//

import SwiftUI
import BezierSwift

struct ContentView: View, Themeable {
  @Environment(\.colorScheme) var colorScheme
  
  var body: some View {
//    Rectangle()
//      .foregroundColor(self.palette(.bgtxtRedDark))
    VStack {
      Bezier.AvatarGroup(
        [Color.red, Color.blue, Color.green, Color.black],
        border: .inner(.bgWhiteNormal, width: 5)
      ) { color in
        color
      }
      Bezier.AvatarGroup(
        [Color.red, Color.blue, Color.green, Color.black],
        border: .outer(.bgWhiteNormal, width: 5)
      ) { color in
        color
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background {
      SemanticColor.bgGreyLighter.color
    }
    
    RoundedRectangle(cornerRadius: 16, style: .continuous)
        .fill(Color.white)
        .overlay( // Inner border
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(Color.blue, lineWidth: 2)
        )
        .overlay( // Outer border
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.red, lineWidth: 2)
        )
        .frame(width: 200, height: 100)
  }
}

struct ContentView_Previews: PreviewProvider {
  static var previews: some View {
    ContentView()
  }
}
