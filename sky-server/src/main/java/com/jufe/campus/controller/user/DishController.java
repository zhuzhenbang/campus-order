package com.jufe.campus.controller.user;

import com.jufe.campus.constant.RedisConstant;
import com.jufe.campus.constant.StatusConstant;
import com.jufe.campus.entity.Dish;
import com.jufe.campus.result.Result;
import com.jufe.campus.service.DishService;
import com.jufe.campus.vo.DishVO;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import java.util.List;
import java.util.Random;
import java.util.UUID;
import java.util.concurrent.TimeUnit;

@RestController("userDishController")
@RequestMapping("/user/dish")
@Slf4j
@Api(tags = "C端-菜品浏览接口")
public class DishController {

    @Autowired
    private DishService dishService;
    @Autowired
    private RedisTemplate redisTemplate;

    /**
     * 根据分类id查询菜品
     *
     * @param categoryId
     * @return
     */
    @GetMapping("/list")
    @ApiOperation("根据分类id查询菜品")
    public Result<List<DishVO>> list(Long categoryId) {

        String key = RedisConstant.DISH_KEY + categoryId;

        // 1) 先查缓存
        List<DishVO> list = (List<DishVO>) redisTemplate.opsForValue().get(key);
        if (list != null && list.size() > 0) {
            return Result.success(list);
        }

        String lockKey = RedisConstant.DISH_LOCK_KEY + categoryId;
        String token = UUID.randomUUID().toString();  // 本线程唯一标识，防止误删别人的锁

        // 2) 自旋：每轮都尝试抢锁（锁过期后被释放，等待线程就能接管），抢到的负责重建缓存
        for (int i = 0; i < RedisConstant.MAX_RETRY; i++) {
            Boolean locked = redisTemplate.opsForValue().setIfAbsent(
                    lockKey, token, RedisConstant.LOCK_TTL_SECONDS, TimeUnit.SECONDS);
            if (Boolean.TRUE.equals(locked)) {
                try {
                    // 双重检查：等待期间可能已被别的线程回填
                    list = (List<DishVO>) redisTemplate.opsForValue().get(key);
                    if (list != null && list.size() > 0) {
                        return Result.success(list);
                    }
                    // 只有持锁线程查库 + 回填
                    Dish dish = new Dish();
                    dish.setCategoryId(categoryId);
                    dish.setStatus(StatusConstant.ENABLE);
                    list = dishService.listWithFlavor(dish);

                    int ttl = RedisConstant.CACHE_TTL_BASE
                            + new Random().nextInt(RedisConstant.CACHE_TTL_JITTER);
                    redisTemplate.opsForValue().set(key, list, ttl, TimeUnit.SECONDS);
                    return Result.success(list);
                } finally {
                    // 只释放「自己持有」的锁：先比对 token，防止锁过期后误删后来者的锁
                    if (token.equals(redisTemplate.opsForValue().get(lockKey))) {
                        redisTemplate.delete(lockKey);
                    }
                }
            }
            // 没抢到锁：睡眠后回到循环重读缓存（不查库、不写缓存）
            try {
                Thread.sleep(RedisConstant.RETRY_SLEEP_MS);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                break;
            }
            list = (List<DishVO>) redisTemplate.opsForValue().get(key);
            if (list != null && list.size() > 0) {
                return Result.success(list);
            }
        }

        // 3) 达到重试上限：返回明确错误让前端提示重试，绝不回源查库、也不静默返回空数据
        log.warn("菜品缓存重建超时，返回降级提示, categoryId={}", categoryId);
        return Result.error("菜品加载中，请稍后重试");
    }

}
