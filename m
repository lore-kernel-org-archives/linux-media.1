Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621338;
	b=LWClAYDvRXbBsR5jxs1CDhPO0n/uI0R6I6YTKW4V4cWmx6EX4vEB6yA/OqQgt81f+P1x
	 CUfrzkyueq6SevyVT5Gwi0e5MwXDEko2zjurirPqCQa3Riy3LAD/PA9BvkrKyBiHz7B7k
	 4UBzFFSm2pW/vOk7owJxU2hQKYA+ZFSl0b4lYne1KkoCXwoen4X/ew2XayHraCjlPW5NX
	 WeVTqnf8x4R/V1h4gGxWUfEnUGjerP2BgfJKKYfRUEosv45y1mTl9/WLx+JVnFtqhfQzy
	 2CY4nX3IEqmw21sqe8FbclB5/D3SNAQHlgGM5nBdPMKReJZMq9j15pthvxUUnJ3aqAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621338;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Kb8jZz5finHg61a1G5tHEKN3WoMohFF4qTBGfznYNdQ=;
	b=a70K4oqHmDDuYIu7/Vaqek4migtugu0GvOyiv4lfhAsR5KCmKm0fWb5kix/+jFAkb6wU
	 zR/cxAEwnOainRuB4XKp4fdiJye8NR2r8lOmpsj1GIL4Zu/SLvbtOwpaRxMFS/91I56Ra
	 LPlG5ILbZF+XaecTJJhlQR3oKMaECznwlZK8XsDgABXinXWj5zbB1DTsHiLGLzew7MHIw
	 MsJJOMAEqr+h7+P80twwSUqPOtSnq3r19CSQsVwxB7D9zDgRXFmSWSnwJjPMXOuiv6fgE
	 QAwbg/YvAajs58KNFWBddsIaE/K2BGNMPHu3F/+Daxiz+KTzjBfxjJEEKYEvVo5ihag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="V//ZKtmL";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEB1606A335;
	Wed, 30 Dec 2026 09:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEB1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=V//ZKtmL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=Kb8jZz5finHg61a1G5tHEKN3WoMohFF4qTBGfznYNdQ=;
	b=V//ZKtmLMqsj5CvmNN6ocwSLFcTpSOgejnorwAphMYTuE2/xwd6cH3ssOLydDz
	nbGsLcU6yEpI+J77oEmLgjjCzb623Cjs3srgdiJ0TbyYCESsSSx5CRTokjhrlHWq
	Ahg5xX2bgyTP6a+kaBiq9ui5aO7Av6RdlzADB+Fyv+NDc=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBXN3t+yDRr7MkLNQ--.62633S5;
	Wed, 30 Dec 2026 17:01:56 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: sakari.ailus@linux.intel.com, hverkuil+cisco@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com
Subject: [RFC PATCH v4 3/3] media: i2c: y700-camera: add hblank/vblank
 controls and selection rectangles
Date: Wed, 30 Dec 2026 17:01:56 +0800
Message-ID: <179862131654.2440.15131548572482726715@163.com>
In-Reply-To: <179862131087.2440.5250241404471846995@163.com>
References: <179862131087.2440.5250241404471846995@163.com>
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
X-CM-TRANSID:PCgvCgBXN3t+yDRr7MkLNQ--.62633S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw4UWF4kAr1kWFyUur18AFb_yoW7Jw1UpF
	WUJ345KrsrJFWSgay7Jw4jyr1ag340yF42kry2gay3KasIgryktF1xtry3uFWkCr97GF47
	ur4YvF4UCr4jkrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jHCJQUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AU7P2s0yIUJzwAA35

Userspace pipelines such as libcamera's SimplePipeline require the
sensor subdev to expose HBLANK/VBLANK controls and pad selection
rectangles. The driver only exposed the default mode and format.

Add read-only HBLANK/VBLANK controls derived from the stock sensor
timing (front 424/82, rear 227/76). The OV13B10 HBLANK is derived from
its 1176-SCLK HTS at 112 MHz SCLK and the 422.4 MHz pixel rate; this
gives 4435 pixels per line and HBLANK 227, matching the 29.8 fps mode.
Implement get_selection for CROP, CROP_DEFAULT, CROP_BOUNDS, and
NATIVE_SIZE, returning the fixed mode rectangle. set_selection is not
implemented because the sensor has a single fixed mode.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: libcamera SimplePipeline
enumerates the camera, and the front snapshot and rear autofocus paths
continue to work.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 drivers/media/i2c/y700-camera.c | 62 ++++++++++++++++++++++++++++++++-
 1 file changed, 61 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-camera.c
index 869f3a4..dfc1148 100644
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
+	 * Stock mode0 uses HTS 0x0498 (1176 SCLK cycles), VTS 0x0c7c
+	 * (3196 lines) and a 112 MHz SCLK, giving 29.8 fps.  At the
+	 * 422.4 MHz pixel rate this is 422400000 * 1176 / 112000000 =
+	 * 4435 pixels per line, so HBLANK = 4435 - 4208 = 227.
+	 */
+	.hblank = 227,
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
@@ -580,6 +595,40 @@ static int y700_set_fmt(struct v4l2_subdev *sd,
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
+			      const struct v4l2_subdev_client_info *ci,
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
 static int y700_open(struct v4l2_subdev *sd, struct v4l2_subdev_fh *fh)
 {
 	struct y700_sensor *s = to_y700(sd);
@@ -602,6 +651,7 @@ static const struct v4l2_subdev_pad_ops y700_pad_ops = {
 	.enum_frame_size = y700_enum_frame_size,
 	.get_fmt = y700_get_fmt,
 	.set_fmt = y700_set_fmt,
+	.get_selection = y700_get_selection,
 };
 
 static const struct v4l2_subdev_ops y700_subdev_ops = {
@@ -637,7 +687,7 @@ static int y700_init_controls(struct y700_sensor *s)
 
 	s->link_freq_menu[0] = s->mode->link_freq;
 
-	v4l2_ctrl_handler_init(hdl, 5);
+	v4l2_ctrl_handler_init(hdl, 7);
 	hdl->lock = &s->lock;
 	s->link_freq = v4l2_ctrl_new_int_menu(hdl, &y700_ctrl_ops,
 					      V4L2_CID_LINK_FREQ, 0, 0,
@@ -649,6 +699,16 @@ static int y700_init_controls(struct y700_sensor *s)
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

