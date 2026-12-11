Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999188;
	b=kBdOIjFeIxVvp68GF99M3tuFAeZZClKkwt1IwUk4r5FddRYvbhXva/IhgjubwjIc5I3q
	 IpjN6k9Lxu9NhgthfkO033lFIg248FDoIKsXdGK2moZTN7EVSNuDQ37DsjnJ1j353Di1J
	 /ccNRojsfEgyPtFPopHem33rcpfNOpP3J1+f+50Blu/9+me4yj5xLtdNSeX3Dzpy3YtTF
	 TqQoYRTA0eZeXSkV8aaWD//sb4UeMejeBVavHs3Y7w3snDSyGLjfXrdDxrtt5PjeatR6K
	 aqeZD43vK2h1cA7obfSQOpLxJixCH77GzmnI5eajGdZSfTvtPNu5T5QzmbCvWuPQIBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999188;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=wCS/wyiax82oNBBR7FRFsSF1ygQFx1I6bjlZVD2kj6Y=;
	b=jB5mqAmIg1J4uMd/0KwS7DHYhEnRU0lSlnaE+NDlQa0MQVJhKKUQ1nbIRTvVhLaUfa8t
	 fo9rkN9F28xXcgIBWE7aJhsC9oWMG9z9KrqqYme3YLsg9D+QzeP8d0rmTrrO6cA1WFJp1
	 xdtCYA8CCubFMJL4gIoeTZFMersLjgCV4MD7CK53KoZA2b6jMXhZEdoIsNKIbhuhH28Ee
	 uVaKTgMcrVOkfBLsBRsDhcgBx21ii9sFDi2M8NmOG5DkUNAE29TLXupGy9qcq9oLiIffX
	 zehJ3iFqlU3sHTBMdZxYNdPEoZe7gju0oRmhPMs43eZkC1nFNkeFPups26YKzw/C3Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=M+g5wyya;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5190E606A31A;
	Fri, 11 Dec 2026 14:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5190E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=M+g5wyya
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796999186;
	bh=N886oQJjHGuKukIpWXdAfGrKvb/Ezh5AQ57CABnew0k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=M+g5wyyauEwWBxU9Lb6XVElOlC6cfnoCFcdALEoBPbp0FgUiPLJCSqLVQFO3WJMn3
	 HzA8rMJocvVt/MMhSD1oZshzMoPpg4Hz8NAgqXAEsHoPmIjzFWMMnZ8rsEi1K4VveG
	 LAdMxFI8/utaXhhtKUzA5R+Qq0ILiI+mcY8ngAKXCr8lFOLLUEFjt5AAA96WL3A3rx
	 DEj++rx+Cs3Vhlky2HsYhvmECGk3Rrr8qg4pbahIKZW/tix8xV5v2A03f7OJKv0U0W
	 G9M9lzuweRuwGEP198y79gJKKf3IwknOLBTy3g+aOowc+1VGI3AHfB8bTFsnwbgKee
	 4svDssg2Pbkqw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C41A017E0C81;
	Fri, 11 Dec 2026 15:26:24 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 09:26:07 -0500
Subject: [PATCH v3 2/6] media: rkvdec: Remove unused need_reset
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-rkvdec-multicore-v3-2-4046795546a1@collabora.com>
References: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
In-Reply-To: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, Jonas Karlman <jonas@kwiboo.se>
Cc: =?utf-8?q?Sven_P=C3=BCschel?= <s.pueschel@pengutronix.de>, 
 kernel@collabora.com, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Lukas Splavec <lukas.splavec@puresig.cz>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2

A left-over from the iommu restore mecanism was forgotten.
As need_reset is never set to true, the if has no use.

The actual restore function is called above in case the IRQ isn't in a
success status.

Reviewed-by: Nicolas Duresne <nicolas.dufresne@collabora.com>
Tested-by: Lukas Splavec <lukas.splavec@puresig.cz>
Tested-by: Arun Iyengar <aiyengar1990@gmail.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 5283dee06f43..28854dd82b8a 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1462,7 +1462,6 @@ static irqreturn_t vdpu381_irq_handler(struct rkvdec_ctx *ctx)
 {
 	struct rkvdec_dev *rkvdec = ctx->dev;
 	enum vb2_buffer_state state;
-	bool need_reset = 0;
 	u32 status;
 
 	status = readl(rkvdec->regs + VDPU381_REG_STA_INT);
@@ -1478,9 +1477,6 @@ static irqreturn_t vdpu381_irq_handler(struct rkvdec_ctx *ctx)
 			rkvdec_iommu_restore(rkvdec);
 	}
 
-	if (need_reset)
-		rkvdec_iommu_restore(rkvdec);
-
 	if (cancel_delayed_work(&rkvdec->watchdog_work))
 		rkvdec_job_finish(ctx, state);
 
@@ -1491,7 +1487,6 @@ static irqreturn_t vdpu383_irq_handler(struct rkvdec_ctx *ctx)
 {
 	struct rkvdec_dev *rkvdec = ctx->dev;
 	enum vb2_buffer_state state;
-	bool need_reset = 0;
 	u32 status;
 
 	status = readl(rkvdec->link + VDPU383_LINK_STA_INT);
@@ -1507,9 +1502,6 @@ static irqreturn_t vdpu383_irq_handler(struct rkvdec_ctx *ctx)
 		rkvdec_iommu_restore(rkvdec);
 	}
 
-	if (need_reset)
-		rkvdec_iommu_restore(rkvdec);
-
 	if (cancel_delayed_work(&rkvdec->watchdog_work))
 		rkvdec_job_finish(ctx, state);
 

-- 
2.56.1

