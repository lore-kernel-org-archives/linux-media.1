Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630637;
	b=PFjvMARVVugTnxTSLmHU6i+hIS3ix//a5vmRWM9Vf5PppDALlrUQriyhDdaaSbQODcKP
	 DcouCiLwGQeA5dcUIOl/DBzcWie74rLc7NtSrBDG5992y881vaTvVwM/PPpgvWzqht3a4
	 s8qoQplxveTmmU1Pjd060OAywsS/dEv/ZVcdEw1uddYH7sCIgYSpm5vVk6QEeP7mSFNst
	 YGW8eJ4AGDUbr8ZvBYB9g0kuUo0DIvszAcFXRZ7fTtdWkpn56sarueqTdFce8Y757pPSy
	 234L4mrqTRYB9D7zVGn0Xsc8M2B8xZ1nYE7+f0hrdXhATlLEN7ah5waS8omSiPn2hnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eXnwQvUt6gFBkPaMLIZTcmWg9Xfazv6hcXoZ8x9xtCw=;
	b=VKnz9gcrVJt/nUK2POgpvldjy2fwFX5NBIu25DNL08XQQGqwnO/t8FpgkMR0a8/ZWacS
	 XyM3gDolAiIyN+6MrC0j2Wj4EMFxWZB29cvDYx/680ootNyNRR7bZp1WfQk2u5MRer6eq
	 YzDEwroJD+9rYmFPgSDBPPx5JUIGUA3wOTR+J7vnV/l5RjA8oZlmWOcLhyHfXm2pFdSvG
	 7Hqh2iBKKma94LzJI4SsphYEEm1uSqk2QH63/WjJHDJAQOoudgZLDuURnld3BvJMXkmqM
	 QyWZ0cZxvODslf1Y9IsVV6QGWFciCcUW1Lqa3O1v285+FiI7so9UET6F6RI0dCGJ/0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3MApojd;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8DE60A2631
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8DE60A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3MApojd
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so44203685e9.2
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630636; x=1799235436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXnwQvUt6gFBkPaMLIZTcmWg9Xfazv6hcXoZ8x9xtCw=;
        b=U3MApojdWVyiP7zgmAkDBgUemTrGhjRe54Z2uaQ5drLrKs2Eb//XN5hdVISrsq0YJu
         2xPYdq8KQwzzaA1IGtk8QNmRmk8xxr98DLj3Ei5DP7iB2YoSLGbtEHJwwm6hlshVRFNy
         W5QksN+ExE7KBd6JBOmzAJXyMlaJOWpgG5HAAjcxsLAu91R24qB/HOOgTUBK/RPifVJ8
         c+FqaLv7VaPhIjk7BQx8vp1XafywjK27z4FXTBLKfg9PU/ItlQk9a0YfBcfJ5isweyHr
         UtVqFGUxNijDnr8OruU32rzp7P5L6hfUgE/AqDgDYG1+VQRb5R74xkJ8kzJKj9Os+cmi
         kTWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630636; x=1799235436;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXnwQvUt6gFBkPaMLIZTcmWg9Xfazv6hcXoZ8x9xtCw=;
        b=VNe4Dje8d2WUQj054WsumK8MSYzCiTCmmXPADUoja7IzlPNiGktyCuBSjL6OqODOWk
         Ps3GrhUOJBAnUrEC/XgZXOV3Gqb63CHFin/QRvUSrJEQkhRgj+fi383EeFIR1CEaPdNl
         Ijp66jjRhN2pZe5wf3OQjVYjcMFEMYUfRz6gvjv1iiAgHQHFJZNjxDpjW3FiVTS9vFDY
         f8cKr8ZcFoECPdfebypzlFgZpl+HxG0tC4N4juyzDqu4z+yL7wJyHzVM8BxU+8+W7KHC
         RdGLhPtvWIkgdRMYTFDfg+4TB8FZev/2tdBuGqLk+UF9awqOX4FRs/G8zNWCTVuS2Du6
         F8fA==
X-Gm-Message-State: AB4q+uF9o4njt2nqk1vffWZFOlSMGIPV2cFXLz8yiPumGozfeGFmjCBr
	5d2tmTCsoZoQw7qolSAMDxuyhQ9kWpf4ffBH8vHZ3q6q1aZd+VMW5bcY
