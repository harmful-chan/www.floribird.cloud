# Flori Cloud 官网静态 MVP

目录结构符合 PRD 约束：

- `src/index.html`：官网首版静态页面

## 本地预览

```bash
cd src
python3 -m http.server 8080
```

访问：

```text
http://localhost:8080
```

## 腾讯云 Serverless Website

将 `src` 目录作为静态网站内容目录上传/部署即可。

## 后续建议

- 将表单提交接入腾讯云云函数
- 表单通知企业微信 / 飞书 / 钉钉
- 拆分为多页面：首页、产品能力、解决方案、价格、合作伙伴、博客、文档
- 增加真实控制台截图
