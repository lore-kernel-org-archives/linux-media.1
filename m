Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575245;
	b=XJeIZZgxTdESmOraKt/dY6pL/w3G/1OOrrwMqaqo/1czFjYg8kGn180FcIXfVx0jjQYu
	 u/o8iNpOo70BHcXQxobksprZymFVzyR6QlC+5Pn+vpFk4w5CINZYkBNjEqe2fgiFppjYa
	 JByLkOa4wdOWSK1FYaiPWnR0IR41b49n3z0gqApjXPvzP1ny0GVb4MrhxPNKL0xLxWoRa
	 jabHLEJElMJAhos4mNcQ/6m+MCQz/8Vy2hGlfHd+aN7XtR3yTRBQcUf8YELrPlrnD4MYx
	 /6WdEkoPnzFt2vNH4cLkI8xVJDuhmOQZgDbnRZObnHlAen4UCFwl89ILgr8QpHRWIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZMEJ/ysC+gvr109c9lKJCa5inaguPL/2l82PJozvkH0=;
	b=wFAYI3Knx2TSCS3cJypYIHLanSceWg74/WAbjGSfnGbC1V93YbBr6/z6RFo0Lh653LFH
	 7N04orIqEO7ZHR8tbZkcHaTCAG3Gcz4b9vE83FBxpu9oiyHfXBXY0eZkMML6O1kewW/Ed
	 TAeQpPL6SD/v+DKCKYiLcBvdG8gfCYxd0p69Txd6Lv0dbLElao5pO/FJEwn1wDuXPFfHr
	 h+y4sCFcS9XsKlnPNgXj/iTVN+rZVQcBQfYZj17qMogGIHTfS/7eDnPvVeaBGwoUv8J/g
	 QVc+WgKQMOF3J0xidpw+oXa69aFSfx6rqTUJY/4cqnIG9JZwdx8Ue4V0t9scG9FU7Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4NtsGs5;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0273E606A698
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 20:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0273E606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4NtsGs5
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9c28596b3so1248158a91.0
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 12:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575244; x=1799180044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMEJ/ysC+gvr109c9lKJCa5inaguPL/2l82PJozvkH0=;
        b=j4NtsGs54MAQBHbpQYntFXudhjK1YjN/UwmU6AY0fhqATak/q8Ee1sps+66qRAscqN
         qyWapEuNkVTHVBjBxIESN6ZaVab1qDArTNQnNGKeAp5zb6j8YCjxh4TLcxLnJ3uws0hi
         1ExkeYaqHm0dTf0PTSH0JaBSIJlEjvQhJuv00GjXkvxD4JurKEFM+iIrSD/B01WyeIBH
         BEtmeALWjtPcm7rZv9eTQCzX8v2wkKTVn10EjWEd1XTIh/lAXDu/5m293g0bQUOldv4C
         fuH57KN7BiOcEh71tUm9M1DRZrj7jqiB5BKdPX6UOQkSPrB3wmJZP/BAiktc0AHC9fq9
         O5RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575244; x=1799180044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMEJ/ysC+gvr109c9lKJCa5inaguPL/2l82PJozvkH0=;
        b=pRrBgENSbhzTIBbZzi3u21WVLxwzQejLETGp1cs4hDOJGELclKYH24+e1Ykn5+H5D6
         yXMASbAvp53q/mwVc+fOX0iGaYDQkGaxwOPJHF7+UVl4v1IBf6PY8kkhxGLkHVTSxWoA
         AuZxUQIv8Ek/3lxlR76ABpdnU2XsC+MhWQJ+KuFvZ+KOCZYSpOEre3e2wQltDL2xFMg4
         LKcIHuLojMCqo7FyTqH7bYV0CizYKuzPbnvVfVqqSOQ7xzJnlVb9ByemNtV1+4sHJlss
         QwjkKEQZhkWcDTA2+VUttMDllgt2qW62dOVcLhWkDyZKw+7Q15DmmIPselI50LsFQqop
         rlOQ==