X-Gm-Gg: AZFdTZce9mPY1tJDu+cwCmElPx4IQihP3yoTchcjaiD105sv3z3absYgNDJQcO+QnXd
	wNciDQgGc+8kMA/f1eq1qHUjVJwpPyrtkeBCqQ8NtugR+ejrOlgXLzpsO0LsXgfRrYGtJkKp2Vi
	Epl5GCmdm/VmvZFPcgDk/kmBabQUPHz5G3/JbZ2HJtTY76ANlQvymP7Efr2avnuZ1bSvJxwANB4
	dyL9umLQGE9mv8hvjMhgQQEzQCzxKZBG5L0UwMnl48UUHLKG22rmazEJgi0m0lW2ZjEbCyxyiWT
	p70WuQkYfW6DJ/ODqkKJzpGC/JpcgC+aPuOWgJVaICuz6XV1upGfHNFehZsycXhJnsMote4r7/J
	JXfWiYuysXGMjd6GQNL48w4zC+Yh4zxSenGLLSzEu1f+v15FgZ8ATpHE8mq7tBsSVGqm3+eTamg
	+y+/R5DMmytUCAQtM/7M/PXyzmwn/vVdd8EJ1NfXkJ66GsDs8AB1wgghxwSJqlooyqv2Mq/gF7u
	3dzCIKKqOiewXSvPDHfwDOWpbJB1CiBTCoyK+i6CiknayodF6X1mQ0JyBIe9xv29Hj6K5R997bc
	ELD/ocfTwrvFimyeBQmTEezAyivCKiNT3nPXix+7TovWRl2DmQyYRCRjLt1xS4+hEzU5Yyy2w2S
	q5gOf2Tz+VkG56ozlXeUvTCmqFcfkaIrWCSJFNhwSt/RxM5wgyRzy+N6FxEtVPEWTBjZO1+Pk
X-Received: by 2002:a05:600c:a47:b0:4bd:c30a:8d4b with SMTP id 5b1f17b1804b1-4bdcf8e4c44mr424302575e9.33.1798630635485;
        Wed, 30 Dec 2026 03:37:15 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm36901675e9.13.2026.12.30.03.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:15 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rkcif: Guard the shared IRQ handler with runtime PM
Date: Wed, 30 Dec 2026 12:37:14 +0100
Message-ID: <20261230113714.1817191-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On RK3566 the CIF shares its interrupt line with the VICAP IOMMU.
The handler can race with runtime suspend and access the CIF registers
without holding a runtime PM reference. Accessing an unclocked CIF
can hang the bus.

Take a runtime PM reference only if the device is already active.
This keeps the clocks on across both the DVP and MIPI handlers without
waking the CIF for another device's interrupt. Return IRQ_NONE if the
reference cannot be acquired.

Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
Tested on a BigTreeTech CB2 (RK3566) with a TC358743 bridge at
1280x720p60 using the media-next rkcif driver built against Linux 7.4
with local HDMI receiver and RGB888 capture changes.

With temporary counters at IRQ entry, one of 3343 calls observed
RPM_SUSPENDING and failed to acquire a reference. The other 3342
acquired a reference. The run included 30 start/stop cycles of eight
frames each. No call was observed in RPM_SUSPENDED.

I also repeated the test with the shared reset removed from runtime
suspend as proposed in [1]. All 3341 calls acquired a reference in
that run. Both runs completed. The counters establish an overlap with
suspend, but do not identify the cause of the earlier system hang.

[1] https://lore.kernel.org/linux-media/20261112183208.2688580-1-mehdi.djait@linux.intel.com/

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

 drivers/media/platform/rockchip/rkcif/rkcif-dev.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-dev.c b/drivers/media/platform/rockchip/rkcif/rkcif-dev.c
index 2a57587..f98260c 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-dev.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-dev.c
@@ -171,14 +171,21 @@ static const struct v4l2_async_notifier_operations rkcif_notifier_ops = {
 
 static irqreturn_t rkcif_isr(int irq, void *ctx)
 {
+	struct device *dev = ctx;
 	irqreturn_t ret = IRQ_NONE;
 
+	/* The VICAP IOMMU can raise the shared IRQ while CIF is off. */
+	if (pm_runtime_get_if_active(dev) <= 0)
+		return IRQ_NONE;
+
 	if (rkcif_dvp_isr(irq, ctx) == IRQ_HANDLED)
 		ret = IRQ_HANDLED;
 
 	if (rkcif_mipi_isr(irq, ctx) == IRQ_HANDLED)
 		ret = IRQ_HANDLED;
 
+	pm_runtime_put(dev);
+
 	return ret;
 }
 

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
