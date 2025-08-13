//
//  RoundedRectangle.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 12/08/25.
//

import Foundation
import SwiftUICore
import UIKit

struct RoundedCornerShape: Shape {
    var radius: CGFloat
    var corners: UIRectCorner

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
