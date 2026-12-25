#include "android/oboe_output_scaffold.h"

#include <oboe/Oboe.h>

namespace hifi::android_audio {

hifi::core::EngineStatusSnapshot queryOboeScaffoldStatus() noexcept {
    hifi::core::EngineStatusSnapshot snapshot;
    snapshot.state = hifi::core::EngineLifecycleState::Ready;
    snapshot.oboeLinked = true;
    snapshot.aaudioSupported = oboe::AudioStreamBuilder::isAAudioSupported();
    snapshot.oboeVersionMajor = OBOE_VERSION_MAJOR;
    snapshot.oboeVersionMinor = OBOE_VERSION_MINOR;
    snapshot.oboeVersionPatch = OBOE_VERSION_PATCH;
    return snapshot;
}

}  // namespace hifi::android_audio
