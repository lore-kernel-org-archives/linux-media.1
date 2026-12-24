Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798130689;
	b=kBXRl1uO/N4D/6dMIVvnl06V69kFucLKCJb9ZlQITm6N5YV7gSZ8SNTaM2l/zOkdiSlb
	 uA0j4P5xWc45bCRAUvsxgZNn6cS91X99Nl0x0WctXHwa3XXcb+Hb/RCwzkdidaJqxraPS
	 W8H3xb7G0ez8jWl86JlTCyqSnE5+lSf7gw/E8oy5zp43jd4XRULVRweZ/qs4fexirQU+U
	 16fojCJcJVcAwpfocgSSLBHuEN4IehF5gbW0aTsC793StOrny2eQMMDTBiwnxCT/9Ei5D
	 yRQw0+kZ657ga4IWv57kvWu9u++5Vb6Xq1vQ9ylzb0hcwp3ZmdwLX7ZHQgNgixOD9ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=KUscQzBq7Q0oEW/IyDkSVGsS2Ni52BXnjcHHY25aPgc=;
	b=H/U3tt9tRyEf69JUWorxPqzFw9c3xzD6SYkvAkWFinuvtArTL3PLNIQeQh31gc7o95No
	 TqeR+g/HIA4EXoyy/OY+xnd4SX8wdc6GYN5ztEx/f6VO+DYe4GyTMa0gL5zWxZwpcDudm
	 I01CVLDNmiKMr7xJPGrm3R48zueetxVVy0pJ3WEBb2HpKWW+fFP3UPhJIhdOb4q/xzaxt
	 uE4pfiJ2LgyOY4wjRM+DYqnlfjBZi61tpeYi5sLktICGX3IIjVkhOb+r7ZcJwLWn3Ljf+
	 Tp1otvtk9Oku2oxY1IzzlAi93pBllUYsU3SgL28VypyCCW6m8iSh45ms/wWRmX7r3DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AST+jLYB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF663606A31A
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 16:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF663606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AST+jLYB
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c48b25e077so12111771fa.3
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 08:44:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798130687; cv=none;
        d=google.com; s=arc-20260327;
        b=nMxEkd9wpQGZ0p/cqsTwdNq6C/SXoVtiXYkKJ8YJFmuOYDOIR5PK2zRDEE1UZ3E73+
         RDasWNmcaWApQLks57Fpr7kkeZ59/UjAcut67um6r7Vc3ZsfzhiJVt0EPNIgSR6aifEh
         SFaTOJajdvAiyjkBwVbKb0crsG8m/5nxux9BweKz56T92v65kpJgC+sDhL77m2P7BUVj
         dg8eR/pEWSPXzr8mROnPKwy/NowUUR+SwRTCg1djdsAJrif+6WPQ3MscWgjlsesHzXcO
         17A/UITwcE+rRVLKbj6c6OnQ7Yd9KDi3Zb+purqirZItSsqpgGcKYxnKpXQLBCDtGqOP
         DzsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=KUscQzBq7Q0oEW/IyDkSVGsS2Ni52BXnjcHHY25aPgc=;
        fh=2Cp/bXPvpCM0poQdut+DM5khkcL2y4CdjtLsUyN0DCw=;
        b=Fafm9CEVQQ0CEfiJhGKaKiVI2G9ttwZuPO6z/A2miSNMyBBOqVWok3uRxIrPjkb0iZ
         x75BbbYYcQTYz9MUHMad23/TV6BA0792t3cTf/jD6+xoyVmxaHOCkUscdxCniTiC+FNv
         YfvqYuzoh4ubnHnBTUbYNuAud2nqCLFCKPNcktQvnBTPN8+hOyrFgMtoi9Otu3JkwezG
         vbs0dBzaININ9V10L/8f2emUTxX3EqDMZ3KO5IFwWVsuAE+G1ddeAlTKzKEHBIdWHiso
         bOw8yAfttZrJAVK52fwe5AklhL8eJ4IGM0u9OpMQvzxcksH27n5oaNDiBMujVgYC5LX0
         0MqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130687; x=1798735487; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KUscQzBq7Q0oEW/IyDkSVGsS2Ni52BXnjcHHY25aPgc=;
        b=AST+jLYBIF4QNnx9/EoJQk/qKXHbX3uaLoUZTqx4KsBiYMVt10YluU+NoWC7PlM/Gd
         GRJEZZMJhYTwuT2mPHTKazGfTPpxRjcVnO3nr+aBQNvK6m2lxPjWO5idf3CgdvALd2FA
         D67W3Fia+Yvn1mRC591z4ALnwb9Qoyj4KiYvUiQS1JcEZ6P+4tJEHEpzdACWlZVhwW3B
         MHXhQMV5G59JV0Hkjq4OdkrhQELZYO5yo6zoBsAI6WZ18VOqgK6tHLW4P0V8U+TlRn4R
         P5u1WnJ3UmeNdqbguj9s37GFCrAbKfeiVTJWGgqQWVEmtmpaaXXbCGx0ewuyAmslfwUg
         z/bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130687; x=1798735487;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KUscQzBq7Q0oEW/IyDkSVGsS2Ni52BXnjcHHY25aPgc=;
        b=BXzMdnwF5ah+49eKd2vMznLYQpmgfeunrKHQsjDN/akC8UeTv4Px4ZqWdK69kc1n9n
         JyOc6nJhGAJfw9owXKX5Hh2O16zUbJL93SABTFeRPsKYbLnS/KxdmI7/5MDLFu2b1WeF
         C2nEGCyyxtDIts9OodkzNafSiGpN+8r6plTYNV/QGjOlDH/cgr8vujOPNO22Pn91qqoo
         xNpdqndRyWzJkK0sA1Q+5VZTfHNYxvzSetVXntlol5PzV29fHgZ6h0/fUl9l8BjanzPA
         0mYdzhJmOXdWRXqAYqwbSEwBO0x8PWqXLhUSUH09yMCSGb/gQpajISnmiAXd33dRXoOx
         4I8Q==
