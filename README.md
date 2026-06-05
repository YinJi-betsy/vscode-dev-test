# vscode-dev-test

这是一个用于 Verilog 入门和远程开发测试的小型示例项目。项目当前包含两个流水灯模块，以及一个最小化的顶层模块骨架，可用于熟悉代码编辑、版本提交和基础 HDL 代码结构。

## 文件说明

- `flow-led.v`: 8 位流水灯模块，LED 从低位向高位依次点亮，到最高位后回到最低位。
- `flow-led_mini.v`: 4 位流水灯模块，逻辑与 8 位版本相同，适合更少 LED 引脚的实验板。
- `test.v`: 简单的顶层模块模板，目前只定义了输入 `a` 和输出 `b`，尚未实现具体逻辑。
- `vscode-dev-use`: 原 README 内容，记录了使用 vscode.dev、Remote Repositories 和 `git clone` 管理远程仓库的基本方式。

## 流水灯模块

`flow_led` 和 `flow_led_mini` 都使用时钟计数器控制 LED 移位。复位信号 `rst_n` 为低电平有效，复位后 LED 初始状态分别为：

- `flow_led`: `8'b0000_0001`
- `flow_led_mini`: `4'b0001`

两个模块都提供以下参数：

- `CLK_FREQ`: 输入时钟频率，默认 `50_000_000`，表示 50 MHz。
- `FLOW_HZ`: 流水灯移动频率，默认 `2`，表示每秒移动 2 次。

计数上限由 `CLK_FREQ / FLOW_HZ - 1` 计算得到。实际使用时，应根据开发板时钟频率和期望的流水速度调整这两个参数。

## 使用建议

1. 根据开发板 LED 数量选择 `flow_led` 或 `flow_led_mini`。
2. 在顶层模块中实例化对应流水灯模块，并连接开发板时钟、复位和 LED 引脚。
3. 编写约束文件，将 `clk`、`rst_n` 和 `led` 映射到实际 FPGA 引脚。
4. 使用综合、实现和下载流程在开发板上验证效果。

## 示例实例化

```verilog
flow_led #(
    .CLK_FREQ(50_000_000),
    .FLOW_HZ(2)
) u_flow_led (
    .clk(clk),
    .rst_n(rst_n),
    .led(led)
);
```

