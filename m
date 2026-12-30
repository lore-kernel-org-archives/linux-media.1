Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630635;
	b=Y02h1zSbo0XffS682C/V1DpxKd3SxwwHfXoB+M8VtD061HKVP+AK99XH6CMkoYYAMDrV
	 We78oTtvZuUFts1/pg/THg7DATDDme1hlnJT6h5+3p0gpgCo10MOuIrFjDKPUI7Y4CqV0
	 5nkYPLZdUL0F//OPGESdmK7afKTsLBEOc9KkOSE4GrKsOZ+URNy/k6ZkODnZ2ZeuLtT7K
	 7AqJos8nsw5u+WzXY8T02ive9dbB8V6l9RMsVLNj36XTewe80NvJJjVtozEKPSGWaV1Nh
	 2ivdBVm5jj2lZKHHUtRMZAs1cjzFoL7sDahR22rsQUv9z3Xs3NgsQswFE7DCdegjbxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PZKQVCV7yjhEwE3l+F+hGjVlGFiaJbUNkJxvVyqsLvY=;
	b=Mfh6dWJ6icCwu3TSFqF/wFLXO3YFaNNF9Ed2xqrQxFk0nB2J1q0v8+AFuNtTcXY0q6ii
	 s0TH2vOqrAcjAsHYf7QwJaqPq8kLR/f6JKT+17YQ8B+AvJhmFALrZeEmc0gwcfYKZofAH
	 okyQOK04gIh7hxiaEoauqK0I12wO14uF2GsDUSSkVkiXWu4Czc64cAYc7AgJl6OKc+miX
	 VDg30C2YsuSWsjA+QRwyV8wrlHelefbGIrNXLnIbl2NW7itfA5HfZwEgi0VBaI+pxQrjq
	 dkU2AGTas+p9CwumpE7BNVV6aA/fjmCDFbwSfituWtMzzFYXs0bz3cxn9DXXuzZ3vnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2Xl3anI;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1FD60A5BC1
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B1FD60A5BC1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2Xl3anI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so60793195e9.2
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630632; x=1799235432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PZKQVCV7yjhEwE3l+F+hGjVlGFiaJbUNkJxvVyqsLvY=;
        b=X2Xl3anImrzUE/2SECetCU/1MITXVye7HqwmBx5Na4/wLWy/VVJ+k4orLIzTEKeJ4R
         bZR49xxPIEz/orTjk7/fUDRedPVaEObJBf/yYRVpgrsx0hmfUvV3k2DpPZQBARaCjuwh
         rKhj2Cnw02SluQ/ZbPNfgGuvzD/6d09xtKwgq8bCKjXX4A8dt0aEL2xOgN2JI5qve5lg
         M8i4yQUfEWicixlug1RQSeXghhy+rdyXlxsamEfmNqwLe6yFcGrzarHzOL2ihSlk8leZ
         sqiXfSkZOit1px3yhRT5Wbfzw8Ff/vfYxGH6Cdwz53lBVqnUJktXlRR83/XTsVRSlQzG
         JBMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630632; x=1799235432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PZKQVCV7yjhEwE3l+F+hGjVlGFiaJbUNkJxvVyqsLvY=;
        b=s/WnpnMHnkBlzyKgSw1kVVyv97hCAgwwSBqiHIwaJ2UiGiSlHnh/N3HOfcDh4U1Gcq
         4QVV+1eptG8oupjZ1wCkFLGoIrBrhw1moitKHxJtxby1cR4gfEUVoee/g9m/rFf1lzUW
         0EtMGKgUIN9KarsmreZIYwoxjf2SB2adClCRfHJvtjDtGx+QWmspdJMgTmkS7cvgmjgq
         2Z7/KsA+uxeb+RU9ZjdddyRTzLCDvK/KsEpC+EDdkcrygLy6y1l1yuMGzkvB0xXd4zi3
         kVgZxTUZbfJwfQK3lvj0M8yaRtjQfGPuQSEnAv2SuZQNXZVW+lmCpoNuFLHxGtvM10cw
         j2UQ==
