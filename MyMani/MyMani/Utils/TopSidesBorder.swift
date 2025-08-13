//
//  TopSidesBorder.swift
//  MyMani
//
//  Created by Richard Fagundes Rodrigues on 12/08/25.
//

import Foundation
import SwiftUICore
import UIKit

struct TopSidesBorder: View {
    var color: Color
    var lineWidth: CGFloat
    var cornerRadius: CGFloat
    
    var body: some View {
        GeometryReader { geo in
            Path { path in
                let w = geo.size.width
                let h = geo.size.height
                let r = cornerRadius

                // canto superior esquerdo arredondado
                path.move(to: CGPoint(x: 0, y: r))
                path.addArc(center: CGPoint(x: r, y: r),
                            radius: r,
                            startAngle: .degrees(180),
                            endAngle: .degrees(270),
                            clockwise: false)

                // topo
                path.addLine(to: CGPoint(x: w - r, y: 0))

                // canto superior direito arredondado
                path.addArc(center: CGPoint(x: w - r, y: r),
                            radius: r,
                            startAngle: .degrees(270),
                            endAngle: .degrees(0),
                            clockwise: false)

                // lateral direita até embaixo
                path.addLine(to: CGPoint(x: w, y: h))

                // lateral esquerda até embaixo
                path.move(to: CGPoint(x: 0, y: r))
                path.addLine(to: CGPoint(x: 0, y: h))
            }
            .stroke(color, lineWidth: lineWidth)
        }
    }
}