X-Gm-Message-State: AB4q+uFDrzN1i5qGIuemY4pRA5/qBsqO6XssnHBuwguQXt2A29fWNtUT
	pqdgxwfTmiF3AtTBk0KKfYLjNc/uyCPHH+B17wR/fMU9kXIhbITXPOUSWFJFpWYR5w6wilYqIXo
	F0XO+an3iL0BMdbUoH+273jD/qiYcrTE=
X-Gm-Gg: AZFdTZc7i6ue0MaUuAnw7AxlaSnJ1zu9JrPBeOtiup7hic+R/5rxE3a40t0U1CYXPn0
	f/LaOBnBBTNpQ/u1y23khgWLrQB1KUgdQtsnQUOxUaFFjInRKiRIDgEWvc7lzNV/2GMkrnUZKSF
	MZ8DLt9B+NBcRsxPRVQ9kw/iLRmGSBtTh3GrZiVLN2yXlZ41Emt7UZMSev5dv3/p1kZH7SqUT84
	9AVYtDSjar8LCmd8Ie2yRgyJYRsJhBENMg6HTY+GG7rGNVTSz08rU3Ippj4Nj9sX8pFv89OkibT
	BP8Zb3eXZcgIwu2RdVxCzVwCISvZijnG/Y6yyp180ihDN7/cVAnFmzAnEAi0IcGvf5WPd7msIlK
	ZGJRrkc3FT+HUt2Qnvlt6ulMeFUwFwMDT823/veRZBWPPEXPKN71lh2dlh3OUH/2cV/3eND/ayt
	NixJUoI4yIPWGNx+mlL3wTcQOYBaLSZjHDRSwtNGDiBwD74VzAfEBehSJb6gGqY3JZqfrDpl/tJ
	g7oJAQnF6P84HjfRzGz69rXN+zM6H7PFjPkVyixdY8RNemUvQk=
