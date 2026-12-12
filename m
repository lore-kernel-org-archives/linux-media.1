Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067691;
	b=YGD4UBiaw0q6OBmNgIPRc063tDOlUtJJFZe72/IfztpONhcXtcCPIKyaemNUVnMzDGcp
	 78kWHbdMRI+umRorOwp/CwZgsj1iyq75e6U+Jwgou5x0LbX1hsi2ynWP/NLbMr80GiAiy
	 Q2ziQTtWhCddbPx0aSXpC+WFdojb2Esa2nRvTPx4OYabE32T+yXg7eDkj8hf0iF0FRHxt
	 9ub4oFRhJHK7BQfnMYIgq6sa7B+x4H3haAvZ0H3NX7Rqvhy3ILuStRThjFpM8dDkJi/5Z
	 UUwvBCerBkMLw2GU7bJqy3oYeDxZGh84aQiBWeRfFEdh4ALydDgCIqWUKLrV2Qfl8wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067691;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=a9MIqYFe6U3HF3reO/BOnRg2MYVHcx0oF3sd+WYqXR8=;
	b=jwdamUnOSuBs9AJlUif2ZkMR1vzYbYmPHAeco0VHDIVhdj04+EXOBOdmDm/JOKWOpzH2
	 f7/MmX00MWUKiFP6R/oT1GhNPBGfx3evfKLn8UVSJOxBqDM/HvDycfU76wbp5T/l0QsiM
	 OltT0MotKmvoQCFy8DF1SAIm3ADc6uzD/RbveUL66ys1VzCMJvSaA0edwSvCoM/2vcwEl
	 GE+9a6XUpHeWAQ1v1MLJNSJKHrcM4IAYWkDxXlQ2G6LWyKiTjYpwGyS3o1sWfpoRJeNSI
	 b8u6B3eJFcdM/cB7m3RVptDihX2eYY4XnYPu4kBjlNwc7wR1a6X9shO3easCl0o/UEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="ODDaO/N6";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E86606A327;
	Sat, 12 Dec 2026 09:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E86606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ODDaO/N6
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9125d;
	Sat, 12 Dec 2026 17:28:07 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Sean Young <sean@mess.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: ir-hix5hd2: disable the IRQ before removing the device
Date: Sat, 12 Dec 2026 17:28:06 +0800
Message-Id: <20261212092806.2752778-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26994c4ce03a1kunm41233995111075
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQk9CVh8YHUxPTUNNTBlMTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=ODDaO/N6UQ2Tu55pf71+u3pkAQqtxXlw5mlPUoCKMEbBNyV2gxiaNP7rlupkQnBmwmpcRoL4rlTnt6UmxrFYrPNLZQc6KnTD+DjjekFVkhqO2p9XOQKvkdQ/aSnpUkmYX1iIvST3Ges2KkNGy0x7SvIQXUYR9S1NFDIWXidafAg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=a9MIqYFe6U3HF3reO/BOnRg2MYVHcx0oF3sd+WYqXR8=;
	h=date:mime-version:subject:message-id:from;

hix5hd2_ir_remove() tears the device down while its interrupt handler can
still run.  hix5hd2_ir_probe() registers hix5hd2_ir_rx_interrupt() with
devm_request_irq(), so the action is only dropped by devres_release_all(),
which the driver core calls after remove() returns.  remove() itself calls
rc_free_device(), which drops the last reference to struct rc_dev and frees
it.  Until devres_release_all() runs, the handler can still be invoked and
ends in ir_raw_event_handle(priv->rdev) (ir-hix5hd2.c:239), which
dereferences rc_dev->raw and so reads freed memory.

A KASAN report in ir_raw_event_handle is included below.  It was reproduced
on 7.4.0-rc6 with the unmodified driver bound to a fake platform device that
provides the MMIO window, the IRQ and the clock, then unbound while a real
hardirq was delivered in the removal window.  The read is at rc_dev + 0x608,
which is struct rc_dev.raw, and the driver frame is
hix5hd2_ir_rx_interrupt+0x19d, the call to ir_raw_event_handle() at the end
of the ISR.

Fix this by stopping the interrupt first.  At the top of remove(), before
the clock is disabled and before rc_free_device(), disable the IRQ that
probe requested with devm_request_irq(), using the IRQ number probe stored
in priv->irq.  The driver keeps using devm_request_irq(), so the action is
still released by devres_release_all() after remove() returns.
disable_irq() keeps hix5hd2_ir_rx_interrupt() from being invoked in the
meantime and, when it actually disables the line, waits for a handler that
is already running (it calls synchronize_irq() internally), so no handler
can reach ir_raw_event_handle() after rc_free_device() frees struct rc_dev.
No separate synchronize_irq() or free_irq() call is needed, and the change
adds no new locking.

Fixes: dccc0c3ddf8f ("media: rc: fix race between unregister and urb/irq callbacks")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (x86_64, CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y)
with a fake platform device standing in for the HiSilicon IR block.  The
unmodified module was bound, then unbound while a real hardirq was delivered
in the removal window: 4 out of 4 runs report the KASAN splat below.  With
this version applied, the same sequence reports no KASAN report in 1 out of
1 run and the log completes cleanly; the removal window was still widened
with a kretprobe and a fake interrupt was still injected into it, but the
IRQ is disabled so the handler does not run.  A reproducer is available
privately on request.

[    8.828755] BUG: KASAN: slab-use-after-free in ir_raw_event_handle+0x14/0x40
[    8.828775] Read of size 8 at addr ffff88800bbfe608 by task repro/86
[    8.828842]  <IRQ>
[    8.828990]  hix5hd2_ir_rx_interrupt+0x19d/0x290 [ir_hix5hd2]
[    8.829046]  __handle_irq_event_percpu+0x110/0x430
[    8.829067]  handle_irq_event+0x54/0xc0
[    8.829081]  handle_simple_irq+0xda/0x100
[    8.829617] Allocated by task 87:
[    8.829671]  rc_allocate_device+0x2c/0x200
[    8.829681]  hix5hd2_ir_probe+0xed/0x440 [ir_hix5hd2]
[    8.829874] Freed by task 98:
[    8.829925]  kfree+0x31f/0x500
[    8.829961]  rc_free_device+0x68/0x80
[    8.829970]  device_release_driver_internal+0x21b/0x2e0
[    8.829983]  unbind_store+0xac/0xb0

 drivers/media/rc/ir-hix5hd2.c |    3 +++
 1 file changed, 3 insertions(+)
diff --git a/drivers/media/rc/ir-hix5hd2.c b/drivers/media/rc/ir-hix5hd2.c
index f74deb408..d20e08acb 100644
--- a/drivers/media/rc/ir-hix5hd2.c
+++ b/drivers/media/rc/ir-hix5hd2.c
@@ -344,6 +344,9 @@ static void hix5hd2_ir_remove(struct platform_device *pdev)
 {
 	struct hix5hd2_ir_priv *priv = platform_get_drvdata(pdev);
 
+	if (priv->irq > 0)
+		disable_irq(priv->irq);
+
 	clk_disable_unprepare(priv->clock);
 	rc_unregister_device(priv->rdev);
 	rc_free_device(priv->rdev);
-- 
2.43.0
