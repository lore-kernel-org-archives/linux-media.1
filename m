Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804388;
	b=VvTHwexORqK+WaiySGsE3zO4189InygSGcZwhnZnntx5C9sJ/Fdh3kU17YtmGNBf7lHf
	 YSOFBfE1JNUOi1+KS1FXojf5P/qZT6+2DayfXEeSqjBZ0AljtK22Lq/S6zMkLx9nmYRX5
	 iAumYCkhgpa3qdZP1xTvsqE8STYduD17iG4QhN2iWzrPg/MVryp8Si4gVKMov7c6Vv1B5
	 J1r+65SG7CiO9X34Gxmq97rd/uIIeN2D3BZyBJXhbfP4B1GC6NahHqKtITidFKiFKYCCA
	 zSuJdDz3KeWOj9TP2zgjr0+9vjAQjI+jIeOtUQF4uBdOj2XU7BKgv+ONkzwntnOz6sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PKOaKW8978ktcm1CP65FrvH/Szal2moBEhhBzTRcc2s=;
	b=ruonJfZKigY8iTMhZ1RsooSXxR7zbEX+fd2fDgVmz2AjClMjddI3UDNdAiZxclXS6a+t
	 brelzrvzwBmZJzgjzqf5e/8nC02SsZlLBOvdPZiVUH+FVr1zZTtrGbPIbTF5avIDBVyDD
	 1R+MknBSPbvPvOjITsfxDYUhX1uSPXsmp4pnrolMmxcPtEMmq9xKvQl6JQznYjrZ1nn2U
	 glC1LCh61QQrXy5fkdtZ6EeMmD5pcffKvmMsSfjYTGjhniGv60xzQKCFM4btjapGXFTNi
	 1suc5igO07aT/+ngZa4QgweKsHvlaa9FGaTbUMa7m/5DBYKLOqASBqiPRUa0pPhg+kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X40EhYFQ;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0328606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 08:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0328606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X40EhYFQ
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so299713a12.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 00:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804387; x=1797409187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PKOaKW8978ktcm1CP65FrvH/Szal2moBEhhBzTRcc2s=;
        b=X40EhYFQRtTQPGA4BSOFNblmsb5li5VIhT4llPdjAcdvQLjWQlJZW/cTACVDnd+HO3
         qLYizF5+dPUgQVhsqM7dton9UK95dmYTvE9PVnoz2TrSSEviDtdJ+xAo+96VnI1e0RXO
         zxUVcNgkE9TiKMOGn0geD/09PKBQ7eQIqvd5fc/CU4RQ2mOa7QG4fdFGYwMGUk0EbD28
         G8SYs6fWiwNLfr9odk4bC+5CFPm4WVxRaaUsbkspYv/UPz71tLlhBOQk2cU/xJPk+HUC
         ZLcP8mS46tQZCZtSjsOfMdNusPUAFAwDuPJ8dj9qlWZoLBlLZePe9gAjLK4jYiJCiDrB
         Mjfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804387; x=1797409187;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKOaKW8978ktcm1CP65FrvH/Szal2moBEhhBzTRcc2s=;
        b=ZLDK9gvt4SorKTZu6OADBXdAN2oJ94YN8IXcq+nGIHhghm1SyS2KBYmoLySLDI48cE
         sKeSqy4baitsNx5wOk1iZGJIvHh+HOzYK8TgPY6auOWfepoZHvRt46HGP3AlZMLphGrg
         Jzo6jq+O3uL5/zASHgpmFyuhiwKfElsSB8LA4cv7Bwt3Fx76qz7rUnylxkH6zaEAGr/j
         ZAb89z1nJukz+nsvk5zzT/ET7vSEncHAW1FW+w/4g3Fqb1uRQAfi0bZhGKdnr+VWCyfZ
         qr8UNEnt2sfxsZQJqJNyx8KkMSkZQ6XUZM6yMjMLT6WyVV+8DBJge+5KTlMr+3pbb/6F
         g6Tg==
X-Forwarded-Encrypted: i=1; AL+hErHfXhjPfr4DKV5EqB7dNnceRpQXOb91zU0Wy+Ly6T/oOff11Ix9kMrzM6hk+nAwPRUn/E/ynIewuOZE7A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9osa4WTTVSlgmuAA29mU1iesJUV6cCdlOCVUxE/vppUlnZnP57
	i5Ka+78gITZTbBNs1Kvs0bnUTcJpe+3ssbujeop1aqU0yf0+Gj2OZzA=
