Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793022;
	b=eKdas+AtYuVGj3x5Cz5z7wRv3/8+gQZNCG+c+0KhItYZoyrKqidxFqZfjnhXt7oVkfwx
	 Gj8qogWm0NmZWND9YbmLNq4s2jkGZvE6f4fM7KAfaveRPnEYGyirW/frfYEaPBlM65dS7
	 ad/HBRam0rl8iHF7EN5GHjwqioybBWsrdV2GIeJe6uYPqvY2bpTHbxcJXjpn2/DxzNQL5
	 ihVDozpvf1IBmFNwzQ1OYsWD3kqiHNmjh+7BFvo2TrQ3uf9hv9QQ1BFkF5QgL6fxgjiPl
	 gZy22uFp5rpISwBgM/KYhvVPS2HJHyzFSwo33x5rq4JU11HfGh8YwTKBN/XgmMq6PHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793022;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kcRwvY4TS0bowzkiTyu83Pp9fN6qxuJdakeUUmDm0GA=;
	b=GQDhcqrPa+Rp4k2riZy4Y2eP60dOjocojwYJzGVgzY/RBjTzJTAU0V81BfKQHLX8o5C7
	 /lAhNNp7hzbatwL+9lfkAs1TMTQe1lCwi8r6395MzRiXEwcUTp7Oly7kqCz9WSKVj020f
	 //UQc4GgMUoADtTm0JhysxrO/2ZCNl/gmyHxzIgcSdMVwQMoL333AJOHJy/7ig14c5Yzl
	 UquzXsBSVeSB8qFGGYUmnjmuGh4SoGZ6KEAU2lYhKzM2/DfhM3tjpXggDUhWchHzlgH1+
	 x8AU4Ne9gsQ/bJAs2VYiAIr/fTWKW1J96V0bx6wQTl8ycz7LxbJ60MGfy/Ijn9tJXMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c328sDC9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B984D606A333;
	Wed,  9 Dec 2026 05:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c328sDC9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796793022;
	b=OSQ4Z600bper8c1AdWhL7UX8oeMOUTZ7ZRURkzX7ILg85G5GVHevgbbm3bIE+ozzE83N
	 U2+ynvy3n8jiSbCf5M1z56p6Hqq/Rr4kD3j5PHEHouFnUoaXq9TfPGXpa0ZMSw+DqXDGv
	 zPp/miqLFRuNC9QfgOD7wTD0nh4oEy9uTwF7XoTP7AaC+JI+27TNdkk59RM8waHRR8utP
	 ufT8bq/0DFgDnGGPWtInEGPqpU5QoKyPF7rdIrV2bm97FL0sMD2gs8eQ9t4TI+HwzG712
	 7z6rkkeyWxuZgONn+daeSvYgn9piJ6fJ0YWn6WF5WtV2TlABActRet/XC1wHyKBAlgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796793022;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kcRwvY4TS0bowzkiTyu83Pp9fN6qxuJdakeUUmDm0GA=;
	b=jzjh4yh+frd+Q47VYKkf5rP2VgNdgF33WF/4f/VBsXe3z4Mbeejrw8DfudPWfTgbpqff
	 sMMVhau0D8qZmQPcTOC0zOe8rBcnPloUuQuXmLIhe57RNyhwVZkB9QKlrXfJMI0ToRNM/
	 IvakPbdHM7ZIXn8ELfHEr01CfeHcIndHukvgRPPzhZrhBiwX8dNq9AV+TIIOsedYxdp1s
	 36jv5ZeP9bZdCyB7ctlYftzTB5TQcACGdaX7fWQYP9Vgf+L+ToPxbawvEjbM7lrT0imyD
	 oY0euICKNmxNjT9TL3NXYK8oFKyS6XJ1jbi2lRpcG5z7u2A4mjcn4H7/RlvmJ/9JGLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CDC881F00936;
	Wed,  9 Dec 2026 05:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793022;
	bh=kcRwvY4TS0bowzkiTyu83Pp9fN6qxuJdakeUUmDm0GA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c328sDC9Ab8BrtCjOtFFHBxfSwOuhwtsN6hg2Ejsd5FyAoyRpBhOLPABAiH3kpYf6
	 j7A3uI5UUCxEMfektaf6vGfuGABHXJfwFXTP0wq2+DJ//D+UBz2R7NiGJ9eUm9h5YR
	 jUK6cyIwlAytMErYfvtO9imxYkk+qWadSuQDQ7t8xHy5qts3/S2/mBX/yCYWucT4di
	 8YBVe5Tge9AcFCw192dlBcOjk+Bq5ZbZjKoZQMLopB3BTUnJnsZDvUAspslOGsAO05
	 00alKpCI2cKHzF3dJr5xaL2jrbKiW8f5q1sEBLEqt+/zp24oWb3wUiBXA6sIka9SrJ
	 HCoTZcnjO8EMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5AAA55171A;
	Wed,  9 Dec 2026 05:10:21 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Wed, 09 Dec 2026 13:10:17 +0800
