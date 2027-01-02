Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798866396;
	b=FKZschV/4iqyBAzrnZPEYOd6OeVVUyKArdSPE9KojTCKNlAK2iwlu/37PgdFpx4j+rxN
	 V2oS0JhWEoMmCZXehmuUBsqzgo/EhuoKF6VZqgavoQvEVaNtsOAwp3i0dms6qNHX1AvzE
	 /B/4YQYA5kLVVkHeyWqHkeT+kB3a0UQdplTkxV5PVmo4J6lSo7X++yyHSR35Tc55Siko/
	 CXHgutpcw3536SdHVqcpFX0M28sg7gp4K23Powcs4qiH3v6hdbOTLHX4ZB4488TsvdSbq
	 OsQ4hWW9Aae6STP2QfxncvxpEqPzhih5KClql1zKsl3mM2EFRjdCvvRvAHa8JxcbBVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866396;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ovGpeDWxSCVOAcTR9eqzmQ1iOV5a6MXEInSRSUdXrGQ=;
	b=ho4Cajbr/myZG/EJuxtDkaR4dq/yabdFg7Rhl7fOhMbeMAXLR2ah19hBpER9iHZatzLJ
	 K/yfvRoCWFhik1sgegQHB97WyFIjELPRMvRa2ISJS29a1tzQCxbLO9I0NzWfvVrlBvReM
	 ptj1W3q8pOwz0QGjH+gJDqjxS96HedwF5FZvGPuDC3Evsk7xoE4MUZvBqIwK0JYyjwjEZ
	 vbi3UrgX78ZY58z9dtzTNgEFbp7kDJRjaar18xz2jpNvMCZqRQqF157p89DiCvEmFRuzH
	 gETWwt/UzJvVPb4eIVWusArn65BUMNmwcVzGTAe1y5ZyHVpPrdstyKm1IMrwy1ycQRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7wRciYb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74868606A687;
	Sat,  2 Jan 2027 05:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7wRciYb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798866396;
	b=Yhw81TnWsCpW8bsDnFvAK6K3X9qzR4LmulFEwBpNaniPk4Y+FOJ1UghsmNOjF38Gneml
	 3ajpVQvOT5Zd08Tam1rnMAAxQAFunFgk/t6+xB8dyMwu/xV5Xidgl6cNHF7yZcYa/mbjH
	 ayZrtdP1ZbVLgCm8jZFimnb6LNqrI4kbkftujgGi+L7YbbzmAEyfKn8diE1LNUSCZagtk
	 Kczy0V8n6bH8rGKi3wdV3vElhfuHlJX/0lEG7vhdBjnaEUEnbvA0wR+WI84kF2wZaBPeg
	 uheJnpksnBI3UOMcX8y0jgk9RR8EWAB9CiJke56DE3dlrsKWzumh7PvWtVCCXuhHG3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798866396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ovGpeDWxSCVOAcTR9eqzmQ1iOV5a6MXEInSRSUdXrGQ=;
	b=VyO/Hr8nnCCat9YTXLdsGmtpnN5iVa98ysvXhMYX/Up+Q9Tc4NKHwtjcweZn5ikakY62
	 ZQA9vdHkj68JO7+dzJaySI4C9mimlxLXl96z6rGc9ekfLuJxxwhCLyTAx9EJG16cdvU5V
	 i1NmX4Vi0UvvbcrdWso9tfHL5m9m8KADDmfcGkM5JyHWjpTjS2GGtHtH+5Kr372nOREv3
	 KjRKRgxknZ9PDE/ME9y7DpU996OHdf2G3laOKsxCiwmYqc+stA6hBaFphcR9WBgoSUfK1
	 lCA+oLyEuJvzOiKPefiD2sHj+D7/mBG1ikL5k+dmXbnB6jFhu2k13GqQq9Jjlr2VlWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7F0221F000CA;
	Sat,  2 Jan 2027 05:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798866396;
	bh=ovGpeDWxSCVOAcTR9eqzmQ1iOV5a6MXEInSRSUdXrGQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z7wRciYbv3UBogu+88uGbCsMEASjyz9Ykg/QPkBVv/9oZHF/y7ZYhi/IvNMH4kfpe
	 z/oEOp5rpNtTgImIW98XtDtNNNq3NUSBEjQc7l6zwFa9e8Da27hySgVqJsJGrLWIJq
	 vW4Y7t6D8+0PGg7cMspNslQ5IcGR/hkvOPjISxnm3iUwPVrgHiKeOjDadLilUJ+ux3
	 a+gIYtRGUudMkPaLhoNr92blVsDl3ep+XBhb7Kl6o+CcbH6HKWNu3hjnuBjxT29v5Q
	 5eIY1yJ9uAQxPxZBpCsFFvl/rh07VjgLgaBWVX2AQAZh2q8HZA24NchUB5lehUh9G6
	 0inRFX9FW7O7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 087A55947A;
	Sat,  2 Jan 2027 05:06:35 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 23:06:34 -0600
