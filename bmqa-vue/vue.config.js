const { defineConfig } = require('@vue/cli-service')

module.exports = defineConfig({
  transpileDependencies: true,
  publicPath: '/docqa/',
  lintOnSave: false,
  devServer: {
    port: 8080,
    proxy: {
      '/api2': {
        target: 'http://127.0.0.1:8099',
        changeOrigin: true,
        pathRewrite: { '^/api2': '' },
        //支持流式 eventstream
        ws: true, // 支持 WebSocket
        onProxyRes: (proxyRes, req, res) => {
          if (proxyRes.headers['content-type'] === 'text/event-stream') {
            // 确保代理不会缓存或修改流式数据
            proxyRes.headers['cache-control'] = 'no-cache, no-store, must-revalidate';
            proxyRes.headers['pragma'] = 'no-cache';
            proxyRes.headers['expires'] = '0';
          }
        }
      }
    }
  }
})

