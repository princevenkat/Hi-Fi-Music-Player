#pragma once

#include <cstdint>

namespace hifi::core {

/// Portable audio stream configuration requested by the engine.
struct EngineConfig {
    int32_t sampleRateHz = 0;
    int32_t channelCount = 2;
    int32_t framesPerBurst = 0;
};

}  // namespace hifi::core
