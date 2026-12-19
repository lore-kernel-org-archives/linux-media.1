Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693372;
	b=J/UxS2YJTGzIIhLKFpGBg/6qT0GFSxjjGkwVJHtZdk27oGoraYU5b1s1hQv/eFgdJO3k
	 1h3gsJdsLu9gavg8P1dBZewqTQsGIaRZXc6814I0jkvFsFc8y4zyHmoY9pkVmGF94e89G
	 TiLhzPu41Rg1nsyZVC2MqeGQ0R+AsbF8JF4lpZljglWhDj3GbKb9JCYkVre/gt0IGH9+q
	 u0znmQ4/5Yln5sTprD1X4+6ZLzI1J50C5YKK8y7f2uhsukyPm4OrFSujFXUUZCqIWVLum
	 jL5XgKFWQJwxaoXYT5HEgDjSwMaLRB9Mb/K92zH8SvbuoTe/S6wD5r1YRmmF6IbEPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Z4LkK2I+OwjkOqE1npu1Pt1QIpCjT6JLY5kjhx1ayAU=;
	b=TwtVZjFch/7iKvaQ2ug1L526++QdQHg6zQKYnSQz+HrTM7ykXMTy3+zONB0Ace2tba9U
	 Dsjp+Y4xoct8j+MsrI+Miy11DKD7eeTyUiW8aq+r3qAKljh3wxqzCENCYpanN8CkolXGD
	 t1rw1wBQoqDGmMkmH4Alm5/IrCjNo2/cN4TMDmIqB6pFnMAce+D+97gG3NV9CEmG2efOo
	 rmA6KLIld5T2aKlQYMCzR3ny9ibnuUJ118PE2g0SIdPRCdUDhbE+wNaY5AlfZOg8yofpu
	 f5dXKS7kDATcGiewsiM5v819mL67OJCq85i818bF8zs5KzPOPBxFHlsU+aCoCWx3Exw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KqW/IOdw";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C4B606A6BB
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 15:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C4B606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqW/IOdw
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1408382f8f.2
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693371; x=1798298171; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4LkK2I+OwjkOqE1npu1Pt1QIpCjT6JLY5kjhx1ayAU=;
        b=KqW/IOdwzKWZ9Ht/+qpl9J6ZD1l1XNSBD5ujB7ag2Y8Lst0wVKm/ltyUWwkDdHBtUe
         eRIFUnryrk0Z+gHHKfXJvoOVcruNHi88SnDCocqzUL45HhtgwVBhJhCBuxYfHmQqJDyR
         fDRDFr/IuZg4YyaCGiaO8/w9J7qgR3UespO2NUVw91KuvX2CLmPCe6tXpGHyISMmk3Cm
         RrveRiCwU1ln3Lf1LY3q1eyfULSw5N4E5sJ8Nm/CkGe2d/FwAaRYjbpVuYlNdbyO7XTV
         avodGGCTjwaiYiEdK8KsCxX/Srt3fptCSuPSKTj9/yOZOOEaHNoD9r6eilkT4oRAD0qJ
         qt2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693371; x=1798298171;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z4LkK2I+OwjkOqE1npu1Pt1QIpCjT6JLY5kjhx1ayAU=;
        b=gcc8raZazxnf7LH3PVFnPak/JnS+UlbQ+Zh/EHhgsQTiGnhGoijsNetl3uJp+F1MA4
         FpscLiM0hfR/AV9kAHARHIoxFhnnODFQqZHWFqJGFEXrslUly3KSKbhJW8KIWzj45eRI
         NCbue449oIpd8+IdkFhp8enNhVwGXAVJbVEH5VEFDUWFfbbTE4wepPS1UQ/Cb1AZHsX4
         NBuT5MfsqyX1YcAaTSY4SVA44AgFqRiC8PCYqzqxqNojcDjm4ZIaALhM9NnD9vXN2FzP
         K+ufJKa0O/Ju/aCBbDkuQMmgYRzBV5gkDP3uzddN099WqaEpyKyXmVb7aB+XZGO3JqT8
         gxkQ==
X-Gm-Message-State: AB4q+uGL2GoPA9a34OoA7HBl7eDOMKTo8JBqGjkEbBd2reXM4I7V5kFV
	H03woi5i0fmtF9sKdHuW1SsdlrbKrrDNOrLUe9e7kHRGPEpIXgfqRxbEhMYZ+6UL
