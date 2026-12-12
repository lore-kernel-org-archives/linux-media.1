Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070090;
	b=AM00y84zHs8x0GFvJiiU9kzCGnUZqI8MlciMW22QNJg9lMyF/nYTyaF1voV/xfMziCcH
	 R4QbSqcU9IsCDdLwkwPpsPl60kL2I7z22ONnO1O6cRsg1eGeaJGLfKTuVg7gpV/Lx6oTc
	 88sD/lZpdrkI1GzzQ7R7ZjF+hQulE2p+k77YB0+uM9D3q/TYR2MBTAVo6nNEghS+EFC6U
	 kiH+y07UlSj1ripcmmnxT0zwYqvTBYWqCZS5uGoccfDGTiGlYYPeQXUPhbK9CwPfobfZw
	 +ntYzz+UQ0DZ/lvhNZOaDoADsOLKbu5NuLglZIbpk23+My+bnzkq+iBv3PQdq4divNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070090;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=C45Jj1off7qgOVgRr7iIQZ2Z+JJoLeKzJEYQBfax2dc=;
	b=YRAkzBAjBmPcysebK41W/xN1JWoAlEItGYkpY8G6ERMLBOTxtxbjFxx1HxR5QlTmS87D
	 YisLk9evuHG+fWDy3LBRuu6dog4aBnWD7rhxNkYXpnar7on2WwYTu3qpMPS0RfmOkRpbQ
	 5E5TvIxpzIyhnuTtbdovn1QFGtxGi2eV9Qi5KDgc+IvQNghqo+sy3jksdM2LvXBHBvr2c
	 nrEOezSQELONV1GVkQxPjOw4kEwmuIOxGn8ZZqdf/j5jYdbvq61AIzr8einvCC5Q3v9kP
	 i7+yyJpZRghoZC9HnsnVaa4u2JYLoyaJakQhUzsr6uiZerYZleZJdAsbktRD/PA18Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IXa2a7EH;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC3C606A31A;
	Sat, 12 Dec 2026 10:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IXa2a7EH
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70adfc52d;
	Sat, 12 Dec 2026 18:08:03 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH v2] media: rcar-isp: manage the RPP lifetime with devres
Date: Sat, 12 Dec 2026 18:07:57 +0800
Message-Id: <20261212100757.2779447-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211173654.GD2981378@ragnatech.se>
References: <20261211173654.GD2981378@ragnatech.se>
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
X-HM-Tid: 0aa269b9544303a1kunm5e2467cf1130ce
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCT0seVhkeSBoZH01LQ0sfH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=IXa2a7EHzUXFmNHckuRey7o2riMKScPscllkM5OB6doNv+JQEo2cBmQNrqV+pIvU3LuyVgwsIwlOurNXat6Sc5+iqKYpMTxiE5/5U5rUem68IBOano/4sjgaXCDs06M9tklDwntkTbICVUIyklVefFuOlFUAy9csFvHAWfT4ics=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=C45Jj1off7qgOVgRr7iIQZ2Z+JJoLeKzJEYQBfax2dc=;
	h=date:mime-version:subject:message-id:from;

risp_remove() destroys the ISP core while its interrupt handler is still
registered.  risp_core_probe_resources() requests risp_core_irq() for the
"core" interrupt with devm_request_irq() and IRQF_SHARED, so the action
stays live until devres_release_all() runs after risp_remove() returns.
risp_remove() first calls risp_core_remove(), which frees struct rppx1
through rppx1_destroy(), while risp_core_irq() passes core->rpp to
rppx1_interrupt() without checking it.  An interrupt delivered in that
window, from another device sharing the IRQ line or from the
CONFIG_DEBUG_SHIRQ call in free_irq(), runs rppx1_interrupt() on the
freed object.

Manage the RPP lifetime with devres instead of freeing the devm IRQ by
hand: create core->rpp before requesting the IRQ, register rppx1_destroy()
and put_device() with devm_add_action_or_reset(), then request the IRQ
last.  Devres actions run in reverse order, so free_irq() runs before
rppx1_destroy() and the handler cannot reach the freed RPP.  The manual
rppx1_destroy()/put_device() calls in risp_core_remove() and in the probe
error paths are dropped; devm_add_action_or_reset() also releases them if
probe fails after they have been set up.  The -ENODEV paths for devices
without an ISP core return before any devres action or IRQ is registered.

Fixes: af1ffd628adf ("media: rcar-isp: Add Renesas R-Car Image Signal Processor driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Changes in v2:
- Keep devm_request_irq() and manage the RPP lifetime with devres instead
  of calling devm_free_irq() manually: rppx1_create() now runs before the
  IRQ is requested and rppx1_destroy()/put_device() are registered with
  devm_add_action_or_reset(), so the IRQ action is released before the RPP.
- Drop the manual rppx1_destroy()/put_device() calls from
  risp_core_remove() and the probe error paths.

On the review questions:
- No interrupt was injected: the report is triggered on a plain rmmod by
  CONFIG_DEBUG_SHIRQ invoking the shared handler during free_irq().
  Because the IRQ is registered with IRQF_SHARED, masking the ISP hardware
  interrupt cannot stop another device on the shared line (or DEBUG_SHIRQ)
  from invoking risp_core_irq(), and disable_irq() would mask the line for
  other devices as well.
- The goal is not to remove devm_ for interrupts; the issue was mixing a
  devm-managed IRQ with manual teardown of core->rpp.  v2 keeps
  devm_request_irq() and moves the RPP cleanup into devres so the lifetime
  order is handled automatically.

Test notes:
- QEMU, Linux 7.4.0-rc6, CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y, with a
  fake R-Car ISP platform device and the unmodified rcar-isp driver.
- The report is reproduced by a plain rmmod: when free_irq() releases the
  IRQF_SHARED action, the IRQ core invokes the handler once more, after
  risp_core_remove() has freed core->rpp.  No interrupt is injected.
- Without the patch the report appears in 3 of 3 runs.  With this version
  no KASAN report and no warning appears in 2 of 2 runs; unbind completes
  and the module unloads normally.
- The probe error paths and the -ENODEV path for devices without an ISP
  core have been reviewed; those return before any devres action or IRQ is
  registered.

[   10.940934] BUG: KASAN: slab-use-after-free in rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
[   10.940952] Read of size 8 at addr ffff88800c52a008 by task rmmod/91
[   10.940961] CPU: 0 UID: 0 PID: 91 Comm: rmmod Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy) 
[   10.940974] Call Trace:
[   10.940977]  <TASK>
[   10.941048]  rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
[   10.941060]  risp_core_irq+0xf4/0x260 [rcar_isp]
[   10.941102]  free_irq+0x34b/0x4c0
[   10.941109]  release_nodes+0x55/0x90
[   10.941116]  devres_release_all+0xe7/0x130
[   10.941141]  device_release_driver_internal+0x255/0x2e0

