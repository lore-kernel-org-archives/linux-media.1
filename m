Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979241;
	b=Y9M55G+CqlcXcz/UddIIDY5xqUM95fv6QresHBYZiqgHAzV4U6qOtS7fCkrGr1kLJNCv
	 sldTM/c7Qq4Fjv9M5vFBtR13s/BpL7vwpef1bo0wwUsvwgS9fvWe0pWGayVHhcZJFWq0u
	 GFAald5iOLvIy2SvDHsOKPBObCYjp3EmVSARAbcFaZSrtI6+3S58QXvsP0X/c1eHl0ZS/
	 NZ7eJ04ZiYSIRKFdn5KbygEFVIxNLUr/VCVjKDRcrz8K8oyuqFc5jskoxxeJ6BL+LsAjl
	 KC8QBoxHcXh9FUJdBtZwHkl2/u/YMv9Zi4kP+E4a4nF8zqb2e4by3mraazVP932FgBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979241;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Sy58Jrt6qa2JltdZDPFYvy+52TBRbTvDd6IEjaBsIWI=;
	b=08Ru/vYiSZF2wuOJu7mF8RUjuO+R4GqBN9Y+9UxjZl6vjnMr7WRm1VTMO6TBJ80nQ/EV
	 sk3BDST83NSNwcJk5f2QpJA1+Eu8UFN68fRikMg4kuG+ieha/qcJoDewP6xk5KxHRIgNs
	 SePDOAIkfRtdLQNncf8uqoPnaKe7dho4BjEH6mry4GmoT7n/yiHTm6cGP1qnIo3O2az/Z
	 cus0+c7y0VgML27GAuDJViD3PmhvoRj8X5bMr6hXBg5M2LwRcR31I6do9z0G17EEvhpXC
	 LvW8BuoIGm8JJiheQH+46YdyKlv4/AUTlNEASYUXMnLdn3VijPtGa0KoGd6LGHcUfTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QJQH2+UU;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDA4606A695;
	Fri, 11 Dec 2026 08:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DDA4606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QJQH2+UU
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709520b6c;
	Fri, 11 Dec 2026 16:53:50 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Devarsh Thakkar <devarsht@ti.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: e5010: free the IRQ before releasing m2m_dev
Date: Fri, 11 Dec 2026 16:50:40 +0800
Message-Id: <20261211085041.2060837-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2644f07d403a1kunm0d7deffccde6c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTkNNVkpCSU9NHh8YQkxDGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=QJQH2+UU3jy+l7YWXl8pJIXppE+lvu/ikP3QbmT5x8Lx/QTnL5aX6qbcgcxJT1xIx77L3buOFFRgBuo7p+gAMJrB4Bz9nBUv7sfnBNRvSO6d7QzUJzc3sbSSzdmxNSCoXnPHPXm7Akhmtd6obZ1Zupdy4c5+QKQIUEDUKH+xw8g=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Sy58Jrt6qa2JltdZDPFYvy+52TBRbTvDd6IEjaBsIWI=;
	h=date:mime-version:subject:message-id:from;

e5010_remove() releases the m2m device while the interrupt handler that
probe registered is still installed.  The IRQ is only torn down when the
driver core runs devres_release_all(), after remove() has returned.  An
interrupt that arrives in that window enters e5010_irq(), which reads
e5010->m2m_dev through v4l2_m2m_get_curr_priv(); v4l2_m2m_release() has
already freed that object, so the handler reads freed memory and then
either warns on the NULL curr_ctx or panics in the same handler.

KASAN reports a slab-use-after-free in v4l2_m2m_get_curr_priv(), called
from e5010_irq() when the driver is unbound.  v4l2_m2m_init() from
e5010_probe() is the allocation and v4l2_m2m_release() from
e5010_remove() is the free.  An excerpt is included below the --- line.
It was reproduced on 7.4-rc6 with CONFIG_KASAN=y and
CONFIG_DEBUG_SHIRQ=y.

Free the IRQ before releasing the m2m device: call devm_free_irq() in
e5010_remove() before v4l2_m2m_release().  devm_free_irq() removes the
same IRQ/dev_id pair that devm_request_irq() installed, and free_irq()
waits for a running handler to finish, so no e5010_irq() can run or be
delivered after it returns.  devres_release_all() later finds no matching
devres entry, so the IRQ is not freed twice.  The change is one call in
the remove path and takes no lock that the driver holds at this point.

Fixes: a1e294045885 ("media: imagination: Add E5010 JPEG Encoder driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with a
stub platform device that injects IRQs, and with the remove() window
widened to 1 s.  Unbinding the driver gives the report below in 3 of 3
runs; with this patch applied the same unbind produces no KASAN report
and no warning in 2 of 2 runs.

A reproducer is available privately on request.

[    9.590462] kprobe_widen: [1] widening window after v4l2_m2m_release() by 1000 ms on CPU 0
[    9.697133] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[    9.697181] Read of size 1 at addr ffff88800c10da30 by task e5010_env_kick/80
[    9.697571]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[    9.697642]  e5010_irq+0xa3/0x580 [e5010_jpeg_enc]
[    9.698265] Allocated by task 81:
[    9.698319]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[    9.698360]  e5010_probe+0x203/0x4e0 [e5010_jpeg_enc]
[    9.698586] Freed by task 91:
[    9.698649]  e5010_remove+0x60/0x70 [e5010_jpeg_enc]
[    9.698772]  which belongs to the cache kmalloc-1k of size 1024

 drivers/media/platform/imagination/e5010-jpeg-enc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/imagination/e5010-jpeg-enc.c b/drivers/media/platform/imagination/e5010-jpeg-enc.c
index 09fc94797..dfc3f097a 100644
--- a/drivers/media/platform/imagination/e5010-jpeg-enc.c
+++ b/drivers/media/platform/imagination/e5010-jpeg-enc.c
@@ -1127,6 +1127,7 @@ static void e5010_remove(struct platform_device *pdev)
 
 	pm_runtime_disable(e5010->dev);
 	video_unregister_device(e5010->vdev);
+	devm_free_irq(e5010->dev, platform_get_irq(pdev, 0), e5010);
 	v4l2_m2m_release(e5010->m2m_dev);
 	v4l2_device_unregister(&e5010->v4l2_dev);
 }
-- 
2.43.0
