//
//  MosaicFilter.swift
//  TransitionEffectDemo
//
//  Created by Aleksei Baryzhikov on 23.08.25.
//

import CoreImage
import Metal

final class MosaicFilter: CIFilter {

    @objc dynamic var inputImage: CIImage?
    @objc dynamic var targetImage: CIImage?
    @objc dynamic var time: Float = 0.0
    override var outputImage: CIImage? { makeOutputImage() }

    private let pieceSize: CGFloat
    private let kernel: CIKernel
    private var mask: [UInt8] = []
    private var pieces: [Int] = []

    init(pieceSize: CGFloat = 20.0) {
        self.pieceSize = pieceSize
        self.kernel = Metal.loadKernel(name: "mosaicKernel")
        super.init()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) is not implemented")
    }

    private func makeOutputImage() -> CIImage? {
        guard let inputImage, let targetImage else { return nil }
        updateMask(extent: inputImage.extent)
        return kernel.apply(
            extent: inputImage.extent,
            roiCallback: { index, rect in return rect },
            arguments: [
                inputImage,
                targetImage,
                pieceSize,
                Data(mask),
            ]
        )
    }

    private func updateMask(extent: CGRect) {
        if mask.isEmpty {
            let size = Int(ceil(extent.width / pieceSize) * ceil(extent.height / pieceSize))
            mask = Array(repeating: 0, count: size)
            pieces = Array(0..<size)
        }
        let targetFillCount = Int(ceil(Float(mask.count) * time))
        let currentFillCount = mask.count - pieces.count
        let fillCount = targetFillCount - currentFillCount
        for _ in 0..<fillCount {
            let index = Int.random(in: 0..<pieces.count)
            mask[pieces[index]] = 1
            pieces.swapAt(index, pieces.count - 1)
            pieces.removeLast()
        }
    }
}
