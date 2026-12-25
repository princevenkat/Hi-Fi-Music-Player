#pragma once

#include "core/engine_state.h"

namespace hifi::android_audio {

/// Queries Oboe build linkage and AAudio availability without opening a fake stream.
hifi::core::EngineStatusSnapshot queryOboeScaffoldStatus() noexcept;

}  // namespace hifi::android_audio
