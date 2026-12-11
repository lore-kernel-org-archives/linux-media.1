Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997198;
	b=fXgG74p7XFSkmtUSmt8E90mZLClkzqkBHl0/2T8jK2wYMZmdzsDBppn8GZZLhteYX+Zp
	 mHAj4xQ8WFfpCBpQ/riY0EpGTUzJNBnVGu+ScVzC257xkMTx475Jx+iZNwdF0wpY7dAJl
	 ka8WUrZNWQC40cMRnq2I3X1Z3/opwHRShuFVchg6k51iextzYZRgFrji4D9ImX3Tf75+6
	 saBIGf3gf0+81VOvomhPKQV3X7IaXyivRhQCKZ2l4abVYaXiVzDCEqJRpLcgNKYbJ6uzs
	 xEzjXRiS2vOFF3CwzaSdu/uqoQyAxx7NSo/hhgnEEftVuKBGDOqLrkrdPES5V446KHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997198;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=y2OfpnsD0RnSqSORtlGjgL4gsXy4PZxcjcoGDVuQvNY=;
	b=drGlJ10qFjb71Jh/kTNI+JKtfxDvXVygATXKIJ0HRUAsmmkHPEDjcVUg07c8rPvBjbCF
	 6yClcxfiftc9tJpqr6bp/2hyxwWmxtr8b0/C9i2hWR3+kMyfvUvXjw9v7KlzW8YIXWisA
	 lJqm5besXQbiDWQ/rws2uJZhTSibFM9uic2xyNa5fYgngK51mxmwHhmgL5v+VKYTuaoRB
	 86dOM5gA8JyEDzoAGg00ZNOLigCXzwGnR14RTCXJJZvbXTqAkPhQzQ2/QRzm+mly1o6BF
	 pTxWnhyIGGZ5LoigPzN0L/n5g5H6DyARUU86xVMbno0rIk5LdgsbJaKZrQeepGVTk5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FQhmMih1;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8994D606A31A;
	Fri, 11 Dec 2026 13:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8994D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FQhmMih1
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d77b04;
	Fri, 11 Dec 2026 21:53:10 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Nikita Yushchenko <nikita.yoush@cogentembedded.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rcar-jpu: free the IRQ before releasing m2m_dev
Date: Fri, 11 Dec 2026 21:51:43 +0800
Message-Id: <20261211135143.2257865-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26561139503a1kunmde540b2de028d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0pKVkkeHkxITxpISUxKQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=FQhmMih1N+ttPB3JtNTCea3taOIjRKM7LVj19gBswfYCfW1d81jd/9EzG2CsvqvNhDY+zxzM6yKGLneeQr3mV2O7UCCRyrdzSHfD8wUC1AoaV51ivsPotGsJbTWTWXo7WwGhY2Z8KA+K0sVR1QNs8ezoc8ZWGv1SaFaS/9ZmcV4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=y2OfpnsD0RnSqSORtlGjgL4gsXy4PZxcjcoGDVuQvNY=;
	h=date:mime-version:subject:message-id:from;

jpu_remove() releases the mem2mem device while the interrupt handler is
still registered.  jpu_probe() requests jpu_irq_handler() with
devm_request_irq(), so the handler is only released by
devres_release_all() after jpu_remove() returns, while jpu_remove()
calls v4l2_m2m_release(jpu->m2m_dev) first; that function just kfree()s
the struct v4l2_m2m_dev.  The interrupt is not disabled in between and
the removal path takes no lock shared with the hardirq handler.

An interrupt delivered in that window runs jpu_irq_handler() ->
v4l2_m2m_get_curr_priv(), which locks m2m_dev->job_spinlock and reads
m2m_dev->curr_ctx.  Both accesses hit the freed allocation; the handler
then returns after reading a NULL curr_ctx.

A KASAN report from Linux 7.4-rc6 (292ac9b693fa) is included below, and
the same report reproduces on current mainline (07aa4b02beee) with the
unmodified rcar_jpu module.

Free the IRQ before v4l2_m2m_release().  devm_free_irq() removes the
action registered by probe() and waits for any in-flight handler, so
once it returns the handler can no longer reach m2m_dev.  It also drops
the devres entry, so devres_release_all() will not free the IRQ a
second time.  The arguments mirror probe()'s registration
(&pdev->dev, platform_get_irq(pdev, 0), jpu), and a successful probe
guarantees that the IRQ was requested.

Fixes: 2c42cdbaec56 ("[media] V4L2: platform: Add Renesas R-Car JPEG codec driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
CONFIG_PROVE_LOCKING=y, using a stub platform device that supplies MMIO,
IRQ and clock resources; only the test environment was modified and the
rcar_jpu module under test was unmodified.  In the test environment only,
the remove() window was widened with a kretprobe.  Without the patch the
report reproduces in 3/3 runs on 7.4-rc6 and in 1/1 run on mainline; with
the patch applied it does not appear in 2/2 runs, although the fake
interrupt is still delivered inside the same removal window in every run.
A reproducer is available privately on request.

[    8.911100] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[    8.911120] Read of size 1 at addr ffff88800bbb0230 by task rcarjpu_env_kic/80
[    8.911146] CPU: 1 UID: 0 PID: 80 Comm: rcarjpu_env_kic Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[    8.911179] Call Trace:
[    8.911186]  <IRQ>
[    8.911364]  _raw_spin_lock_irqsave+0x3b/0x60
[    8.911432]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[    8.911477]  jpu_irq_handler+0xc1/0x470 [rcar_jpu]
[    8.911568]  handle_simple_irq+0xda/0x100
...
[    8.912262] Allocated by task 81:
[    8.912329]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[    8.912373]  jpu_probe+0x197/0x810 [rcar_jpu]
...
[    8.912592] Freed by task 91:
[    8.912644]  kfree+0x31f/0x500
[    8.912655]  jpu_remove+0x4b/0x60 [rcar_jpu]
...
[    8.912759] The buggy address belongs to the object at ffff88800bbb0000
[    8.912759]  which belongs to the cache kmalloc-1k of size 1024
[    8.912769] The buggy address is located 560 bytes inside of
[    8.912769]  freed 1024-byte region [ffff88800bbb0000, ffff88800bbb0400)

 drivers/media/platform/renesas/rcar_jpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/renesas/rcar_jpu.c b/drivers/media/platform/renesas/rcar_jpu.c
--- a/drivers/media/platform/renesas/rcar_jpu.c
+++ b/drivers/media/platform/renesas/rcar_jpu.c
@@ -1689,6 +1689,7 @@
 
 	video_unregister_device(&jpu->vfd_decoder);
 	video_unregister_device(&jpu->vfd_encoder);
+	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), jpu);
 	v4l2_m2m_release(jpu->m2m_dev);
 	v4l2_device_unregister(&jpu->v4l2_dev);
 }
-- 
2.43.0
