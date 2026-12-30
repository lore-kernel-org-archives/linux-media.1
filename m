Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620492;
	b=Y4C7JEAAJd84I/FdsonDVcI6c38NhkTIaZSZm1U8eDcva+7oY8J+0dt0Ss4ppRGdtJNM
	 3ESvLFgQjTz8a0yuov/ddztO/Ol6x5tFX798MFY+808tM1zyxIQ52gYDy5+FxugWoZ+Ix
	 wAOjzXu0zkBRjt9aOz/tsSeA07BQ657nLZMvFhyDoUwQVjAz2KvE3DMekCbvzw5gDPiP7
	 0TNAW510JW28+nEyP0BIdexKX1lFkC5PHtCe0BO0ef671FKJ4Ov/Yo5FuzPj8XfsipLFk
	 reHQSwqajQxT39U0BAdZWvKZrGwyQ9qdDJbYaS3ej7lgK/rlq116ls7namxdqHiH12A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620492;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LYBEaEpcgk+7ts+Ul3IJBdwTT7NByk2puskE93dFlVU=;
	b=n/QkCjtISCun6PiyKg2ADrDdIuZCXJP8ts3NtP6PASUK/6qkkXsCerYT11jGHKgkCEaA
	 jpe/xHH2jVxFDApK+CBLvf8TU+4DK3r69R0BrBz0nFeyRNQN8Dahip2fJRxpqLp4+Y+++
	 37WvM5WScKfdtL7sYvkg0L8JyKjmxXaQBMZfvVPgQd2Z4qTEWN36dAptAlM9Vf+u2W804
	 JtQbvsCDb0M/eZzKPdXEk6Et/c4qvRAX7fh4vjZDL4F44K16Mbqi4EVvLiaC11Xw3YCcB
	 /A/jmCT5rokJLv5FF7KwvTUldzkDvnUNtLyVAk+McT435zLGKhmJ+tZVVqV11Wgf52A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZURdWpY0;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55932606A683;
	Wed, 30 Dec 2026 08:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55932606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZURdWpY0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=LYBEaEpcgk+7ts+Ul3IJBdwTT7NByk2puskE93dFlVU=;
	b=ZURdWpY0wOs7Wl1tjiAqNvbpG8n8OECbOQej5O+A07Nd6iSUqJUzVJBM/i1Io1
	nMKOwCALRix3c/g/8mVQltyQMtS+aTcb+1hMAvDYj3Kl8R5DpA+4h5HuEpS8mBlR
	PSmdIp3ipj1enMhbLzVcwYivs4fV3VObonYJFmq8l1S4c=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDn7xMuxTRrPl9gSQ--.64616S5;
	Wed, 30 Dec 2026 16:47:49 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: sakari.ailus@linux.intel.com, hverkuil+cisco@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com
Subject: [RFC PATCH v3 3/3] media: i2c: y700-camera: add hblank/vblank
 controls and selection rectangles
Date: Wed, 30 Dec 2026 16:47:48 +0800
Message-ID: <179862046898.17944.2264440387190287215@163.com>
In-Reply-To: <179862046336.17944.16775023229569004881@163.com>
References: <179862046336.17944.16775023229569004881@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wDn7xMuxTRrPl9gSQ--.64616S5
X-Coremail-Antispam: 1Uf129KBjvJXoW3Gry8Xw45Kw4DXryUCFWktFb_yoW7XF4fpF
	WDJ345Kr47JFZ2qFW7Jr4jyr1ag34xtF42yryIgay3GasIgryktF1xtFyfurZ7Crs7Gr47
	uFs0vF4UC3yjkrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jWyxiUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xVmams0xTVhbgAA3S

Userspace pipelines such as libcamera's SimplePipeline require the
sensor subdev to expose HBLANK/VBLANK controls and pad selection
rectangles. The driver only exposed the default mode and format.

Add read-only HBLANK/VBLANK controls derived from the stock sensor
timing (front 424/82, rear 197/76). Implement get_selection for CROP,
CROP_DEFAULT, CROP_BOUNDS, and NATIVE_SIZE, and set_selection for CROP.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: libcamera SimplePipeline
enumerates the camera, and the front snapshot and rear autofocus paths
continue to work.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 drivers/media/i2c/y700-camera.c | 77 ++++++++++++++++++++++++++++++++-
 1 file changed, 76 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-camera.c
index 5eaf5fc..d647f00 100644
--- a/drivers/media/i2c/y700-camera.c
+++ b/drivers/media/i2c/y700-camera.c
@@ -37,6 +37,8 @@ struct y700_mode {
 	u32 height;
 	u64 link_freq;
 	u32 pixel_rate;
+	u32 hblank;
+	u32 vblank;
 	const struct y700_reg *regs;
 	unsigned int num_regs;
 };
@@ -59,6 +61,9 @@ static const struct y700_mode s5k4h7_mode = {
 	.height = 2448,
 	.link_freq = 356000000ULL,
 	.pixel_rate = 284800000U,
+	/* Stock mode0 timing: line_length_pclk 3688, frame_length_lines 2530. */
+	.hblank = 3688 - 3264,
+	.vblank = 2530 - 2448,
 	.regs = s5k4h7_mode0,
 	.num_regs = ARRAY_SIZE(s5k4h7_mode0),
 };
