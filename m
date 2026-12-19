Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693368;
	b=0E/1MI/jEMnOFrIXsPZj46R0vRCGh/IIq1eUth50iW6wh8aRJN7xN5Ga8K/D0MNVM6Uu
	 ZyLP6VM2wfjA7waXxBQhbzu4t3OygiXLTTN1zzvLtvj3SLirCLLQRDlKPmZNFYOtjWA0p
	 /eUQ671zhhtdNF+hiijoZa/ywSiHla6NK1fEI6FeboODGWqFvpsyu4tKKEV1ufffB8Uaa
	 89ZgqmJImwCDqdGoQAwgF5m6GpgvvyZllkVka1OPRrX9rLQoI71jz6a79r0PdYFzGRL3B
	 9/f/gpm4H1rutY+7v8ccHEY8kUouD1VUCQpBzIFBNkdLzU2793sCbpKLJJeyfsnPEVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=nmW8LOhC9ueowWFV55lP3+sLBq39DMerzzUaJEihlQY=;
	b=M40JZ9OvsXVTQUzeDeQwe/rSqCN15B09snNGL3R6K0/W0Ktq07H+Jc5Ahs+lGT1kX8bq
	 rfCCyxmwerK2E/y0ql83zAUgdByBVCSd4KCfLXVcdT5QJclR9kp51xxOcf8OSifLh7J2p
	 lNS4MNETGMW4AmMq/noOk0xicfT3Rr7TtErYmDaZ39yIFi8+pqYOgPbBLCEldQNIN3YSf
	 kIlizxJGE1HePxxKizd1Ftc0f+30DU0MqC+Jb4hfYI/Gg72V5KYjbzOgt8jovgMntE7fR
	 7TLagezZI+kn30FyZ4fZgEnzwgzoyDBJmzw0khRJvGlOEujIy06DUNwp5dRhD8HV4ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuv0LcwI;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05A3606A68B
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 15:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05A3606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuv0LcwI
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso1814945f8f.1
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693366; x=1798298166; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nmW8LOhC9ueowWFV55lP3+sLBq39DMerzzUaJEihlQY=;
        b=nuv0LcwIzcgMJSMZTP5wiJiPaN6o1+u8FSGivSrCvJIMqW8pLfJXlZHa3o6Yr32xp8
         gL8rd7n22AmyqrCFLnVGkQonbjUBIvQIjh2m7gVJL64/wgZTYrxhP4IstHsqHCKBla+b
         YSHCdU6uLmmDCSl/VI0XLhCNvLN8YaD47b6BEToenPL1OakIHbiNQNfk5f1qhaUtEX7i
         1DpCJ3BKekV26+3MOm5EmBIz870t91TjaOTx6z9uN75voxkdsU5xKPpBpVhYCmMI/6Lb
         9w44rEDHdSNDLFheI2dQo0190HytSBma9hbrpNja/juxQM40Ughov1iK78YTNnmBYB7z
         UN9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693366; x=1798298166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nmW8LOhC9ueowWFV55lP3+sLBq39DMerzzUaJEihlQY=;
        b=zG7I7RITFEV+WWhM/n0C7Wm3KxOCOfFiHavtaqhFp5PRAslyApYOi21blrrQZ7quk5
         u3ZqkSwkBPWmMs6WPKrh2lZNUWU/U1sIcucJgSJ2F51zaYBeCcEtyAAKacDAxGMpzeGR
         SeQ/ndjFi99eWaWk60QfXYBp/voldNNBln3/G16Ghcf51UBBUZTG/dQff63OtOLor29n
         JruzrUV8SWemnVN+ObjFqKW/LWkup9nwAP+msvSC8EvdbY4QVDyIvse8Onqx2fxWwcsz
         WwzX3EjR8VRm40JH54pGJ/z8P4X6N9vpQYlOiEB/OR3dVAYg7pBawbgSBTOwempD6Z6i
         mcjQ==
X-Gm-Message-State: AB4q+uGYBFWPQArNRyy9mA6sUaWNHw1+suxD3JBGYNLo91wVqdXxNdlT
	FGdJoTRCDU9SVrrCowdXGD4IBHByTwY/nL9DXenV+II0aDeXheTLVu2Pi0Bsp0hi