X-Received: by 2002:a05:6512:2508:b0:5c5:a6c5:66b6 with SMTP id
 2adb3069b0e04-5c5a6c56a10mr2806563e87.61.1798130686789; Thu, 24 Dec 2026
 08:44:46 -0800 (PST)
Received: from 339701606791 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 08:44:44 -0800
From: Foad Sojoodi Farimani <f.s.farimani@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 08:44:44 -0800
X-Gm-Features: Aa3M54olpQikbGYrlBRYjMV5rjoOx_b3QW9-DNRs7u8LLlEptCq67yfOPY8ATaY
Message-ID: <CADjqfdrHjO_ZS7cSW9J9mnXJaxfAA1-LC+bc31ztmME93yAgiQ@mail.gmail.com>
Subject: [PATCH] media: gspca: touptek: add support for the BMS UCMOS03100KPA
To: hverkuil@kernel.org
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Foad S. Farimani <f.s.farimani@gmail.com>

The BMS branded ToupTek UCMOS03100KPA (3.1 MP microscope camera, USB
04b4:1506) uses the same bridge protocol as the MU800 that this driver
supports: the same key request, start sequence and register writes, and
bulk frames that end with a short packet. The sensor is a different one.
It follows the register map of the MT9T001.

Add this camera with two modes, 2048x1536 at 6 fps and 1024x768 (2x2
binning of the full field) at 19.7 fps. The sensor runs at half its pixel
clock, because at the full clock the camera sends about 38 MB/s and some
frames lose data.

Exposure is offered as V4L2_CID_EXPOSURE_ABSOLUTE, since the row times
are known and the unit of that control is defined. Gain is the sensor's
global gain in steps of 1/8. There are no balance controls. The last
column of each frame carries no image data.

gspca calls v4l2_ctrl_handler_setup() before it sets the streaming flag,
and sd_s_ctrl() ignores controls while that flag is clear. Write exposure
and gain while configuring the sensor, so that values set before
streaming starts take effect.

The register behaviour and timing were measured on one camera with a
libusb program. No vendor code was used.

Tested with one camera on x86-64 (xHCI) with kernel 7.0: v4l2-compliance
reports no failures (46 tests, 3 warnings), 40 consecutive frames in each
mode without loss, frame times, exposure and gain steps, a 1 s exposure,
and 12 start/stop cycles with mode changes. Frames match those of the
libusb program.

This patch was developed with an AI coding assistant (Claude Code with
Claude Opus). It wrote the code, the test script and this description in
a longer session, starting from the register measurements in the libusb
program, which was also developed with AI help. I ran the driver on my
hardware.

Signed-off-by: Foad S. Farimani <f.s.farimani@gmail.com>
---

Notes:
    Not tested on the MU800 (0547:6801), which I do not have. Its code path is
    meant to stay unchanged. From reading the code, it also seems to lose
    control values that are set before streaming starts. I left that alone.

    Driver built and run on 7.0; the patch is against mainline.

 .../admin-guide/media/gspca-cardlist.rst      |   1 +
 drivers/media/usb/gspca/touptek.c             | 134 +++++++++++++++++-
 2 files changed, 131 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/media/gspca-cardlist.rst
b/Documentation/admin-guide/media/gspca-cardlist.rst
index e3404d1..50fa8ac 100644
--- a/Documentation/admin-guide/media/gspca-cardlist.rst
+++ b/Documentation/admin-guide/media/gspca-cardlist.rst
@@ -138,6 +138,7 @@ sunplus         04a5:3008	Benq DC 1500
 sunplus         04a5:300a	Benq DC 3410
 spca500         04a5:300c	Benq DC 1016
 benq            04a5:3035	Benq DC E300
+touptek         04b4:1506	BMS UCMOS03100KPA
 vicam           04c1:009d	HomeConnect Webcam [vicam]
 konica          04c8:0720	IntelYC 76
 finepix         04cb:0104	Fujifilm FinePix 4800
