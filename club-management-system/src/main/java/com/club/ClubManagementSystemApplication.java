package com.club;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 社团管理系统启动类
 * 
 * @author Database Design Team
 * @since 2026-01-25
 */
@SpringBootApplication
@MapperScan("com.club.mapper")
public class ClubManagementSystemApplication {

    public static void main(String[] args) {
        SpringApplication.run(ClubManagementSystemApplication.class, args);
        System.out.println("\n========================================");
        System.out.println("社团管理系统启动成功！");
        System.out.println("访问地址: http://localhost:8080/api");
        System.out.println("Druid监控: http://localhost:8080/api/druid");
        System.out.println("========================================\n");
    }
}