Subject: [PATCH v4 1/4] media: venus: core: reserve full CP IOVA region
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-venus-hfi3xx-v4-1-b5321827f598@gmail.com>
References: <20270101-venus-hfi3xx-v4-0-b5321827f598@gmail.com>
In-Reply-To: <20270101-venus-hfi3xx-v4-0-b5321827f598@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Stanimir Varbanov <stanimir.varbanov@linaro.org>, 
 Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>, 
 Alexandre Courbot <acourbot@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Mauro Carvalho Chehab <mchehab+samsung@kernel.org>, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798866394; l=2373;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=FmO4if5K8+0AJZns6iWYj7SQj81F7Fu6nf1wULKa+hE=;
 b=TQ97jm4dj0qm8m8NP1Y9ql7HGoGJUoDL4/+XTtOzKcTXGmfYvzEJHBydx0MlDH+PCSq4fYL3V
 rjOvQR1VzZDCNXTe79k/+S/KRr6JTNUA+2AUTaaL7EWACSaf+i9jWpY
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

core->res->cp_size exceeds VENUS_NP_RESERVE_IOVA_SIZE (0x25800000) on
both HFI 3xx (sdm660_res: 0x79000000) and HFI 4xx (sdm845_res_v2,
sc7180_res, and qcm2290_res: 0x70800000). Because venus_boot() protects
cp_size via qcom_scm_mem_protect_video_var() when core->use_tz and
res->cp_size are set, leaving the upper part of cp_size unreserved
allows non-pixel DMA allocations to land in the TrustZone-protected
range and trigger SMMU faults.

Reserve max_t(unsigned long, core->res->cp_size,
VENUS_NP_RESERVE_IOVA_SIZE) only when no video-firmware child node is
present (matching venus_firmware_init(), which sets core->use_tz in that
case). Non-TZ platforms such as sc7180-trogdor keep the existing
VENUS_NP_RESERVE_IOVA_SIZE reservation without losing 1200 MiB of
usable IOVA space. Resource tables with cp_size equal to 0 or
VENUS_NP_RESERVE_IOVA_SIZE are unchanged.

Tested on Motorola Moto X4 (XT1900-1, SDM630 / Venus 4.4 /
VIDEO.VE.4.4-00060).

Fixes: 953439251b59 ("media: venus: Fix iova allocation from restrict region")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/platform/qcom/venus/core.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ad10d9746d1d..8b748d923197 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -430,7 +430,9 @@ static int venus_reserve_iova_region(struct device *dev, struct dma_iova_state *
 
 static int venus_probe(struct platform_device *pdev)
 {
+	unsigned long iova_size = VENUS_NP_RESERVE_IOVA_SIZE;
 	struct device *dev = &pdev->dev;
+	struct device_node *fw_np;
 	struct venus_core *core;
 	int ret;
 
@@ -472,8 +474,14 @@ static int venus_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	ret = venus_reserve_iova_region(dev, &core->iova_state, VENUS_NP_RESERVE_IOVA_START,
-					VENUS_NP_RESERVE_IOVA_SIZE);
+	fw_np = of_get_child_by_name(dev->of_node, "video-firmware");
+	if (!fw_np)
+		iova_size = max_t(unsigned long, core->res->cp_size,
+				  VENUS_NP_RESERVE_IOVA_SIZE);
+	of_node_put(fw_np);
+
+	ret = venus_reserve_iova_region(dev, &core->iova_state,
+					VENUS_NP_RESERVE_IOVA_START, iova_size);
 	if (ret)
 		goto err_core_put;
 

-- 
2.53.0