X-Gm-Gg: AZFdTZfvpck6Ddg9F6iCy/e0oxi3vFTSY4kgb0WoCtXbXF+Mshx1QSuqkSq1FRSsZAD
	23Ia6yuSEjqzrO8V6lbcHFrEqjeFKNyBI2Fo2sTPS8t7nuSHPhUsFSnvUR4URZfBj9GXedXYrTU
	9+QG+gq9Ckm7YpVOrRl7iqvKvTMizZ2nnY2gmfhoShVRwghrysv/AY+lR9gNM6SmEAw1t/Jvwn6
	rG2Ugc0vGQWfKTrHeZ+7oi4bNOtg3rrHwXKTxksVhM9khmArnsJR8R7kQHHEwh4ZioJt+FQWNwl
	jpAsd8BnGQq7Y5vePOpP/MVqTGyBo6ncB0ZsAVpq0msZZEroKUtpEmq3zUOmDDbF6w7XvP6A+lW
	tjnvjnMAywlKoVmBnfqJYJUhzvHb5aU3w/4rolX4lLFOko3TjIZTbqg17bsSZhCO2x+SxgkyLrf
	G5aL+tDAGey02iTGevg+EbCG1Znk5vzzotJoLwnwD24MWab4VbAAcv2zGGUo2g3SmMmQU1hAhTR
	/ovkzN+tnHqP49sSk6RJGeg6vYxuCD9Wgi331qRFk6T2t7IXpjTgaKMF97xm6u9NI6Ebaj9/GI9
	Q9QlxQHOFFFJ8h/uF/+8puHLDunQLslztbaCyv0Ag23tmluGf3MJ1SzPHNqT0UdSXcjK
X-Received: by 2002:a05:6a21:1644:b0:3fa:8368:63a6 with SMTP id adf61e73a8af0-41c5bccc397mr2100743637.68.1796804387124;
        Wed, 09 Dec 2026 00:19:47 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746ea58bsm1045557a12.5.2026.12.09.00.19.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:19:46 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: em28xx: Release the demodulator if the tuner attach fails
Date: Wed,  9 Dec 2026 16:19:42 +0800
Message-ID: <rc-900-20261201-vc-380-c8e1028f2119@gmail.com>
X-Mailer: git-send-email 2.50.1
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

In em28xx_dvb_init(), eight board cases keep the demodulator returned
by dvb_attach() only in dvb->fe[0] and, if the tuner attach then
fails, jump to out_free, which frees dvb without calling
dvb_frontend_detach(). em28xx_dvb_fini() then returns early because
dev->dvb is NULL, so the demodulator's release callback never runs
and, with CONFIG_MEDIA_ATTACH, the module reference taken by
dvb_attach() is never dropped, so the demodulator module can no
longer be unloaded. In five of these cases the USB device can take
this path by failing the tuner's ID read; the other three need an
allocation failure or a missing tuner module.

Call dvb_frontend_detach() before these jumps, as the KWorld A340,
PCTV 290e, MaxMedia UB425-TC and PCTV 510e cases already do. For the
PCTV HD Mini 80e, test the tda18271_attach() result instead of
assigning it to dvb->fe[0], which lost the demodulator pointer; on
success it returns the same frontend.

Fixes: d7de5d8ff74e ("V4L/DVB (11977): em28xx: Add Kworld 315 entry")
Fixes: 285eb1a40242 ("V4L/DVB (12951): em28xx: add Reddo DVB-C USB TV Box")
Fixes: fec528b77f9b ("[media] Add initial support for Terratec H5")
Fixes: 82e7dbbd4a16 ("[media] em28xx: initial support for HAUPPAUGE HVR-930C again")
Fixes: c8dce0088a64 ("[media] em28xx: Improve support for the Terratec Cinergy HTC Stick HD")
Fixes: 890401364db1 ("[media] em28xx: Better support for the Terratec Cinergy HTC USB XS")
Fixes: 6dbea9f0978f ("[media] Add support for KWorld UB435-Q V2")
Fixes: 38b2df95c53b ("[media] drx-j: add a driver for Trident drx-j frontend")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_VIDEO_EM28XX=m, CONFIG_VIDEO_EM28XX_DVB=m, CONFIG_MEDIA_ATTACH=y (object only, no new warnings).
Not runtime-tested.
Trigger: plugging a USB device with an HVR-930C, Cinergy HTC Stick/H6/EyeTV Hybrid 2008, Cinergy HTC USB XS, UB435-Q V2 or HD Mini 80e ID whose tuner fails its ID read (the three DRX-K boards set microcode_name, so drxk_attach() succeeds even if the DRX-K does not answer); the device controls it, and root can repeat it by reloading em28xx-dvb.
Found with static refcount analysis and LLM-assisted code review; the patch was drafted with LLM assistance.

 drivers/media/usb/em28xx/em28xx-dvb.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/media/usb/em28xx/em28xx-dvb.c b/drivers/media/usb/em28xx/em28xx-dvb.c
