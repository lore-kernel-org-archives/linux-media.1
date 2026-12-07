Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652473;
	b=ZHc1LmMSNyaO0KaFz9JLJVSuGuEMNhiZEjnhGOsEGQefYzlhUenrHwFlZESm3J3PxZ2N
	 RwIppTnUg5SxnJYJzW3frk5crFUJ5GANyTUeMyLGjFE1LHc+QOm9/MesssqnTND+qV4jT
	 GSEm4HIy5eMqr+YlMIwr81poXvvlosYK5juh1bFboOor8UpPPe9q8i003z8BkHk9RWbfV
	 hsrgAxnWZiczkwTQfkvcLuLLlGEND7qaSvJsLyRc8XfOnnvceN2qoiDTsEtLCWX2hMiuA
	 MnU6ysmypS0BDPn8zXw1rVxECw9J0eBAi36nlHzF3AWX7ZqB/Y06Qb8rIOtp8MKKokQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652473;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bHTGTWFarkD38tyoutL5WLroiCuEc1NxM72jK0PQ/cU=;
	b=b2FNCFVIJLRXShnZIXII/PZpvyQFYh1XhnTSPTI0QTJKutCUIVUvR5dbuHWm20M0IrgB
	 zTEH4vnNA/5Hnq6Y44oLL/HCBiHn+qrZpWmxoB24g4RioDEYGL3q9rOdnBVXEfmmlouGz
	 jCPV/zQERtLpmROAGxUiPsxTIUrGUHCjZwghjZtWu9zHYGrmGAcSMvGJc9hYgCFBBqbU5
	 h/pA/ci2ROOsOeLcAFdjsR3nQmDNUT/I+96cUljXeKd7J7/xWewfo3a+M6zZPTqX58d0j
	 v/ekr4mpVsAeogbVa13sMPHNTXdC7WSu3uMy8fIMqfCtsUk1atlYlfn14qgrwvNLkWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="DX91yFE/";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC8F606A681;
	Mon,  7 Dec 2026 14:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC8F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DX91yFE/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796652471;
	bh=sBWNYp/BTfW2SKLWSK0BbztmS09jq64h+0zx8dwqckg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DX91yFE/z1Ze1VOQ/VVFK+HtZXFFYeCS0qfyWx1wX9C3SOCfP5uWXzpDy+W3FbBuS
	 cCz18cOqE/5PN7sm9vOYFRZaXSJTLbR6oOcbhROgT1o6gXQ19FinGX8Vqy+hM/4xL7
	 /CqQ2MwYHZVXm4nRZRr+gp0rrPexKEVqSNxuFG4gfayrRE6V9ZNTVqkFQ8OWJ5SFR8
	 NJ+lngQHUg3ewRu5+Ko+xM6ePe5uOM54H2B+t0b/6ag5Lvuj0OIUmbEhVLkRj+zRSl
	 4bGRpJyOETzIXpkRgrgCpQzvzRrcMXkyFTuHoapogJgDJl6un4nmfC8C232oOFhHaH
	 4byEuwr3B1dTQ==
Received: from benjamin-XPS-13-9310 (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4798E17E0EB0;
	Mon, 07 Dec 2026 15:07:51 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	heiko@sntech.de
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@collabora.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v4 4/4] media: verisilicon: Add RFC support for VP9
Date: Mon,  7 Dec 2026 15:07:43 +0100
Message-ID: <20261207140744.63544-5-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207140744.63544-1-benjamin.gaignard@collabora.com>
References: <20261207140744.63544-1-benjamin.gaignard@collabora.com>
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

Reference frame compression is a feature which allow to save
memory bandwidth by decreasing the number of read and write requests
on memory bus.
The drawback is that it requires to allocate more memory so this
feature activation depend on a kernel configuration flag (like done
for HEVC).

Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
---
 drivers/media/platform/verisilicon/Kconfig    |  8 +++++++
 .../platform/verisilicon/hantro_g2_vp9_dec.c  | 24 ++++++++++++++++++-
 .../media/platform/verisilicon/hantro_hw.h    |  3 +++
 .../media/platform/verisilicon/hantro_vp9.c   |  8 +++++++
 4 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/Kconfig b/drivers/media/platform/verisilicon/Kconfig
