//
//  MosaicTransitionAnimator.swift
//  TransitionEffectDemo
//
//  Created by Aleksei Baryzhikov on 23.08.25.
//

import UIKit
import simd

final class MosaicTransitionAnimator: NSObject, UIViewControllerAnimatedTransitioning {
    private let mosaicFilter = MosaicFilter()

    private var displayLink: CADisplayLink?
    private var startTime: CFTimeInterval = 0.0
    private var duration: CFTimeInterval = 1.0

    private var fromImage: CIImage?
    private var toImage: CIImage?

    private var transitionContext: UIViewControllerContextTransitioning?
    private var transitionImageView: UIImageView?

    func transitionDuration(using transitionContext: (any UIViewControllerContextTransitioning)?) -> TimeInterval {
        return duration
    }

    func animateTransition(using transitionContext: any UIViewControllerContextTransitioning) {
        guard
            let fromView = transitionContext.view(forKey: .from),
            let toView = transitionContext.view(forKey: .to)
        else {
            transitionContext.completeTransition(false)
            return
        }

        self.transitionContext = transitionContext

        let containerView = transitionContext.containerView
        let transitionImageView = UIImageView(frame: containerView.bounds)
        transitionImageView.contentMode = .scaleAspectFill
        self.transitionImageView = transitionImageView
        containerView.addSubview(toView)
        containerView.addSubview(transitionImageView)

        if let fromCGImage = fromView.snapshot(afterScreenUpdates: false)?.cgImage {
            transitionImageView.image = UIImage(cgImage: fromCGImage)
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

            transitionImageView?.removeFromSuperview()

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

            if let mosaicImage = mosaicFilterImage(inputImage: fromImage, targetImage: toImage, time: time) {
                transitionImageView?.image = UIImage(ciImage: mosaicImage)
            }
        }
    }

    private func mosaicFilterImage(inputImage: CIImage, targetImage: CIImage, time: Double) -> CIImage? {
        let t = simd_smoothstep(0, 1, time)
        mosaicFilter.inputImage = inputImage
        mosaicFilter.targetImage = targetImage
        mosaicFilter.time = Float(t)
        return mosaicFilter.outputImage
    }
}
