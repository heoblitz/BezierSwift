//
//  BezierBorder.swift
//  BezierSwift
//
//  Created by woody on 7/31/25.
//

import SwiftUI

public enum BezierBorder {
  case inner(SemanticColor, width: CGFloat)
  case outer(SemanticColor, width: CGFloat)
}

extension View {
  public func applyBezierBorder(
    _ border: BezierBorder?,
    type: BezierCornerRadius,
    correction: CGFloat = 0
  ) -> some View {
    return self
      .overlay {
        if let border {
          switch border {
          case .inner(let semanticColor, let width):
            RoundedRectangle(
              cornerRadius: type.rawValue + correction,
              style: .continuous
            )
            .inset(by: -1)
            .strokeBorder(semanticColor.color, lineWidth: width)
          case .outer(let semanticColor, let width):
            RoundedRectangle(
              cornerRadius: type.rawValue + correction,
              style: .continuous
            )
            .inset(by: -width)
            .strokeBorder(semanticColor.color, lineWidth: width)
          }
        }
      }
  }
}
