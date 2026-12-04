package com.jufe.campus.constant;

public class RedisConstant {
    /** 菜品缓存 key 前缀，注意保持 dish_ 不变，否则 admin 的 cleanCache("dish_*") 会失效 */
    public static final String DISH_KEY = "dish_";
    /** 菜品缓存互斥锁前缀 */
    public static final String DISH_LOCK_KEY = "dish_lock_";
    /** 缓存过期时间：30 分钟基准 + 0~5 分钟随机抖动（秒） */
    public static final int CACHE_TTL_BASE = 30 * 60;
    public static final int CACHE_TTL_JITTER = 5 * 60;
    /** 锁自动过期（秒）：兜底防持锁线程进程级崩溃、finally 没执行导致死锁 */
    public static final long LOCK_TTL_SECONDS = 3L;
    /** 每次自旋休眠毫秒数 */
    public static final long RETRY_SLEEP_MS = 50L;
    /** 自旋上限：70 次 × 50ms = 3.5 秒，必须 > 锁 TTL(3s)，留出抢锁+查库的余量 */
    public static final int MAX_RETRY = 70;
}