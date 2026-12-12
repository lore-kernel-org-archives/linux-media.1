Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067582;
	b=PWJAY5aKsIRZFe2/WZ6faMkNojGnXnqpcwwlAq6Q9RpFiV43bi1/qf0TqjwGatspvaUb
	 Rh8IYYAxX7OEIxdKwQgktUSq1C4D/wTehryKNNNTT3qw+yPkQmTxqKPzeLaDiLFiwh7d1
	 BPFxlHHo4pqfhKKUobWxL+fNb0ddkstvOBc24zRCkZ/IN6QUBtzHIC+MIB5hUwXTWSIN+
	 W/ICOoO4LH8mVumnB+IcZ3Ze/iEA2PU2JCtFR6BPSQv3A79205FLos9nBjW37PVnPq6kG
	 +nDP5me/i7y/R3XToTB+srKMyg20zGw4YLhOPlnmuWeNaDzXJnUv3ODSms8rHvbkwmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067582;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=4Nc1+hFTAh843hum3lDstmre9ro4KjEQJcf1qPoyvDU=;
	b=NQ8k3T5kA7OddEoB53OPNbfGCZdRO+9Wf7wxrSO/tHhOyC2n8uqcOqFg952CRSgSBhFO
	 qYlbgOLEjSZuQoTYkK0+5HbfLhet8ZsLXrdGhI0rm2ZS9LLq2NGB2rs9vB+BloGC+JYyh
	 k46B99BtyvbRDdv3hDxqv02YCtXD4Z+paiYy2xPckOjVk4bu6ED98sEeZwYj1551+7X+5
	 68OBtQPc8tgDsnsmKSODylEHjC6J23KhPfs7Kf2seET0fnRwDwVFlfuPsymEYPiTig9R0
	 K70SR2NFmzEYnntdawPsaC19N+WMKGDbOj46fdPCHL7p5q/iUn7xhJqGVR75xy7hayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=g09zUNTs;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5695606A325;
	Sat, 12 Dec 2026 09:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5695606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=g09zUNTs
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8b6c4;
	Sat, 12 Dec 2026 17:26:16 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rkvdec: disable the IRQ before releasing m2m_dev
Date: Sat, 12 Dec 2026 17:26:14 +0800
Message-Id: <20261212092614.2751849-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26993152203a1kunmf8986b9c110ed8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQhhMVkodTUJDShlMSE8dGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=g09zUNTsojjVh6cOgjAI0ustV2q5W1ZaLBMVqbq6NtoeRYwfRLZJeBj/q4chfbRSc6AGO0ZMVJ/DzXUq2frVkvB/QZKKcXIz265aFaNzMIgU6HM99sK0vs6adBq9WqS+CytIiOhe3xHmHHSc4DMPACJxN3sDwaUsMpDbBoSRQ+M=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=4Nc1+hFTAh843hum3lDstmre9ro4KjEQJcf1qPoyvDU=;
	h=date:mime-version:subject:message-id:from;

rkvdec_remove() releases the m2m device while the interrupt handler that
rkvdec_probe() registered is still installed.  rkvdec_v4l2_cleanup() calls
v4l2_m2m_release(), which kfree()s rkvdec->m2m_dev, but the IRQ requested
by probe with devm_request_threaded_irq() is only released by
devres_release_all() after rkvdec_remove() returns.  rkvdec_irq_handler()
calls v4l2_m2m_get_curr_priv(rkvdec->m2m_dev) unconditionally on entry, so
an interrupt delivered in that window locks the job_spinlock of an already
freed struct v4l2_m2m_dev.  With KASAN enabled this is reported as a
slab-use-after-free; without it the access can go unnoticed.

A KASAN report of the use-after-free is included below.  The allocation
comes from v4l2_m2m_init() in rkvdec_probe(), the free from
rkvdec_v4l2_cleanup() in rkvdec_remove(), and the access from the threaded
interrupt handler.  The same report reproduces on Linux 7.4-rc6
(292ac9b693fa) and on current mainline (07aa4b02beee) with the unmodified
rockchip-vdec module.

Stop the handler before the m2m device it uses is released: disable the
IRQ at the beginning of rkvdec_remove(), before cancel_delayed_work_sync()
and rkvdec_v4l2_cleanup().  The driver keeps using
devm_request_threaded_irq(), so the action is still released by
devres_release_all() when the device is detached.  disable_irq() keeps
rkvdec_irq_handler() from being invoked in the meantime, and when it
actually disables the line it synchronizes with a hardirq and threaded
handler that are already running (synchronize_irq() is built in), so no
separate synchronize_irq() call is needed.  v4l2_m2m_release() can then
no longer race with the handler, and no explicit free_irq() is needed.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_DEBUG_SPINLOCK=y and CONFIG_PROVE_LOCKING=y.  Without the patch the
KASAN report reproduces in 3/3 runs on 7.4-rc6 and in 2/2 runs on mainline;
with this version applied the same unbind produces no KASAN report in 1/1
run, while the removal window was still widened with a kretprobe and a fake
interrupt was still injected into it; the IRQ is disabled, so the handler
does not run.  A reproducer is available privately on request.

[   10.907527] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   10.907549] Read of size 1 at addr ffff88800bdf6a30 by task irq/26-rkvdec/85
[   10.907575] CPU: 1 UID: 0 PID: 85 Comm: irq/26-rkvdec Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   10.907609] Call Trace:
[   10.907615]  <TASK>
[   10.907787]  _raw_spin_lock_irqsave+0x3b/0x60
[   10.907853]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   10.907934]  rkvdec_irq_handler+0x21/0x60 [rockchip_vdec]
[   10.907972]  irq_thread_fn+0x40/0xb0
[   10.908000]  irq_thread+0x28a/0x4b0
[   10.908086]  kthread+0x1d7/0x220
[   10.908219]  </TASK>
[   10.908227] Allocated by task 83:
[   10.908282]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   10.908323]  rkvdec_probe+0x47b/0x960 [rockchip_vdec]
[   10.908608] Freed by task 97:
[   10.908659]  kfree+0x31f/0x500
[   10.908670]  rkvdec_remove+0x82/0xd0 [rockchip_vdec]
[   10.908793] The buggy address belongs to the object at ffff88800bdf6800
[   10.908793]  which belongs to the cache kmalloc-1k of size 1024
[   10.908803] The buggy address is located 560 bytes inside of
[   10.908803]  freed 1024-byte region [ffff88800bdf6800, ffff88800bdf6c00)

 drivers/media/platform/rockchip/rkvdec/rkvdec.c |    5 +++++
 1 file changed, 5 insertions(+)
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 5250dd59d..02003df19 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1861,6 +1861,11 @@ static int rkvdec_probe(struct platform_device *pdev)
 static void rkvdec_remove(struct platform_device *pdev)
 {
 	struct rkvdec_dev *rkvdec = platform_get_drvdata(pdev);
+	int irq;
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		disable_irq(irq);
 
 	cancel_delayed_work_sync(&rkvdec->watchdog_work);
 
-- 
2.43.0
