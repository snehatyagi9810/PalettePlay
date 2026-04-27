//
//  ColorCircle.swift
//  PalettePlay
//
//  Created by Sneha Tyagi on 27/04/26.
//

import SwiftUI

struct ColorCircle: View {
  let rgb: RGB
  let size: CGFloat

  var body: some View {
    ZStack {
      Circle()
        .fill(Color.element)
        .northWestShadow()
      Circle()
        .fill(Color(red: rgb.red, green: rgb.green, blue: rgb.blue))
        .padding(20)
    }
    .frame(width: size, height: size)
  }
}

struct ColorCircle_Previews: PreviewProvider {
  static var previews: some View {
    ZStack {
        Color.element
      ColorCircle(rgb: RGB(), size: 200)
    }
    .frame(width: 300, height: 300)
    .previewLayout(.sizeThatFits)
  }
}
