//
//  SectionLabel.swift
//  BezierSwift
//
//  Created by woody on 7/30/25.
//

import SwiftUI

extension Bezier {
  public struct SectionLabel: View {
    private let text: String
    
    init(text: String) {
      self.text = text
    }
    
    public var body: some View {
      HStack(spacing: .zero) {
        HStack(spacing: .zero) {
          Text(self.text)
            .applyBezierFontStyle(.bold14, semanticColor: .txtBlackDark)
        }
        .padding(EdgeInsets(top: 4, leading: 6, bottom: 4, trailing: 12))
      }
      .frame(minHeight: 32)
    }
  }

}

#Preview {
  Bezier.SectionLabel(text: "Hello")
}
