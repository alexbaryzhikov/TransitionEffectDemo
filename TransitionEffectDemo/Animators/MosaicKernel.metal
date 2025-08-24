//
//  MosaicKernel.metal
//  TransitionEffectDemo
//
//  Created by Aleksei Baryzhikov on 23.08.25.
//

#include <CoreImage/CoreImage.h>

extern "C" {
    namespace coreimage {
        float4 mosaicKernel(sampler image, sampler targetImage, float pieceSize, constant bool* mask) {
            float2 coord = image.coord() * image.size();
            float2 maskCoord = ceil(coord / pieceSize);
            float rowSize = ceil(image.size().x / pieceSize);
            int index = static_cast<int>(maskCoord.y * rowSize + maskCoord.x);
            return  mask[index] ? targetImage.sample(image.coord()) : image.sample(image.coord());
        }
    }
}
