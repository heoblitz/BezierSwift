//
//  Avatar.swift
//  BezierSwift
//
//  Created by woody on 7/30/25.
//

import SwiftUI

extension Bezier {
  public enum AvatarSize {
    case size20
    case size24
    case size30
    case size36
    case size42
    case size48
    case size72
    case size90
    case size120
    case size160
    
    var avatarLength: CGFloat {
      switch self {
      case .size20:
        return 20.f
      case .size24:
        return 24.f
      case .size30:
        return 30.f
      case .size36:
        return 36.f
      case .size42:
        return 42.f
      case .size48:
        return 48.f
      case .size72:
        return 72.f
      case .size90:
        return 90.f
      case .size120:
        return 120.f
      case .size160:
        return 160.f
      }
    }
    
    var statusSize: StatusSize {
      switch self {
      case .size20, .size24, .size30, .size36, .size42, .size48, .size72:
        return .medium
      case .size90, .size120, .size160:
        return .large
      }
    }
    
    var statusOffset: CGFloat {
      switch self {
      case .size20, .size24, .size30:
        return 4.f
      case .size36:
        return 3.f
      case .size42:
        return 2.f
      case .size48, .size72, .size90, .size120, .size160:
        return 0.f
      }
    }
  }
  
  public struct Avatar<Content: View>: View {
    private let size: AvatarSize
    private let statusType: StatusType?
    private let border: BezierBorder?
    private let applyRadius: Bool
    private let content: Content

    public init(
      size: AvatarSize,
      statusType: StatusType? = nil,
      border: BezierBorder? = nil,
      applyRadius: Bool = true,
      @ViewBuilder content: () -> Content
    ) {
      self.size = size
      self.statusType = statusType
      self.border = border
      self.applyRadius = applyRadius
      self.content = content()
    }
    
    public var body: some View {
      self.content
        .applyBezierCornerRadius(
          type: self.applyRadius
          ? .roundAvatar(length: self.size.avatarLength)
          : .round0
        )
        .applyBezierBorder(self.border, type: .roundAvatar(length: self.size.avatarLength))
        .frame(width: self.size.avatarLength, height: self.size.avatarLength)
        .overlay(alignment: .bottomTrailing) {
          if let statusType {
            Status(type: statusType, size: self.size.statusSize)
              .offset(x: self.size.statusOffset, y: self.size.statusOffset)
          }
        }
    }
  }
}

#Preview {
  ScrollView {
    VStack {
      VStack {
        let avatarSizes: [Bezier.AvatarSize] = [
          .size20,
          .size24,
          .size30,
          .size36,
          .size42
        ]
        
        ForEach(avatarSizes, id: \.self) { avatarSize in
          Bezier.Avatar(
            size: avatarSize,
            statusType: .online,
            border: .outer(.bgWhiteNormal, width: 1)
          ) {
            Color.blue
          }
        }
      }
      .padding()
      .frame(maxWidth: .infinity)
      .background { Color.gray }
      
      Divider()
      
      let items: [(emoji: String, chatName: String)] = [
        (emoji: "🥕", chatName: "채널마켓"),
        (emoji: "🏋️‍♀️", chatName: "운동인증방"),
        (emoji: "🇰🇷", chatName: "한국오피스"),
        (emoji: "🐞", chatName: "Bug"),
        (emoji: "☕️", chatName: "커피챗")
      ]
      
      VStack(spacing: .zero) {
        ForEach(items, id: \.chatName) { emoji, chatName in
          Bezier.ListItem(
            size: .small,
            left: {
              Bezier.Avatar(
                size: .size24,
                statusType: .lock,
                applyRadius: false
              ) {
                Text(emoji)
              }
            },
            center: {
              Text(chatName)
                .applyBezierFontStyle(.normal14)
            }
          )
          .padding(.horizontal, 20)
        }
      }
    }
  }
  .frame(maxWidth: .infinity, maxHeight: .infinity)
}
