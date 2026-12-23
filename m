Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031174;
	b=EhwgW8AvdnSMjd9ELRtIZCGvIqKadCIKjH7ccayZwSQpvUP6izhSypJsFcHHdwYLKRt8
	 pAUVnNLxLgdWYOCGS6IRMa7xMDmZoHFqtZ5COSJvv8HLklpdMr1nHZr6MnyxNNjHnHJah
	 3avzK1Z8eCBvyZNhCb8l3ickvRBS+UpjNid7PUyf/hZS/IllSbQezuTzm4/HKDQVtSBl7
	 2thxmWvE9leY/eWe4t3OMzjf1rZqlRt1kxIjrZ+GPFNDB1+55OXxGyW0AApbtRq+7mjJD
	 bFlNVBb8dc70MDDsIP3x7iRkC0uxT3BhCxaXB9sgqeHFXgxVNJCAh0phmFXTBgRp1gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031174;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=byB1CDcnDOrHZq64pk8UDMoDnZr3/6APF9gLCQZMfWA=;
	b=Z21WtjtqUFOJl0ak1O8r4ge9S9YvtDP5aiPalzOfnYQV1Y5dIAH5Yxa6HYe4sIWRdd+r
	 ly5B97elQmYtNfMSoKOnsx3vx671eTqQfnw80+/eWnqCUzXf0FuB8PlYcRHp6SKyKhFDO
	 jmbkbTtOMlnl7/QArBtqBWZAb6TxpbDYlWmKQuJLtX0I3zL3QZYgmMvOKH+FGNuAoVm2J
	 6VDtY7SMlNBCmIiRQlZ9aAHBRZutXrDrkgkNfuDXVsSuPuxrTOcLdwDuFbMuaewkIQw7W
	 tsKIGOXJ0UDSEwN1jmu3of/FpzVdY1cj5Tq3K+YbfD0eBCmqIeSB/+RRUkKqZq/U0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0cSlnK41;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD95606A33B;
	Wed, 23 Dec 2026 13:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD95606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0cSlnK41
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031173; x=1829567173;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=nzScK8RCz2edediHW9GrriGFl9/F9N0WRQWzw5EEM3w=;
  b=0cSlnK412qJLl3P0mvk/wPHBwyeAOJFxBUURm5VlWEpLedL94T0uHv/O
   m2CfrsH7zk80ki2hwF3Do6tgL95xtAKAAGZPei5+7hsZLSFFhkSLzFCwo
   tmj9LluDr44M44j8q6/q237P1jrX1qfJW2Ie2vWqTFGF6UTIKyolglyeu
   2dNGEmkzZDReakTQAs4aY72sNGtmpivzMruuxCCC6AMnsdw8fEqHeXD/I
   e94FTKABTEVvoggLtV3v6avBg8us75U2iIIPu/3qj9NFUu2PD5bAgnu2u
   IeE0RSFmkVqPzSPd+BWzzM/s300HmbhAdaVCjC6wNT3e2DfoYzuML4uWo
   g==;
X-CSE-ConnectionGUID: W67yguKlTfKSSWC+Jxcisg==
X-CSE-MsgGUID: PLPgjFiHTvGEDDnjKj7rMQ==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="235289744"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:06:13 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 06:06:12 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:10 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 06/14] media: microchip-isc: add SAMA7G5 hue and saturation controls
Date: Wed, 23 Dec 2026 18:35:47 +0530
Message-ID: <20261223130555.697160-5-balakrishnan.s@microchip.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223130555.697160-1-balakrishnan.s@microchip.com>
References: <20261223130545.696994-1-balakrishnan.s@microchip.com>
 <20261223130555.697160-1-balakrishnan.s@microchip.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain

Add V4L2_CID_HUE and V4L2_CID_SATURATION on SAMA7G5 when has_cbhs is set.
isc_sama7g5_config_cbc() programs ISC_CBHS_HUE and ISC_CBHS_SAT instead
of the neutral 0 and 16. The V4L2 hue range is -180..180, so it is mapped
to 0..359 before the write.