index 451d31f29f46..755fe67183fc 100644
--- a/drivers/media/usb/em28xx/em28xx-dvb.c
+++ b/drivers/media/usb/em28xx/em28xx-dvb.c
@@ -1856,6 +1856,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 			if (!dvb_attach(simple_tuner_attach, dvb->fe[0],
 					&dev->i2c_adap[dev->def_i2c_bus],
 					0x61, TUNER_THOMSON_DTT761X)) {
+				dvb_frontend_detach(dvb->fe[0]);
 				result = -EINVAL;
 				goto out_free;
 			}
@@ -1881,6 +1882,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 			if (!dvb_attach(simple_tuner_attach, dvb->fe[0],
 					&dev->i2c_adap[dev->def_i2c_bus],
 					0x60, TUNER_PHILIPS_CU1216L)) {
+				dvb_frontend_detach(dvb->fe[0]);
 				result = -EINVAL;
 				goto out_free;
 			}
@@ -1957,6 +1959,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 			dvb->fe[0]->ops.i2c_gate_ctrl(dvb->fe[0], 1);
 		if (!dvb_attach(xc5000_attach, dvb->fe[0],
 				&dev->i2c_adap[dev->def_i2c_bus], &cfg)) {
+			dvb_frontend_detach(dvb->fe[0]);
 			result = -EINVAL;
 			goto out_free;
 		}
@@ -1985,6 +1988,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 			dvb->fe[0]->ops.i2c_gate_ctrl(dvb->fe[0], 1);
 		if (!dvb_attach(tda18271c2dd_attach, dvb->fe[0],
 				&dev->i2c_adap[dev->def_i2c_bus], 0x60)) {
+			dvb_frontend_detach(dvb->fe[0]);
 			result = -EINVAL;
 			goto out_free;
 		}
@@ -2062,6 +2066,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 		if (!dvb_attach(tda18271_attach, dvb->fe[0], 0x60,
 				&dev->i2c_adap[dev->def_i2c_bus],
 				&em28xx_cxd2820r_tda18271_config)) {
+			dvb_frontend_detach(dvb->fe[0]);
 			result = -EINVAL;
 			goto out_free;
 		}
@@ -2081,6 +2086,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 		if (!dvb_attach(tda18271_attach, dvb->fe[0], 0x60,
 				&dev->i2c_adap[dev->def_i2c_bus],
 				&em28xx_cxd2820r_tda18271_config)) {
+			dvb_frontend_detach(dvb->fe[0]);
 			result = -EINVAL;
 			goto out_free;
 		}
@@ -2098,6 +2104,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 		if (!dvb_attach(tda18271_attach, dvb->fe[0], 0x60,
 				&dev->i2c_adap[dev->def_i2c_bus],
 				&kworld_ub435q_v2_config)) {
+			dvb_frontend_detach(dvb->fe[0]);
 			result = -EINVAL;
 			goto out_free;
 		}
@@ -2131,11 +2138,10 @@ static int em28xx_dvb_init(struct em28xx *dev)
 		dvb->fe[0] = dvb_attach(drx39xxj_attach,
 					&dev->i2c_adap[dev->def_i2c_bus]);
 		if (dvb->fe[0]) {
-			dvb->fe[0] = dvb_attach(tda18271_attach, dvb->fe[0],
-						0x60,
-						&dev->i2c_adap[dev->def_i2c_bus],
-						&pinnacle_80e_dvb_config);
-			if (!dvb->fe[0]) {
+			if (!dvb_attach(tda18271_attach, dvb->fe[0], 0x60,
+					&dev->i2c_adap[dev->def_i2c_bus],
+					&pinnacle_80e_dvb_config)) {
+				dvb_frontend_detach(dvb->fe[0]);
 				result = -EINVAL;
 				goto out_free;
 			}

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
