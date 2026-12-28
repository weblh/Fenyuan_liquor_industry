/** H5 浅色 Ant Design 主题（与 PC 深色隔离） */
export const h5AntdTheme = {
  token: {
    colorPrimary: '#13227a',
    colorSuccess: '#52c41a',
    colorWarning: '#faad14',
    colorError: '#ff4d4f',
    colorText: '#1f1f1f',
    colorTextSecondary: '#8c8c8c',
    colorBorder: '#f0f0f0',
    colorBgContainer: '#ffffff',
    colorBgLayout: '#f5f6f8',
    borderRadius: 10,
    fontFamily:
      '-apple-system, BlinkMacSystemFont, "PingFang SC", "Helvetica Neue", "Microsoft YaHei", sans-serif',
    controlHeight: 44,
  },
  components: {
    Button: {
      controlHeight: 44,
      paddingContentHorizontal: 16,
    },
    Input: {
      controlHeight: 44,
    },
    Select: {
      controlHeight: 44,
    },
  },
}
