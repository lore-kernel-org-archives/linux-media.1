Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796366083;
	b=Qj8dgKPAV5+G3pvxQ6PiqqTpp114aEVxs06fpDgpUd1nRcfoRAbjfIbPjcTu52SL9EYA
	 7B+T0/XGKpmIezVsX9J54BiIWbuZ48Il2wNS/LJ3ofKAaJnVTp2fK27sayPboE0UfpsBp
	 MlAy8Qbx8UsyyWF3fmhrtba5yL3Q6BmuB9ByCu2EEu1Qbqy2CDi6YROw/KVvt0Tmxm+3M
	 63sTJ3FsZ68SQ4CIUGYE7A3htC7nlkzlsF0k75Fz8265u5z6DD6Q/VL8l+uJjsNpUe4iM
	 lA88xHIi0vuhyFvaeeg0Mw2rdkyvnxPP0enb7TjJDox1b6aSiaj+5uBz2EnMpC6quTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366083;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OgQgl31uc+9VtQ4BuA6wneNh38VknTBTjbMXCYaHDzs=;
	b=L9K65PW7RuIwGKbrxhOMyrcnp+4qa0S4p13q5OAFpXsLjEYakHtsVPo3DbBlfH9NsviL
	 7GUUd2yP28DnaSNxK0Htv7K4xP16MQPFSPtVjCfjzcJqxbvh4D10m8KOrvD5GjNr7eGOu
	 cm/S5g006X8OfC+zUSEVFYskOcmBjG4L0XbQ4QBfPC6jeWHfpm8KQV/9HtWE86pd9C7zn
	 02J3LKspT64mXIAIIkI7uxZMaSaACgYLQ1Wgf9xDltJ3Xb7VnZ9XtPjB2JAOtlxLcNyIt
	 UVjtl+gCP6BqqG7JbtSYeRclNf41VWtOVxOTu+094A/vnqlt6EkQ463aYK2Pl3UmuLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ek8rLj6G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FA9606A33A;
	Fri,  4 Dec 2026 06:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ek8rLj6G
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366083;
	b=TGfTJVLi1d71iqJRQKiLCB32s1zZSy6UYWWgVBnbO/M8q/VyDmEa/dzDlMnTw8uzd1zf
	 hm3AZLHRb1O98+xe7v4xvxLXk/vxfBIWIA3y8h3I5d9EyjG5FuhhoLcpAUa/BKAaWW/eX
	 0cFBgFe9kj89ZUiY9HKY72e6ojbbkMrdYGPb1S5ZbFCJemza/haLDfUC31E6EiSb5mKui
	 mH3FAGkgmyFcXfhj0FYVAY7YOYqkq8fvqJ0XD1jBQkHT+4NbTwZ1EQVcL1qkg57+ZpWdN
	 PFrdJRmGWygDsDqSEtHnBPwZKEq4gYBxi0oqIJE2s0lgbF43NTwlirZLo7KHpRGKxKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366083;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OgQgl31uc+9VtQ4BuA6wneNh38VknTBTjbMXCYaHDzs=;
	b=gM7ETrZmN0OPBlyzOJXGrkH1XQclsS/48XJIKySPRuVl1PwJFY03CM4u/bRi6mEXs5pc
	 ny3BSS3yj16FiGnk6b/EBFeRvwp4c+HgXvF6Ptt82Z5QEycx2IIQwTe9+/mGh3np/UvRo
	 Z4zPo7enSnI9kIIyV4YD4Om0WBtrO5/OnQ0WROnxVzjB91Q+PjZuUCeMdHFZrpgkiRq/I
	 nQZ2PtcXBc9DG9IM5xFzbDovnlRrPQuSB5rCZdSXnHlWyPW3FTGGR1kUNH+lMFJGQcNmH
	 2LIAbuGUXjomPeL+vgpmuNsX3/23Ru8XxGKf8xGo4pP15aS9z7BBDId3wmuzMIkzA7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BCB651F00933;
	Fri,  4 Dec 2026 06:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366083;
	bh=OgQgl31uc+9VtQ4BuA6wneNh38VknTBTjbMXCYaHDzs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ek8rLj6GfflqSGDs73ZHkYP3Fgoeauq9k6cyMzi/ODyV3N+yv5Lga+nNg+KDKQNyy
	 d0KafVH2vvRery5mlT877WEoHTYVj/PvEMyre5WFemhLfAugkkjFKXmc6Tl9wPbx5d
	 nNbHF2NEEzMqKxcxGaxPuUp3/DUDj52SLDfiKdTw9cDzeetnRAd/UeM1cWToUerVkR
	 IjcJ1+rJ0UXSWkhm5SoKJnoSJl21KpMjFHeaTlS7ZMGH8ynNKiGlbl7lwzH5e2+H3t
	 mQHuT0M1WX+UDFKFb1e2kZ00Jj2kO66c5Sq7x8qcYZP/b+MiHKCvHedVeD/jIY4+D5
	 k21a1ReCWzhzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A5934D961;
	Fri,  4 Dec 2026 06:34:42 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:34:42 +0000
