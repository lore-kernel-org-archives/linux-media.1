Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693371;
	b=T8ZpIMxrT7VKZmRDMG98gwLjFcMMNM3W2imKUeWSPARE2AQ7spQflLMtxHFMtQzMYEpw
	 64eTkAk0m06SxrKMQ7QIDd6Ymyl+jBgwF7S9sD14iCsyg8kt8SdvirqJqyIy0oXGMwj8h
	 fzGCFY1fYtOhkYNAGXjVktZv51EdDA151hRWbyGOiTv1W5KMinovaq4X0EtR8YLiCJZ9W
	 Agt2xWTfspnMWgeZ3vrrSpZjQ+XUEC7KFeyhJNVXJRReYBrT2zJRaBXXYYK2xI91uGPjH
	 UiEfPi9WD0eOj/qFuKhczkLwKoUxZHZR3vxTIKfMO0n7yhwDSEnQD02Y8tFS+fiSazg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=1qxKte1WVtTU/Fz7LDqwlTCPl1j7yuGzj6equBWQGQc=;
	b=0HpAD5N42k144dGV08ewSOxPXsCZq1hwPl3xz41rmOo2esMgqmBcqmlIHu/It8OYMlc6
	 Kkcg3FV30BgWmh2JIfs4sSypejEN139M0+G45rjbdNWzlQfelIk6fL3z57FgyI0kJ2KOT
	 CtZP/Ehri3oalvppWgWliG6r0hOh9bq/i/6xFAKGktZHAHsfeZM/P6m6uLvcncudWtRdO
	 M7NyoWVwDeZG1nO7TVZyrhDF4b6w/hgZR5b4r3DWv2MuWRSQLD4kru0cvAwjc71xDXVXj
	 vGfUB9OFIkVx/WvNjPjb0NHWQuUVbhMIaINY09Q7j8cBD4vbNEo+1X+AatCuUSeZE4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPMs0r5Z;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01140606A68F
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 15:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01140606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPMs0r5Z
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef5a425c76so135808f8f.1
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693369; x=1798298169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1qxKte1WVtTU/Fz7LDqwlTCPl1j7yuGzj6equBWQGQc=;
        b=EPMs0r5Z/PuXI/Na/zqr9xXak3tdlap4qy6NsPSiFx8Ymlkv/tXYCuo2jZgu9ylcTE
         P1NmuENJuH025kYETuHj0mfeeA0LSclsX3GGJ2CyYz15Yoyfg2AEfBgX6+w+t0SlEwBB
         xZ/AUQBY2y3WQO33DwRJ88A0HT3WHOeIXH6jx2C4SsHPXjSPuzG9pWwHk+HQhEdT1Faq
         KZYwj8KoIgP7GFn0jzROJzCA0Lp0N6b3jsKVwlkAIZLv+cgPFIht+yxV4oXi0aPGRyrx
         pOJ2HDx0AR96jY6gQ8BqsHfo6Ug9VhqBybPgSuQatWE+GAN9B812tnqqeH6oG/a1f5sO
         hGNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693369; x=1798298169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1qxKte1WVtTU/Fz7LDqwlTCPl1j7yuGzj6equBWQGQc=;
        b=BVlMqn3Mo1oaUwRq6YAXkoaZEBD1drK2vJdT7KzMVUGcPX0ppzVffeiSiJHxkYnlgR
         Ixy2jY8EYvyAVKEbYkg1k0igVzp9MeELgx1+AFIqNuUUSRljx6NbeR8OROrlChC2KmGR
         Q2td5W0U+GiuAF8Cx3q6mxYA0UTbbdK8dzGhz33ajrQisSbBSWhoDcM4g/5i+Opb9Pyj
         FJLk13lZtOJoy9z8fO2fXkU5cbs8+tAgPbewdb5FJkTAa9PHA80rv41vxMjM0WvCp7kC
         xZNEHxV2BMncDO8IJJkJHSql2DaYVEapcsHIYr9EfhQk5wWbzvYzlA1PdoUSwRJ+AmuZ
         Ndvg==