diff --git a/drivers/media/usb/gspca/touptek.c
b/drivers/media/usb/gspca/touptek.c
index 734644d..4a2e1d0 100644
--- a/drivers/media/usb/gspca/touptek.c
+++ b/drivers/media/usb/gspca/touptek.c
@@ -132,10 +132,29 @@ MODULE_LICENSE("GPL");
 #define REG_Y_ADDR_START		0x0346
 #define REG_Y_OUTPUT_SIZE		0x034E

+/* UCMOS03100KPA: the sensor follows the MT9T001 register map */
+#define MT9T001_ROW_START		0x01
+#define MT9T001_COLUMN_START		0x02
+#define MT9T001_WINDOW_HEIGHT		0x03
+#define MT9T001_WINDOW_WIDTH		0x04
+#define MT9T001_VERTICAL_BLANKING	0x06
+#define MT9T001_SHUTTER_WIDTH_HIGH	0x08
+#define MT9T001_SHUTTER_WIDTH_LOW	0x09
+#define MT9T001_PIXEL_CLOCK		0x0A
+#define MT9T001_RESET			0x0D
+#define MT9T001_ROW_ADDRESS_MODE	0x22
+#define MT9T001_COLUMN_ADDRESS_MODE	0x23
+#define MT9T001_GLOBAL_GAIN		0x35
+
+enum touptek_sensor {
+	SENSOR_MT9E001,		/* register names only, see above */
+	SENSOR_MT9T001,
+};

 /* specific webcam descriptor */
 struct sd {
 	struct gspca_dev gspca_dev;	/* !! must be the first item */
+	enum touptek_sensor sensor;
 	/* How many bytes this frame */
 	unsigned int this_f;

@@ -175,6 +194,21 @@ static const struct v4l2_pix_format vga_mode[] = {
 		.colorspace = V4L2_COLORSPACE_SRGB},
 };

