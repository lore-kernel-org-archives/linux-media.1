Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083014;
	b=okKLV8hx0qGjV+G8N71+7a8WdrggT6ucpkfZgSq9wcOvQa8XHsMA2XFp0leP62/5iQpF
	 5R3pK6ian9uX5Sn/yMPL5TksATUmulVI3oIQo14ywuHMpi10k5IA76Yd+AigwGhxl4VEv
	 8uSdVsAksHxK1m12OtU83cjHArdbNRvoDca+MA2xUewArL50TSIJo9qN3QkzLd2bCzBTC
	 WZCEdMRfTtLapBnjwevp7pZwWwmL6cvvTGefRjcF1wwYst9oleVz9vmIfALJnNF0rO1q3
	 wCyzMwRYNyohMMXh7Zy1xPRLNAmWmJW2o4HzGn7CAUScCVzXg0PgKozSDVztWxV5+Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083014;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=j64HVh5ecC3nV/M8gdBy3ObiICkMKRSLlPYrHV2kRgg=;
	b=LKNKI5g4ezvu5qdJZMR5ADsViGA6UbvvUEQE1EoqQFTNnPJOqbE7l2HkGN2n/IRJu1kN
	 Hkdja3YM49ksIcv6zEZp6cBPP/qJZLmbsCGD1FHxUOZQe6my9S06wMugcyIm6QuANQwn9
	 wdPzr51TAT74Uzb/6J7P4L/BIVPZ6cLVvX4ZwPElfpStnpbNOMkbKZeWjHYFPewmoFBJf
	 Fowh4Jd7nMyiirIkrO/7bIydPeeyDKTrNZuRTzN1ft9K4e4SyMY0ZiNUfcgvWP6dRTN35
	 njaWH+ZXpJc1TaAMZY3pDL6mEy8kqUJtgaI7fb+hhL+Ckn6oI78TRj+lSG1Nkg1rBlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=h1rZUhw8;
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D6A606A31A
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 13:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=h1rZUhw8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797083009;
	bh=j64HVh5ecC3nV/M8gdBy3ObiICkMKRSLlPYrHV2kRgg=;
	h=From:To:Cc:Subject:Date;
	b=h1rZUhw8oDJwrPdATpaeJN0ccpvRggjFDz+pfz6jX0Ym3YB6XUy5qGpGpIPLs91kt
	 6O2jie2YDamvA5qxf+xn+BfhFtandXYB28743uMvALqruNuU5jlMzInHi15Qat1JA+
	 R7KwPBDVHMYJeScbYO0I08Pzfr6jHLrdQa9ziY7Q=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id ADB2109C; Sat, 12 Dec 2026 21:43:27 +0800
X-QQ-mid: xmsmtpt1797083007tri1aqaj0
Message-ID: <tencent_5D1A641798904EA0280E76118F6DDCC80F06@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznvNBR+SmDQDLkQ4Ckw+p9a7ibmCIWgPlnQzQxeFCtLFbA1+YT/9
	 G7V6uuewQcuLUZKSBXZIgsCSBTwsxsMQLL93rB+m1va+hw7xevxkqorLNbL5C2Y5vmLWB9SuUGYN
	 AT5pw7daML2Gkm9h68CXgli02kHaLr8Vl/FnYSICN1myRnlIuJIueSD/SVjiAzZ1VDAk1+0OIjld
	 xFkjtZ79E8d1+W0MgRT1LMAQSouvcjww/6BQtmxGsghjD/cRLyHG60QdkidppCu6nGPwKbipPnWI
	 iCUTcIqSRABrPvXl9onXPFCC3IpciQfniW+kNkQ/f6Bc3BIby3Gj/Dla5cx8yvSYos+RC/aUREHz
	 p8HOY6DfUwPkA7ZHT7y8en98n0H/cs2KBSha/qj3Ig8gS/F2TgWIzXTK/k0V3iK8nQiFOTmCWZi5
	 LuCnTAE+OT19bqBghENCIsklVarN7bl1i5bMuDGNCBPW2yDJ4aSwEjzXuGTIWufwtrBCjlesj1vs
	 cm9IAMgUK+vI8LC7Immv7H37yhkvXGoJWcABFpNGObOTVpC8nUeL8MgroEMexkF8rTirSJ2eHgfO
	 S1H/lJOqAZNMgOtGWxUA/5ERpymBKWtv1CeeZV9lFXfxdYJ0u2IBVd/WLk9iXspdQTdZtGcGrUPf
	 O4aHJZpwiXeSl/KgNWbQfhjT3KC8F7diAJRwkgFfZIjZWscX2y8Tvd6cnRmWiqxdTgta1spK35SO
	 DkLzSlH5gJ7qzZmMheRHPWPXWPinoPR1077OV6OM9DoB1Z9km/oWE0f0zTkQ5JL9X2QMa89SId3p
	 sl1eFIPmvMZj5DarNiW75tqIFKALlVH77rpIek69lfYFlYrC2Rqq1DKSOex0IOsYaxMd7nBJ7lIC
	 MyXkslNXk4LpiMaAd0uE4P7PR1SYh7nCsa8OV5Mpt+A7oMcWXohltUwY0xgViARN8EYc377vxd5K
	 qZcepTYth3HeANXjCDyhJRXjxFChmzhKMEy+FCawFKpsleqkF1H4AkxHr6pKUSGm56PbFzeRnRny
	 O0hCeCipUep5HQ1TSYTj9x5RtIoUuTwidfXH8E2tO45E5ABRsGndQG91GWjlCduLyUF76lTXo8Zb
	 c/iM6Lcrezp0f45NNa2kpdfxbneg==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Maxime Ripard <mripard@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>,
	linux-media@vger.kernel.org
