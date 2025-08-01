//
//  SemanticColor+Extension.swift
//  BezierSwift
//
//  Created by woody on 7/30/25.
//

import SwiftUI

extension SemanticColor {
  private func uiColor(isInverted: Bool = false) -> UIColor {
    UIColor { traitCollection in
      switch traitCollection.userInterfaceStyle {
      case .light, .unspecified:
        return isInverted
        ? self.dark.uiColor
        : self.light.uiColor
      case .dark:
        return isInverted
        ? self.light.uiColor
        : self.dark.uiColor
      @unknown default:
        return isInverted
        ? self.dark.uiColor
        : self.light.uiColor
      }
    }
  }
  
  private func color(isInverted: Bool = false) -> Color {
    Color(uiColor: self.uiColor(isInverted: isInverted))
  }
  
  public var color: Color {
    self.color(isInverted: false)
  }
  
  public var invertedColor: Color {
    self.color(isInverted: true)
  }
}