+static const struct v4l2_pix_format mt9t001_mode[] = {
+	{1024, 768,
+		V4L2_PIX_FMT_SRGGB8,
+		V4L2_FIELD_NONE,
+		.bytesperline = 1024,
+		.sizeimage = 1024 * 768,
+		.colorspace = V4L2_COLORSPACE_SRGB},
+	{2048, 1536,
+		V4L2_PIX_FMT_SRGGB8,
+		V4L2_FIELD_NONE,
+		.bytesperline = 2048,
+		.sizeimage = 2048 * 1536,
+		.colorspace = V4L2_COLORSPACE_SRGB},
+};
+
 /*
  * As there's no known frame sync, the only way to keep synced is to try hard
  * to never miss any packets
@@ -256,6 +290,25 @@ static void setexposure(struct gspca_dev
*gspca_dev, s32 val)
 	reg_w(gspca_dev, value, REG_COARSE_INTEGRATION_TIME_);
 }

+/* val is in units of 100 us, the sensor counts rows */
+static void mt9t001_setexposure(struct gspca_dev *gspca_dev, s32 val)
+{
+	/* Row times measured at half the pixel clock, see mt9t001_configure() */
+	u32 row_ns = gspca_dev->pixfmt.width == 1024 ? 64020 : 106680;
+	u32 rows = max(1U, DIV_ROUND_CLOSEST((u32)val * 100000, row_ns));
+
+	reg_w(gspca_dev, rows >> 16, MT9T001_SHUTTER_WIDTH_HIGH);
+	reg_w(gspca_dev, rows & 0xFFFF, MT9T001_SHUTTER_WIDTH_LOW);
+}
+
+/* val is in units of 1/8; bits 5:0 are the gain and bit 6 doubles it */
+static void mt9t001_setgain(struct gspca_dev *gspca_dev, s32 val)
+{
+	if (val > 0x3F)
+		val = 0x40 | val / 2;
+	reg_w(gspca_dev, val, MT9T001_GLOBAL_GAIN);
+}
+
 static int gainify(int in)
 {
 	/*
@@ -427,8 +480,37 @@ static void configure_encrypted(struct gspca_dev
*gspca_dev)
 	gspca_dbg(gspca_dev, D_STREAM, "Encrypted end\n\n");
 }

+static void mt9t001_configure(struct gspca_dev *gspca_dev)
+{
+	/* The small mode reads the full field with 2x2 binning */
+	u16 address_mode = gspca_dev->pixfmt.width == 1024 ? 0x0009 : 0x0000;
+	const struct cmd reg_init[] = {
+		{0x0001, MT9T001_RESET},
+		{0x0000, MT9T001_RESET},
+		/*
+		 * Half the pixel clock: at the full clock the camera sends
+		 * about 38 MB/s and frames lose data on the bus
+		 */
+		{0x0001, MT9T001_PIXEL_CLOCK},
+		{0x0014, MT9T001_ROW_START},
+		{0x0020, MT9T001_COLUMN_START},
+		{1536 - 1, MT9T001_WINDOW_HEIGHT},
+		{2048 - 1, MT9T001_WINDOW_WIDTH},
+		{0x0019, MT9T001_VERTICAL_BLANKING},
+		{address_mode, MT9T001_ROW_ADDRESS_MODE},
+		{address_mode, MT9T001_COLUMN_ADDRESS_MODE},
+	};
+
+	reg_w_buf(gspca_dev, reg_init, ARRAY_SIZE(reg_init));
+
+	/* sd_s_ctrl() ignores values that are set before streaming starts */
+	mt9t001_setexposure(gspca_dev, v4l2_ctrl_g_ctrl(gspca_dev->exposure));
+	mt9t001_setgain(gspca_dev, v4l2_ctrl_g_ctrl(gspca_dev->gain));
+}
+
 static int configure(struct gspca_dev *gspca_dev)
 {
+	struct sd *sd = (struct sd *)gspca_dev;
 	int rc;
 	char *buff = gspca_dev->usb_buf;

@@ -498,7 +580,10 @@ static int configure(struct gspca_dev *gspca_dev)

 	/* Large (EEPROM?) read, skip it since no idea what to do with it */
 	gspca_dev->usb_err = 0;
-	configure_encrypted(gspca_dev);
+	if (sd->sensor == SENSOR_MT9T001)
+		mt9t001_configure(gspca_dev);
+	else
+		configure_encrypted(gspca_dev);
 	if (gspca_dev->usb_err)
 		return gspca_dev->usb_err;

@@ -518,8 +603,16 @@ static int configure(struct gspca_dev *gspca_dev)
 static int sd_config(struct gspca_dev *gspca_dev,
 		     const struct usb_device_id *id)
 {
-	gspca_dev->cam.cam_mode = vga_mode;
-	gspca_dev->cam.nmodes = ARRAY_SIZE(vga_mode);
+	struct sd *sd = (struct sd *)gspca_dev;
+
+	sd->sensor = id->driver_info;
+	if (sd->sensor == SENSOR_MT9T001) {
+		gspca_dev->cam.cam_mode = mt9t001_mode;
+		gspca_dev->cam.nmodes = ARRAY_SIZE(mt9t001_mode);
+	} else {
+		gspca_dev->cam.cam_mode = vga_mode;
+		gspca_dev->cam.nmodes = ARRAY_SIZE(vga_mode);
+	}

 	/* Yes we want URBs and we want them now! */
 	gspca_dev->cam.no_urb_create = 0;
@@ -549,6 +642,18 @@ static int sd_start(struct gspca_dev *gspca_dev)
 	return 0;
 }

+static void sd_stopN(struct gspca_dev *gspca_dev)
+{
+	struct sd *sd = (struct sd *)gspca_dev;
+
+	/* Not known whether the MU800 has this request too */
+	if (sd->sensor != SENSOR_MT9T001)
+		return;
+
+	usb_control_msg(gspca_dev->dev, usb_sndctrlpipe(gspca_dev->dev, 0),
+			0x01, 0x40, 0x0000, 0x000F, NULL, 0, 500);
+}
+
 static void sd_pkt_scan(struct gspca_dev *gspca_dev,
 			u8 *data,	/* isoc packet */
 			int len)	/* iso packet length */
@@ -597,7 +702,14 @@ static int sd_s_ctrl(struct v4l2_ctrl *ctrl)
 	case V4L2_CID_EXPOSURE:
 		setexposure(gspca_dev, ctrl->val);
 		break;
+	case V4L2_CID_EXPOSURE_ABSOLUTE:
+		mt9t001_setexposure(gspca_dev, ctrl->val);
+		break;
 	case V4L2_CID_GAIN:
+		if (sd->sensor == SENSOR_MT9T001) {
+			mt9t001_setgain(gspca_dev, ctrl->val);
+			break;
+		}
 		/* gspca_dev->gain automatically updated */
 		setggain(gspca_dev, gspca_dev->gain->val);
 		break;
@@ -625,6 +737,15 @@ static int sd_init_controls(struct gspca_dev *gspca_dev)
 	gspca_dev->vdev.ctrl_handler = hdl;
 	v4l2_ctrl_handler_init(hdl, 4);

+	if (sd->sensor == SENSOR_MT9T001) {
+		gspca_dev->exposure = v4l2_ctrl_new_std(hdl, &sd_ctrl_ops,
+							V4L2_CID_EXPOSURE_ABSOLUTE,
+							1, 20000, 1, 1000);
+		gspca_dev->gain = v4l2_ctrl_new_std(hdl, &sd_ctrl_ops,
+						    V4L2_CID_GAIN, 8, 126, 1, 8);
+		goto out;
+	}
+
 	gspca_dev->exposure = v4l2_ctrl_new_std(hdl, &sd_ctrl_ops,
 	/* Mostly limited by URB timeouts */
 	/* XXX: make dynamic based on frame rate? */
@@ -636,6 +757,7 @@ static int sd_init_controls(struct gspca_dev *gspca_dev)
 	sd->red = v4l2_ctrl_new_std(hdl, &sd_ctrl_ops,
 			V4L2_CID_RED_BALANCE, 0, 1023, 1, 295);

+out:
 	if (hdl->error) {
 		gspca_err(gspca_dev, "Could not initialize controls\n");
 		return hdl->error;
@@ -650,6 +772,7 @@ static const struct sd_desc sd_desc = {
 	.init = sd_init,
 	.init_controls = sd_init_controls,
 	.start = sd_start,
+	.stopN = sd_stopN,
 	.pkt_scan = sd_pkt_scan,
 };

@@ -664,7 +787,10 @@ static const struct usb_device_id device_table[] = {
 	/* { USB_DEVICE(0x0547, 0x6510) },  TT UCMOS05100KPA */
 	/* { USB_DEVICE(0x0547, 0x6800) },  TT UCMOS08000KPA */
 	/* { USB_DEVICE(0x0547, 0x6801) },  TT UCMOS08000KPB */
-	{ USB_DEVICE(0x0547, 0x6801) }, /* TT UCMOS08000KPB, AS MU800 */
+	{ USB_DEVICE(0x0547, 0x6801), .driver_info = SENSOR_MT9E001 },
+		/* TT UCMOS08000KPB, AS MU800 */
+	{ USB_DEVICE(0x04b4, 0x1506), .driver_info = SENSOR_MT9T001 },
+		/* BMS UCMOS03100KPA */
 	/* { USB_DEVICE(0x0547, 0x6900) },  TT UCMOS09000KPA */
 	/* { USB_DEVICE(0x0547, 0x6901) },  TT UCMOS09000KPB */
 	/* { USB_DEVICE(0x0547, 0x6010) },  TT UCMOS10000KPA */
-- 
2.43.0