Mark the CBC controls inactive without CBC_ENABLE, and hue and saturation
also without chroma output. Rename ISC_CBCHS_HUE and ISC_CBCHS_SAT to
ISC_CBHS_*. Offsets do not change.

Co-developed-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@micro=
chip.com>
Signed-off-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microch=
ip.com>
Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 .../platform/microchip/microchip-isc-base.c   | 62 +++++++++++++++++--
 .../platform/microchip/microchip-isc-regs.h   | 15 +++--
 .../media/platform/microchip/microchip-isc.h  | 12 ++++
 .../microchip/microchip-sama5d2-isc.c         |  3 +-
 .../microchip/microchip-sama7g5-isc.c         |  9 +--
 5 files changed, 87 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/driver=
s/media/platform/microchip/microchip-isc-base.c
index 86f0eb86b76d..168ec390ba5e 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -869,6 +869,41 @@ static int isc_try_configure_pipeline(struct isc_devic=
e *isc)
 	return 0;
 }
=20
+static bool isc_format_is_yuv(u32 fourcc)
+{
+	switch (fourcc) {
+	case V4L2_PIX_FMT_YUV420:
+	case V4L2_PIX_FMT_YUV422P:
+	case V4L2_PIX_FMT_YUYV:
+	case V4L2_PIX_FMT_UYVY:
+	case V4L2_PIX_FMT_VYUY:
+		return true;
+	default:
+		return false;
+	}
+}
+
+/* Hue and saturation need chroma, so they stay inactive for RGB output */
+static void isc_update_cbhs_ctrls(struct isc_device *isc)
+{
+	bool cbc_active =3D isc->config.bits_pipeline & CBC_ENABLE;
+	bool chroma_active;
+
+	chroma_active =3D cbc_active && isc_format_is_yuv(isc->config.fourcc);
+
+	/* Controls of the other ISC variants stay always active */
+	if (!isc->has_cbhs)
+		return;
+
+	/* Activation sends events, which walk the subscriber list */
+	v4l2_ctrl_lock(isc->brightness_ctrl);
+	v4l2_ctrl_activate(isc->brightness_ctrl, cbc_active);
+	v4l2_ctrl_activate(isc->contrast_ctrl, cbc_active);
+	v4l2_ctrl_activate(isc->hue_ctrl, chroma_active);
+	v4l2_ctrl_activate(isc->sat_ctrl, chroma_active);
+	v4l2_ctrl_unlock(isc->brightness_ctrl);
+}
+
 static int isc_try_fmt(struct isc_device *isc, struct v4l2_format *f)
 {
 	struct v4l2_pix_format *pixfmt =3D &f->fmt.pix;
@@ -999,6 +1034,7 @@ static int isc_link_validate(struct media_link *link)
 		return ret;
=20
 	isc->config =3D isc->try_config;
+	isc_update_cbhs_ctrls(isc);
=20
 	dev_dbg(isc->dev, "New ISC configuration in place\n");
=20
@@ -1457,9 +1493,7 @@ static int isc_s_ctrl(struct v4l2_ctrl *ctrl)
 					     struct isc_device, ctrls.handler);
 	struct isc_ctrls *ctrls =3D &isc->ctrls;