Subject: [PATCH v5 2/2] media: verisilicon: Reset the VDPU2 decoder after
 an error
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
Message-Id: <20261204-vdpu2-errreset-v5-2-ec5b097a5b0b@gmail.com>
References: <20261204-vdpu2-errreset-v5-0-ec5b097a5b0b@gmail.com>
In-Reply-To: <20261204-vdpu2-errreset-v5-0-ec5b097a5b0b@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366081; l=3151;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=RU07yrwLrSPN5F49i+86zfJFZ9e6/pwhI9D8a8l5aLY=;
 b=Rgp2X6VCEDU/xuhUykmLT5h5Xq7nNJcJM5fhTqD/R9gGhM6hZe1jhU+2MwyQW071g6tPoPvyA
 tia7M148EFqDO6bHGWz1sJEcX3CZPwlxioHtbiDXNC1tINfkd0SeHjw
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

Ignore interrupts the decoder did not raise and report the error type.

After a bus, stream or ASO error, a buffer empty interrupt or a timeout,
soft-reset the decoder and fail the job before its buffers go back to
userspace. On buffer empty the core does not reset itself and stays
enabled waiting for more stream: on the RK3588 VPU121 it then read IOVA 0
until the hardware timeout and left the IOMMU in page fault.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 .../media/platform/verisilicon/rockchip_vpu_hw.c   | 35 ++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
index 5784140f729f..89d1764cd8a2 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/iopoll.h>
 
 #include "hantro.h"
 #include "hantro_av1.h"
@@ -385,6 +386,17 @@ static irqreturn_t rockchip_vpu1_vepu_irq(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+static void rockchip_vpu2_dec_soft_reset(struct hantro_dev *vpu)
+{
+	u32 val;
+
+	vdpu_write(vpu, 0, VDPU_REG_EN_FLAGS);
+	vdpu_write(vpu, 1, VDPU_REG_SOFT_RESET);
+	if (read_poll_timeout_atomic(vdpu_read, val, !val, 0, 5, false, vpu,
+				     VDPU_REG_SOFT_RESET))
+		dev_warn_ratelimited(vpu->dev, "decoder soft reset timed out\n");
+}
+
 static irqreturn_t rockchip_vpu2_vdpu_irq(int irq, void *dev_id)
 {
 	struct hantro_dev *vpu = dev_id;
@@ -392,8 +404,28 @@ static irqreturn_t rockchip_vpu2_vdpu_irq(int irq, void *dev_id)
 	u32 status;
 
 	status = vdpu_read(vpu, VDPU_REG_INTERRUPT);
+	if (!(status & VDPU_REG_INTERRUPT_DEC_IRQ))
+		return IRQ_NONE;
+
 	state = (status & VDPU_REG_INTERRUPT_DEC_RDY_INT) ?
 		VB2_BUF_STATE_DONE : VB2_BUF_STATE_ERROR;
+	if (state == VB2_BUF_STATE_ERROR) {
+		if (status & VDPU_REG_INTERRUPT_DEC_BUS_INT)
+			dev_warn_ratelimited(vpu->dev, "bus error detected.\n");
+		if (status & VDPU_REG_INTERRUPT_DEC_ERROR_INT)
+			dev_warn_ratelimited(vpu->dev, "decode error detected.\n");
+		if (status & VDPU_REG_INTERRUPT_DEC_TIMEOUT)
+			dev_warn_ratelimited(vpu->dev, "frame decode timed out.\n");
+		if (status & VDPU_REG_INTERRUPT_DEC_BUFFER_INT)
+			dev_warn_ratelimited(vpu->dev, "stream buffer empty.\n");
+
+		/*
+		 * The decoder may still be active; after a buffer empty it stays
+		 * enabled, waiting for stream the job doesn't have. Stop it
+		 * before the status clear.
+		 */
+		rockchip_vpu2_dec_soft_reset(vpu);
+	}
 
 	vdpu_write(vpu, 0, VDPU_REG_INTERRUPT);
 	vdpu_write(vpu, 0, VDPU_REG_AXI_CTRL);
@@ -483,8 +515,7 @@ static void rockchip_vpu2_dec_reset(struct hantro_ctx *ctx)
 	struct hantro_dev *vpu = ctx->dev;
 
 	vdpu_write(vpu, VDPU_REG_INTERRUPT_DEC_IRQ_DIS, VDPU_REG_INTERRUPT);
-	vdpu_write(vpu, 0, VDPU_REG_EN_FLAGS);
-	vdpu_write(vpu, 1, VDPU_REG_SOFT_RESET);
+	rockchip_vpu2_dec_soft_reset(vpu);
 }
 
 static void rockchip_vpu2_enc_reset(struct hantro_ctx *ctx)

-- 
2.55.0


