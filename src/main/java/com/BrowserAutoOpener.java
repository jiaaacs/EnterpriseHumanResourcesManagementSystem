package com;

import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;

import java.awt.*;
import java.net.URI;

@Component
public class BrowserAutoOpener implements ApplicationRunner {

    // 系统首页的访问地址（根据你的 context path 和端口修改）
    private static final String HOME_PAGE_URL = "http://localhost:8080/EHRMS/dist/index.html#/login";

    @Override
    public void run(ApplicationArguments args) throws Exception {
        // 判断系统是否支持桌面操作
        if (Desktop.isDesktopSupported()) {
            Desktop desktop = Desktop.getDesktop();
            // 打开浏览器访问指定 URL
            desktop.browse(new URI(HOME_PAGE_URL));
        } else {
            // 非桌面环境（如服务器），打印提示信息
            System.out.println("应用已启动，请手动访问：" + HOME_PAGE_URL);
        }
    }
}