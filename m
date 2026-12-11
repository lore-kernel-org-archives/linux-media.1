Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980813;
	b=Wi5MONShYI4DTFWha6p23Lwi2AFIUdLkAu7OcYkTmkXJ8GvUv6KsfjNmPR+p2w2LIGM/
	 UzjW5pEy/KIHldq8J1atz8UqIsQyVNvYNG4y7+p6W0eUmCrEpjOv2Rhxf5rRziIUE3II8
	 CX11Z2AGTDqJVxcUfLppCO/d4x1JDlD3v6vfSl5MlH+Z8fL8Ui/xWFJDR5GHAwY0pALjm
	 AgI9tQzN20rZZ+x0YgUKue70MsO5Gkoo6lzSwx6nUaCdx5UQLlQQi0Yr8sSJEyKwxsjJ3
	 bxhqNYfSasALzQbQDJ/BIacCLfmzBfAeMYtSe2hwKhyyfqFejcIu2rPintScrBce1Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980813;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=yNSn0cogn78y+5ylq4m7QFzn84Dc65wjxP538tAwsbk=;
	b=IS4Ssm/RE5WOmxrETo5WvyJgJ+ZueJmVTe3HkBxUe+wziN7RGH4fy+TmI7tIfMjzNq5A
	 5pLslvHn+A1aIEf2up5CyzwQsj1Ilwrvx1sQKRHhj2mTHsIm2kGSjc9kzzkRVchZFvvxL
	 kIbVb4zfwGOAwg83Udvk48nzCeFL0r6GBqwKkroXbe/SBEfLlBZKuDbM8JxKucDummwl2
	 qY0J/OaEw9/LA9VyBRIou9D9v6hLO0ns53ibKqR1LCgo1SwVcVk7dYMKjEVBbg9w5ERlY
	 WhAEvohCJsYpkg/pFZoJGodOizsuk9PGrtMbpCJKDL5+DWH03Cnaq06VdDdUbvZLMiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=PgaUJbaj;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B18606A331;
	Fri, 11 Dec 2026 09:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B18606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=PgaUJbaj
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709659e71;
	Fri, 11 Dec 2026 17:20:08 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rcar-isp: free the core IRQ before removing the core
Date: Fri, 11 Dec 2026 17:20:06 +0800
Message-Id: <20261211092006.2081917-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa264671a8803a1kunm97bf4229cf960
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTk0fVkNJT04fTxhLT0IYSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=PgaUJbajUO4EUYueB7naAWSJUSzG6npejU1uvmAwljwuSQxMK/ENVHzqMv1JKq1CiR3GAG9i994ZNeUYbpUJ3WS+CIFfSRxekJGSAEVW57gQavpQOSI0SSjMAHhpOcFl9IltO2mU3Q6W1oJWSd9+IyIbGybNy3LtPa1DYwBSU8A=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=yNSn0cogn78y+5ylq4m7QFzn84Dc65wjxP538tAwsbk=;
	h=date:mime-version:subject:message-id:from;

risp_remove() destroys the ISP core while its interrupt handler is
still registered.  risp_core_probe_resources() requests risp_core_irq() for
the "core" interrupt with devm_request_irq() and IRQF_SHARED
(core.c:801-806), so the action stays live until devres_release_all() runs
after risp_remove() returns.  The first thing risp_remove() does is call
risp_core_remove(), which frees struct rppx1 through rppx1_destroy()
(core.c:914, rppx1.c:144-148), while risp_core_irq() passes core->rpp to
rppx1_interrupt() without checking it (core.c:690).  The IRQ is neither
disabled nor synchronized in between, and the remove path shares no lock
with the hardirq handler, so a "core" interrupt delivered in that window
runs rppx1_interrupt() on the freed object.

The report below was reproduced on Linux 7.4-rc6 (292ac9b693fa) with the
unmodified rcar-isp module.  A KASAN report in rppx1_interrupt() is
included below.

Fix this by freeing the IRQ before risp_core_remove(), both in
risp_remove() and in the risp_probe() error_core path, and by using
platform_get_irq_byname(pdev, "core") to match the IRQ that probe
requested.  devm_free_irq() drops the action synchronously and removes the
devres entry, so once it returns the handler can no longer reach
core->rpp and devres_release_all() will not free the IRQ a second time.
The driver also supports devices without an ISP core (risp_probe() treats
-ENODEV from risp_core_probe() as valid, csisp.c:693-701); in that case
risp_core_probe_resources() returns before devm_request_irq() and no IRQ
exists, so risp_remove() frees the IRQ only when isp->core.base is set.

Fixes: af1ffd628adf ("media: rcar-isp: Add Renesas R-Car Image Signal Processor driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with a fake R-Car ISP
platform device, CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y.  Without the
patch the KASAN report below reproduces in 3/3 runs on 7.4-rc6; the same
report also reproduces on current mainline (07aa4b02beee).  With the
patch applied it does not appear in 2/2 runs on 7.4-rc6.
A reproducer is available privately on request.

[   10.940934] BUG: KASAN: slab-use-after-free in rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
[   10.940952] Read of size 8 at addr ffff88800c52a008 by task rmmod/91
[   10.940974] Call Trace:
[   10.940977]  <TASK>
[   10.941048]  rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
[   10.941060]  risp_core_irq+0xf4/0x260 [rcar_isp]
[   10.941102]  free_irq+0x34b/0x4c0
[   10.941116]  devres_release_all+0xe7/0x130
[   10.941141]  device_release_driver_internal+0x255/0x2e0
[   10.941156]  __do_sys_delete_module+0x25e/0x3a0
...
[   10.941362] Freed by task 91:
[   10.941378]  kfree+0x31f/0x500
[   10.941381]  risp_core_remove+0x93/0xc0 [rcar_isp]
[   10.941388]  risp_remove+0x32/0x70 [rcar_isp]
[   10.941395]  device_release_driver_internal+0x21b/0x2e0
[   10.941406]  __do_sys_delete_module+0x25e/0x3a0
[   10.941418] The buggy address belongs to the object at ffff88800c52a000
[   10.941418]  which belongs to the cache kmalloc-2k of size 2048
[   10.941421] The buggy address is located 8 bytes inside of
[   10.941421]  freed 2048-byte region [ffff88800c52a000, ffff88800c52a800)

 drivers/media/platform/renesas/rcar-isp/csisp.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/renesas/rcar-isp/csisp.c b/drivers/media/platform/renesas/rcar-isp/csisp.c
index 5d19391bb..ef692e94e 100644
--- a/drivers/media/platform/renesas/rcar-isp/csisp.c
+++ b/drivers/media/platform/renesas/rcar-isp/csisp.c
@@ -714,6 +714,8 @@ static int risp_probe(struct platform_device *pdev)
 	return 0;
 
 error_core:
+	devm_free_irq(&pdev->dev, platform_get_irq_byname(pdev, "core"),
+		      &isp->core);
 	risp_core_remove(&isp->core);
 error_subdev:
 	v4l2_subdev_cleanup(&isp->subdev);
@@ -730,6 +732,9 @@ static void risp_remove(struct platform_device *pdev)
 {
 	struct rcar_isp *isp = platform_get_drvdata(pdev);
 
+	if (isp->core.base)
+		devm_free_irq(&pdev->dev, platform_get_irq_byname(pdev, "core"),
+			      &isp->core);
 	risp_core_remove(&isp->core);
 
 	v4l2_async_nf_unregister(&isp->notifier);

-- 
2.43.0
