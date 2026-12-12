Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034765;
	b=iHzVz1XcA14klMm1mUXA10oiwZpHYEAXEDdCVG9KIhI8IFRTIyHMlQGTkGjy1hPw0UrZ
	 NZb8b7OCkyJM8kpWgYT7Dam1ABtEPBqoIJXd6lpo08WgX0BkoJdWorHumZKKAKmZF0CZ3
	 lSwVovRxByDSSrfGQ/QEfUbx/m5K+O3dg/iQpOKpmcL79B2yvFCSXERYDiQXuau2Rxc6z
	 5JOE/dPIRK1mAdSPeS7Pa8+LTj/Hy1Tl088ivsiFONwiSD3CU49sFisAjK54YuoubevXB
	 2OsSqbbVi3RymRUsMlBmQ8xpe1jXV4ykv5d2H7cxAxlEHXzYek3wVA6MOQiNGuXNmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034765;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=875xSrP4GDwdMFsUIF0LFhG1EaulRAAjT0P1GQ04xoI=;
	b=KBlYz1ORmeeUZAGUPxfTOkFyIt1PFGSBSFX9c0aovcniAp/B8NRMxxRvbSS5vctZ2WUD
	 qvlMMiaKLAXzH7D3S66t8tp8Kci3WEGPznvhzekFMVOyfISg9lyJFsbL/sM8Y2NbRNL9E
	 gG5TJhVaD90B5Q1USTsjvZHRvBL6e7GrSHhOAvbw7vF2Bqv4fnugnxJ/OsXgoPfrrKrgz
	 N+fkGv0SX/hOYWWZtC4X90G16zGt6RD5VnsRyf6cRgjimL6CkcwMkFax8npb5vpujVXb7
	 k0qajww3EdSoFNSCJypPlQf8NXPzXZoaU23nfrD6Ou8BKeuvXBGFPaRP5i7Pud8TkxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ryangregg.com;
	spf=pass smtp.mailfrom=ryangregg.com;
	dkim=pass header.d=ryangregg.com header.i=@ryangregg.com header.a=rsa-sha256 header.s=fm1 header.b=qB2n2wSj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VoktWxze;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAB4606A31D
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 00:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DAB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ryangregg.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ryangregg.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ryangregg.com header.i=@ryangregg.com header.a=rsa-sha256 header.s=fm1 header.b=qB2n2wSj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VoktWxze
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A2B781400133
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:19:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 19:19:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ryangregg.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797034764; x=
	1797121164; bh=875xSrP4GDwdMFsUIF0LFhG1EaulRAAjT0P1GQ04xoI=; b=q
	B2n2wSjAje00tYoyzKaOxReFd7ZFShehhyrAqq7qy+hWDLfwf91wM6qxoA1dOjDO
	FAa2nTBKP6O3nCREcR+JnvutOnwvND++a2RLKCHPsOxXhX9uSGUy4jffH7FxTK6H
	LBe5zmSahF+21GkSQko/seB8zPXJKkjP80U55qOubi6n51wLF5ChoUCeoZRjX63i
	EvE4If8KP2HCgv0RRGIUD8KBD4VQ+jWf9wqM8ebZMzzVKtOuDhNH7wonWkuHa98B
	VUzOSwVmy44t8Pdin0ziAwp4ScBcndGY+EFeqQHBpGdO3Z4A3Ymmxfey81n7TWaI
	r9mg1n6sG8OoCjkcDMaJg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797034764; x=1797121164; bh=8
	75xSrP4GDwdMFsUIF0LFhG1EaulRAAjT0P1GQ04xoI=; b=VoktWxzeAKsuQIocn
	4hDyR+H4uHaHKcrnAaYlkFVhue3PhfQtiI6FF6OV5gwN49KKPqNO3OpZOfn2mZ0J
	oG1OwTcIhK2ISp5GUH23YfyLQ1O41zLJ3UsAGSkhkuUswJmT/53uLg1MTUlXTgut
	Yy86NtUmGUAAYnvxSJAzar/zb7MP8oPX0zCCM7hKfjH6D7gjyhCaUkYFFTDRJ42v
	kLKTsYb5p7uIgJfSMZ53qu1xOuWH7+3npIO5Vf90E1C8j2OOUYL79R6+h//BIOyc
	LQd0HpmZL5vfpoYp1Gp3DYfeTuo7xtq5c1qdMF71Ws6r9gNdsu+qyHQZ7THGDtVD
	kMRfA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ryangregg.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797034764; d=ryangregg.com;
	mf=PGRldkByeWFuZ3JlZ2cuY29tPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:YODDHh0mIcsoQUAi7sncopRMFySZfnXNeJayPVU+nV0VamE
	aWkPnDLPtaYqdwNv3Tb40F0tl2PnKPzmvnS/l18tpWtPl5UA+U2E4QuxwvgptvNO
	YrPfB8PVJTUsRVRekAQ6TBzLCK4ZSDjHBc3dNVXiLKAf5e88yPhlTcqjnzrMAbcT
	rPKGlbeQlATSQT82VRJuFpDXz2MAsLNRd0hbjUN6O4GA47zf35Ag2lcSvGx+x2/U
	WYjAgGfNzcUmHPN2ZUJJS+EyWI/88DcGhBbYZffa9EH0t3D5BLOTzIbVP0q7wkLh
	00W4kvNaPcizwD/ag5qSmXdAojrXNwcC2Zv8pdQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pTS5AYIi5EfMG89i6qNt/k0WhWcbimhjMS0HbfndxQY=:qqA7WOA7XNHm6vuADiDtzSTjvetY9xV/JQjpVk6q/Q4=;