X-Gm-Gg: AZFdTZcrsAZ7mQWvN5aYLNUdxPDIZAyK1eYsdbhWcvBVapqUEz98remrw53rcKRKSiO
	0yKjDTlUzA9Fa+CidrY0OkLcEyNBnNPF2YXliFHzs+Mb8wpbhWrn6xV2KDnynUmLYf4guIZMAGS
	CB5Wsh8bdn5jQR8mmZnKErg7GP6qUo2BfkT3p2OviOjht1+E2GwNfrr59GnP8q4lnILZsFb2bhs
	sYdipRGDIBdRRMp2qFzb4ceVIw892rT0N9jGESI4x/uw+F8ShIXdn3Ptxhs8+kpNGhpwY1vcgBN
	E3PU4VFz6KoZtiEbO4dyl/0ImE+emqIuPsmhZKUjGn5ZZqMG6aczs4axttD2X+g9pXz47IFpnX4
	rGSAo8vK5tDLV+VWZxobKqCIyrr2D+ZHFcbPHF1A9iWMx3GvNWeuemE21jbz25GHni15tQjcVaQ
	FGFi7XuIg0762jA9e2MOW+I3Nwmsbxlynk9ayBfARX4wtj3PfOZR1OitRbPgI8guC0PhWCJUWTI
	y8XxJnz+n+1/LDU1y6o6IUF/Dc6hNuFuNDAdsaG8u+UiMhjwRybNByyO/ob73y6QJQ3md2w6I6k
	VoXxiMHdvo6MwN6KIWI0JiNvHVsUqIDRqSKDcK3uO8knD44rP0zUGZOVhqfX5mpxP2zcLCAFUO7
	RqMPzvjHr852LXpRRQ5qlNezTgfAqfOe3WmnEvv7/+ScxXGENJZkLaFYkP17sDyQnFTpGpBs=
X-Received: by 2002:a05:6000:298d:20b0:490:411a:1eed with SMTP id ffacd0b85a97d-4eee238c5c4mr2479301f8f.39.1797693366056;
        Sat, 19 Dec 2026 07:16:06 -0800 (PST)
Received: from PC-Marco.local ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c68sm5131759f8f.25.2026.12.19.07.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:16:05 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Sat, 19 Dec 2026 16:15:55 +0100
Subject: [PATCH v4 1/5] media: i2c: ov5693: Initialise the try state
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
Message-Id: <20261219-ov5693-fixes-v4-1-3cca570bb90b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693363; l=1985;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=H9ZtdCTowhcN3erR83GxNKQI5snn3SUDLK0xNx7LciQ=;
 b=qr1BaTHHTlHjoADckOfsHCum1gGj1LfX/P/OhbArz7jGDo6XGj1HbWTp7e0z8xW1ivPRkoOCy
 Lh5lp5xUmNqAY6Zr8POjmekwO7rwwdFACjYeHcPqhhDSuJk2K9MS4Jm
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

The driver has no init_state operation, so the crop rectangle and the
format of a newly allocated try state are all zeroes. set_fmt() on the
try state then clamps the requested size to the 0x0 crop and divides by
it, and the kernel oopses with a divide error:

  v4l2-ctl -d /dev/v4l-subdevN --try-subdev-fmt pad=0,width=1296,height=972

Initialise the try state with the default crop rectangle and format,
the same values the active state starts with.

Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
Reported-by: Tony Garcia <tony@loafecho.com>
Closes: https://lore.kernel.org/linux-media/listreply-76b57ee473a13c274b13@loafecho.com/
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov5693.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index 56599f9ca..27416a0d5 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -1095,6 +1095,19 @@ static const struct v4l2_subdev_pad_ops ov5693_pad_ops = {
 	.get_frame_interval = ov5693_get_frame_interval,
 };
 
+static int ov5693_init_state(struct v4l2_subdev *sd,
+			     struct v4l2_subdev_state *state)
+{
+	*v4l2_subdev_state_get_crop(state, 0) = ov5693_default_crop;
+	*v4l2_subdev_state_get_format(state, 0) = ov5693_default_fmt;
+
+	return 0;
+}
+
+static const struct v4l2_subdev_internal_ops ov5693_internal_ops = {
+	.init_state = ov5693_init_state,
+};
+
 static const struct v4l2_subdev_ops ov5693_ops = {
 	.video = &ov5693_video_ops,
 	.pad = &ov5693_pad_ops,
@@ -1336,6 +1349,7 @@ static int ov5693_probe(struct i2c_client *client)
 		return dev_err_probe(&client->dev, ret,
 				     "Error fetching regulators\n");
 
+	ov5693->sd.internal_ops = &ov5693_internal_ops;
 	ov5693->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 	ov5693->pad.flags = MEDIA_PAD_FL_SOURCE;
 	ov5693->sd.entity.function = MEDIA_ENT_F_CAM_SENSOR;

-- 
2.56.1

