Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820229;
	b=KLThPp4sBRELI+1ZQZReRibVLFAHWlB4zvqcPrFiZWmFwyBh9v/8LzJP4j7yJ/KmB4wx
	 /A/tyrRPj0/mnNLShcqGy7FpYMsSzz/EWZ/1ypavbFnxNHy5tY2G6OcSQMe27MdFQCJ26
	 5H12twFPcw3Bo70RhdtHU0vz06SvCNAo/4I6twVk0fgB3UShhIs00bNSscTPSKrk3RT4s
	 /UoD5Bz9r36dgWGJiNNjKnrV9Hpw4wwiEmWuD1tOhTKUtn0ROiqlg/WEVvy8tiWmnsjdv
	 lDzJO4MHFXIPW3v68ayPktkjTwpJoLaqoA3zWCFTAsf+pKLpwXtLvk3ihMBe7Etsw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MPltq+8iMv9ObWvN036ttRyROhbKMC3sPFiCrv6/gKI=;
	b=3iZ2wJEXjJLpHmyfPNQcD2aQjrCH44TKqgxBH+azeN+tf5w9IrIzVj1dUHWWcFivYLi0
	 uCaVyzaivT/GxIeWXyHKQXUXk8uNvOg8BGHFizHYwI/W9KiN8N3gDmc7DLY8Q8k99zrol
	 TBuUWqRqCgNwPrTsapysLVQssy+4mL/27lTlLDz+V6HeNjFwpaV+NlkV1cmoEM3bJwviB
	 2Ub6fMJeDMiXQ/mpb7jiWoQ9QcB0DMZLv2yN2S8iis6roFeJ5LCnygDxqCHu8PH0VjeJe
	 8WlfKwzZciCxtjarHgDTuwtadhR89FYOT/wEbxCGTeI1xiP7xs0TDX3vmxw9eo/n+Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV5sgv6r;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C670606A339
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 12:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C670606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV5sgv6r
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so1316091eec.1
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 04:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820228; x=1797425028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPltq+8iMv9ObWvN036ttRyROhbKMC3sPFiCrv6/gKI=;
        b=UV5sgv6rTlzfneMNbQkN8AZrrSLmlj9AEcqlFF7ljJLQiANOVKYw1EJhwvPwFWYXEs
         2Mz1Wiryp/uXjw/3E4HFQ3lX+5LM4u9LGP8FV5qsBL/OqUJ1nWeOO6UbNIzMM2VIi0y2
         d4YjuiSHGMIXsIQk/+NfPfi197Ks1Hty02mEz80XQrnIf18yNM0evEdWr2+lpuoniZCl
         3GM+yYHKKOoxUUQ3xISsx59+dX1DfRoqHpPX1VPckWaHug/NFNk9a/skR5jBMQZDqvnj
         YxCV+1OCsJvCjdypjPSrqeWU4VOZyufopC7zKIA3XBPKxKnZw7YE1eJLlbPCpilpJ/cV
         4sGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820228; x=1797425028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPltq+8iMv9ObWvN036ttRyROhbKMC3sPFiCrv6/gKI=;
        b=koa6dLPbP6knLZsjCyTyRO+PvNTW0c7sOIlx3ldNIP1t1T5/BoyvD0QvB0/J6gY5EY
         urYTHaSjp8QwOWH4DI7a4UzSMPqVI35CkL+hVhuBWrTulo+VFF+YqeIG2oKIXfOfJUWW
         j4ZAaajfiyFc3cx3eWt3Z4Jl2a4gtSHNeaLS8gNR34RZoXQmAcigK+SiDULXWuXIpFjv
         7OT/FXRNxDPPhpnohywFwl4h/dxORcSkH0th68pF5A63obM5A/Vmd6MhxdQaJg0qrTbO
         40aNQHoHOUaFS0ejaFp6gubOmSI3BKHpefBuAIzBkTLrowIdbE1Qs86YlwVXlxIctvHt
         F3Gw==
X-Forwarded-Encrypted: i=1; AL+hErESiz0QK/67rKxqJatBxFXhomjPlJIu7+539o2WXRKrb3P9kv7Qtr/x7uNft8Ah+Oo2808MNC2LjQWZ7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFsuJGHKc8U6htg4YIRapH+W/2ZLNhOyt7zssRE4mS/L637zn6x
	S4oLC0X3ODfdjtDg2AtIQzy6yeUV6a6otnGSzRWneKHd8t9iPs7bY7I=