Subject: [PATCH 1/5] media: i2c: it6625: report the real CSI-2 link
 frequency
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
Message-Id: <20261209-upstream-it6625-link-freq-fix-v1-1-01d5e1313154@ite.com.tw>
References: <20261209-upstream-it6625-link-freq-fix-v1-0-01d5e1313154@ite.com.tw>
In-Reply-To: <20261209-upstream-it6625-link-freq-fix-v1-0-01d5e1313154@ite.com.tw>
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793020; l=6158;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=rj1YRLFSyzSemOI2UaMFJgU0O/+Z2SXr7ZOaB2trNmE=;
 b=6tP17MceyVwae4K2AIaAmacgRS6cFmwS9VX22OaYX8JJ4eQMhb7INIagCqjYCOoGFmjgaVU6j
 7y5SvuKppieBzIhtHc2DsmqSpK7G2YJrkOE0Zq5cZgJQyFOYJfwHwmg
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

The IT6625 firmware sets the MIPI output rate from the input pixel clock
and the output format, but the driver reports a fixed V4L2_CID_LINK_FREQ
of 445.5 MHz (the 1080p60 RGB888 four-lane D-PHY rate), or 2.5 GHz for
three-trio C-PHY. Receivers that configure their PHY from
v4l2_get_link_freq() therefore pick the wrong rate whenever the actual
rate differs; 1080p60 UYVY8_1X16 on four lanes, for instance, runs at
about 297 MHz.

Report the link frequency through .get_mbus_config(), as
Documentation/driver-api/media/tx-rx.rst recommends for transmitters
without a user-configurable link frequency. Calculate it from the pixel
clock the firmware reports for the HDMI input, rather than from the
configured DV timings, which are never programmed into the chip; from
the active format; from the number of lanes or trios; and from split
mode, where each port carries half of the image at half the rate. Report
no link frequency while there is no stable input. Drop the fixed
link-frequency control, which no longer matches the bus.

Fixes: 142e5f00bd57 ("media: i2c: add driver for ITE IT6625/IT6626")
Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 drivers/media/i2c/it6625.c | 74 +++++++++++++++++++++++++++++-----------------
 1 file changed, 47 insertions(+), 27 deletions(-)

diff --git a/drivers/media/i2c/it6625.c b/drivers/media/i2c/it6625.c
index 76d80bc72d9a6aea40615ee8391481a4109393b5..62bb8bd91077cf032f8c00ab4459c35329c3866d 100644
--- a/drivers/media/i2c/it6625.c
+++ b/drivers/media/i2c/it6625.c
@@ -12,6 +12,7 @@
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/of_graph.h>
 #include <linux/regmap.h>
