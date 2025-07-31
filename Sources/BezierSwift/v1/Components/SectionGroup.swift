//
//  SectionGroup.swift
//  BezierSwift
//
//  Created by woody on 7/30/25.
//

import SwiftUI

extension Bezier {
  public struct SectionGroup<Header: View, Content: View, Footer: View>: View {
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
      type: SectionType = .solid,
      @ViewBuilder content: () -> Content
    ) where Header == EmptyView, Footer == EmptyView {
      self.sectionType = type
      self.header = nil
      self.content = content()
      self.footer = nil
    }
    
    public init(
      type: SectionType = .solid,
      @ViewBuilder header: () -> Header? = { nil },
      @ViewBuilder content: () -> Content,
      @ViewBuilder footer: () -> Footer? = { nil }
    ) {
      self.sectionType = type
      self.header = header()
      self.content = content()
      self.footer = footer()
    }
    
    @ViewBuilder
    private var sectionDivider: some View {
      SemanticColor.bgBlackLight.color
        .frame(height: 1)
    }
    
    public var body: some View {
      VStack(spacing: .zero) {
        if let header {
          header
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, self.sectionType.headerFooterHorizontalPadding)
        }
        
        if self.sectionType.shouldShowDivider {
          self.sectionDivider
        }
        
        content
        
        if self.sectionType.shouldShowDivider {
          self.sectionDivider
        }
        
        if let footer {
          footer
            .frame(maxWidth: .infinity, alignment: .leading)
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

}

#Preview {
  Bezier.SectionGroup(type: .card) {
    Text("hi")
  }
  .padding()
  
  Bezier.SectionGroup(
    header: { Bezier.SectionLabel(text: "헤더") },
    content: { Text("Content") },
    footer: { Bezier.SectionLabel(text: "Footer") }
  )
  
  Bezier.SectionGroup {
    VStack(spacing: .zero) {
      Bezier.ListItem(
        size: .small,
        center: {
          Text("앱 버전")
            .applyBezierFontStyle(.normal16)
        },
        right: {
          Image("chevronSmallRight", bundle: .module)
        }
      )
      Bezier.ListItem(
        size: .small,
        center: {
          Text("이용약관")
            .applyBezierFontStyle(.normal16)
        },
        right: {
          Image("chevronSmallRight", bundle: .module)
        }
      )
      Bezier.ListItem(
        size: .small,
        center: {
          Text("개인정보처리방침")
            .applyBezierFontStyle(.normal16)
        },
        right: {
          Image("chevronSmallRight", bundle: .module)
        }
      )
      Bezier.ListItem(
        size: .small,
        center: {
          Text("오픈소스 라이선스")
            .applyBezierFontStyle(.normal16)
        },
        right: {
          Image("chevronSmallRight", bundle: .module)
        }
      )
    }
    .padding(.horizontal, 20)
  }
}