X-Gm-Message-State: AB4q+uEj9WXQrB2mT4Qc33uBvMtm3B/Y3rf1ry0jWSs6I792uAEtvYfd
	Hu9lhhvhJ8G/PYwAssxK2ce9bk6ivJHfvsJMNFLs0NLfN6K2Vxg51tjHZEZHKxkL
X-Gm-Gg: AZFdTZfqlK4HuxFqCVGocWevo/kU+JQOPkLTvSuTM7Wydo9ng8OJ7jC7Vg90DAdkWOO
	0+WeXAGEMgYeOb78F6qPpWAdauTKZ6ngTpC2SC95133QtL9vuoUn+OctZYMb6CBCaaYqVpWW8Q5
	TlLWeOvNzB1EHwPb+Kzf06TSjXoctOSqmRQ3IpTdg/J8TBOapHauk5GVPIIOmOCTROezIA/747J
	pVRXrJ3e8iFQ76GOk6Y8JnHYUdehHPz1GviNBEdaIT5gB5Ht59SaazXllgrpH+kaBbroNzcFEuc
	4054RhPhpX1si9i+nXNMymXmo0+iDvdJ95IkNxrDcbiJt6tu9Ms1LR+ttdLjXSHXn0Fus1nWUtD
	Gz+E5vtCyGN208UzYEKm84ydXv1aQ3wIKJKG/QXy4Y8G2b1muw51Rk5spPoa/rncZUpn6JexuVo
	+0hColW/Z1V1LlxIzOyf18oZ3anNfeEbUJr6TQXqCZH3B9xRGjsxJySE0tI90P+ys84gdlOZVNt
	09ggOGnuutlMUswOxxUl/WKx86LbVP6qMtYYaFkEiLC7XUZYLSKi8S//PyE3uAEBxikZKwWJAFc
	jJySU9TP4RsYeFv6Y6Nj4bcLNMFlx2FOnpvLloSevYoSiqDQzd++dt7+SNC0VNSNy9l67AWPkwC
	cgEOy89BV7X/y3G45ADsaEnN74i2+/5EEbaANpCoAt88u03A36EbyFjucrPHB+FFkx9cVN1Q=
X-Received: by 2002:a05:6000:2482:b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4eef7b76ee7mr2516034f8f.55.1797693369257;
        Sat, 19 Dec 2026 07:16:09 -0800 (PST)
Received: from PC-Marco.local ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c68sm5131759f8f.25.2026.12.19.07.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:16:08 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Sat, 19 Dec 2026 16:15:57 +0100
Subject: [PATCH v4 3/5] media: i2c: ov5693: Program the sensor at stream
 start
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
Message-Id: <20261219-ov5693-fixes-v4-3-3cca570bb90b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693363; l=4125;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=Xi7Ls+NBGbROdmq1X8NRmR+65+8oyDDGEN11pmb5H7E=;
 b=IQEZcuMWGe5byTcvzl7lrjSFgL6niWeKjKN54AcZ26y1XbK/4QRtRu9PoDrGJpp5w3pzMJTmJ
 38hjxanzCu2AgT4hQvKzfBhSITBT7sCQUxwn7zMuOpZqf+U24gENLW5
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

ov5693_mode_configure() is only called on power-on, from
ov5693_sensor_init(). If the sensor stays powered between two streams
with different formats, for instance during the runtime PM autosuspend
delay or with runtime PM disabled, the registers for the second format
are never written and the sensor keeps streaming the first one.

Do the software reset and write the global registers and the mode in
s_stream(1), under the driver lock and before the control handler setup,
as most sensor drivers do. The format and crop can no longer change at
that point and the sensor is always powered. Runtime resume now only
powers the sensor up, and ov5693_sensor_init() goes away along with its
explicit stream off: the sensor comes out of reset in standby.

Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
Link: https://github.com/linux-surface/kernel/pull/181
Suggested-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov5693.c | 73 +++++++++++++++-------------------------------
 1 file changed, 23 insertions(+), 50 deletions(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index fe9018f30..cf5acbe5e 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -653,33 +653,6 @@ static int ov5693_sw_reset(struct ov5693_device *ov5693)
 	return ret;
 }
 