X-Gm-Gg: AZFdTZdhRF3ThdTb+XEplemE6jFZlHWGpnSY+zplxzyil/K4bHySpYFGqvcR3ZNKs6E
	sZbvgdrAbiCHGCg5rsRSOA8b7Y1AAOmBKjj5hOLp5x1p8qHknBJziPjN/f7Ru4MDquLML+U2WHF
	0QFoQXfMnWHc2kOuhEwC0GIRBl/UALxv3bMudE5bzfJV4UMYca2aFmaZzsGdhvRGx9grV3twaGV
	5nbaoTmYcrV8BHnHuc55CJ7qhJ4a7FK+4vcmzhs9TsbADWFpusAN0wOqxW29LHNnmwo+gFhw1U8
	eM09Oc3J6M3ZHeOk+l/TZBeYKUMXlXTdhE0hwCLE70wewPx00SiSTux48V7ZuPPwLQetseUN6gL
	gEp48JXH4r58jGzZMbfkBbt9wJnn8ue4LyZJSI12JX9U9dmUWnTLxBg66buCq2e/WEj9qnY5QxL
	E4iSLpVA54nXNOORXAQVIhCBKq4L+s9rYF2fYWeOgJikYVY6w9q8yhMbP/9Z09QtaqVbQriGg/w
	pAMQ0d1T2Tl8Arp1P8jFaQsoGfEXKeZquEzDBl4EGlirh75bJ6RbUz89CCtWfWlwO1Uk3oueBFE
	PTvwIzyd9ludPIl8UU2ZRkXpI809V9Cs58gcrV0J+lWHwKVwlDzO05W54vU6cHkkEAzhZOy+kD8
	2aSoyEJFOXsSQqlKN0/05jq4BuNdRBbo+gd2VPNj0rBjdBYKPj/L5WIonAzSe18tb2gu04Us=
X-Received: by 2002:a05:6000:2008:b0:4ef:575d:e0c4 with SMTP id ffacd0b85a97d-4ef575de26cmr1687793f8f.12.1797693370739;
        Sat, 19 Dec 2026 07:16:10 -0800 (PST)
Received: from PC-Marco.local ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c68sm5131759f8f.25.2026.12.19.07.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:16:10 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Sat, 19 Dec 2026 16:15:58 +0100
Subject: [PATCH v4 4/5] media: i2c: ov5693: Keep the Bayer order when
 flipping at full resolution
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-ov5693-fixes-v4-4-3cca570bb90b@gmail.com>
References: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
In-Reply-To: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
To: Daniel Scally <dan.scally@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>, 
 Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>, 
 "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org, 
 Marco Ziliani <rylos78@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693363; l=5292;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=MLKLB1R7uN0gAYOeqfRtqhNHvRZrx2TAvWIP6rF7nPI=;
 b=wzDZyeuZM6Cd5L+8ws2JOTdmR22EW/W8JwJd4sG7TQD2Fc/dJgV1Kd4z3XZphn2Yw/J5o5uZX
 v+23hi1h8yNAqD7an+VfzZRNZTICLv4/wl8y6GgPOku++G9q0Id4bX7
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

In the full (unbinned) readout each of the horizontal and vertical
flips moves the Bayer phase by one column. With exactly one flip
enabled the CSI-2 receiver gets GBRG instead of the SBGGR10 the driver
reports, which gives a magenta and green image; with both enabled the
two shifts cancel out.

The crop start is only honoured in steps of two pixels, so compensate
by shifting the output window by one column when hflip XOR vflip, and
widen the crop by two columns, within the pixel array, so that the
window still fits. When the crop already reaches the right edge of the
array, move its start two columns to the left instead. Reprogram the
window when either flip changes. The binned readout is left unchanged.

