//
//  Alert.swift
//  BezierSwift
//
//  Created by woody on 7/31/25.
//

import SwiftUI

extension Bezier {
  public enum AlertType {
    case alert
    case dot
    case dotGrey

    var length: CGFloat {
      switch self {
      case .alert:
        return 20.f
      case .dot, .dotGrey:
        return 6.f
      }
    }

    var horizontalPadding: CGFloat {
      switch self {
      case .alert:
        return 5.f
      case .dot, .dotGrey:
        return 0.f
      }
    }

    var backgroundColor: SemanticColor {
      switch self {
      case .alert, .dot: return .bgtxtRedNormal
      case .dotGrey: return .bgBlackDarker
      }
    }
  }
  
  public struct Alert: View {
    private let alert: Int
    private let type: AlertType?
  
    public init(
      alert: Int = 0,
      unread: Int = 0,
      showGreyDot: Bool = false
    ) {
      self.alert = alert
      
      if alert > 0 {
        self.type = .alert
      } else if unread > 0 {
        self.type = showGreyDot ? .dotGrey : .dot
      } else {
        self.type = nil
      }
    }
    
    public var body: some View {
      if let type {
        Group {
          switch type {
          case .alert:
            Text(self.alert > 99 ? "+99" : "\(self.alert)")
              .applyBezierFontStyle(.bold12, semanticColor: .bgtxtAbsoluteWhiteDark)
              .padding(.horizontal, type.horizontalPadding)
              .frame(height: type.length)
              
          case .dot, .dotGrey:
            Circle()
              .fill(type.backgroundColor.color)
              .frame(width: type.length, height: type.length)
          }
        }
        .background { type.backgroundColor.color }
        .applyBezierCornerRadius(type: .roundHalf(length: type.length))
      }
    }
  }
}

#Preview {
  VStack {
    Bezier.Alert(alert: 0)

    Bezier.Alert(alert: 3)
    
    Bezier.Alert(alert: 102)

    Bezier.Alert(unread: 1)
    
    Bezier.Alert(unread: 1, showGreyDot: true)
  }
}
