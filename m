Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762808;
	b=YOoPfznbwB+GmsknLFM7gz68mU3FNKdNr0SWrBbArZ4ehrhUczcUJfYOZNOYm1N4mAEq
	 pJgoi2M+cCyIRSgnpikHjtBZQm8eVF6lj/qWjl+QFpjlpAi7W/bZWa/b56jBqbJlNlEps
	 07O0yqmzVo03EgycQyqlVyYPs1VA+c53LMroSkr4G9dkobO3q2oBRC4KNqWUB18e7GJkP
	 i13T1ebcQ1H0p3n2p62ImI26fK+qBdqOhmv5Ci633+e6vpinl8WxoJu2+uvdlGiVOajPM
	 WHAQVRSIQm7CneClNUFLUHURraAXf/URH2VKNdz0888CdbotFPICHSVm8A5rFYhpeLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vL1ToazIkcw6UtCgnv2svmRKyTSXveM2wVcD6Y4rEEE=;
	b=STCPsOSgjfDqByL4gH7RncQHlHb9ElOyeUy4/ZZqqd6DLxMajGUd12UV+ukgRa5yNmRJ
	 nQ1nSxLzzRTH55qxFG42AAYoswQhtKVUcYf1iGBGbQsFsAP7LcdwY0X3NPSfogiOXTiQj
	 LMEusHIqc7oIAM6ZHS4eANO4ux0/bTiZC8B4GDU63hH8BpzSZ3SpMj11u4fdpyqodBudr
	 gEmyWS9t8hMqmRKQCqzQwq5gMC6nttXt2iaWU8AJEtrWtfmDBtx2KueoIEGpFYZFBUYdH
	 Gk27vk186XWThYg4Jiuzfg/pdFgcWfRO7Vk468Lw+PRxS+ffTXiEEdZ0o97CPR0vY/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFKmaFRz;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8138606A693
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 00:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8138606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFKmaFRz
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf49fea8a8so5620735e9.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762806; x=1799367606; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vL1ToazIkcw6UtCgnv2svmRKyTSXveM2wVcD6Y4rEEE=;
        b=yFKmaFRzQj8G4Gs24RC14+KD+1BltA4S8uT3nIQAOyXbPyoMcmWXgmnt/1V9TYLXLz
         lft9Tl+T0ADIhudCqVAT5X6otJYlRwSGEOgeY+l6JlnG/6Icpb8GxJ8mZI33lRLIxPzl
         MPQYAygef8fvyoOQw83MObYx7aDv0TylX37iRobH85EdCOp5oGfskcrlauZxxxE3SHEH
         W/nsM27Dem0yB3PyTa+xpETJdH9NONth2qjZAuuBKMXP3oWWxcXYpq1nvRVToxobzVSo
         stDc8EjupW1Z9Svk77oZCDOLQhkpVn0tX9D6m3vXCthJ/yC/r52BMU5GdO2cqPgernrq
         8OdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762806; x=1799367606;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vL1ToazIkcw6UtCgnv2svmRKyTSXveM2wVcD6Y4rEEE=;
        b=feCVkNEjNhD7gpRE9XFQhebc1xVd9wJKdEOAPiH5IU9rPV2pCnh+JIbRolu+oXSzRX
         BbGkrk/vDLbWIfwlan50ShPNY92TE85dn0zD6/PRIQwoDDD8oApRONk0H5xizfbzonGD
         8mam4wT9a7VK9Xdocg8Y2Sq7MnrnTQ+drJrE393WunV/C2ZX+octC1tedBCcfBykNszo
         c7EL43yJFdaQ66vOTHGICTU+ZBQkdXbtoEGB9qPqaLF4b7TWQKXo/O9hevsRlcMpNuDI
         IR+f4iKsvUepI72O19Fs9AFSGDCD1/L0AOgjdNLpXyTR9D6mqVyMIRf1J+1xvXE+J+AY
         s+ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFWHp3b4ljXCtYRlJpI/eVOnbiWvhRR3/Mtc3AKcvSbWVQe89b3tP13EWAgmgZjmpMGLfvenwUZdB2M3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfibk2KkO2EB2QwhwdP9MobQW5eM0ByCTUPsM6DarnnvNmJ5/D
	v3b+E6I3qQnHMwJWGquuMcWJRfQItdnENGmINcoYuin+ZwVXxFa5LZTh