X-ME-Sender: <xms:DJMca9aO7qkFrOk7o3sPrDODqGtJaurOYSXWMYDe0h_c3GJq6a8_WA>
    <xme:DJMca1WTZyyfPeAxP4uJCTwzbryQake0lCzlGioOw6KRb1oACwP88OSN1_pPL8m_-
    T2PNAkT_Ak7yqgLYUHq-okeVfOyfKyCVKrb0NUlHrD5gQxmpYuQQZtF>
X-ME-Received: <xmr:DJMcawQfgV3W7KAx8r0kqTzeAIQ2vduDQnujV1FBW8QQiyYdn8Nb92kOa611mXEvDu3xe1MBoxPLyk-0aYaDGYpqsjsafhg>
X-ME-Proxy-Cause: dmFkZTEjAUVNGUh100eu6wafIobnrOnPzUqUKOQ8Olg0OkBFeKOsh75iLbdzqS8151nGP4
    60EGHVxKZgFpNuX3jlqo6V9iRw6sg00roJX0aDzzv1pHtAdStDmyReWDFi4EAerQByZC+0
    udEpc+D6WJTRIH3+GMd6rOH77K0DCDpcfsYzYwUy/yoRzkjUD2c9Cy5ltQu3Oq43QB22Bq
    S6FqyidVflVutueDmerMfHWaVVxyHK7t9EPuIOFBzS9bTt9RswQzAu57ai7GIiIhwYXUaC
    eMoJjjDHZtunoESFHMs8Ne0McLadmjmvl/R1nR00OkYEpwQXYQQRxTxxIELggXBETw+aYi
    gFt9NH5tKmaAd4yNkEfhFxiCIWWe/xcmyOF6vJ6jfZpJXHpy7+1KOinNyFVJYTUsofRZrH
    QOM3U4rYq/nqBzZuuWHI3R/6wLlJlxAtrwvykFoEKQZozbxlnIIM8LWRuywy6uHtvPWDAF
    8Hy5BRRqm8LfYVEKQd1nyCJRnRNlCUpmd+Mb+jvQDw5Pl8K7NJhVByu0kHcX1Lh8ty4jrG
    VykdJoahGRbJL2lfRWuwvLNAF+4mmMAC7cJyXwxWFJHbNQnGRhgicLOPmxLdJ7iEFok5Ov
    C8YwZ8GtWxjm8MH3BtSrucMywgmVp06X21nuXNXrWWLsqOHVItQcac/2cu8A
X-ME-Proxy: <xmx:DJMca6GWCY97i-8vMWRlbEqFfykdlcOOMWNrTWVZZzzqW2v763XOug>
    <xmx:DJMca_dqy7gWlaU3I7l33Lwww3WCBFV1yjVfwIXuZ_qSdpnOCEHNVg>
    <xmx:DJMcaxI0r4eAwaQZrisYb464DhFjpsX5lMq-g9C4kNGqoHjobz1ETA>
    <xmx:DJMca-rz2o3bPiqUbXM_ciIcpO-x56qGRTEmcFllq3YGwIN_PFWHpA>
    <xmx:DJMcazs7y1rUOlMuMIV0p4RRME92_1rv3a3tJRwoL2KjB6lJ0J5BsUiL>
