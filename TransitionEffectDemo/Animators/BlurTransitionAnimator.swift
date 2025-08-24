//
//  BlurTransitionAnimator.swift
//  TransitionEffectDemo
//
//  Created by Aleksei Baryzhikov on 17.08.25.
//

import UIKit

final class BlurTransitionAnimator: NSObject, UIViewControllerAnimatedTransitioning {

    func transitionDuration(using transitionContext: (any UIViewControllerContextTransitioning)?) -> TimeInterval {
        return 0.5
    }

    func animateTransition(using transitionContext: any UIViewControllerContextTransitioning) {
        guard
            let fromVC = transitionContext.viewController(forKey: .from),
            let toVC = transitionContext.viewController(forKey: .to),
            let fromView = transitionContext.view(forKey: .from),
            let toView = transitionContext.view(forKey: .to)
        else {
            transitionContext.completeTransition(false)
            return
        }

        let containerView = transitionContext.containerView
        containerView.addSubview(toView)

        let fromBlurView = UIVisualEffectView()
        fromBlurView.frame = fromView.bounds
        fromBlurView.effect = nil
        fromView.addSubview(fromBlurView)

        let toBlurView = UIVisualEffectView()
        toBlurView.frame = fromView.bounds
        toBlurView.effect = UIBlurEffect(style: .light)
        toView.addSubview(toBlurView)
        toView.alpha = 0.0

        let duration = transitionDuration(using: transitionContext)

        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseInOut) {
            fromBlurView.effect = UIBlurEffect(style: .light)
            toBlurView.effect = nil
            toView.alpha = 1.0
        } completion: { _ in
            fromBlurView.removeFromSuperview()
            toBlurView.removeFromSuperview()
            let transitionWasCancelled = transitionContext.transitionWasCancelled
            transitionContext.completeTransition(!transitionWasCancelled)
        }
    }
}