X-Gm-Gg: AZFdTZeS6JlWIcj6ZYZKM+vA46/cLfPuoDFIioj8Z6sTnqdZBYL6bgN8W/xrYrLFGh9
	5u6u4q41g+PQq5mR2iWwyHAGhnz9s/y3uvg36dC2bTXtNal/htKUUpsSHptXKs7uxd420jnQef6
	kBxJ6m+XiLVd+F7em/kBGAgUNHonNVssMp9ptU0ce5dDBtXB/3Ot4malN6SO8YEPb+xT2w5/5wD
	z2drguCmqyvLWrj2f65cCuxebDZyAVXWUbyq46UUT1N4jFWQ0TMSGycm/W+THINvIwsAurqnV1t
	5aWCJEGUpYNY4I6RsaB+g3Lda1D6sc9JZIXeAVDRwhjCglErzOM4erT9ngcuYLFH535ici3ouEV
	6CSm/Oyqojw6C9n/8YldUVavrV7Ruqtvc4V5kXFwVJ3M2djK7FgUBJ12Gb4fjyjBn4FrK48OO46
	1H+T2UQ5NB8EJ24BGA6Fq9vDP/T24RvSsSWS+hervtdRwhJdS6igWplVmK4jCbufFh0ntSt+QH+
	34PdK/67iYxwC2fUhx6J3/AdKv2XbJbjzm+BSwJw9NyeYe18scbkmtc1ZEEfKN6QwKOKVu9DwTL
	+B0/3KaQdfd7qXJHTzeCt22xZlEoJY5bXolS39yEpN8I+2Emer3qnOynkA==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a92 with SMTP id 5b1f17b1804b1-4bf39370bc8mr209304885e9.9.1798762806079;
        Thu, 31 Dec 2026 16:20:06 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:05 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:58 +0300
Subject: [PATCH 1/4] media: verisilicon: hevc: Reallocate the tile buffers
 when they are too small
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-1-d4670d050f40@gmail.com>
References: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
In-Reply-To: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Arun Iyengar <aiyengar1990@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=4695;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=O57WCxmgh0MGOBDeOvxTYqcqJmkjF2tUovX5yHuSFEU=;
 b=zr+Xy3T8V+1ItBXvBOJq+eEam3RBwrUjh1huSa7HKa7BZfHpD2EupLmY8xgO8C8woz7b3078F
 cy5ZIf5vRl7DDx8fA1rH+47hvdQsHKQICllMiuhqCgeKeKA82GFULgE
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

tile_buffer_reallocate() keeps the tile filter, SAO and BSD buffers as
long as the number of tile columns doesn't grow. Their sizes also scale
with the frame height and the bit depth, though, and the hardware is
programmed with the buffers as they are.

When the CAPTURE format is not NV12_4L4, hantro_hevc_validate_sps()
doesn't tie the SPS size to the format, so the height can change from
one request to the next. A first frame 64 lines high with two tile
columns allocates a 3072 byte SAO buffer; a following 2160 line frame
with the same two columns needs 104448 bytes, but the old buffer is
reused and the decoder writes past it.

Compute the three sizes first and only reuse the buffers if each of them
is big enough, as was done for the VPU981 AV1 tile buffers. The
num_tile_cols_allocated field is no longer used, so remove it.

Fixes: cb5dd5a0fa51 ("media: hantro: Introduce G2/HEVC decoder")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_hevc.c | 31 +++++++++++++++---------
 drivers/media/platform/verisilicon/hantro_hw.h   |  2 --
 2 files changed, 20 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_hevc.c b/drivers/media/platform/verisilicon/hantro_hevc.c
index 951ecc27ca..83aece426d 100644
--- a/drivers/media/platform/verisilicon/hantro_hevc.c
+++ b/drivers/media/platform/verisilicon/hantro_hevc.c
@@ -80,11 +80,25 @@ static int tile_buffer_reallocate(struct hantro_ctx *ctx)
 	const struct v4l2_ctrl_hevc_sps *sps = ctrls->sps;
 	unsigned int num_tile_cols = pps->num_tile_columns_minus1 + 1;
 	unsigned int height64 = (sps->pic_height_in_luma_samples + 63) & ~63;
