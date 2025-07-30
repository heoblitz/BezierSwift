//
//  BezierSectionGroupV1.swift
//  BezierSwift
//
//  Created by woody on 7/30/25.
//

import SwiftUI

public struct BezierSectionGroupV1<Header: View, Content: View, Footer: View>: View {
  public enum SectionType {
    case card
    case solid

    var headerFooterHorizontalPadding: CGFloat {
      return 10.f
    }

    var sectionVerticalPadding: CGFloat {
      switch self {
      case .card: return 10.f
      case .solid: return 0.f
      }
    }

    var backgroundColor: SemanticColor {
      switch self {
      case .card: return .bgWhiteLow
      case .solid: return .bgTransparent
      }
    }
    
    var bezierElevation: BezierElevation {
      switch self {
      case .card: return .mEv2
      case .solid: return .mEv0
      }
    }
    
    var cornerRadius: BezierCornerRadius {
      switch self {
      case .card: return .round16
      case .solid: return .round0
      }
    }
    
    var shouldShowDivider: Bool {
      switch self {
      case .card: return false
      case .solid: return true
      }
    }
  }
  
  private let sectionType: SectionType
  private let header: Header?
  private let content: Content
  private let footer: Footer?
  
  public init(
    sectionType: SectionType,
    @ViewBuilder content: () -> Content
  ) where Header == EmptyView, Footer == EmptyView {
    self.sectionType = sectionType
    self.header = nil
    self.content = content()
    self.footer = nil
  }
  
  public init(
    sectionType: SectionType,
    @ViewBuilder header: () -> Header? = { nil },
    @ViewBuilder content: () -> Content,
    @ViewBuilder footer: () -> Footer? = { nil }
  ) {
    self.sectionType = sectionType
    self.header = header()
    self.content = content()
    self.footer = footer()
  }
  
  public var body: some View {
    VStack(spacing: .zero) {
      if let header {
        header
          .padding(.horizontal, self.sectionType.headerFooterHorizontalPadding)
      }
      
      if self.sectionType.shouldShowDivider {
        SemanticColor.bgBlackLight.color
          .frame(height: 1)
      }
      
      content
      
      if self.sectionType.shouldShowDivider {
        SemanticColor.bgBlackLight.color
          .frame(height: 1)
      }
      
      if let footer {
        footer
          .padding(.horizontal, self.sectionType.headerFooterHorizontalPadding)
      }
    }
    .frame(maxWidth: .infinity)
    .padding(.vertical, self.sectionType.sectionVerticalPadding)
    .background { self.sectionType.backgroundColor.color }
    .applyBezierCornerRadius(type: self.sectionType.cornerRadius)
    .applyBezierElevation(self.sectionType.bezierElevation)
  }
}

#Preview {
  BezierSectionGroupV1(sectionType: .card) {
    Text("hi")
  }
  .padding()
  
  BezierSectionGroupV1(sectionType: .solid) {
    Text("hi")
  }
}