Feedback-ID: ie67e4b3d:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 19:19:22 -0500 (EST)
From: Ryan Gregg <dev@ryangregg.com>
To: Ruslan Bay <ruslanbey@proton.me>
Cc: linux-media@vger.kernel.org,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Ricardo Ribalda <ribalda@chromium.org>,
	Andreas Helbech Kleist <andreaskleist@gmail.com>,
	ilpo.jarvinen@linux.intel.com,
	tfiga@chromium.org,
	senozhatsky@chromium.org,
	claus.stovgaard@gmail.com,
	andriy.shevchenko@linux.intel.com,
	tomi.valkeinen@ideasonboard.com,
	kieran.bingham@ideasonboard.com,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	johannes.goede@oss.qualcomm.com,
	Ryan Gregg <dev@ryangregg.com>
Subject: [PATCH 2/2] media: ipu6: Use 38.4 MHz TSC reference clock on IPU4P
Date: Fri, 11 Dec 2026 16:19:16 -0800
Message-ID: <20261212001916.12054-3-dev@ryangregg.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212001916.12054-1-dev@ryangregg.com>
References: <2MQDQgaaKZ4HAu3U6zhMj_Muf_H8tsVGLh_CSXM_kxcTL51pE14U9-brGqLYwPPJfDXHog_jWWWOTgToPYLMVZN-KW80t9sDIlEw1uwg-FA=@proton.me>
 <20261212001916.12054-1-dev@ryangregg.com>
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

ipu6_buttress_init() takes the TSC reference clock from the
REF_CLK_IND field of BTRS_CTRL. On IPU4P that field does not
describe the TSC: on a Surface Book 3 the driver ends up with 24 MHz,
while the firmware SOF timestamps of the rear OV8865 advance by about
2,560,900 ticks per 66.69 ms frame, i.e. 38.4 MHz.

ipu6_isys_buf_calc_sequence_time() sets the buffer timestamp to
"now - ticks_to_ns(tsc_now - tsc_sof)", so with the wrong rate every
buffer timestamp is pushed 1.6 times the SOF-to-completion latency into
the past. The rear camera's buffers complete 66.6 ms after SOF but
were stamped 106.6 ms before completion; the front OV5693's 32.5 ms
became 52.5 ms. Frame spacing is not affected, only the offset to the
real start of frame.

Use a 38.4 MHz reference clock on IPU4P instead of reading BTRS_CTRL.

Assisted-by: Claude Opus 5.5
Signed-off-by: Ryan Gregg <dev@ryangregg.com>
---
 drivers/media/pci/intel/ipu6/ipu6-buttress.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/media/pci/intel/ipu6/ipu6-buttress.c b/drivers/media/pci/intel/ipu6/ipu6-buttress.c
index b1d2f762d..83f0dba3d 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-buttress.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-buttress.c
@@ -1197,11 +1197,19 @@ int ipu6_buttress_init(struct ipu6_device *isp)
 	if (IS_IPU7(isp) || IS_IPU8(isp)) {
 		ipu7_buttress_setup(isp);
 		b->ref_clk = 384;
+	} else if (IS_IPU4P(isp)) {
+		writel(b->regs->irq_all, isp->base + b->regs->irq_clear);
+		writel(b->regs->irq_all, isp->base + b->regs->irq_enable);
+
+		/*
+		 * The BTRS_CTRL ref clock indication does not match the TSC
+		 * rate on IPU4P. The TSC runs at 38.4 MHz.
+		 */
+		b->ref_clk = 384;
 	} else {
-		if (!IS_IPU4P(isp))
-			dev_dbg(&isp->pdev->dev, "IPU6 touch 0x%x mask 0x%x\n",
-				readl(isp->base + BUTTRESS_REG_SECURITY_TOUCH),
-				readl(isp->base + BUTTRESS_REG_CAMERA_MASK));
+		dev_dbg(&isp->pdev->dev, "IPU6 touch 0x%x mask 0x%x\n",
+			readl(isp->base + BUTTRESS_REG_SECURITY_TOUCH),
+			readl(isp->base + BUTTRESS_REG_CAMERA_MASK));
 
 		writel(b->regs->irq_all, isp->base + b->regs->irq_clear);
 		writel(b->regs->irq_all, isp->base + b->regs->irq_enable);
-- 
2.43.0