Checked on a Surface Pro 5 (IPU3) with the front camera facing a screen
filled with pure red, then pure blue, comparing the means of the four
2x2 sub-planes of raw 2592x1944 frames. Without this change, one flip
gives red at (1,0) and blue at (0,1), i.e. GBRG, so the vertical flip
also moves the column phase rather than the row phase; with this
change, red is at (1,1) and blue at (0,0), i.e. BGGR, at all four
hflip/vflip settings. The same change in the linux-surface tree kept
the green pairs on the BGGR diagonal at all four settings on a Surface
Pro 7 (IPU4P) and a Surface Pro 9 (IPU6).

Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
Link: https://github.com/linux-surface/kernel/pull/181
Tested-by: Chris Simpson <chris@nilk.net>
Tested-by: Tony Garcia <tony@loafecho.com>
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov5693.c | 74 ++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 62 insertions(+), 12 deletions(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index cf5acbe5e..0124bb20e 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -364,6 +364,60 @@ static const u8 ov5693_test_pattern_bits[] = {
 
 /* V4L2 Controls Functions */
 
+/*
+ * In the full (unbinned) readout each flip moves the Bayer phase by one
+ * column, so with exactly one of them enabled the CSI-2 receiver gets GBRG
+ * instead of the SBGGR10 the driver reports; with both enabled the two shifts
+ * cancel out. The crop start is only honoured in steps of two pixels, so
+ * compensate by shifting the output window by one column instead, and widen
+ * the crop so that the window still fits.
+ */
+static bool ov5693_bayer_shift(struct ov5693_device *ov5693)
+{
+	const struct ov5693_mode *mode = &ov5693->mode;
+	bool hflip, vflip;
+
+	if (mode->binning_x || mode->binning_y)
+		return false;
+
+	hflip = ov5693->ctrls.hflip && ov5693->ctrls.hflip->val;
+	vflip = ov5693->ctrls.vflip && ov5693->ctrls.vflip->val;
+
+	return hflip ^ vflip;
+}
+
+static int ov5693_window_x_configure(struct ov5693_device *ov5693)
+{
+	const struct ov5693_mode *mode = &ov5693->mode;
+	bool shift = ov5693_bayer_shift(ov5693);
+	u32 crop_start = mode->crop.left;
+	u32 crop_end = mode->crop.left + mode->crop.width;
+	int ret = 0;
+
+	/*
+	 * The shifted window needs one more column. Take it on the right if
+	 * the pixel array has room there, otherwise move the crop start two
+	 * columns to the left, which keeps the Bayer phase of the crop.
+	 */
+	if (shift) {
+		if (crop_end < OV5693_NATIVE_WIDTH - 1)
+			crop_end = min(crop_end + 2, OV5693_NATIVE_WIDTH - 1);
+		else if (crop_start >= 2)
+			crop_start -= 2;
+	}
+
+	/* Crop Start X */
+	cci_write(ov5693->regmap, OV5693_CROP_START_X_REG, crop_start, &ret);
+
+	/* Offset X */
+	cci_write(ov5693->regmap, OV5693_OFFSET_START_X_REG, shift, &ret);
+
+	/* Crop End X */
+	cci_write(ov5693->regmap, OV5693_CROP_END_X_REG, crop_end, &ret);
+
+	return ret;
+}
+
 static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
 				      bool enable)
 {
@@ -375,7 +429,7 @@ static int ov5693_flip_vert_configure(struct ov5693_device *ov5693,
 	if (ret)
 		return ret;
 
-	return 0;
+	return ov5693_window_x_configure(ov5693);
 }
 
 static int ov5693_flip_horz_configure(struct ov5693_device *ov5693,
@@ -389,7 +443,7 @@ static int ov5693_flip_horz_configure(struct ov5693_device *ov5693,
 	if (ret)
 		return ret;
 
-	return 0;
+	return ov5693_window_x_configure(ov5693);
 }
 
 static int ov5693_get_exposure(struct ov5693_device *ov5693, s32 *value)
@@ -563,20 +617,16 @@ static int ov5693_mode_configure(struct ov5693_device *ov5693)
 	const struct ov5693_mode *mode = &ov5693->mode;
 	int ret = 0;
 
-	/* Crop Start X */
-	cci_write(ov5693->regmap, OV5693_CROP_START_X_REG, mode->crop.left,
-		  &ret);
-
-	/* Offset X */
-	cci_write(ov5693->regmap, OV5693_OFFSET_START_X_REG, 0, &ret);
-
 	/* Output Size X */
 	cci_write(ov5693->regmap, OV5693_OUTPUT_SIZE_X_REG, mode->format.width,
 		  &ret);
 
-	/* Crop End X */
-	cci_write(ov5693->regmap, OV5693_CROP_END_X_REG,
-		  mode->crop.left + mode->crop.width, &ret);
+	/*
+	 * Crop Start X, Offset X and Crop End X follow the flips, see
+	 * ov5693_bayer_shift()
+	 */
+	if (!ret)
+		ret = ov5693_window_x_configure(ov5693);
 
 	/* Horizontal Total Size */
 	cci_write(ov5693->regmap, OV5693_TIMING_HTS_REG, OV5693_FIXED_PPL,

-- 
2.56.1