X-Gm-Message-State: AB4q+uFkS+v1X5pcx+MAdqS8IoYmqYhWhhpfsXflogx74PSO4nOPb4cr
	2YMOsde6LVIVjOd4Hgu+oULF6jvDxmm+HGWTGtMU4NcEClL/NPEDLAtI62GFL4Qe
X-Gm-Gg: AZFdTZfS9ukAr/8SRzUgbT4mDQ15fRV5InNAhBOhmnt7Z3eH9jaalKPFeMz0R8y58AH
	JcGndVnNor4ilgMiGKEMM9blDx2Ei0iJCghSZ8N8Vxw9irIq/UDcCHQfrb3YCui+leo/sAKA8IE
	AwukCPbtJBu1gmw3g+VK5TSftTLyOxqohWET745dDVSOxju08pFq86iaeZQLli+OHeNaNGsK3oN
	bIEgY1Z5lnFlKFs3z240r2q2ZLypPzyRB/m1xqVO01rayI+oyYfUFobWQNjzoOP74TFBnzUtzVJ
	djUVOg7i5z+4Ie+yQwXyhnmUPlvJWQ/84kdpD8togohA6P7NzHPTN8hHS+LLuGOPQgVyt2NzPnR
	Oa3VyTyBB+XB6y4jgel5DWNycGNKlR2fgsUHTHi35Wonq45XAyj5PZVusmvsWvqOsbQjcbl3XnU
	ZRa6CfEx2kghYlUAbEYGWQ6lR9M2rcmTqLhxsAwU55ZkcMWpXx+sU+1IcjMQfBJ+Sx2kLHNNTW6
	rBvhhP6i/iPVPEt4ohyc8cgZ2To+VMiXuskPKJhm5lbuFTTzMNOCfNumRlNF771X/qw6vEj271/
	sYfUBD5Tk/8H/209Vj7MqHUC6QjdfJPsqwotxtpCihPSRVEgyBoRIU+rRfzkMtTAZzOarMcBFWz
	tQTilyEUtRmyFqJ0wXlDBFQPrJIzv
X-Received: by 2002:a17:90a:c2c5:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3bbbb4a2391mr35072036a91.5.1798575244325;
        Tue, 29 Dec 2026 12:14:04 -0800 (PST)
Received: from FAIZEL-KB.. ([2001:569:52f5:4b00:be8f:1611:d40d:b485])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm48067088a91.5.2026.12.29.12.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:14:03 -0800 (PST)
From: Faizel K B <faizel.kb@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Robert Mader <robert.mader@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	libcamera-devel@lists.libcamera.org,
	linux-kernel@vger.kernel.org,
	Faizel K B <faizel.kb@gmail.com>
Subject: [PATCH v3 2/2] media: rockchip: rkcif: Honour the requested bytesperline
Date: Tue, 29 Dec 2026 13:13:35 -0700
Message-ID: <20261229201335.583822-3-faizel.kb@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229201335.583822-1-faizel.kb@gmail.com>
References: <20261229201335.583822-1-faizel.kb@gmail.com>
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

The DMA uses bytesperline as the line stride, which must be a multiple
of 8 bytes, but the driver fills the format with v4l2_fill_pixfmt_mp(),
which doesn't align it. Any larger bytesperline requested by userspace
is also replaced with the minimum.

Use v4l2_fill_pixfmt_mp_aligned() to align bytesperline to 8 bytes and
keep a larger requested value, up to the limit of the line width
register. On the DVP, program the line width from bytesperline, keeping
the current value as the minimum.

This allows DMA-BUF importers that need a larger stride alignment to
use the buffers directly.

Signed-off-by: Faizel K B <faizel.kb@gmail.com>
---
 drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c  | 4 ++++
 drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 3 +++
 drivers/media/platform/rockchip/rkcif/rkcif-common.h       | 1 +
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c       | 5 ++++-
 4 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c
index dbaf7636aeeb..64a37d6877e2 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c
@@ -20,6 +20,8 @@
 #include "rkcif-regs.h"
 #include "rkcif-stream.h"
 
