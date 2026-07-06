/*題目說明

## Lab7: Serial Data Access Module (SDAM) (Verilog)

* **Please modeling an Serial Data Access Module**
* **Specifications**
* **Module name**: SDAM
* **Input pins**: scl, sda, reset_n
* **Output pins**: dvalid, dout[15:0], avalid, aout[7:0]
* **Symbol view**: Testbench 與 SDAM 之間透過 reset_n, scl, sda, avalid, aout[7:0], dvalid, dout[15:0] 連接)

---

### 詳細說明

1. 切換工作目錄到 **SDAM** 資料夾，這資料夾內包含已完成的測試檔 **testbench.v** 及設計檔 **SDAM.v**。在這個 lab 中，您必須撰寫設計檔 **SDAM.v** 的內容，並使用 testbench 模組去測試 SDAM 模組的功能是否正常。
```bash
unix% cd SDAM

```

2. 本電路為一序列資料輸入存取電路，如 Symbol view 所式。其中 **scl** 為序列時脈輸入訊號，**sda** 為序列資料輸入訊號。**dvalid** 及 **dout** 為並列資料輸出訊號，**avalid** 及 **aout** 為並列位址輸出訊號。
3. **reset_n** 為 **Low active**，表示當 `reset_n`（原文誤植為 reser_n）為 0 時啟動。
4. 動作上，測試電路 **Testbench** 會利用 **scl** 和 **sda** 將序列資料入到 **SDAM**。SDAM 需依照時序圖說明依序接收序列資料及位址；並在收到序列資料及位址後將之轉成並列資料輸出（利用 **dvalid** 及 **dout**）及並列位址輸出（**avalid** 及 **aout**）。時序說明如下：
* **T1**: 一開始 Testbench 將 sda 設為 1，此時系統為閒置的狀態。
* **T2**: 當時脈正緣時，Testbench 將 sda 設為 0 表示指令觸發，SDAM 開始執行指令動作。
* **T3**: 由 sda 位準為 1 或 0 來指示要進行何種動作。1 表示進行寫入資料；0 表示進行讀取資料。本題只會出現 1。
* **T4-T5**: 這段時間共有 **8 個時脈週期**，Testbench 依序將位址利用 sda 由 **LSB** 開始送出。
* **T6-T7**: 這段時間共有 **16 個時脈週期**，Testbench 依序將資料利用 sda 由 **LSB** 開始送出。
* **T8**: 接下來，Testbench 再次將 sda 設為 1，表示 Testbench 系統再次回到閒置的狀態。等同 T1 時間點。
* **T9**: 當時脈正緣時，Testbench 將 sda 設為 0 表示指令觸發，SDAM 開始執行下一筆指令動作。等同 T2 時間點。
* 於 **T8** 時間點之後，SDAM 須將 **avalid** 及 **dvalid** 設為 1 表示此時輸出的 **aout** 及 **dout** 為有效輸出，且 **avalid** 和 **dvalid** 僅可以持續一個 scl 週期。Testbench 偵測到這筆輸出後，會立刻進行結果比對，之後才會有下一筆資料輸入。若 avalid 或 dvalid 沒有設定為 1，則 testbench 將會進行等待動作，電路將不會下下一筆輸入。


5. 本題將自動比對，請檢查您的結果並視情況修正。

*/

module SDAM( reset_n, scl, sda, avalid, aout, dvalid, dout);
input reset_n;
input scl;  
input sda;

output	avalid, dvalid;
output	[7:0]	aout;
output	[15:0]	dout;

reg avalid, dvalid;
reg active;
reg [4:0] cnt;

reg [7:0] addr_reg, aout;
reg [15:0] data_reg, dout;

parameter IDLE = 2'b00;
parameter WORK = 2'b01;
parameter DONE = 2'b10;

reg [1:0] current_state, next_state;




// ===== Coding your RTL below here ================================= 


always @ (posedge scl or negedge reset_n) begin 
    if (!reset_n) current_state <= IDLE;
    else current_state <= next_state;
end

always @ (posedge scl or negedge reset_n) begin 
    if (!reset_n) begin
        cnt <= 5'd0;
        addr_reg <= 8'd0;
        data_reg <= 16'd0;
        avalid <= 1'b0;
        dvalid <= 1'b0;
        aout <= 8'd0;
        dout <= 16'd0;
    end else begin
        case (current_state)
            IDLE: begin
                cnt <= 5'd0;
                avalid <= 1'b0;
                dvalid <= 1'b0;
            end
            WORK: begin
                cnt <= cnt + 5'd1;
                if (cnt >= 5'd1 && cnt <= 5'd8) begin
                    addr_reg <= {sda, addr_reg[7:1]};
                end else if (cnt >= 5'd9 && cnt <= 5'd24) begin
                    data_reg <= {sda, data_reg[15:1]};
                end
            end
            DONE: begin
                aout <= addr_reg;
                dout <= data_reg;
                avalid <= 1'b1;
                dvalid <= 1'b1;
            end
            default: begin
                cnt <= 5'd0;
                avalid <= 1'b0;
                dvalid <= 1'b0;
            end
        endcase
    end
end

always @(*) begin
    case (current_state)
        IDLE: begin
            if (sda == 1'b0) next_state = WORK;
            else next_state = IDLE;
        end
        WORK: begin
            if (cnt == 5'd24) next_state = DONE;
            else next_state = WORK;
        end
        DONE: begin
            next_state = IDLE;
        end
        default: next_state = IDLE;
    endcase
end






endmodule
