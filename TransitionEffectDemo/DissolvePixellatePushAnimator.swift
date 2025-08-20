//
//  DissolvePushAnimator.swift
//  TransitionEffectDemo
//
//  Created by Aleksei Baryzhikov on 18.08.25.
//

import UIKit
import simd

class DissolvePixellatePushAnimator: NSObject, UIViewControllerAnimatedTransitioning {

    private var displayLink: CADisplayLink?
    private var startTime: CFTimeInterval = 0.0
    private var duration: CFTimeInterval = 0.5

    private var fromImage: CIImage?
    private var toImage: CIImage?

    private var transitionContext: UIViewControllerContextTransitioning?
    private var filteredImageView: UIImageView?

    func transitionDuration(using transitionContext: (any UIViewControllerContextTransitioning)?) -> TimeInterval {
        return duration
    }

    func animateTransition(using transitionContext: any UIViewControllerContextTransitioning) {
        self.transitionContext = transitionContext

        guard
            let fromView = transitionContext.view(forKey: .from),
            let toView = transitionContext.view(forKey: .to)
        else {
            transitionContext.completeTransition(false)
            return
        }

        let containerView = transitionContext.containerView
        let imageView = UIImageView(frame: containerView.bounds)
        imageView.contentMode = .scaleAspectFill
        filteredImageView = imageView
        containerView.addSubview(toView)
        containerView.addSubview(imageView)

        if let fromCGImage = fromView.snapshot(afterScreenUpdates: false)?.cgImage {
            imageView.image = UIImage(cgImage: fromCGImage)
            fromImage = CIImage(cgImage: fromCGImage)
        }

        startTime = CACurrentMediaTime()
        displayLink = CADisplayLink(target: self, selector: #selector(updateFrame))
        displayLink?.add(to: .main, forMode: .default)
    }

    @objc private func updateFrame() {
        let elapsedTime = CACurrentMediaTime() - startTime
        let time = min(1.0, elapsedTime / duration)

        if time >= 1.0 {
            self.displayLink?.invalidate()
            self.displayLink = nil

            filteredImageView?.removeFromSuperview()

            let transitionWasCancelled = transitionContext?.transitionWasCancelled ?? false
            transitionContext?.completeTransition(!transitionWasCancelled)
        } else {
            if toImage == nil {
                let toView = transitionContext?.view(forKey: .to)
                if let toCGImage = toView?.snapshot(afterScreenUpdates: true)?.cgImage {
                    toImage = CIImage(cgImage: toCGImage)
                }
            }
            guard let fromImage, let toImage else { return }

            if let dissolveImage = dissolveFilterImage(inputImage: fromImage, targetImage: toImage, time: time),
                let pixellateImage = pixellateFilterImage(inputImage: dissolveImage, time: time)
            {
                filteredImageView?.image = UIImage(ciImage: pixellateImage)
            }
        }
    }

    private func dissolveFilterImage(inputImage: CIImage, targetImage: CIImage, time: CFTimeInterval) -> CIImage? {
        let t = simd_smoothstep(0, 1, time)
        let filter = CIFilter(name: "CIDissolveTransition")!
        filter.setValue(inputImage, forKey: kCIInputImageKey)
        filter.setValue(targetImage, forKey: kCIInputTargetImageKey)
        filter.setValue(t, forKey: kCIInputTimeKey)
        return filter.outputImage
    }

    private func pixellateFilterImage(inputImage: CIImage, time: CFTimeInterval) -> CIImage? {
        let t = time * 2 - 1
        let scale = simd_smoothstep(1, 0, fabs(t))
        let filter = CIFilter(name: "CIPixellate")!
        filter.setValue(inputImage, forKey: kCIInputImageKey)
        filter.setValue(scale * 100, forKey: kCIInputScaleKey)
        return filter.outputImage
    }
}

extension UIView {
    func snapshot(afterScreenUpdates: Bool = true) -> UIImage? {
        let renderer = UIGraphicsImageRenderer(bounds: bounds)
        return renderer.image { _ in
            drawHierarchy(in: bounds, afterScreenUpdates: afterScreenUpdates)
        }
    }
}
