//
//  Status.swift
//  BezierSwift
//
//  Created by woody on 7/30/25.
//

import SwiftUI

extension Bezier {
  public enum StatusType: CaseIterable {
    case online
    case offline
    case paused
    case lock
    case onlineDoNotDisturb
    case offlineDoNotDisturb
  }
  
  public enum StatusSize {
    case medium, large
    
    var totalSize: CGFloat {
      switch self {
      case .medium: return 12
      case .large: return 20
      }
    }
    
    var padding: CGFloat {
      switch self {
      case .medium: return 2
      case .large: return 3
      }
    }
  }
  
  public struct Status: View {
    let type: StatusType
    let size: StatusSize
    
    public init(type: StatusType, size: StatusSize = .medium) {
      self.type = type
      self.size = size
    }
    
    public var body: some View {
      ZStack {
        Circle()
          .fill(SemanticColor.bgWhiteHigh.color)
          .frame(width: self.size.totalSize, height: self.size.totalSize)
          .overlay {
            Group {
              switch type {
              case .online:
                Circle()
                  .fill(SemanticColor.bgtxtGreenNormal.color)
                
              case .offline:
                Circle()
                  .fill(SemanticColor.bgGreyDark.color)
                
              case .paused:
                AssetImage(.moonFilled)
                  .foregroundColor(SemanticColor.bgtxtYellowNormal.color)
                
              case .lock:
                AssetImage(.lock)
                  .foregroundColor(SemanticColor.txtBlackDarker.color)
                
              case .onlineDoNotDisturb:
                AssetImage(.moonFilled)
                  .foregroundColor(SemanticColor.bgtxtGreenDark.color)
                
              case .offlineDoNotDisturb:
                AssetImage(.moonFilled)
                  .foregroundColor(SemanticColor.bgtxtYellowNormal.color)
              }
            }
            .padding(self.size.padding)
          }
      }
    }
  }
}

#Preview {
  VStack(spacing: 10) {
    Section("Bezier Status") {
      ForEach(Bezier.StatusType.allCases, id: \.self) { statusType in
        HStack {
          Text(String(describing: statusType))
            .font(.caption)
            .frame(minWidth: 120)
          Bezier.Status(type: statusType, size: .large)
          Bezier.Status(type: statusType, size: .medium)
        }
      }
    }
  }
  .frame(maxWidth: .infinity, maxHeight: .infinity)
  .background {
    SemanticColor.bgBlackDark.color
  }
}