[   10.941240] Allocated by task 82:
[   10.941253]  __kmalloc_cache_noprof+0x235/0x5e0
[   10.941258]  rppx1_create+0x31/0x690 [dct_rpp_x1]
[   10.941269]  risp_core_probe+0x2d8/0x590 [rcar_isp]
[   10.941276]  risp_probe+0x4c4/0x590 [rcar_isp]

[   10.941362] Freed by task 91:
[   10.941378]  kfree+0x31f/0x500
[   10.941381]  risp_core_remove+0x93/0xc0 [rcar_isp]
[   10.941388]  risp_remove+0x32/0x70 [rcar_isp]
[   10.941418]  which belongs to the cache kmalloc-2k of size 2048
[   10.941421]  freed 2048-byte region [ffff88800c52a000, ffff88800c52a800)

 drivers/media/platform/renesas/rcar-isp/core.c |   54 ++++++++++++++++--------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
index 586a5adbe..acf3683c7 100644
--- a/drivers/media/platform/renesas/rcar-isp/core.c
+++ b/drivers/media/platform/renesas/rcar-isp/core.c
@@ -781,12 +781,23 @@ int risp_core_registered(struct rcar_isp_core *core, struct v4l2_subdev *sd)
 	return 0;
 }
 
+static void risp_core_put_vspx(void *data)
+{
+	put_device(data);
+}
+
+static void risp_core_destroy_rpp(void *data)
+{
+	rppx1_destroy(data);
+}
+
 static int risp_core_probe_resources(struct rcar_isp_core *core,
 				     struct platform_device *pdev)
 {
 	struct platform_device *vspx;
 	struct device_node *of_vspx;
 	struct resource *res;
+	int irq;
 	int ret;
 
 	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "core");
@@ -798,15 +809,10 @@ static int risp_core_probe_resources(struct rcar_isp_core *core,
 	if (IS_ERR(core->base))
 		return PTR_ERR(core->base);
 
-	ret = platform_get_irq_byname(pdev, "core");
-	if (ret < 0)
+	irq = platform_get_irq_byname(pdev, "core");
+	if (irq < 0)
 		return -ENODEV;
 
-	ret = devm_request_irq(&pdev->dev, ret, risp_core_irq, IRQF_SHARED,
-			       KBUILD_MODNAME, core);
-	if (ret)
-		return ret;
-
 	core->clk = devm_clk_get(&pdev->dev, "core");
 	if (IS_ERR(core->clk))
 		return -ENODEV;
@@ -853,6 +859,23 @@ static int risp_core_probe_resources(struct rcar_isp_core *core,
 		goto err_put_vspx;
 	}
 
+	ret = devm_add_action_or_reset(&pdev->dev, risp_core_put_vspx,
+				       &vspx->dev);
+	if (ret) {
+		rppx1_destroy(core->rpp);
+		return ret;
+	}
+
+	ret = devm_add_action_or_reset(&pdev->dev, risp_core_destroy_rpp,
+				       core->rpp);
+	if (ret)
+		return ret;
+
+	ret = devm_request_irq(&pdev->dev, irq, risp_core_irq, IRQF_SHARED,
+			       KBUILD_MODNAME, core);
+	if (ret)
+		return ret;
+
 	return 0;
 
 err_put_vspx:
@@ -877,24 +900,19 @@ int risp_core_probe(struct rcar_isp_core *core, struct platform_device *pdev,
 
 	ret = v4l2_device_register(core->dev, &core->v4l2_dev);
 	if (ret)
-		goto err_destroy_rpp;
+		return ret;
 
 	ret = risp_core_create_subdev(core);
-	if (ret)
-		goto err_unregister_v4l2;
+	if (ret) {
+		v4l2_device_unregister(&core->v4l2_dev);
+		return ret;
+	}
 
 	mutex_init(&core->io_lock);
 	spin_lock_init(&core->lock);
 	INIT_LIST_HEAD(&core->risp_jobs);
 
 	return 0;
-
-err_unregister_v4l2:
-	v4l2_device_unregister(&core->v4l2_dev);
-err_destroy_rpp:
-	rppx1_destroy(core->rpp);
-	put_device(core->vspx.dev);
-	return ret;
 }
 
 void risp_core_remove(struct rcar_isp_core *core)
@@ -911,6 +929,4 @@ void risp_core_remove(struct rcar_isp_core *core)
 	v4l2_device_unregister(&core->v4l2_dev);
 
 	mutex_destroy(&core->io_lock);
-	rppx1_destroy(core->rpp);
-	put_device(core->vspx.dev);
 }
-- 
2.34.1
