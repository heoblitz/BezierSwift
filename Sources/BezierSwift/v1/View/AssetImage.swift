//
//  AssetImage.swift
//  BezierSwift
//
//  Created by woody on 7/30/25.
//

import SwiftUI

struct AssetImage: View {
  private let imageResource: ImageResource
  
  init(_ imageResource: ImageResource) {
    self.imageResource = imageResource
  }
  
  var body: some View {
    Image(self.imageResource)
      .renderingMode(.template)
      .resizable()
      .scaledToFill()
  }
}