-static int ov5693_sensor_init(struct ov5693_device *ov5693)
-{
-	int ret;
-
-	ret = ov5693_sw_reset(ov5693);
-	if (ret)
-		return dev_err_probe(ov5693->dev, ret,
-				     "software reset error\n");
-
-	ret = cci_multi_reg_write(ov5693->regmap, ov5693_global_regs,
-				  ARRAY_SIZE(ov5693_global_regs), NULL);
-	if (ret)
-		return dev_err_probe(ov5693->dev, ret,
-				     "global settings error\n");
-
-	ret = ov5693_mode_configure(ov5693);
-	if (ret)
-		return dev_err_probe(ov5693->dev, ret,
-				     "mode configure error\n");
-
-	ret = ov5693_enable_streaming(ov5693, false);
-	if (ret)
-		dev_err(ov5693->dev, "stop streaming error\n");
-
-	return ret;
-}
-
 static void ov5693_sensor_powerdown(struct ov5693_device *ov5693)
 {
 	gpiod_set_value_cansleep(ov5693->reset, 1);
@@ -735,27 +708,8 @@ static int __maybe_unused ov5693_sensor_resume(struct device *dev)
 {
 	struct v4l2_subdev *sd = dev_get_drvdata(dev);
 	struct ov5693_device *ov5693 = to_ov5693_sensor(sd);
-	int ret;
-
-	mutex_lock(&ov5693->lock);
-
-	ret = ov5693_sensor_powerup(ov5693);
-	if (ret)
-		goto out_unlock;
-
-	ret = ov5693_sensor_init(ov5693);
-	if (ret) {
-		dev_err(dev, "ov5693 sensor init failure\n");
-		goto err_power;
-	}
-
-	goto out_unlock;
 
-err_power:
-	ov5693_sensor_powerdown(ov5693);
-out_unlock:
-	mutex_unlock(&ov5693->lock);
-	return ret;
+	return ov5693_sensor_powerup(ov5693);
 }
 
 static int ov5693_detect(struct ov5693_device *ov5693)
@@ -1005,12 +959,29 @@ static int ov5693_s_stream(struct v4l2_subdev *sd, int enable)
 			return ret;
 
 		mutex_lock(&ov5693->lock);
-		ret = __v4l2_ctrl_handler_setup(&ov5693->ctrls.handler);
+		ret = ov5693_sw_reset(ov5693);
 		if (ret) {
-			mutex_unlock(&ov5693->lock);
-			goto err_power_down;
+			dev_err(ov5693->dev, "software reset error\n");
+			goto err_unlock;
 		}
 
+		ret = cci_multi_reg_write(ov5693->regmap, ov5693_global_regs,
+					  ARRAY_SIZE(ov5693_global_regs), NULL);
+		if (ret) {
+			dev_err(ov5693->dev, "global settings error\n");
+			goto err_unlock;
+		}
+
+		ret = ov5693_mode_configure(ov5693);
+		if (ret) {
+			dev_err(ov5693->dev, "mode configure error\n");
+			goto err_unlock;
+		}
+
+		ret = __v4l2_ctrl_handler_setup(&ov5693->ctrls.handler);
+		if (ret)
+			goto err_unlock;
+
 		ret = ov5693_enable_streaming(ov5693, true);
 		mutex_unlock(&ov5693->lock);
 	} else {
@@ -1025,6 +996,8 @@ static int ov5693_s_stream(struct v4l2_subdev *sd, int enable)
 		pm_runtime_put(ov5693->dev);
 
 	return 0;
+err_unlock:
+	mutex_unlock(&ov5693->lock);
 err_power_down:
 	pm_runtime_put_noidle(ov5693->dev);
 	return ret;

-- 
2.56.1