X-Gm-Message-State: AB4q+uFg7o7AuXYI3xjqmhg9fOinK+BB0k1a0Xvkp6HY3bRi07zCy1wm
	/BqpkccDdSbdsBSrGKB+SOAGKsM8ku8/AToz+Tehb+0dDb5UClfoWJDr
X-Gm-Gg: AZFdTZdGqplZhYvbXBd0T6fiOHkMQzvzHdxDTYAio5ZWYb1+UwTPuFlx2W8j/zWwmgi
	8C69Jvky0tR5BUPYyWgX68v1nd6VCrXBQTaz86a83iyfgubf89T2ecJqGCZH22DhiaQdIWLVRZ/
	HECFWPIeLoDkOK6vJQ2/5+ZiQIxaSJa6MrCc3J8tFuG1JzdwgN2LctJaVTUxCLjxNLd/wsyx+e1
	K73mpLTY8TyIQEfHSt3MG73b8elAXKEmI/kNrMqKHEnVH3SYis0rB85eHGtEI2F59lUx2+X9ipf
	3g2gDTzBUgq77cctg+fHcx33SJkY2FHGQ25poACklrlHtYaeNPHR91acdLn9PKsdpTYwLGOCopQ
	9eGE/8EhKDIEe2+us/wzmxjd8t67sC0E/eIcEJlN8Z/0uFgKze9HZHy65guf+m7X56U1pzAmGls
	scJBw5tAs81dlPgLUZ8seFxSQMC5pDC/A405YHtozxc7h+NBr0NoNRISK90zp8yXZSvvS2Lgf7X
	rafhlB0SxgAS9nQgnkXSLKIru1wgkjve+x947pVEQ24z+YzvpJLCRsseG9WBJPvoDrFioki7wjE
	fjNitUcYWqnFp/+6HURexXEt0UrtPYbscuBNaVu3Z7xaBMlUhrmX+ZlZopwqP7Qxpwpci6N2e/D
	3ozPbYK/fi960usnDLHf6HwGWak/AGa+ghiOObgdf9JKXqEeMY5Y=
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdcf8916bfmr408590795e9.5.1798630631950;
        Wed, 30 Dec 2026 03:37:11 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm863584605e9.5.2026.12.30.03.37.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:11 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] media: rockchip: rkcif: Fix RGB888 capture width and crop on RK3568
Date: Wed, 30 Dec 2026 12:37:08 +0100
Message-ID: <20261230113709.1817123-2-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113709.1817123-1-b2rancourt@gmail.com>
References: <20261230113709.1817123-1-b2rancourt@gmail.com>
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

The RK3568 VICAP expects the RGB888 capture width and horizontal
crop origin in bytes. At 1280x720, programming the width in pixels
leaves the right part of each line unwritten. Programming the
horizontal origin in pixels can start the output inside a pixel.

Convert both horizontal values to bytes and check that they fit the
14-bit fields. At stream start, validate the RGB888 geometry and
program the crop origin under the same state lock. Packed YUV422
uses a different path: it is written in RAW8 mode, with two bytes
per pixel. RGB888 keeps its native write mode and needs separate
checks for the crop origin and the line width.

On an RK3566 with a TC358743 bridge at 1280x720p60, this restores the
full width and positions a 640x720 crop at (160,0).

With the software alignment checks temporarily disabled, a 640x720
crop at x=164 started at the requested pixel. x=165 gave the same
crop as x=164, and x=166 and x=167 started inside a pixel. This is
consistent with the hardware discarding the low two bits of the
byte offset. Require a four-pixel crop origin so that it is both
word-aligned and on a pixel boundary.

At x=160, widths 640 and 648 gave correctly aligned rows. Each
width from 641 through 647 corrupted the line layout with the
packed three-byte stride. Require an eight-pixel width, giving a
stride in multiples of 24 bytes.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../rockchip/rkcif/rkcif-capture-mipi.c       | 43 ++++++++++++++++++-
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 4e17236..d3e396a 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -29,6 +29,9 @@
 #define RK3568_MIPI_CTRL0_COMPACT_EN  BIT(6)
 #define RK3568_MIPI_CTRL0_CROP_EN     BIT(5)
 #define RK3568_MIPI_CTRL0_WRDDR(type) ((type) << 1)