-	unsigned int size;
+	unsigned int filter_size, sao_size, bsd_size;
 	int ret;
 
-	if (num_tile_cols <= 1 ||
-	    num_tile_cols <= hevc_dec->num_tile_cols_allocated)
+	if (num_tile_cols <= 1)
+		return 0;
+
+	filter_size = (VERT_FILTER_RAM_SIZE * height64 * (num_tile_cols - 1) *
+		       ctx->bit_depth) / 8;
+	sao_size = (VERT_SAO_RAM_SIZE * height64 * (num_tile_cols - 1) *
+		    ctx->bit_depth) / 8;
+	bsd_size = BSD_CTRL_RAM_SIZE * height64 * (num_tile_cols - 1);
+
+	/*
+	 * The sizes depend on the frame height and the bit depth as well as
+	 * on the number of tile columns, so check the sizes themselves.
+	 */
+	if (hevc_dec->tile_filter.size >= filter_size &&
+	    hevc_dec->tile_sao.size >= sao_size &&
+	    hevc_dec->tile_bsd.size >= bsd_size)
 		return 0;
 
 	/* Need to reallocate due to tiles passed via PPS */
@@ -92,26 +106,21 @@ static int tile_buffer_reallocate(struct hantro_ctx *ctx)
 	hantro_free_aux_buf(ctx, &hevc_dec->tile_sao);
 	hantro_free_aux_buf(ctx, &hevc_dec->tile_bsd);
 
-	size = (VERT_FILTER_RAM_SIZE * height64 * (num_tile_cols - 1) * ctx->bit_depth) / 8;
 	hevc_dec->tile_filter.attrs = DMA_ATTR_NO_KERNEL_MAPPING;
-	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->tile_filter, size);
+	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->tile_filter, filter_size);
 	if (ret)
 		goto error;
 
-	size = (VERT_SAO_RAM_SIZE * height64 * (num_tile_cols - 1) * ctx->bit_depth) / 8;
 	hevc_dec->tile_sao.attrs = DMA_ATTR_NO_KERNEL_MAPPING;
-	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->tile_sao, size);
+	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->tile_sao, sao_size);
 	if (ret)
 		goto error;
 
-	size = BSD_CTRL_RAM_SIZE * height64 * (num_tile_cols - 1);
 	hevc_dec->tile_bsd.attrs = DMA_ATTR_NO_KERNEL_MAPPING;
-	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->tile_bsd, size);
+	ret = hantro_allocate_aux_buf(ctx, &hevc_dec->tile_bsd, bsd_size);
 	if (ret)
 		goto error;
 
-	hevc_dec->num_tile_cols_allocated = num_tile_cols;
-
 	return 0;
 
 error:
diff --git a/drivers/media/platform/verisilicon/hantro_hw.h b/drivers/media/platform/verisilicon/hantro_hw.h
index 2d12e605cb..c5f68182d1 100644
--- a/drivers/media/platform/verisilicon/hantro_hw.h
+++ b/drivers/media/platform/verisilicon/hantro_hw.h
@@ -150,7 +150,6 @@ struct hantro_hevc_dec_ctrls {
  * @ref_bufs_poc:	Internal reference buffers picture order count
  * @ref_bufs_used:	Bitfield of used reference buffers
  * @ctrls:		V4L2 controls attached to a run
- * @num_tile_cols_allocated: number of allocated tiles
  * @use_compression:	use reference buffer compression
  */
 struct hantro_hevc_dec_hw_ctx {
@@ -163,7 +162,6 @@ struct hantro_hevc_dec_hw_ctx {
 	s32 ref_bufs_poc[NUM_REF_PICTURES];
 	u32 ref_bufs_used;
 	struct hantro_hevc_dec_ctrls ctrls;
-	unsigned int num_tile_cols_allocated;
 	bool use_compression;
 };
 

-- 
2.98.0

