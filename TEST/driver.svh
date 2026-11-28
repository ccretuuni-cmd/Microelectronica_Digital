class driver;
  virtual tanh_if.DRV vif;          // apunta a la interfaz física
  mailbox #(transaction) drv2mon;   // aviso al monitor de lo que se envía
  int unsigned gap = 0;             // ciclos de espera tras cada dato

  function new(virtual tanh_if.DRV vif, mailbox #(transaction) drv2mon);
    this.vif     = vif;
    this.drv2mon = drv2mon;
  endfunction

  task run(transaction tr);
    if (tr == null) begin
      $error("[DRV] No transaction handle");
      return;
    end
    $write("[DRV] @%0t: ", $time);  tr.display_info();

    vif.drv_cb.X       <= tr.x;
    vif.drv_cb.EnaData <= 1'b1;
    drv2mon.put(tr);                // el test crea un 'new' por dato, no hace falta copiar
    @(vif.drv_cb);
    vif.drv_cb.EnaData <= 1'b0;     // pulso de exactamente 1 ciclo
    repeat (gap) @(vif.drv_cb);     // hueco hasta el siguiente dato
  endtask
endclass

`endif