X-Gm-Gg: AZFdTZe5NdiVKP/DKHYhyPkK6T63TnvNo8xzGt3YfxDrHR5Ch/4JLKfhmhncdqgoC5Z
	bLtzAeYXrEwg8qcU9WcgB/zThF6Nc2ZaOF5YmCcAhbnH8Wn2FSPEcnjzXmURGMVwQ6CWrHizAtR
	k2xdl7FBuwMbFy0X8KbIiKz+SkXWe21orjg/k1MBbWSeV2X6xSkk2AvnSwm1TiEHwwv1Lk2gIJ0
	cjUQCO5IG3BXIUv7RacxMPUvh5CVcVhPXOX38kC0QH530/kPbEuwJ6IJstjPEOKFHQE0duI6FR1
	CUsgYm1BaJNylxZoTpC+hyvZPm0A/7MiFuOdyOMHxsaLhh/6dki5rk8/joTm6K+L+aJQ8a/4vCH
	sx2XUrbkyOi+BnPUdm9FRX8YAZfUReOCZmW7mcyQU4tus3M0kBXbYGG/HRsIWK8h/prlYzjEx8W
	uMCTGgOu/fF8DWmyPMBu3DoHKj0HVi8ueuOeXczsyWvgkOScoL3+43l9L/UjKykh+HY7hamqxG8
	eGBDgCzka1GqK/Ao7pazFgmMm9/OEVzuBCRNxBgedOwIQiL+f7hKymmrNDnwIP8Ef8afeEtYBdk
	MjXZFSVhTpwcYzZ1UB2UGhPg8XQX76s4LihgfxV6aE6UX0wBoBK96PPFsriQRXOAXfTy
X-Received: by 2002:a05:7300:8cac:b0:386:aff0:6109 with SMTP id 5a478bee46e88-389bc42a672mr3575487eec.2.1796820228180;
        Wed, 09 Dec 2026 04:43:48 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:349b:8648:5d3a:33e0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm8596959eec.11.2026.12.09.04.43.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:43:47 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: radio-timb: fix I2C adapter reference leak in probe
Date: Wed,  9 Dec 2026 20:43:42 +0800
Message-ID: <rc-900-20261201-vc-355-3b35855dca92@gmail.com>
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

timbradio_probe() passes i2c_get_adapter() inline to both
v4l2_i2c_new_subdev_board() calls, and i2c_put_adapter() is called
neither on its error paths nor in timbradio_remove(). Each probe that
gets this far, successful or not, leaves two references on the adapter
device and two on its owner module; this happens on every boot with
Timberdale hardware. The I2C bus driver module can then no longer be
unloaded, and if the adapter is removed, e.g. by unbinding timberdale,
i2c_del_adapter() would wait forever for the device to be released.

Get the adapter once, fail the probe with -ENODEV if it is missing
instead of passing NULL on, and put it once both subdevices have been
created. The I2C clients keep their own reference on the adapter
device until v4l2_device_unregister() unregisters them.

Fixes: 5bd8d2abe1ed ("[media] radio-timb: actually load the requested subdevs")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_VIDEO_DEV=m, CONFIG_MFD_TIMBERDALE=m, CONFIG_RADIO_TIMBERDALE=m (object only, no new warnings).
Not runtime-tested.
Trigger: every timb-radio probe on Timberdale hardware at boot; repeating it (unbind/bind) and removing the adapter (e.g. unbinding timberdale) need root.
Found by our LLM-integrated static analysis tool under development.

 drivers/media/radio/radio-timb.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/media/radio/radio-timb.c b/drivers/media/radio/radio-timb.c
index 534bb40bbe41..a90e6d41e4fb 100644
--- a/drivers/media/radio/radio-timb.c
+++ b/drivers/media/radio/radio-timb.c
@@ -88,6 +88,7 @@ static int timbradio_probe(struct platform_device *pdev)
 {
 	struct timb_radio_platform_data *pdata = pdev->dev.platform_data;
 	struct timbradio *tr;
+	struct i2c_adapter *adap;
 	int err;
 
 	if (!pdata) {
@@ -121,10 +122,17 @@ static int timbradio_probe(struct platform_device *pdev)
 
 	tr->video_dev.v4l2_dev = &tr->v4l2_dev;
 
-	tr->sd_tuner = v4l2_i2c_new_subdev_board(&tr->v4l2_dev,
-		i2c_get_adapter(pdata->i2c_adapter), pdata->tuner, NULL);
-	tr->sd_dsp = v4l2_i2c_new_subdev_board(&tr->v4l2_dev,
-		i2c_get_adapter(pdata->i2c_adapter), pdata->dsp, NULL);
+	adap = i2c_get_adapter(pdata->i2c_adapter);
+	if (!adap) {
+		err = -ENODEV;
+		goto err_video_req;
+	}
+
+	tr->sd_tuner = v4l2_i2c_new_subdev_board(&tr->v4l2_dev, adap,
+						 pdata->tuner, NULL);
+	tr->sd_dsp = v4l2_i2c_new_subdev_board(&tr->v4l2_dev, adap,
+					       pdata->dsp, NULL);
+	i2c_put_adapter(adap);
 	if (tr->sd_tuner == NULL || tr->sd_dsp == NULL) {
 		err = -ENODEV;
 		goto err_video_req;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