Subject: [PATCH] media: cadence: csi2rx: Free IRQ before releasing private state
Date: Sat, 12 Dec 2026 13:43:25 +0000
X-OQ-MSGID: <20261212134325.2515299-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

csi2rx_probe() registers csi2rx_irq_handler with csi2rx as dev_id, but
csi2rx is allocated with kzalloc_obj() and freed by csi2rx_remove()
before the device core runs devres_release_all() to drop that IRQ. An
interrupt arriving in that window makes the handler read csi2rx->base
from freed memory. The probe failure paths reached after the IRQ has
been requested have the same ordering.

An IRQ injected after kfree(csi2rx) in csi2rx_remove() produced this
KASAN report:

  BUG: KASAN: slab-use-after-free in csi2rx_irq_handler+0x36/0x180 [cdns_csi2rx]
  Read of size 8
  Call Trace:
    csi2rx_irq_handler+0x36/0x180 [cdns_csi2rx]
    __handle_irq_event_percpu+0x1a7/0x6c0
    handle_irq_event+0x65/0x100
    handle_simple_irq+0x166/0x1c0
    generic_handle_irq+0x2b/0x40

  Allocated by task 94:
    __kmalloc_cache_noprof+0x2f5/0x740
    csi2rx_probe+0xbc/0x69a [cdns_csi2rx]

  Freed by task 95:
    kfree+0x165/0x700
    csi2rx_remove+0x76/0xc0 [cdns_csi2rx]

Call devm_free_irq() before freeing csi2rx on both remove and probe
failure. This ensures that any in-flight handler has completed before
the private data is freed.

Track whether the IRQ was successfully requested so that the probe
error path only frees it when necessary.

Fixes: 9f2d0da9b8c3 ("media: cadence: csi2rx: Enable csi2rx_err_irq interrupt and add support for VIDIOC_LOG_STATUS")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested on Linux 7.4-rc6 (292ac9b693fa) in QEMU with a synthetic
platform device. With the unmodified driver, injecting the IRQ right
after kfree(csi2rx) in csi2rx_remove() produced the report above in
three runs. The same probe, remove and injection with the fix applied
completed without a KASAN report or oops. Real Cadence hardware and
natural interrupt timing were not tested.

A reproducer is available privately on request.

 drivers/media/platform/cadence/cdns-csi2rx.c |    6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/cadence/cdns-csi2rx.c b/drivers/media/platform/cadence/cdns-csi2rx.c
index de7cce76397a..da128fbbf8a3 100644
--- a/drivers/media/platform/cadence/cdns-csi2rx.c
+++ b/drivers/media/platform/cadence/cdns-csi2rx.c
@@ -939,6 +939,7 @@ static int csi2rx_probe(struct platform_device *pdev)
 	struct csi2rx_priv *csi2rx;
 	unsigned int i;
 	int ret;
+	bool irq_requested = false;
 
 	csi2rx = kzalloc_obj(*csi2rx);
 	if (!csi2rx)
@@ -989,6 +990,7 @@ static int csi2rx_probe(struct platform_device *pdev)
 				"Unable to request interrupt: %d\n", ret);
 			goto err_cleanup;
 		}
+		irq_requested = true;
 	}
 
 	ret = v4l2_subdev_init_finalize(&csi2rx->subdev);
@@ -1015,6 +1017,8 @@ static int csi2rx_probe(struct platform_device *pdev)
 	v4l2_async_nf_unregister(&csi2rx->notifier);
 	v4l2_async_nf_cleanup(&csi2rx->notifier);
 	media_entity_cleanup(&csi2rx->subdev.entity);
+	if (irq_requested)
+		devm_free_irq(csi2rx->dev, csi2rx->error_irq, csi2rx);
 err_free_priv:
 	kfree(csi2rx);
 	return ret;
@@ -1030,6 +1034,8 @@ static void csi2rx_remove(struct platform_device *pdev)
 	v4l2_subdev_cleanup(&csi2rx->subdev);
 	media_entity_cleanup(&csi2rx->subdev.entity);
 	pm_runtime_disable(csi2rx->dev);
+	if (csi2rx->error_irq >= 0)
+		devm_free_irq(csi2rx->dev, csi2rx->error_irq, csi2rx);
 	kfree(csi2rx);
 }
 

