//
//  UIVIew+Snapshot.swift
//  TransitionEffectDemo
//
//  Created by Aleksei Baryzhikov on 23.08.25.
//

import UIKit

extension UIView {
    func snapshot(afterScreenUpdates: Bool = true) -> UIImage? {
        let renderer = UIGraphicsImageRenderer(bounds: bounds)
        return renderer.image { _ in
            drawHierarchy(in: bounds, afterScreenUpdates: afterScreenUpdates)
        }
    }
}
