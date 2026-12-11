Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999194;
	b=RLRkkViRf6hlgjLvcBjRewt/d5Oo/DDzYWkKJMO6qQB2tOoCcuveJtHO6ddZfqWstQi0
	 pjXy+GJxXH6tPPYbOReALKDDjFqa+lBfzA/XbhWiWZO/xjwAoqd89qm0MRBIy5qaKayNG
	 QdextASKqLbdJJdFVSi0G+kGNwAJJNxDuvCHYbmlIL1I7UgZ6FIspAuDn9sL93E2xUJ99
	 7msFKOxEiWpwJZW9NdlnKwt1gdc8RJlOtGdxjztIds35KlpkkCnyog0iG7eUqnC5YxyAY
	 oTLquJufccq0nra+mWRMzeErrGNZ0lxX0xCeIpMVfV0tnFR9xAyPk0mD1AvSXfVUuKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999194;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=qiDJucl0/7xz/3SQZHFKQbi91xB9fxpQ/A87HXBQ7yw=;
	b=dK+VMtYft7i+NMpCidy8vJjPY8KdSRjTH1vVow+p4HKheyJnBrtt7sHQHVhkhOyi9BYs
	 7SvWXAu4JHKtJ4//OqV+vsQiPwee2p3h449nW9wKb4Y0XQwtVR3d6rtYSCZOhcEkR670E
	 hoCuEJSVS8Wi+D5v3iGI0qzk2KFn83tvNv1HbWtxVAWM936Bm6YWxNOsjL1bi8Gs5yiJt
	 5zTnmUOTaANTbeTF9vJQZMzvgdrzowxaIB37bIbl4MnF5+2RGbu47wnbYAzxf66iMbxoU
	 Ue3vcp7ZOtDSvLnVeTL7aV8EID+tY9yeY4zgAtEsM4hpsIXG/BLH72mERKaspcCzsAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=R1n8UBAw;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EE6606A68D;
	Fri, 11 Dec 2026 14:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47EE6606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=R1n8UBAw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796999192;
	bh=ipXvc/rIe9VQhCuMSjQuK7cgI/Q/Q7yuxrXl4G1Gj6w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=R1n8UBAwzodBuK/aWQ37DoUkCjjKD477hZPIaPbb1etbTSnMuWvAuqMPdvinw8q1X
	 XIWqwg+53D9TldCsAmaDEbVLqGWXyyy7RetQ1YAmQPoeDOQ4F9WVJzhZ5taOgWjaKj
	 vqz/lj3vkGjxRT5vjRDyCayG6hwwOyaKWleB2qX+lh6Qe7XGgf+aC8q+vb3/CoDzN4
	 Ac8z0Xs/rb+zcgwqR8Phfem93eTP6X7zvlCWnoHmnL4XVbngo/Wwu3ip5FUsr0Ybxd
	 9P7q8zPBuTWTOn3SWAA1pFgY3zLL01cepQXH4tP8iRh/9acGdpm3/jmserMdMDxQbr
	 o4RAJGmaKxLKg==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 15AAD17E0E71;
	Fri, 11 Dec 2026 15:26:30 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 09:26:10 -0500
Subject: [PATCH v3 5/6] media: rkvdec: Use a global IOMMU domain for all
 cores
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
Message-Id: <20261211-rkvdec-multicore-v3-5-4046795546a1@collabora.com>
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

Rockchip SoCs like the RK3588 have multiple independent decoder cores,
each with its own IOMMU. To be able to run a job on any core without
having to remap everything, buffers must be mapped in each core's IOMMU.

To do that, we use rockchip iommu domain's iommu devices list.
With that, one IOMMU domain can be mapped on multiple devices, meaning
that each call to iommu_map() will flush the new mapping on all devices
in the list.
The IOMMU domain that will have all devices in its list is the first
core's default domain.

Another domain cannot be used because VB2 allocates buffers through the
DMA engine, which uses iommu_get_dma_domain() to find the domain to map
buffers through.

The IOMMU restore function can still work as before, but needs to be more
explicit in what domain to attach the device to.
That is because detaching the empty domain will reattach the core's default
domain, which is wrong (except for the first "main" core).

The RCB temporary buffers are allocated in a dedicated SRAM, and each
core has its own SRAM, so the mapping for each core's SRAM is added in the
global domain.

Everything else is mapped through the first core's default domain, making
the driver write the mappings on all IOMMU cores.

As only one core can be bound for now, this is a no-op: the global domain
is the main core's default domain.

Tested-by: Lukas Splavec <lukas.splavec@puresig.cz>
Tested-by: Arun Iyengar <aiyengar1990@gmail.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec-rcb.c    |  9 ++++-----
 drivers/media/platform/rockchip/rkvdec/rkvdec.c    | 22 +++++++++++++++++++++-
 drivers/media/platform/rockchip/rkvdec/rkvdec.h    |  1 +
 3 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c