=20
-	if (ctrl->flags & V4L2_CTRL_FLAG_INACTIVE)
-		return 0;
-
+	/* Keep values set while inactive, they are programmed on activation */
 	switch (ctrl->id) {
 	case V4L2_CID_BRIGHTNESS:
 		ctrls->brightness =3D ctrl->val & ISC_CBC_BRIGHT_MASK;
@@ -1467,6 +1501,15 @@ static int isc_s_ctrl(struct v4l2_ctrl *ctrl)
 	case V4L2_CID_CONTRAST:
 		ctrls->contrast =3D ctrl->val & ISC_CBC_CONTRAST_MASK;
 		break;
+	case V4L2_CID_HUE:
+		if (isc->has_cbhs)
+			ctrls->hue =3D (ctrl->val + 360) % 360;
+		break;
+	case V4L2_CID_SATURATION:
+		/* Q4 fixed-point written straight to the register */
+		if (isc->has_cbhs)
+			ctrls->saturation =3D ctrl->val & ISC_CBHS_SAT_MASK;
+		break;
 	case V4L2_CID_GAMMA:
 		ctrls->gamma_index =3D ctrl->val;
 		break;
@@ -1653,8 +1696,17 @@ static int isc_ctrl_init(struct isc_device *isc)
 	isc->config_ctrls(isc, ops);
=20
 	ctrls->brightness =3D 0;
-
-	v4l2_ctrl_new_std(hdl, ops, V4L2_CID_BRIGHTNESS, -1024, 1023, 1, 0);
+	ctrls->saturation =3D 16;
+
+	isc->brightness_ctrl =3D v4l2_ctrl_new_std(hdl, ops, V4L2_CID_BRIGHTNESS,
+						 -1024, 1023, 1, 0);
+	if (isc->has_cbhs) {
+		isc->hue_ctrl =3D v4l2_ctrl_new_std(hdl, ops, V4L2_CID_HUE,
+						  -180, 180, 1, 0);
+		isc->sat_ctrl =3D v4l2_ctrl_new_std(hdl, ops,
+						  V4L2_CID_SATURATION,
+						  0, 4095, 1, 16);
+	}
 	v4l2_ctrl_new_std(hdl, ops, V4L2_CID_GAMMA, 0, isc->gamma_max, 1,
 			  isc->gamma_def);
 	isc->awb_ctrl =3D v4l2_ctrl_new_std(hdl, &isc_awb_ops,
diff --git a/drivers/media/platform/microchip/microchip-isc-regs.h b/driver=
s/media/platform/microchip/microchip-isc-regs.h
index 91ad94dcc162..daf01afd440c 100644
--- a/drivers/media/platform/microchip/microchip-isc-regs.h
+++ b/drivers/media/platform/microchip/microchip-isc-regs.h
@@ -274,10 +274,17 @@
 #define ISC_CBC_CONTRAST	0x000003c0
 #define ISC_CBC_CONTRAST_MASK	GENMASK(11, 0)
=20
-/* Hue Register */
-#define ISC_CBCHS_HUE	0x4e0
-/* Saturation Register */
-#define ISC_CBCHS_SAT	0x4e4
+/*
+ * XISC CBHS block. CBC brightness and contrast reach it through
+ * ISC_SAMA7G5_CBC_OFFSET. HUE and SAT are absolute, no offset.
+ */
+
+/* Hue is unsigned 9-bit, 0 to 359 degrees */
+#define ISC_CBHS_HUE		0x4e0
+
+/* Saturation is unsigned 8.4 fixed-point, 16 is unity gain */
+#define ISC_CBHS_SAT		0x4e4
+#define ISC_CBHS_SAT_MASK	GENMASK(11, 0)
=20
 /* Offset for SUB422 register specific to sama5d2 product */
 #define ISC_SAMA5D2_SUB422_OFFSET	0
diff --git a/drivers/media/platform/microchip/microchip-isc.h b/drivers/med=
ia/platform/microchip/microchip-isc.h
index 31d9cf84b318..ccb566e5e627 100644
--- a/drivers/media/platform/microchip/microchip-isc.h
+++ b/drivers/media/platform/microchip/microchip-isc.h
@@ -141,6 +141,8 @@ struct isc_ctrls {
=20
 	u32 brightness;
 	u32 contrast;
+	u32 hue;
+	u32 saturation;
 	u8 gamma_index;
 #define ISC_WB_NONE	0
 #define ISC_WB_AUTO	1
@@ -226,6 +228,11 @@ enum isc_scaler_pads {
  *
  * @ctrls:		holds information about ISC controls
  * @do_wb_ctrl:		control regarding the DO_WHITE_BALANCE button
+ * @has_cbhs:		the CBC stage also has hue and saturation
+ * @brightness_ctrl:	brightness control
+ * @contrast_ctrl:	contrast control
+ * @hue_ctrl:		hue control, only if @has_cbhs
+ * @sat_ctrl:		saturation control, only if @has_cbhs
  * @awb_work:		workqueue reference for autowhitebalance histogram
  *			analysis
  *
@@ -347,6 +354,11 @@ struct isc_device {
 	const u32	(*gamma_table)[GAMMA_ENTRIES];
 	u32		gamma_max;
 	u32		gamma_def;
+	bool		has_cbhs;
+	struct v4l2_ctrl	*brightness_ctrl;
+	struct v4l2_ctrl	*contrast_ctrl;
+	struct v4l2_ctrl	*hue_ctrl;
+	struct v4l2_ctrl	*sat_ctrl;
=20
 	u32		max_width;
 	u32		max_height;
diff --git a/drivers/media/platform/microchip/microchip-sama5d2-isc.c b/dri=
vers/media/platform/microchip/microchip-sama5d2-isc.c
index b59d8f0f3961..0a6634cc0486 100644
--- a/drivers/media/platform/microchip/microchip-sama5d2-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
@@ -265,7 +265,8 @@ static void isc_sama5d2_config_ctrls(struct isc_device =
*isc,
=20
 	ctrls->contrast =3D 256;
=20
-	v4l2_ctrl_new_std(hdl, ops, V4L2_CID_CONTRAST, -2048, 2047, 1, 256);
+	isc->contrast_ctrl =3D v4l2_ctrl_new_std(hdl, ops, V4L2_CID_CONTRAST,
+					       -2048, 2047, 1, 256);
 }
=20
 static void isc_sama5d2_config_dpc(struct isc_device *isc)
diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/dri=
vers/media/platform/microchip/microchip-sama7g5-isc.c
index 7d1919e82aab..e31550735fa9 100644
--- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
@@ -267,9 +267,8 @@ static void isc_sama7g5_config_cbc(struct isc_device *i=
sc)
 	/* Configure what is set via v4l2 ctrls */
 	regmap_write(regmap, ISC_CBC_BRIGHT + isc->offsets.cbc, isc->ctrls.bright=
ness);
 	regmap_write(regmap, ISC_CBC_CONTRAST + isc->offsets.cbc, isc->ctrls.cont=
rast);
-	/* Configure Hue and Saturation as neutral midpoint */
-	regmap_write(regmap, ISC_CBCHS_HUE, 0);
-	regmap_write(regmap, ISC_CBCHS_SAT, (1 << 4));
+	regmap_write(regmap, ISC_CBHS_HUE, isc->ctrls.hue);
+	regmap_write(regmap, ISC_CBHS_SAT, isc->ctrls.saturation);
 }
=20
 static void isc_sama7g5_config_cc(struct isc_device *isc)
@@ -293,7 +292,8 @@ static void isc_sama7g5_config_ctrls(struct isc_device =
*isc,
=20
 	ctrls->contrast =3D 16;
=20
-	v4l2_ctrl_new_std(hdl, ops, V4L2_CID_CONTRAST, -2048, 2047, 1, 16);
+	isc->contrast_ctrl =3D v4l2_ctrl_new_std(hdl, ops, V4L2_CID_CONTRAST,
+					       -2048, 2047, 1, 16);
 }
=20
 static void isc_sama7g5_config_dpc(struct isc_device *isc)
@@ -508,6 +508,7 @@ static int microchip_xisc_probe(struct platform_device =
*pdev)
 	isc->gamma_table =3D isc_sama7g5_gamma_table;
 	isc->gamma_max =3D 2;
 	isc->gamma_def =3D 0;
+	isc->has_cbhs =3D true;
=20
 	data =3D of_device_get_match_data(dev);
 	if (!data)
--=20
2.34.1