@@ -335,7 +336,6 @@ struct it6625 {
 	struct v4l2_ctrl *ctrl_audio_sampling_rate;
 	struct v4l2_ctrl *ctrl_audio_present;
 	struct v4l2_ctrl *ctrl_audio_type;
-	struct v4l2_ctrl *ctrl_link_freq;
 
 	struct delayed_work hpd_delayed_work;
 
@@ -399,22 +399,6 @@ struct it6625 {
 	struct delayed_work audio_refresh_work;
 };
 
-/*
- * Reported link frequency for every topology except the reference
- * exception below: D-PHY (any lane count) and one-/two-trio C-PHY.
- */
-static const s64 it6625_link_freq_default[] = {
-	445500000,
-};
-
-/*
- * IT6626 C-PHY, three trios: the confirmed hardware max C-PHY
- * capability, tested single-port/three-trio.
- */
-static const s64 it6626_cphy_3trio_link_freq[] = {
-	2500000000LL,
-};
-
 /*
  * Shared cap for every topology except the reference exception below:
  * IT6625 (no C-PHY support at all), IT6626 running D-PHY, and IT6626
@@ -462,11 +446,12 @@ it6625_get_timings_cap(struct it6625 *it6625)
 
 static const struct it6625_format_info {
 	u8 csi_format;
+	u8 bpp;
 	u32 mbus_fmt_code;
 } it6625_formats[] = {
-	{ CSI_YUV422_8b, MEDIA_BUS_FMT_UYVY8_1X16 },
-	{ CSI_RGB888, MEDIA_BUS_FMT_RGB888_1X24 },
-	{ CSI_YUV444_8b, MEDIA_BUS_FMT_YUV8_1X24 },
+	{ CSI_YUV422_8b, 16, MEDIA_BUS_FMT_UYVY8_1X16 },
+	{ CSI_RGB888, 24, MEDIA_BUS_FMT_RGB888_1X24 },
+	{ CSI_YUV444_8b, 24, MEDIA_BUS_FMT_YUV8_1X24 },
 };
 
 static inline int it6625_csi_format_idx(u8 csi_format)
@@ -489,6 +474,23 @@ static inline int it6625_csi_mbus_code_idx(u32 mbus_fmt_code)
 	return -EINVAL;
 }
 
+/*
+ * The firmware sets the MIPI rate from the HDMI pixel clock and the
+ * output format; report the matching link frequency as described in
+ * Documentation/driver-api/media/tx-rx.rst. In split mode each port
+ * carries half of the image at half the rate.
+ */
+static u64 it6625_link_freq(const struct it6625 *it6625, u64 pixelclock,
+			    unsigned int bpp)
+{
+	if (it6625->bus_type == V4L2_MBUS_CSI2_CPHY)
+		return div_u64(pixelclock * bpp * 7,
+			       32 * it6625->csi_lanes * it6625->port_num);
+
+	return div_u64(pixelclock * bpp,
+		       2 * it6625->csi_lanes * it6625->port_num);
+}
+
 static inline struct it6625 *sd_to_6625(struct v4l2_subdev *sd)
 {
 	return container_of(sd, struct it6625, sd);
@@ -1826,13 +1828,37 @@ static int it6625_get_mbus_config(struct v4l2_subdev *sd,
 				  struct v4l2_mbus_config *cfg)
 {
 	struct it6625 *it6625 = sd_to_6625(sd);
+	struct v4l2_subdev_state *state;
+	unsigned int bpp;
+	u64 pclk = 0;
+	u32 code;
+	int idx;
 
 	if (pad != 0)
 		return -EINVAL;
 
+	/*
+	 * .get_mbus_config isn't core-locked. Keep the active state locked
+	 * until the pixel clock has been read, so that the format and the
+	 * clock come from the same configuration.
+	 */
+	state = v4l2_subdev_lock_and_get_active_state(sd);
+	code = v4l2_subdev_state_get_format(state, 0)->code;
+	idx = it6625_csi_mbus_code_idx(code);
+	if (idx < 0)
+		idx = 0;
+	bpp = it6625_formats[idx].bpp;
+
+	if (!no_signal(it6625)) {
+		scoped_guard(mutex, &it6625->it6625_lock)
+			pclk = it6625_get_pclk(it6625);
+	}
+	v4l2_subdev_unlock_state(state);
+
 	cfg->type = it6625->bus_type;
 	cfg->bus.mipi_csi2.flags = 0;
 	cfg->bus.mipi_csi2.num_data_lanes = it6625->csi_lanes;
+	cfg->link_freq = pclk ? it6625_link_freq(it6625, pclk, bpp) : 0;
 
 	return 0;
 }
@@ -2142,10 +2168,8 @@ static int it6625_v4l2_init_controls(struct v4l2_subdev *sd)
 {
 	struct it6625 *it6625 = sd_to_6625(sd);
 	struct v4l2_ctrl_handler *hdl = &it6625->hdl;
-	bool cphy_3trio = it6625->bus_type == V4L2_MBUS_CSI2_CPHY &&
-			   it6625->csi_lanes == 3;
 
-	v4l2_ctrl_handler_init(hdl, 5);
+	v4l2_ctrl_handler_init(hdl, 4);
 
 	it6625->ctrl_5v_detect =
 		v4l2_ctrl_new_std(hdl, NULL, V4L2_CID_DV_RX_POWER_PRESENT,
@@ -2161,10 +2185,6 @@ static int it6625_v4l2_init_controls(struct v4l2_subdev *sd)
 		v4l2_ctrl_new_std_menu(hdl, NULL, V4L2_CID_DV_RX_AUDIO_TYPE,
 				       V4L2_DV_RX_AUDIO_TYPE_ONE_BIT, 0,
 				       V4L2_DV_RX_AUDIO_TYPE_LPCM);
-	it6625->ctrl_link_freq =
-		v4l2_ctrl_new_int_menu(hdl, NULL, V4L2_CID_LINK_FREQ, 0, 0,
-				       cphy_3trio ? it6626_cphy_3trio_link_freq :
-						    it6625_link_freq_default);
 	if (hdl->error) {
 		v4l2_err(sd, "Failed to initialize controls");
 		v4l2_ctrl_handler_free(hdl);

-- 
2.34.1


