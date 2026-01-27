#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 5702
// Optimized logic batch 4563
// Optimized logic batch 7013
// Optimized logic batch 9907
// Optimized logic batch 9599
// Optimized logic batch 5959
// Optimized logic batch 7969
// Optimized logic batch 3347
// Optimized logic batch 7716
// Optimized logic batch 3156
// Optimized logic batch 5633
// Optimized logic batch 4545
// Optimized logic batch 3147
// Optimized logic batch 1343
// Optimized logic batch 2676
// Optimized logic batch 2623
// Optimized logic batch 1974
// Optimized logic batch 5223
// Optimized logic batch 6180
// Optimized logic batch 5050
// Optimized logic batch 6028
// Optimized logic batch 3620
// Optimized logic batch 9549
// Optimized logic batch 6715
// Optimized logic batch 2592
// Optimized logic batch 5787