#pragma once

#include <atomic>
#include <cstddef>
#include <type_traits>
#include <vector>

namespace hifi::core {

/// Lock-free Single-Producer Single-Consumer (SPSC) ring buffer.
/// Capacity must be a power of two. No allocations occur in read/write.
template <typename T>
class SpscRingBuffer {
    static_assert(std::is_trivially_copyable_v<T>,
                  "SpscRingBuffer requires trivially copyable elements.");

public:
    explicit SpscRingBuffer(std::size_t powerOfTwoCapacity)
        : capacity_(powerOfTwoCapacity),
          mask_(powerOfTwoCapacity - 1),
          buffer_(powerOfTwoCapacity) {}

    std::size_t capacity() const noexcept { return capacity_; }

    std::size_t availableToRead() const noexcept {
        const std::size_t write = writeIndex_.load(std::memory_order_acquire);
        const std::size_t read = readIndex_.load(std::memory_order_relaxed);
        return write - read;
    }

    std::size_t availableToWrite() const noexcept {
        const std::size_t write = writeIndex_.load(std::memory_order_relaxed);
        const std::size_t read = readIndex_.load(std::memory_order_acquire);
        return capacity_ - (write - read);
    }

    std::size_t write(const T* data, std::size_t count) noexcept {
        const std::size_t write = writeIndex_.load(std::memory_order_relaxed);
        const std::size_t read = readIndex_.load(std::memory_order_acquire);
        const std::size_t freeSpace = capacity_ - (write - read);
        const std::size_t toWrite = count < freeSpace ? count : freeSpace;

        for (std::size_t i = 0; i < toWrite; ++i) {
            buffer_[(write + i) & mask_] = data[i];
        }

        writeIndex_.store(write + toWrite, std::memory_order_release);
        return toWrite;
    }

    std::size_t read(T* out, std::size_t count) noexcept {
        const std::size_t write = writeIndex_.load(std::memory_order_acquire);
        const std::size_t read = readIndex_.load(std::memory_order_relaxed);
        const std::size_t available = write - read;
        const std::size_t toRead = count < available ? count : available;

        for (std::size_t i = 0; i < toRead; ++i) {
            out[i] = buffer_[(read + i) & mask_];
        }

        readIndex_.store(read + toRead, std::memory_order_release);
        return toRead;
    }

private:
    const std::size_t capacity_;
    const std::size_t mask_;
    std::vector<T> buffer_;
    alignas(64) std::atomic<std::size_t> writeIndex_{0};
    alignas(64) std::atomic<std::size_t> readIndex_{0};
};

}  // namespace hifi::core
