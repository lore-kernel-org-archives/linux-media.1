Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999190;
	b=x0WoYke7oTUARIEF6GLPmSRtCSv9iob2asPhKWOEwE//EmnOi+LA6X4QOQDfTVOClg5x
	 MM3im0qa65p0mD51mlFdEeVLY7B9MRoOItTYIbx4Vxav6CknrZufnLtGV9UNwqu+1l2TB
	 x0J5I+YMkLk9/5CKsQekJzBf+64X5mk4gsa4kVtaeXELuhf1ImC85NH48wR9UYcC76JWQ
	 TKLz6zQMY0rOpsP5VgzxRGSCTdFgOw+X9V3eNLBOJpeKD7IqyEilR3xZ+pNSQKZgJaVZ3
	 NpeQ2/w4U7KgQmznjsBU6L8w45aaUQazchFNVEoNJZT+TJKQZIJ/ovx89EMngxZipGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999190;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=IR9xS6KT/tbdSCGrSu4gMCXIeIsj01WdVDpT3CFGIpA=;
	b=4NxIXLuojRig7DF+FS1S7FeKdEqhPB44tW04NjP8lX9XDDk1GrT0CTiHtMr5RrJdaGiq
	 /T+qSmvGZuCRdIDCkjMd+4705txhUwS/NG9VARQX6PBNCblBs+l1a1qs62C5CdPqO+sir
	 bIXl23Ox7S1T7xxCiykfeN7ANifvBJwxooIMp/KShxwNeNqI70IueDscMAp3Ln3d0o4zE
	 LS/aC02+ZORiTQhxAqsg69qs5BZmq46zqGYwurcbnbcJBLMZUh5tNT477+ee6lQ1ag8MW
	 TiN3ng+G6N4+EfWs1kuf+ukA1e63ZW15GDkdvQm7Oz7JkvpYPZZ9yZprYXHJHeNfjDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=badEmzRu;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3E7606A338;
	Fri, 11 Dec 2026 14:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3E7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=badEmzRu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796999188;
	bh=HrzyAKwObBefCm3RXFucoVoHH0sCN4Zfz7RA81UxRjc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=badEmzRu3dkk2AWug81F/Au8Qv/GI3AHf5UhgkxkLPIIiSyLpOR2FRRcWoMx/xE6u
	 gKhay+RTCLfgJDwISZidy1sZmcCQ/JWQpaPe+OblQq5xSz4KOMvUKG8pf1Harvi0h7
	 A2cY9d1zAqfmFg9G8UgqHhkUyJ4FHNjnh8zQ9mxZf9cRo/C86ADMxiPAnqibSIajMm
	 9r6jHTIpo9GKUEaKEvoPtfm0VppvHgu6OfKE0ycxqjuhoyPQZeI1YDNnubHIl0fU8i
	 1UUpnPitjICWnwWqPGR4F8tH7Pi8Verne6dU3a0ss1UYycvsOh6Zel6rwF3xphxv4U
	 vwliV4Jl+N1/Q==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E5A3117E0E6C;
	Fri, 11 Dec 2026 15:26:26 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 09:26:08 -0500
Subject: [PATCH v3 3/6] media: rkvdec: Use the DMA API to map SRAM RCB
 buffers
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
Message-Id: <20261211-rkvdec-multicore-v3-3-4046795546a1@collabora.com>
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
 Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.15.2

When an IOMMU is present, the SRAM RCB buffers are mapped with
iommu_map() directly in the device's default DMA domain, using the CPU
virtual address returned by the gen_pool as IOVA. That IOVA is not
reserved in the DMA API IOVA allocator managing the domain, so it can
clash with other DMA mappings of the device.

Use dma_map_resource()/dma_unmap_resource() instead, so that the IOVA
is properly allocated when an IOMMU is used, and the correct bus address
is used for the device when it is not.

Fixes: e5640dbb991c ("media: rkvdec: Add RCB and SRAM support")
Reported-by: Jason Gunthorpe <jgg@ziepe.ca>
Link: https://lore.kernel.org/all/20261118195130.GE3115493@ziepe.ca/
Suggested-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec-rcb.c    | 32 ++++++++--------------
 1 file changed, 11 insertions(+), 21 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c
index 039e575f4fbd..359a16fe13cd 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c
@@ -9,7 +9,7 @@
 #include "rkvdec.h"
 #include "rkvdec-rcb.h"
 
-#include <linux/iommu.h>
+#include <linux/dma-mapping.h>
 #include <linux/genalloc.h>
 #include <linux/sizes.h>
 #include <linux/types.h>
@@ -63,7 +63,6 @@ void rkvdec_free_rcb(struct rkvdec_ctx *ctx)
 {
 	struct rkvdec_dev *dev = ctx->dev;
 	struct rkvdec_rcb_config *cfg = ctx->rcb_config;
-	unsigned long virt_addr;
 	int i;
 
 	if (!cfg)
@@ -77,11 +76,11 @@ void rkvdec_free_rcb(struct rkvdec_ctx *ctx)
 
 		switch (cfg->rcb_bufs[i].type) {
 		case RKVDEC_ALLOC_SRAM:
-			virt_addr = (unsigned long)cfg->rcb_bufs[i].cpu;
-
-			if (dev->iommu_domain)
-				iommu_unmap(dev->iommu_domain, virt_addr, rcb_size);
-			gen_pool_free(dev->sram_pool, virt_addr, rcb_size);
+			dma_unmap_resource(dev->dev, cfg->rcb_bufs[i].dma,
+					   rcb_size, DMA_BIDIRECTIONAL, 0);
+			gen_pool_free(dev->sram_pool,
+				      (unsigned long)cfg->rcb_bufs[i].cpu,
+				      rcb_size);
 			break;
 		case RKVDEC_ALLOC_DMA:
 			dma_free_coherent(dev->dev,
@@ -145,29 +144,20 @@ int rkvdec_allocate_rcb(struct rkvdec_ctx *ctx, u32 width, u32 height,
 							SZ_4K);
 		}
 
-		/* If an IOMMU is used, map the SRAM address through it */
-		if (cpu && rkvdec->iommu_domain) {
-			unsigned long virt_addr = (unsigned long)cpu;
+		/* Map the SRAM physical address for the device (IOMMU or direct) */
+		if (cpu) {
 			phys_addr_t phys_addr = dma;
 
-			ret = iommu_map(rkvdec->iommu_domain, virt_addr, phys_addr,
-					rcb_size, IOMMU_READ | IOMMU_WRITE, 0);
-			if (ret) {
+			dma = dma_map_resource(rkvdec->dev, phys_addr, rcb_size,
+					       DMA_BIDIRECTIONAL, 0);
+			if (dma_mapping_error(rkvdec->dev, dma)) {
 				gen_pool_free(ctx->dev->sram_pool,
 					      (unsigned long)cpu,
 					      rcb_size);
 				cpu = NULL;
-				goto ram_fallback;
 			}
-
-			/*
-			 * The registers will be configured with the virtual
-			 * address so that it goes through the IOMMU
-			 */
-			dma = virt_addr;
 		}
 
-ram_fallback:
 		/* Fallback to RAM */
 		if (!cpu) {
 			cpu = dma_alloc_coherent(ctx->dev->dev,

-- 
2.56.1

