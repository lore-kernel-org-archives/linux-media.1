Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091247;
	b=vNmAhYWVxzUc5NLtWrjH0UPHG/C286XOlqyM1esNAI1WkqzFjtXAC+5aA71wRl2zLLKs
	 CsfCiyrCoqnkuNpeoLYWU+Gtyf8KOYFmJAAcJgGBFbeBIDFlNXUQh2Myk0ebY/syHLuiI
	 LK31YsREd3GICH+ZwdLjWELtfj9T71RA2/quopHNws7VeRNRypCMBtuwmDoSaQISYnXbU
	 IXKHL1iDEVKyne9iXPkdV3k3OOF+ZUh6AcVtsn4y9wp2dZBrrPtHShYCeVqzOP4xRsmCG
	 0kYW+z4GW7vlINtihVvEUknuAbYnIBFkg7+Nv9frscbhuOOuCObG3MqxSprAUo9KdqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091247;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sP6yynzjkRJ241ZEnhoHhYSlmaI+Y1XmXktAqHMJ7wo=;
	b=VuQ1D0jKWUz98SBAr311bFsUwYwkI81vPqHvWZzIPGhaFnFwVnXzPzRNp7x8WWkHwWdf
	 os4BvwtCseO2vQ4YvvCXM+TQ8f6RJvwODy2mCBgZq3tmhD29hEi9mrd1ooAXbCI/AavKA
	 CYw2ZBQKp1RmycWG6Sxi+t9yXr939yDWUjtES/LPUy7TWU4MiH07ICNmfgtdjiWXlfmG1
	 Kh03e4nizbaBOZB0lBU2kOBqd/HJ+6I70xz5GDN+Num/ekucGLomj9/hzcCfQPXmtjiom
	 4VBVarg7IZ2ugg1IS3R4AjWNV+5rs7PfKnYLnuN/CkIa4MlXsdqzQDb5Yx6lzeH1Y1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568C2606A31A;
	Sat, 12 Dec 2026 16:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNvc-000000005LT-2JUQ;
	Sat, 12 Dec 2026 16:00:40 +0000
Date: Sat, 12 Dec 2026 16:00:37 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Bryan O'Donoghue <bod@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Gerald Loacker <gerald.loacker@wolfvision.net>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Cc: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH v2 2/6] media: rockchip: rkcif: write the MIPI interrupt
 enable mask
Message-ID: <4dab5e29db1e91c4cbba988e373711ba943216e9.1797085955.git.daniel@makrotopia.org>
References: <cover.1797085955.git.daniel@makrotopia.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797085955.git.daniel@makrotopia.org>

rkcif_mipi_start_streaming() ORs the frame end bits of a stream into
the interrupt enable register and keeps every other bit it holds. The
register comes out of the block reset and out of a power domain cycle
as 0x07ffffff, all 27 sources enabled, but the handler claims the
interrupt only for a frame end. On an RV1126 at 30 frames per second
the line counter interrupt alone then raises about a thousand
interrupts per second, 97 percent of them returned as unhandled. Write
FIFO overflows on top of that made the kernel disable the interrupt,
after which frames completed only from the spurious interrupt poll.

Keep the sources enabled by the streams of an interface in a mask
under the register lock, write the register from it at stream start
and stop, and claim the interrupt whenever the handler has read and
cleared a status bit.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2:
- write the enable register from the streams' mask at stream start and
  stop, instead of masking it after reset and resume (Michael); this
  no longer touches rkcif_runtime_suspend()
- moved after the stop path fix, which adds the register lock
- v1: https://lore.kernel.org/linux-media/24332831989fde000959b3d3037333f511b95ece.1793702189.git.daniel@makrotopia.org/

 .../platform/rockchip/rkcif/rkcif-capture-mipi.c   | 14 ++++++++------
 .../media/platform/rockchip/rkcif/rkcif-common.h   |  1 +
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 47714bdd9f3f9..a8123c743a705 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -920,9 +920,9 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
 
 	scoped_guard(spinlock_irqsave, &interface->irq_reg_lock) {
-		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
-		int_temp |= int_mask;
-		rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
+		interface->irq_en |= int_mask;
+		rkcif_mipi_write(interface, RKCIF_MIPI_INTEN,
+				 interface->irq_en);
 
 		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
 		int_temp &= ~int_mask;
@@ -960,9 +960,9 @@ static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
 
 	scoped_guard(spinlock_irqsave, &interface->irq_reg_lock) {
-		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
-		int_temp &= ~int_mask;
-		rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
+		interface->irq_en &= ~int_mask;
+		rkcif_mipi_write(interface, RKCIF_MIPI_INTEN,
+				 interface->irq_en);
 
 		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
 		int_temp &= ~int_mask;
@@ -993,6 +993,8 @@ irqreturn_t rkcif_mipi_isr(int irq, void *ctx)
 
 		intstat = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
 		rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, intstat);
+		if (intstat)
+			ret = IRQ_HANDLED;
 
 		for (unsigned int j = 0; j < interface->streams_num; j++) {
 			struct rkcif_stream *stream = &interface->streams[j];
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index 6bc6907624e46..7f145d5a784d0 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -200,6 +200,7 @@ struct rkcif_interface {
 
 	/* interrupt enable and status are shared by the streams of a block */
 	spinlock_t irq_reg_lock;
+	u32 irq_en;
 
 	void (*set_crop)(struct rkcif_stream *stream, u16 left, u16 top);
 };
-- 
2.56.1
