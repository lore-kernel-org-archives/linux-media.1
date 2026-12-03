Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299215;
	b=Fiys/YKR6cEXcUEbLHxQHIpOgEVaTCIefZAKuCHho/MqB7I27mcgjOnxSTABzutzt9QD
	 Gng7J02ChXdWxkg7PtFJtXKVSGvwCjCj2tJhjHX1nTMSTwP7xP0g0efoisafsX7C7PvD4
	 sPIhT7JsHo1YU3tbIsH7hSHLrjRvssS7y1DKSFkIS8aIXkcwR9S5Hyd9zBnaOLe0x4G+f
	 p//Zb6DdTy3flc/0SkrI/7yD2ZutwM16zwYmH+yn6DM4wMvbns17iZtFC+izdi+KU/UwX
	 b9vsRCnXQiptVxrXmA37YWwU0bqXaw820kTDu/s6/sQ7YbEvnFHvu95kGdkYmNxOz6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299215;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=z93XLwFptqEAuhrNPbFvLuDCDLuiTDjn/X9xo4S+Fsw=;
	b=SmgzqdSInHbx1ghcGYRhPRgbl37UVd3hRxy/JYk0MkYrrccO406M1pDR4N4frWwLH4j9
	 qBkElCGftUGcU/HIf0H26vTwQnio0GbxQwkco+6Bgw33VoWvgFtrKEkoyym8gMMm+YwPT
	 eQ2StTfACeWymITzNVtv33wVP+yuQcRDoH3WWSRiOyWuYYZ9jzkPlGQdpPAO7caaq66uF
	 peuF+eENM2GZmGIj6WIikUc0IZqz9KbHkvbgxFMy2y3ouX6kwMIwSk1nplwTIsNyUfhAq
	 PVpbcpmgqOG20ckDNb0P+c6suOMsN1W+cfMMUj2cl//nVcaQhwFrFrobvhheQcOeNAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Okxp6yXp;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C35606A32F
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 12:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C35606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Okxp6yXp
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fbe41cb;
	Thu, 3 Dec 2026 20:00:09 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: maintainers@bluecherrydvr.com,
	ismael@iodev.co.uk,
	mchehab@kernel.org
Cc: ribalda@chromium.org,
	hverkuil@kernel.org,
	linux-media@vger.kernel.org,
	laurent.pinchart@ideasonboard.com,
	sakari.ailus@linux.intel.com
Subject: [PATCH 2/2] media: omap3isp: Fix potential use-after-free of IRQ data
Date: Thu,  3 Dec 2026 20:00:05 +0800
Message-ID: <20261203120005.2319481-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203120005.2319481-1-liguangshuo@mail.sdu.edu.cn>
References: <20261203120005.2319481-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23bc6ba8703a1kunm3d636b225cf9b4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTUsdVk8ZTE5MS0IdSBlOS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Okxp6yXpqfCLqI8/sbwVRDGtphdRVQIszeE/61FW4M+QCe1P65+wBk/hv0HQFy0ONghoBTg25Ba9Chj62qD5/63DUk8MY4NCC5rarRnB4uIMrmGI8Ffbvp2p6iaYSCLkMB0szmFmWMksjih/hU9yYz1+nti0/84daBn8BycpjtI=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=z93XLwFptqEAuhrNPbFvLuDCDLuiTDjn/X9xo4S+Fsw=;
	h=date:mime-version:subject:message-id:from;

The shared ISP IRQ remains registered until devres cleanup, after
remove or probe failure has disabled the clocks and freed isp. The
handler can still be invoked by another device on the shared IRQ.

Manage the IRQ explicitly and release it before module cleanup, clock
shutdown and freeing the ISP state.

Fixes: cf2b4cf661bd ("[media] omap3isp: Use devm_* managed functions")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/media/platform/ti/omap3isp/isp.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/ti/omap3isp/isp.c b/drivers/media/platform/ti/omap3isp/isp.c
index 8214f8ef2da8..4824b586c34c 100644
--- a/drivers/media/platform/ti/omap3isp/isp.c
+++ b/drivers/media/platform/ti/omap3isp/isp.c
@@ -1974,6 +1974,7 @@ static void isp_remove(struct platform_device *pdev)
 	v4l2_async_nf_unregister(&isp->notifier);
 	v4l2_async_nf_cleanup(&isp->notifier);
 	isp_unregister_entities(isp);
+	free_irq(isp->irq_num, isp);
 	isp_cleanup_modules(isp);
 	isp_xclk_cleanup(isp);
 
@@ -2362,8 +2363,7 @@ static int isp_probe(struct platform_device *pdev)
 		goto error_iommu;
 	isp->irq_num = ret;
 
-	if (devm_request_irq(isp->dev, isp->irq_num, isp_isr, IRQF_SHARED,
-			     "OMAP3 ISP", isp)) {
+	if (request_irq(isp->irq_num, isp_isr, IRQF_SHARED, "OMAP3 ISP", isp)) {
 		dev_err(isp->dev, "Unable to request IRQ\n");
 		ret = -EINVAL;
 		goto error_iommu;
@@ -2372,7 +2372,7 @@ static int isp_probe(struct platform_device *pdev)
 	/* Entities */
 	ret = isp_initialize_modules(isp);
 	if (ret < 0)
-		goto error_iommu;
+		goto error_irq;
 
 	ret = isp_register_entities(isp);
 	if (ret < 0)
@@ -2403,7 +2403,11 @@ static int isp_probe(struct platform_device *pdev)
 	v4l2_async_nf_cleanup(&isp->notifier);
 	isp_unregister_entities(isp);
 error_modules:
+	free_irq(isp->irq_num, isp);
 	isp_cleanup_modules(isp);
+	goto error_iommu;
+error_irq:
+	free_irq(isp->irq_num, isp);
 error_iommu:
 	isp_detach_iommu(isp);
 error_isp:
-- 
2.43.0

