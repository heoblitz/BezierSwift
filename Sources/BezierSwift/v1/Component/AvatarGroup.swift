//
//  AvatarGroup.swift
//  BezierSwift
//
//  Created by woody on 7/31/25.
//

import SwiftUI

extension Bezier {
  public struct AvatarGroup<Data: RandomAccessCollection, Content: View>: View {
    private let data: Data
    private let size: AvatarSize
    private let maxCount: Int
    private let spacing: CGFloat
    private let border: BezierBorder?
    private let showText: Bool
    private let content: (Data.Element) -> Content
    
    public init(
      _ data: Data,
      size: AvatarSize = .size24,
      maxCount: Int = 3,
      spacing: CGFloat = -4,
      border: BezierBorder? = nil,
      showText: Bool = true,
      @ViewBuilder content: @escaping (Data.Element) -> Content
    ) {
      self.data = data
      self.size = size
      self.maxCount = maxCount
      self.spacing = spacing
      self.border = border
      self.showText = showText
      self.content = content
    }
    
    public var body: some View {
      HStack(spacing: 4) {
        HStack(spacing: self.spacing) {
          ForEach(Array(self.data.enumerated().prefix(self.maxCount)), id: \.offset) { _, element in
            Bezier.Avatar(
              size: self.size,
              border: self.border
            ) {
              self.content(element)
            }
          }
        }
        
        if self.showText && self.data.count > maxCount {
          Text(self.remainingCountText)
            .applyBezierFontStyle(.normal16, semanticColor: .txtBlackDark)
        }
      }
    }
  
    private var remainingCountText: String {
      let remaining = self.data.count - self.maxCount
      return remaining > 99 ? "+99" : "+\(remaining)"
    }
  }
}

#Preview {
  VStack {
    Bezier.AvatarGroup(
      [Color.red, Color.blue, Color.green, Color.black],
      border: .inner(.bgWhiteNormal, width: 2)
    ) { color in
      color
    }
  }
  .frame(maxWidth: .infinity, maxHeight: .infinity)
  .background {
    SemanticColor.bgGreyLighter.color
  }
}