index 3272a24db71d2..a3a12b09db72a 100644
--- a/drivers/media/platform/verisilicon/Kconfig
+++ b/drivers/media/platform/verisilicon/Kconfig
@@ -29,6 +29,14 @@ config VIDEO_HANTRO_HEVC_RFC
 	  Enable the reference frame compression feature for the HEVC codec.
 	  It will use more memory but save bandwidth on memory bus.
 
+config VIDEO_HANTRO_VP9_RFC
+	bool "Use reference frame compression for VP9"
+	depends on VIDEO_HANTRO
+	default n
+	help
+	  Enable the reference frame compression feature for the VP9 codec.
+	  It will use more memory but save bandwidth on memory bus.
+
 config VIDEO_HANTRO_IMX8M
 	bool "Hantro VPU i.MX8M support"
 	depends on VIDEO_HANTRO
diff --git a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
index 78933aad2db80..fe0628c9bffec 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
@@ -141,6 +141,18 @@ static void config_output(struct hantro_ctx *ctx,
 
 	dst->mv_addr = hantro_mv_get_buf_addr(ctx, dst->base.vb.vb2_buf.index);
 	hantro_write_addr(ctx->dev, G2_OUT_MV_ADDR, dst->mv_addr);
+
+	if (ctx->vp9_dec.use_compression) {
+		dst->rfc_luma_addr =
+			hantro_rfc_get_luma_buf_addr(ctx, dst->base.vb.vb2_buf.index);
+		dst->rfc_chroma_addr =
+			hantro_rfc_get_chroma_buf_addr(ctx, dst->base.vb.vb2_buf.index);
+	} else {
+		dst->rfc_luma_addr = 0;
+		dst->rfc_chroma_addr = 0;
+	}
+	hantro_write_addr(ctx->dev, G2_OUT_COMP_LUMA_ADDR, dst->rfc_luma_addr);
+	hantro_write_addr(ctx->dev, G2_OUT_COMP_CHROMA_ADDR, dst->rfc_chroma_addr);
 }
 
 struct hantro_vp9_ref_reg {
@@ -150,6 +162,8 @@ struct hantro_vp9_ref_reg {
 	const struct hantro_reg ver_scale;
 	u32 y_base;
 	u32 c_base;
+	u32 rfc_y_base;
+	u32 rfc_c_base;
 };
 
 static void config_ref(struct hantro_ctx *ctx,
@@ -173,6 +187,8 @@ static void config_ref(struct hantro_ctx *ctx,
 
 	hantro_write_addr(ctx->dev, ref_reg->y_base, buf->luma_addr);
 	hantro_write_addr(ctx->dev, ref_reg->c_base, buf->chroma_addr);
+	hantro_write_addr(ctx->dev, ref_reg->rfc_y_base, buf->rfc_luma_addr);
+	hantro_write_addr(ctx->dev, ref_reg->rfc_c_base, buf->rfc_chroma_addr);
 }
 
 static void config_ref_registers(struct hantro_ctx *ctx,
@@ -189,6 +205,8 @@ static void config_ref_registers(struct hantro_ctx *ctx,
 			.ver_scale = vp9_lref_ver_scale,
 			.y_base = G2_REF_LUMA_ADDR(0),
 			.c_base = G2_REF_CHROMA_ADDR(0),
+			.rfc_y_base = G2_REF_COMP_LUMA_ADDR(0),
+			.rfc_c_base = G2_REF_COMP_CHROMA_ADDR(0),
 		}, {
 			/* Golden */
 			.width = vp9_gref_width,
@@ -197,6 +215,8 @@ static void config_ref_registers(struct hantro_ctx *ctx,
 			.ver_scale = vp9_gref_ver_scale,
 			.y_base = G2_REF_LUMA_ADDR(4),
 			.c_base = G2_REF_CHROMA_ADDR(4),
+			.rfc_y_base = G2_REF_COMP_LUMA_ADDR(4),
+			.rfc_c_base = G2_REF_COMP_CHROMA_ADDR(4),
 		}, {
 			/* Altref */
 			.width = vp9_aref_width,
@@ -205,6 +225,8 @@ static void config_ref_registers(struct hantro_ctx *ctx,
 			.ver_scale = vp9_aref_ver_scale,
 			.y_base = G2_REF_LUMA_ADDR(5),
 			.c_base = G2_REF_CHROMA_ADDR(5),
+			.rfc_y_base = G2_REF_COMP_LUMA_ADDR(5),
+			.rfc_c_base = G2_REF_COMP_CHROMA_ADDR(5),
 		},
 	};
 
@@ -835,7 +857,7 @@ config_registers(struct hantro_ctx *ctx, const struct v4l2_ctrl_vp9_frame *dec_p
 		hantro_reg_write(ctx->dev, &g2_strm_swap, 0xf);
 		hantro_reg_write(ctx->dev, &g2_dirmv_swap, 0xf);
 		hantro_reg_write(ctx->dev, &g2_compress_swap, 0xf);
-		hantro_reg_write(ctx->dev, &g2_ref_compress_bypass, 1);
+		hantro_reg_write(ctx->dev, &g2_ref_compress_bypass, !ctx->vp9_dec.use_compression);
 	} else {
 		hantro_reg_write(ctx->dev, &g2_strm_swap_old, 0x1f);
 		hantro_reg_write(ctx->dev, &g2_pic_swap, 0x10);
diff --git a/drivers/media/platform/verisilicon/hantro_hw.h b/drivers/media/platform/verisilicon/hantro_hw.h
index 8dff060f8a49f..b85ca5acf5275 100644
--- a/drivers/media/platform/verisilicon/hantro_hw.h
+++ b/drivers/media/platform/verisilicon/hantro_hw.h
@@ -232,6 +232,7 @@ struct hantro_vp9_frame_info {
  * @active_segment: number of active segment (alternating between 0 and 1)
  * @feature_enabled: segmentation feature enabled flags
  * @feature_data: segmentation feature data
+ * @use_compression: use reference frame compression
  */
 struct hantro_vp9_dec_hw_ctx {
 	struct hantro_aux_buf tile_edge;
@@ -258,6 +259,8 @@ struct hantro_vp9_dec_hw_ctx {
 	unsigned int active_segment;
 	u8 feature_enabled[8];
 	s16 feature_data[8][4];
+
+	bool use_compression;
 };
 
 /**
diff --git a/drivers/media/platform/verisilicon/hantro_vp9.c b/drivers/media/platform/verisilicon/hantro_vp9.c
index 6f7995076610b..39aafa0af564a 100644
--- a/drivers/media/platform/verisilicon/hantro_vp9.c
+++ b/drivers/media/platform/verisilicon/hantro_vp9.c
@@ -12,6 +12,11 @@
 #include "hantro_hw.h"
 #include "hantro_vp9.h"
 
+static bool vp9_use_compression = IS_ENABLED(CONFIG_VIDEO_HANTRO_VP9_RFC);
+module_param_named(vp9_use_compression, vp9_use_compression, bool, 0644);
+MODULE_PARM_DESC(vp9_use_compression,
+		 "Use reference frame compression for VP9");
+
 #define POW2(x) (1 << (x))
 
 #define MAX_LOG2_TILE_COLUMNS 6
@@ -209,6 +214,9 @@ int hantro_vp9_dec_init(struct hantro_ctx *ctx)
 
 	init_v4l2_vp9_count_tbl(ctx);
 
+	vp9_dec->use_compression =
+		vp9_use_compression & hantro_needs_postproc(ctx, ctx->vpu_dst_fmt);
+
 	return 0;
 
 error:
-- 
2.53.0

