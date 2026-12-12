Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067687;
	b=aihwXdJnK28HXTiaDn/jx9QoE12LDdjcBqbFZE4+30jFIGpXMYxsLAlAA1UGW6A92puU
	 8jqwxo6WA78bmiAFFdYjgxoHKnsUSGSN7zhHNB1yYuZlmg81EO9ZByZeUrdNW/XZ0qM6S
	 rWLyXoWk/Nq99trGD+l5qUykuzvTpRwG+J1Wy1I9eXOld86iG3FQpNeUbLIq+a/yq0OSI
	 tRkgarywF3K5/R+8PEhdT3j+5F2VozLARt1WJC60+bu/mVMiS32lzqYZwmayWT3UNqwqL
	 fuV2pyxyrrGeUfJABUpvAFZ83xLJSbF0GBf1fnyJ+WW7HdFgdns/wMSl6Cf6yuQdAAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067687;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=aLe6o2i/a5hRPV2b6VpxeqDx5tYtWk9d9hgcGEmGRL4=;
	b=23Q7l+voW5CmySojFYQPGDztoCobTFSzwrRMSiha/Sdeey36KhoNwIttML3kNNrQNmUZ
	 +cIYgiOV+wB4jMmIuS/gH9Lm6UpvvctPnzRr4SefcD5mcDWmR+m8hRE4ly5cJaNYV9CLf
	 1JtO2q2VTjyNCuZ2SzkAFadVFoPWlFZMI3RBSFo8JVBycekOPYd5/ms82CFibtuN+KuzD
	 qraYdBrv3j3VmaNH8n/xHkrD03PSQqgiwFYVN5H4TPabb5yjLIfgvBWYgtrzic3soBS8k
	 PBeXkWkplqf9Kzg9+u19HjAyyF/7iNIUqOBO+sq4F8FuaEA1fagIwJmPlavB/aRsmPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FQBkk68L;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE33606A31A;
	Sat, 12 Dec 2026 09:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FQBkk68L
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad911de;
	Sat, 12 Dec 2026 17:28:02 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: ti-cal: disable the IRQ before destroying the context
Date: Sat, 12 Dec 2026 17:28:01 +0800
Message-Id: <20261212092801.2752760-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26994b16c03a1kunmce5014f8111069
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSUtLVh8eShkfGksaSEgZGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=FQBkk68Le0m1Gfwmqfgpc22PmmL0m5CT+1hkSSBRKQu128QHr4cZjhP5YpJ6Y8BdhKlWlBiVresB3kWvKF/KTdt48ybLz8ctq0juCL3ASk/MMEqkHl68oprmLt1C1leAh0wbdxUFRGgMPAzhYvxQyuqDg+NMkPnfDeFIjwBJJ9s=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=aLe6o2i/a5hRPV2b6VpxeqDx5tYtWk9d9hgcGEmGRL4=;
	h=date:mime-version:subject:message-id:from;

cal_remove() frees the per-context structures with cal_ctx_destroy(),
which kfree()s each struct cal_ctx, while the interrupt handler
registered by devm_request_irq() in cal_probe() is still installed.
The handler's devres entry is only released by devres_release_all()
after cal_remove() returns, and cal_remove() itself never disables or
frees the IRQ.  If an interrupt arrives after the contexts have been
freed, cal_irq() walks cal->ctx[] and cal_irq_handle_wdma() dereferences
the freed context, so the kernel reads a freed slab object.

A KASAN report in cal_irq() is included below.  It was reproduced on
7.4-rc6 with CONFIG_KASAN=y when the platform device is unbound; the
freed field is ctx->v_fmt.fmt.pix.height, and the free stack points at
the cal_ctx_destroy() call in cal_remove().

