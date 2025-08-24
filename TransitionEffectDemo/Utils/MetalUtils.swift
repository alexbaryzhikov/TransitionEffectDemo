//
//  MetalUtils.swift
//  TransitionEffectDemo
//
//  Created by Aleksei Baryzhikov on 23.08.25.
//

import CoreImage
import Metal

enum Metal {
    static func createDevice() -> MTLDevice {
        guard let device = MTLCreateSystemDefaultDevice() else {
            fatalError("Failed to get the system's default Metal device.")
        }
        return device
    }

    static func loadKernel(name: String) -> CIKernel {
        do {
            guard let libraryURL = Bundle.main.url(forResource: "default", withExtension: "metallib") else {
                fatalError("Failed to find default.metallib in bundle.")
            }
            let data = try Data(contentsOf: libraryURL)
            return try CIKernel(functionName: name, fromMetalLibraryData: data)
        } catch {
            fatalError("Failed to create CIKernel: \(error)")
        }
    }
}