+/* RGB888 uses 14-bit byte coordinates and 24-byte line alignment. */
+#define RK3568_MIPI_COORD_MAX          GENMASK(13, 0)
+#define RK3568_MIPI_RGB888_WIDTH_ALIGN     8
 
 #define RK3576_MIPI_CTRL0_HIGH_ALIGN  BIT(11)
 #define RK3576_MIPI_CTRL0_WRDDR(type) ((type) << 8)
@@ -897,6 +900,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	const struct rkcif_mipi_match_data *match_data;
 	struct v4l2_subdev_state *state;
 	u32 ctrl0 = 0, ctrl1 = 0, int_temp = 0, int_mask = 0, vlw = 0;
+	u32 crop_start = 0;
 	u16 height, width;
 	int ret = -EINVAL;
 
@@ -912,6 +916,24 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	vlw = stream->pix.plane_fmt[0].bytesperline;
 
 	match_data = stream->rkcif->match_data->mipi;
+	if (match_data == &rkcif_rk3568_vicap_mipi_match_data &&
+	    active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RGB888) {
+		const struct v4l2_rect *crop;
+
+		crop = v4l2_subdev_state_get_crop(state, RKCIF_IF_PAD_SRC,
+						  stream->id);
+		if (!crop || crop->left < 0 || crop->top < 0 ||
+		    crop->left > RK3568_MIPI_COORD_MAX / 3 ||
+		    crop->top > RK3568_MIPI_COORD_MAX ||
+		    width > RK3568_MIPI_COORD_MAX / 3 ||
+		    !IS_ALIGNED(crop->left, 4) ||
+		    !IS_ALIGNED(width, RK3568_MIPI_RGB888_WIDTH_ALIGN))
+			goto out;
+
+		width *= 3;
+		crop_start = RKCIF_XY_COORD(crop->left * 3, crop->top);
+	}
+
 	if (match_data->mipi_ctrl0)
 		ctrl0 = match_data->mipi_ctrl0(stream, active_out_fmt);
 
@@ -935,7 +957,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME1_VLW_Y, vlw);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME0_VLW_UV, vlw);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME1_VLW_UV, vlw);
-	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, 0x0);
+	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, crop_start);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_SET_SIZE,
 				RKCIF_XY_COORD(width, height));
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL1, ctrl1);
@@ -989,6 +1011,20 @@ static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, val);
 }
 
+static void rkcif_rk3568_mipi_set_crop(struct rkcif_stream *stream,
+				       u16 left, u16 top)
+{
+	const struct rkcif_output_fmt *active_out_fmt;
+
+	active_out_fmt = rkcif_stream_find_output_fmt(stream, false,
+						      stream->pix.pixelformat);
+	/* RGB888 crop coordinates are set when this stream starts. */
+	if (active_out_fmt && active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RGB888)
+		return;
+
+	rkcif_mipi_set_crop(stream, left, top);
+}
+
 irqreturn_t rkcif_mipi_isr(int irq, void *ctx)
 {
 	struct device *dev = ctx;
@@ -1039,7 +1075,10 @@ int rkcif_mipi_register(struct rkcif_device *rkcif)
 		interface->type = RKCIF_IF_MIPI;
 		interface->in_fmts = mipi_in_fmts;
 		interface->in_fmts_num = ARRAY_SIZE(mipi_in_fmts);
-		interface->set_crop = rkcif_mipi_set_crop;
+		if (rkcif->match_data->mipi == &rkcif_rk3568_vicap_mipi_match_data)
+			interface->set_crop = rkcif_rk3568_mipi_set_crop;
+		else
+			interface->set_crop = rkcif_mipi_set_crop;
 		interface->streams_num = 0;
 		ret = rkcif_interface_register(rkcif, interface);
 		if (ret)
-- 
2.56.1