+#define RKCIF_DVP_MAX_BYTESPERLINE 0x7ff8 /* VIR_LINE_WIDTH: 15 bits */
+
 static const struct rkcif_output_fmt dvp_out_fmts[] = {
 	{
 		.fourcc = V4L2_PIX_FMT_NV16,
@@ -689,6 +691,7 @@ static int rkcif_dvp_start_streaming(struct rkcif_stream *stream)
 	val = stream->pix.width;
 	if (active_in_fmt->fmt_type == RKCIF_FMT_TYPE_RAW)
 		val = stream->pix.width * 2;
+	val = max(val, stream->pix.plane_fmt[0].bytesperline);
 	rkcif_dvp_write(rkcif, RKCIF_DVP_VIR_LINE_WIDTH, val);
 
 	val = RKCIF_XY_COORD(stream->pix.width, stream->pix.height);
@@ -827,6 +830,7 @@ int rkcif_dvp_register(struct rkcif_device *rkcif)
 		stream->interface = interface;
 		stream->out_fmts = rkcif->match_data->dvp->out_fmts;
 		stream->out_fmts_num = rkcif->match_data->dvp->out_fmts_num;
+		stream->max_bytesperline = RKCIF_DVP_MAX_BYTESPERLINE;
 		stream->queue_buffer = rkcif_dvp_queue_buffer;
 		stream->start_streaming = rkcif_dvp_start_streaming;
 		stream->stop_streaming = rkcif_dvp_stop_streaming;
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 4e172366f258..796aee9aea95 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -24,6 +24,8 @@
 #include "rkcif-regs.h"
 #include "rkcif-stream.h"
 
+#define RKCIF_MIPI_MAX_BYTESPERLINE 0xffff8 /* VLW: 20 bits */
+
 #define RK3568_MIPI_CTRL0_HIGH_ALIGN  BIT(31)
 #define RK3568_MIPI_CTRL0_UV_SWAP_EN  BIT(7)
 #define RK3568_MIPI_CTRL0_COMPACT_EN  BIT(6)
@@ -1052,6 +1054,7 @@ int rkcif_mipi_register(struct rkcif_device *rkcif)
 			stream->interface = interface;
 			stream->out_fmts = mipi_out_fmts;
 			stream->out_fmts_num = ARRAY_SIZE(mipi_out_fmts);
+			stream->max_bytesperline = RKCIF_MIPI_MAX_BYTESPERLINE;
 			stream->queue_buffer = rkcif_mipi_queue_buffer;
 			stream->start_streaming = rkcif_mipi_start_streaming;
 			stream->stop_streaming = rkcif_mipi_stop_streaming;
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index 08a213438d34..63e5a221cd73 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -145,6 +145,7 @@ struct rkcif_stream {
 	struct rkcif_interface *interface;
 	const struct rkcif_output_fmt *out_fmts;
 	unsigned int out_fmts_num;
+	u32 max_bytesperline;
 
 	/* in ping-pong mode, two buffers can be provided to the HW */
 	struct rkcif_buffer *buffers[2];
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
index b117ba57bc75..64cb6246609d 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -23,6 +23,7 @@
 #define CIF_MIN_HEIGHT	 64
 #define CIF_MAX_WIDTH	 8192
 #define CIF_MAX_HEIGHT	 8192
+#define CIF_BYTESPERLINE_ALIGN 8
 
 static inline struct rkcif_buffer *to_rkcif_buffer(struct vb2_v4l2_buffer *vb)
 {
@@ -344,7 +345,9 @@ static int rkcif_stream_fill_format(struct rkcif_stream *stream,
 	fmt = rkcif_stream_find_output_fmt(stream, true, pix->pixelformat);
 	height = clamp_t(u32, pix->height, CIF_MIN_HEIGHT, CIF_MAX_HEIGHT);
 	width = clamp_t(u32, pix->width, CIF_MIN_WIDTH, CIF_MAX_WIDTH);
-	ret = v4l2_fill_pixfmt_mp(pix, fmt->fourcc, width, height);
+	ret = v4l2_fill_pixfmt_mp_aligned(pix, fmt->fourcc, width, height,
+					  CIF_BYTESPERLINE_ALIGN,
+					  stream->max_bytesperline);
 	if (ret)
 		return ret;
 
-- 
2.43.0