@@ -68,6 +73,14 @@ static const struct y700_mode ov13b10_mode = {
 	.height = 3120,
 	.link_freq = 528000000ULL,
 	.pixel_rate = 422400000U,
+	/*
+	 * Stock mode0 reports frame_length_lines=3196 (VBLANK 76) and
+	 * pixel_clock=422.4 MHz.  Its saved line_length_pclk (1176) is less
+	 * than the 4208-pixel width, so derive HTS from the same vendor
+	 * fields: 422400000 / (30 * 3196) = 4405 lines -> HBLANK 197.
+	 */
+	.hblank = 197,
+	.vblank = 76,
 	.regs = ov13b10_mode0,
 	.num_regs = ARRAY_SIZE(ov13b10_mode0),
 };
@@ -117,6 +130,8 @@ struct y700_sensor {
 	struct v4l2_ctrl *exposure;
 	struct v4l2_ctrl *analog_gain;
 	struct v4l2_ctrl *focus;
+	struct v4l2_ctrl *hblank;
+	struct v4l2_ctrl *vblank;
 	s64 link_freq_menu[1];
 	/* Protects the sensor state and V4L2 control handler. */
 	struct mutex lock;
@@ -579,6 +594,54 @@ static int y700_set_fmt(struct v4l2_subdev *sd,
 	return 0;
 }
 
+static void y700_fill_selection(struct y700_sensor *s, struct v4l2_rect *r)
+{
+	r->left = 0;
+	r->top = 0;
+	r->width = s->mode->width;
+	r->height = s->mode->height;
+}
+
+static int y700_get_selection(struct v4l2_subdev *sd,
+			      struct v4l2_subdev_state *state,
+			      struct v4l2_subdev_selection *sel)
+{
+	struct y700_sensor *s = to_y700(sd);
+
+	if (sel->pad != 0)
+		return -EINVAL;
+
+	mutex_lock(&s->lock);
+	switch (sel->target) {
+	case V4L2_SEL_TGT_CROP:
+	case V4L2_SEL_TGT_CROP_DEFAULT:
+	case V4L2_SEL_TGT_CROP_BOUNDS:
+	case V4L2_SEL_TGT_NATIVE_SIZE:
+		y700_fill_selection(s, &sel->r);
+		break;
+	default:
+		mutex_unlock(&s->lock);
+		return -EINVAL;
+	}
+	mutex_unlock(&s->lock);
+	return 0;
+}
+
+static int y700_set_selection(struct v4l2_subdev *sd,
+			      struct v4l2_subdev_state *state,
+			      struct v4l2_subdev_selection *sel)
+{
+	struct y700_sensor *s = to_y700(sd);
+
+	if (sel->pad != 0 || sel->target != V4L2_SEL_TGT_CROP)
+		return -EINVAL;
+	if (sel->r.left != 0 || sel->r.top != 0 ||
+	    sel->r.width != s->mode->width || sel->r.height != s->mode->height)
+		return -EINVAL;
+	y700_fill_selection(s, &sel->r);
+	return 0;
+}
+
 static int y700_open(struct v4l2_subdev *sd, struct v4l2_subdev_fh *fh)
 {
 	struct y700_sensor *s = to_y700(sd);
@@ -601,6 +664,8 @@ static const struct v4l2_subdev_pad_ops y700_pad_ops = {
 	.enum_frame_size = y700_enum_frame_size,
 	.get_fmt = y700_get_fmt,
 	.set_fmt = y700_set_fmt,
+	.get_selection = y700_get_selection,
+	.set_selection = y700_set_selection,
 };
 
 static const struct v4l2_subdev_ops y700_subdev_ops = {
@@ -636,7 +701,7 @@ static int y700_init_controls(struct y700_sensor *s)
 
 	s->link_freq_menu[0] = s->mode->link_freq;
 
-	v4l2_ctrl_handler_init(hdl, 5);
+	v4l2_ctrl_handler_init(hdl, 7);
 	s->link_freq = v4l2_ctrl_new_int_menu(hdl, &y700_ctrl_ops,
 					      V4L2_CID_LINK_FREQ, 0, 0,
 					      s->link_freq_menu);
@@ -647,6 +712,16 @@ static int y700_init_controls(struct y700_sensor *s)
 					  0, INT_MAX, 1, s->mode->pixel_rate);
 	if (s->pixel_rate)
 		s->pixel_rate->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+	s->hblank = v4l2_ctrl_new_std(hdl, &y700_ctrl_ops, V4L2_CID_HBLANK,
+				      s->mode->hblank, s->mode->hblank, 1,
+				      s->mode->hblank);
+	if (s->hblank)
+		s->hblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+	s->vblank = v4l2_ctrl_new_std(hdl, &y700_ctrl_ops, V4L2_CID_VBLANK,
+				      s->mode->vblank, s->mode->vblank, 1,
+				      s->mode->vblank);
+	if (s->vblank)
+		s->vblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
 	if (s->variant->id == Y700_S5K4H7) {
 		s->analog_gain = v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
 						   V4L2_CID_ANALOGUE_GAIN,
-- 
2.43.0

