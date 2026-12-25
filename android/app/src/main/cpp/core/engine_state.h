#pragma once

#include <cstdint>

namespace hifi::core {

/// Playback lifecycle state reported by the native engine.
enum class EngineLifecycleState : int32_t {
    Uninitialized = 0,
    Ready = 1,
    Stopped = 2,
    Error = 3,
};

/// Snapshot of actual native engine capabilities and build metadata.
struct EngineStatusSnapshot {
    EngineLifecycleState state = EngineLifecycleState::Uninitialized;
    bool oboeLinked = false;
    bool aaudioSupported = false;
    int32_t negotiatedSampleRateHz = 0;
    int32_t negotiatedChannelCount = 0;
    int32_t oboeVersionMajor = 0;
    int32_t oboeVersionMinor = 0;
    int32_t oboeVersionPatch = 0;
};

}  // namespace hifi::core