index f428c4aafe7f..54f888403c8a 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c
@@ -11,7 +11,6 @@
 
 #include <linux/dma-mapping.h>
 #include <linux/genalloc.h>
-#include <linux/iommu.h>
 #include <linux/sizes.h>
 #include <linux/types.h>
 
@@ -76,7 +75,7 @@ void rkvdec_free_rcb(struct rkvdec_dev *rkvdec, struct rkvdec_core *core)
 
 		switch (cfg->rcb_bufs[i].type) {
 		case RKVDEC_ALLOC_SRAM:
-			dma_unmap_resource(core->dev, cfg->rcb_bufs[i].dma,
+			dma_unmap_resource(rkvdec->main_core->dev, cfg->rcb_bufs[i].dma,
 					   rcb_size, DMA_BIDIRECTIONAL, 0);
 			gen_pool_free(core->sram_pool,
 				      (unsigned long)cfg->rcb_bufs[i].cpu,
@@ -135,7 +134,7 @@ int rkvdec_allocate_rcb(struct rkvdec_dev *rkvdec, struct rkvdec_core *core,
 
 		/* Try allocating an SRAM buffer */
 		if (core->sram_pool) {
-			if (iommu_get_domain_for_dev(core->dev))
+			if (rkvdec->iommu_global_domain)
 				rcb_size = ALIGN(rcb_size, SZ_4K);
 
 			cpu = gen_pool_dma_zalloc_align(core->sram_pool,
@@ -148,9 +147,9 @@ int rkvdec_allocate_rcb(struct rkvdec_dev *rkvdec, struct rkvdec_core *core,
 		if (cpu) {
 			phys_addr_t phys_addr = dma;
 
-			dma = dma_map_resource(core->dev, phys_addr, rcb_size,
+			dma = dma_map_resource(rkvdec->main_core->dev, phys_addr, rcb_size,
 					       DMA_BIDIRECTIONAL, 0);
-			if (dma_mapping_error(core->dev, dma)) {
+			if (dma_mapping_error(rkvdec->main_core->dev, dma)) {
 				gen_pool_free(core->sram_pool,
 					      (unsigned long)cpu,
 					      rcb_size);
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index b1383fa601f2..200016e5ddaf 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1424,6 +1424,7 @@ static void rkvdec_v4l2_cleanup(struct rkvdec_dev *rkvdec)
 
 static void rkvdec_iommu_restore(struct rkvdec_core *core)
 {
+	int ret;
 	if (core->empty_domain) {
 		/*
 		 * To rewrite mapping into the attached IOMMU core, attach a new empty domain that
@@ -1432,8 +1433,14 @@ static void rkvdec_iommu_restore(struct rkvdec_core *core)
 		 * This is safely done in this interrupt handler to make sure no memory get mapped
 		 * through the IOMMU while the empty domain is attached.
 		 */
-		iommu_attach_device(core->empty_domain, core->dev);
+		iommu_detach_device(core->curr_ctx->dev->iommu_global_domain, core->dev);
+		ret = iommu_attach_device(core->empty_domain, core->dev);
+		if (ret)
+			dev_warn(core->dev, "Cannot attach empty domain: %d\n", ret);
 		iommu_detach_device(core->empty_domain, core->dev);
+		ret = iommu_attach_device(core->curr_ctx->dev->iommu_global_domain, core->dev);
+		if (ret)
+			dev_warn(core->dev, "Cannot attach global domain: %d\n", ret);
 	}
 }
 
@@ -1724,6 +1731,8 @@ static int rkvdec_core_bind(struct device *dev, struct device *master, void *dat
 	struct platform_device *pdev = to_platform_device(dev);
 	struct rkvdec_core *core = platform_get_drvdata(pdev);
 	struct rkvdec_dev *rkvdec = data;
+	struct iommu_domain *domain;
+	int ret;
 
 	if (rkvdec->main_core)
 		return dev_err_probe(dev, -EBUSY,
@@ -1731,6 +1740,17 @@ static int rkvdec_core_bind(struct device *dev, struct device *master, void *dat
 
 	rkvdec->main_core = core;
 
+	domain = iommu_get_domain_for_dev(dev);
+	if (domain) {
+		if (!rkvdec->iommu_global_domain) {
+			rkvdec->iommu_global_domain = domain;
+		} else {
+			ret = iommu_attach_device(rkvdec->iommu_global_domain, dev);
+			if (ret)
+				dev_warn(dev, "cannot attach global domain\n");
+		}
+	}
+
 	dev_info(dev, "Registered core\n");
 
 	return 0;
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.h b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
index 36eadcfcabdb..baed67cd5be1 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
@@ -147,6 +147,7 @@ struct rkvdec_dev {
 	struct mutex vdev_lock; /* serializes ioctls */
 	const struct rkvdec_variant *variant;
 	struct rkvdec_core *main_core;
+	struct iommu_domain *iommu_global_domain;
 };
 
 struct rkvdec_ctx {

-- 
2.56.1

