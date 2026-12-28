Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462906;
	b=vsuCoDH84z4YqE+NsO/9lM2h2o3dTNQ+guIY/LIJQHrBogJYUJr5dcT3dzmolKLFR53C
	 rzPFhFaVywfVBG46ScYsol2WxZmfpDUDRVyaxZgg+Q3mlb0G5UNdljO19hGyeHhk8Kndj
	 V9aR1ndzxkpY90ur9necwbSGgkO/3qycNo1ocsHcxaqyHZ03yExrRA225BGM5LsDMk71M
	 FSLzgaNlXKohl1grh0++OKhGjYZVJpExParbjAT6CXWVllSggSebUyYJCcaOYMOrCawGu
	 fprMYNRKUxuTBQKpcMbTUmHlbSoCZcRFLCwYFPdoLTbU+oFab0nUQFZsAb17q+Xe4Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462906;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Rd0dcoxIBh+IRRoU0nklYdCU97Wf0WExNqZrrAgSnL8=;
	b=tvaOaQ5RQKBgIcRrgLNAlvRSKlC66In3/Hk85slinnD9yq+AMKLj6CPbw1h1Jt0DALfB
	 lCsdyAo79klal0RhyzrYp1Yz71NhpNIff8whIs7QH06bEHiPKf0omu4wq70QzspP9IxwI
	 8F0xCO/VFw5YVXkriAQfjAFSTgqIzkLWazv6mcng9nEPBsPrGztSlFgyOhePHvKkBZ0bB
	 oekQ/a7IkYB5IHChiepf7GOStWvPJtzYtM/GB3D/JJZwS45fhUn9kSPR836OCFaSko08t
	 xmd0AdXw47CDO18Rtz0urkz7WeHJnpw1AMudhctMz+K2CAeUiwD43zAKbVbKj7mGshw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NZcA3yGV;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E19606A682;
	Mon, 28 Dec 2026 13:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E19606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NZcA3yGV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Rd
	0dcoxIBh+IRRoU0nklYdCU97Wf0WExNqZrrAgSnL8=; b=NZcA3yGVPK0lmaVE6s
	Zeg4E1+KoRs9yNNKPYOlls3kqMaKHKu9B171qK0rAJiltSU5nn4WEL9s7y/rb8sd
	uiRJLqYEYrIjA/dwl6xADvOqubdDYIn2x7z7zH6fqCqVR2VUVQPMdwnRxxuxxi9X
	mymK6WHqBgVyk6byDCHr6sABM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3P+eeXTJrBNZXRQ--.10013S2;
	Mon, 28 Dec 2026 21:01:19 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	hverkuil+cisco@kernel.org,
	arpith99@gmail.com,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/3] media: i2c: y700-camera: add hblank/vblank controls and selection rectangles
Date: Mon, 28 Dec 2026 21:01:14 +0800
Message-ID: <20261228130115.4225-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-09-media-camera-cover-20261228@163.com>
References: <river-09-media-camera-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3P+eeXTJrBNZXRQ--.10013S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF45tr17uFWxZw1kAw1kKrg_yoWrZryUpa
	1DK345Kr47JFZFqay7Jr4jyr1ag340yF42yry2gay3GasIgryUtF1xtFyfurZ5Crn7Gw47
	Wr4YvF4UCrWjkr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jajgcUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6x-l6WsyXZ8B0AAA3y

---
 drivers/media/i2c/y700-camera.c | 77 ++++++++++++++++++++++++++++++++-
 1 file changed, 76 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-camera.c
index 95c9b3221..ec535d7e4 100644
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
 	struct mutex lock;
 };
@@ -580,6 +595,54 @@ static int y700_set_fmt(struct v4l2_subdev *sd,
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
@@ -602,6 +665,8 @@ static const struct v4l2_subdev_pad_ops y700_pad_ops = {
 	.enum_frame_size = y700_enum_frame_size,
 	.get_fmt = y700_get_fmt,
 	.set_fmt = y700_set_fmt,
+	.get_selection = y700_get_selection,
+	.set_selection = y700_set_selection,
 };
 
 static const struct v4l2_subdev_ops y700_subdev_ops = {
@@ -637,7 +702,7 @@ static int y700_init_controls(struct y700_sensor *s)
 
 	s->link_freq_menu[0] = s->mode->link_freq;
 
-	v4l2_ctrl_handler_init(hdl, 5);
+	v4l2_ctrl_handler_init(hdl, 7);
 	s->link_freq = v4l2_ctrl_new_int_menu(hdl, &y700_ctrl_ops,
 					      V4L2_CID_LINK_FREQ, 0, 0,
 					      s->link_freq_menu);
@@ -648,6 +713,16 @@ static int y700_init_controls(struct y700_sensor *s)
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

