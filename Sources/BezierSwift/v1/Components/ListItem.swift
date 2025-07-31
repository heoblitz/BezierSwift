//
//  ListItem.swift
//  BezierSwift
//
//  Created by woody on 7/30/25.
//

import SwiftUI

extension Bezier {
  public struct ListItem<
    Left: View,
    Center: View,
    Right: View,
    Footer: View
  >: View {
    public enum ItemSize {
      case large
      case medium
      case small
      
      var minContentHeight: CGFloat {
        switch self {
        case .large:
          return 40.f
        case .medium:
          return 32.f
        case .small:
          return 28.f
        }
      }
      
      var verticalPadding: CGFloat {
        switch self {
        case .large:
          return 6.f
        case .medium:
          return 8.f
        case .small:
          return 6.f
        }
      }
    }
    
    private let itemSize: ItemSize
    private let left: Left?
    private let center: Center
    private let right: Right?
    private let footer: Footer?
    
    public init(
      size: ItemSize,
      @ViewBuilder left: () -> Left,
      @ViewBuilder center: () -> Center,
      @ViewBuilder right: () -> Right? = { nil },
      @ViewBuilder footer: () -> Footer? = { nil }
    ) {
      self.itemSize = size
      self.left = left()
      self.center = center()
      self.right = right()
      self.footer = footer()
    }
    
    public init(
      size: ItemSize,
      @ViewBuilder left: () -> Left,
      @ViewBuilder center: () -> Center,
      @ViewBuilder right: () -> Right? = { nil }
    ) where Footer == EmptyView {
      self.itemSize = size
      self.left = left()
      self.center = center()
      self.right = right()
      self.footer = nil
    }
    
    public init(
      size: ItemSize,
      @ViewBuilder left: () -> Left,
      @ViewBuilder center: () -> Center
    ) where Right == EmptyView, Footer == EmptyView {
      self.itemSize = size
      self.left = left()
      self.center = center()
      self.right = nil
      self.footer = nil
    }
    
    public init(
      size: ItemSize,
      @ViewBuilder center: () -> Center,
      @ViewBuilder right: () -> Right
    ) where Left == EmptyView, Footer == EmptyView {
      self.itemSize = size
      self.left = nil
      self.center = center()
      self.right = right()
      self.footer = nil
    }
    
    public init(
      size: ItemSize,
      @ViewBuilder center: () -> Center
    ) where Left == EmptyView, Right == EmptyView, Footer == EmptyView {
      self.itemSize = size
      self.left = nil
      self.center = center()
      self.right = nil
      self.footer = nil
    }
    
    public var body: some View {
      VStack(spacing: 4) {
        HStack(spacing: 10) {
          if let left {
            left
          }
          
          self.center
            .frame(maxWidth: .infinity, alignment: .leading)
          
          if let right {
            right
          }
        }
        
        if let footer {
          footer
        }
      }
      .frame(minHeight: self.itemSize.minContentHeight)
      .padding(.vertical, self.itemSize.verticalPadding)
    }
  }
}

#Preview {
  let items: [(emoji: String, chatName: String)] = [
    (emoji: "🥕", chatName: "채널마켓"),
    (emoji: "🏋️‍♀️", chatName: "운동인증방"),
    (emoji: "🇰🇷", chatName: "한국오피스"),
    (emoji: "🐞", chatName: "Bug"),
    (emoji: "☕️", chatName: "커피챗"),
    (emoji: "🎮", chatName: "게임동호회"),
    (emoji: "📚", chatName: "독서모임"),
    (emoji: "🍕", chatName: "점심메뉴추천"),
    (emoji: "🎵", chatName: "음악공유방"),
    (emoji: "🏠", chatName: "재택근무TIP"),
    (emoji: "💡", chatName: "아이디어뱅크"),
    (emoji: "🎉", chatName: "축하방"),
    (emoji: "🌱", chatName: "식물키우기")
  ]
  
  ScrollView {
    LazyVStack(spacing: .zero, pinnedViews: [.sectionHeaders]) {
      ForEach(items, id: \.chatName) { emoji, chatName in
        Bezier.ListItem(
          size: .small,
          left: {
            Text(emoji)
          },
          center: {
            Text(chatName)
              .applyBezierFontStyle(.normal16)
          }
        )
        .padding(.horizontal, 20)
      }
    }
  }
}