Store the interrupt number in cal->irq in cal_probe() (the struct field
exists but was never assigned), then disable that IRQ in cal_remove() after
cal_media_unregister() and before the contexts are destroyed.  The driver
keeps using devm_request_irq(), so the action is still released by
devres_release_all() after cal_remove() returns.  disable_irq() keeps
cal_irq() from being invoked in the meantime and, when it actually disables
the line, waits for a handler that is already running (it calls
synchronize_irq() internally), so no separate synchronize_irq() call is
needed.  No cal_irq() call can then reach the contexts after they are freed,
and no explicit free_irq() is needed.  The error path in cal_probe()
destroys the contexts the same way and is reachable only after the IRQ has
been requested, so disable the IRQ there as well, before cal_ctx_destroy().

Fixes: 9e67f24e4d90 ("media: ti-vpe: cal: fix ctx uninitialization")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_DEBUG_LOCK_ALLOC=y, CONFIG_LOCKDEP=y) with a stub platform
device that provides the MMIO windows, the clock, the interrupt and the
OF graph, and raises interrupts from another CPU while the driver is
unbound.  Without this patch 4 of 4 runs report a slab-use-after-free
in cal_irq() with the handler still being invoked after the contexts
were freed; with this version applied 55 interrupts are delivered into
the same teardown window in 1 run and none of them reports a
use-after-free.

The same report reproduces on current mainline (07aa4b02beee).

A reproducer is available privately on request.

[   13.891082] BUG: KASAN: slab-use-after-free in cal_irq+0x2a1/0xc20 [ti_cal]
[   13.891116] Read of size 4 at addr ffff88800c2a897c by task reproducer/82
[   13.891141] CPU: 1 UID: 0 PID: 82 Comm: reproducer Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   13.891173] Call Trace:
[   13.891180]  <IRQ>
[   13.891342]  cal_irq+0x2a1/0xc20 [ti_cal]
[   13.891438]  __handle_irq_event_percpu+0x110/0x430
[   13.891458]  handle_irq_event+0x54/0xc0
[   13.891473]  handle_simple_irq+0xda/0x100
[   13.891502]  irq_work_single+0x94/0x110
[   13.892165] Allocated by task 81:
[   13.892221]  cal_ctx_create+0x2b/0xb0 [ti_cal]
[   13.892246]  cal_probe+0x600/0xa50 [ti_cal]
[   13.892510] Freed by task 91:
[   13.892563]  kfree+0x31f/0x500
[   13.892574]  cal_remove+0x172/0x2a0 [ti_cal]
[   13.892705] The buggy address belongs to the object at ffff88800c2a8000
[   13.892705]  which belongs to the cache kmalloc-4k of size 4096
[   13.892715] The buggy address is located 2428 bytes inside of
             freed 4096-byte region [ffff88800c2a8000, ffff88800c2a9000)

 drivers/media/platform/ti/cal/cal.c |    7 +++++++
 1 file changed, 7 insertions(+)
diff --git a/drivers/media/platform/ti/cal/cal.c b/drivers/media/platform/ti/cal/cal.c
index c3c107373..b1b035185 100644
--- a/drivers/media/platform/ti/cal/cal.c
+++ b/drivers/media/platform/ti/cal/cal.c
@@ -1181,6 +1181,7 @@ static int cal_probe(struct platform_device *pdev)
 		cal->res->name, &cal->res->start, &cal->res->end);
 
 	irq = platform_get_irq(pdev, 0);
+	cal->irq = irq;
 	cal_dbg(1, cal, "got irq# %d\n", irq);
 	ret = devm_request_irq(&pdev->dev, irq, cal_irq, 0, CAL_MODULE_NAME,
 			       cal);
@@ -1264,6 +1265,9 @@ static int cal_probe(struct platform_device *pdev)
 	return 0;
 
 error_context:
+	if (cal->irq > 0)
+		disable_irq(cal->irq);
+
 	for (i = 0; i < cal->num_contexts; i++)
 		cal_ctx_destroy(cal->ctx[i]);
 
@@ -1291,6 +1295,9 @@ static void cal_remove(struct platform_device *pdev)
 
 	cal_media_unregister(cal);
 
+	if (cal->irq > 0)
+		disable_irq(cal->irq);
+
 	for (i = 0; i < cal->data->num_csi2_phy; i++)
 		cal_camerarx_disable(cal->phy[i]);
 
-- 
2.34.1
