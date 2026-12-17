Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539976;
	b=mKsSYozrDQRWr8+LIMWykPwn+8GPR1esxvi54BWyVTh1ImlkT7jBk3DgkpC/8yjKyrpN
	 WUuNIhezpy5zTjupRwxG+TCX8BPE6fX5D4sRRJ/PlF7xXM/qHzJL3HE6+2PO5hCJeyTo8
	 5cg1BqcB6MgnJDMTm1kmIH5e6KOdIlscYPdaSIq5sLutKdjwC0tbIeqoa1wSGL2cQsjHY
	 6umqO4K7fPvG+RVQb3bL0WuD4b25mgGkklUzAhB1CFxA1BdTLZUqBAj6TUB6CCoerJNS0
	 afsbdzE32uceOjrEWxHD/Os7XWf+h3fPFvh6wrtdTF2xNM3ZiqwYa3XwCvULGoRFy6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kzD0y5+edJcFs/HHVtgoOmXpOa9548V8VPvkSyLy3H0=;
	b=lQrcmS6r1pJInqYazzjgAuvHMwxTAxOHDQ9GyI+oM3gSa06FMIp4hulvgJDDAnHJvfZq
	 xYQJtDzEvOScw5HdQFmlbJlqyPSHIS2VHwwlF3J5dzFcvnMNCZZjMqpp4GFuaOCaEGmAJ
	 gwtGU++BkFIYv2jtE5Xsnl+DjjVbwfgZwGPF81N5CHi+HHvcXtxuw5c3EQK/5/EfkZxV4
	 nwx4oAi7TSt36g8USf+1ZeHJ2qVVspacUd2+UF8T7H6kmZ52TjYU5I3SmRaOzxQJqCKkF
	 Ww3cOFXklmIvEQ+NbZFlEHZF1/sK6qI4bmkDZT5GL/whsuuhg8VrXkxXtEh7kK2H+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lo45RXNe;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5E1606A32E
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 20:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5E1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lo45RXNe
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f1d18fbb98so8524445ad.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 12:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539975; x=1798144775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzD0y5+edJcFs/HHVtgoOmXpOa9548V8VPvkSyLy3H0=;
        b=Lo45RXNeme2opoAm+YczmKpGxl2e344c8Nxik3EUT1hIgmuBER6xxVWMx4kElCzxmQ
         MYSnGNMd1XiacNI9z3IqC/JDJzSlQiQR3jGZY3RlukA9vhiP8SgCwh9/TPXd55QEcUkb
         ej6pM+l7RLjXHgeV+SF9Gt7HvZzPCKOnRMrMN3idY90vFQfOyME4fszNcdffZaazKq7c
         QMKGBit8bMVQxF53p37cFSTzSvz2u9TcSvw0fvk01cGe21aMgBYMKvwoYoWdEAUiRv8g
         4eN63a9ysWmIoT+vhKGPLw/PSrHCcm6/70Vjky2czJSYmXLQRpqF0zc57cuLUv1w8lpo
         cRmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539975; x=1798144775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzD0y5+edJcFs/HHVtgoOmXpOa9548V8VPvkSyLy3H0=;
        b=MOuKw6i+YqsSygSeThuLI7ow6usbG4S9m9pLnXWySg0gY4NHWfhiu7IL2vMuTKbKYA
         3RBLJxpRQoHG+quZyZQKM0wXmDPd6EbdcLHy64NKYY3TCDS2tTPcbzbGSJHIGo4J1wUj
         GIUszeSFW/DQ8DJCNkeZbmMsIz85qw6MkKbRzkDwDjC1mk8bOBdStsxgwe7RGeUcUj0b
         3kLct/mEANy8mBJpkDuurXTNViGgTs79Kvnuaz1goOaHIZ84rgf3KAyUzygKYtFYaTRs
         YsrulGLAYio67U2AlcUDsSDKgP1OCA4mWvhF4AqRnBu5i1cqrct2WN1CPQaw+GStOIOR
         M7Bg==
X-Forwarded-Encrypted: i=1; AL+hErFmZlzkWizA+cHUFsnfRyiv0BgCzixmeVk5y9ulYOkz16z4pOkzLLH+U/LqiqySOrourI/Ux2b/FX+lhg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkWPBcnGnQcgR4hsD8LPCn+F+gBKREoeMqYMvb+U+BHF9i1Cxl
	pSvihA2Pnf5oATPx/OSh+vZZVLEgUAqX0NAZ6v58Jc0EeRE+IV4gp9Su
X-Gm-Gg: AZFdTZdghZDZt+utrfULh5dlSdFa24ogm0gNDcnBCKp+6Dv4qJoCt09U4qHPynexUzk
	SW8Cdz4OqiVSt+huHdzdleRQV29O5GgnRpufrkaXmLit8shF3CL62vIZT0ZlSg0eCaUPnLFuITM
	hjVzrFYcJQVg4DFkHiWyyomXAliPXyBmv4kbdGkbpRyp9jMCIXwECChLfdpPruj7blGo7ovQSMZ
	o2/DJLNKADrgiU6jeC1rvVngtZaXxaDrffTUChou5rsf7x0cVVQegxpeUN9PUBblNVnuBGUNIOI
	pnxE7KkgFVeb+0vgcGiqGaNOEG7pmhfS64FTTmHdpn4SE1ef3EE/ZP/8yxvOmiKh8473ArL8J8l
	g1a48UpWbDBxLTL0YanXJZy9PmIHEOucTJYvwV3hIyktm7gwvlGOIA9yZH2bLZJpGN2dKE59rCp
	loshwDW/3O+2gLPDGN2NDjdaykGEpbJ29XlJWPZlY1XIzy71xCQN8bQIYBHysViTCybbvF2+2U3
	VOVlGz1dZFLvH7voKDXY9TeWB4SedWbqZVuipfZcPQaSH21sPqhVgD3jXzkg1LMcZnTZGK7vj55
	ep4wP1+bZVcWSmtxfldxYuyovf9wMHhykVAoxID2bwqYd8EsWkm5nJnnhoyO3lXiF9O5Fr9D7wJ
	OOmnjXuoZED4ISkuymg0aISxuXXOB
X-Received: by 2002:a17:902:e551:b0:2f1:7129:3222 with SMTP id d9443c01a7336-2f54926f13fmr27261445ad.62.1797539975383;
        Thu, 17 Dec 2026 12:39:35 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm78908905ad.45.2026.12.17.12.39.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:39:34 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Farhad Alemi <farhad.alemi@berkeley.edu>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: vimc: Unregister the v4l2_device before releasing the entities
Date: Fri, 18 Dec 2026 05:39:06 +0900
Message-Id: <20261217203906.3865282-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When vimc_register_devices() fails after one or more entities have been
added, the error path frees the entities with vimc_release_subdevs()
and only then calls v4l2_device_unregister(). The subdev entities embed
their struct v4l2_subdev, which vimc_ent_sd_register() has put on the
v4l2_dev->subdevs list, and vimc_unregister_subdevs() only handles the
entity types that provide an .unregister callback, i.e. the capture
devices. v4l2_device_unregister() therefore walks a list of freed
objects:

  BUG: KASAN: slab-use-after-free in v4l2_device_unregister+0x27f/0x2c0 [videodev]
  Read of size 8 at addr ffff88810d498098 by task finit-nth/386
  Call Trace:
   v4l2_device_unregister+0x27f/0x2c0 [videodev]
   vimc_probe+0x56d/0x10d0 [vimc]
   platform_probe+0xc6/0x210
  Allocated by task 386:
   vimc_sensor_add+0x57/0x5c0 [vimc]
   vimc_probe+0x3d1/0x10d0 [vimc]
  Freed by task 386:
   kfree+0x2b9/0x5d0
   vimc_sensor_release+0x3e/0x50 [vimc]
   vimc_release_subdevs+0x136/0x220 [vimc]
   vimc_probe+0x526/0x10d0 [vimc]

vimc_add_subdevs() has the same problem: on failure it releases the
entities added so far and returns, and its caller then unregisters the
v4l2_device.

Do the cleanup in one place, in the order used by vimc_remove() and
vimc_v4l2_dev_release(): unregister the v4l2_device, which removes the
subdevs from the list, before releasing the entities. vimc_add_subdevs()
now only returns the error and leaves the cleanup to its caller.

Fixes: 403265137f7a ("media: vimc: use-after-free fix - release vimc in the v4l_device release")
Fixes: 7a040cf30343 ("media: vimc: handle error in vimc_add_subdevs")
Reported-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Closes: https://lore.kernel.org/all/CA+0ovCgAXY1onOA8EGSkQwf6veyyRmnqoimzqtFYP4v2gaGAGg@mail.gmail.com/
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
How this was tested:

Fault injection sweep over the module load: finit_module() of vimc with
/proc/thread-self/fail-nth set to 1, 2, 3, ... on a KASAN + kmemleak
kernel (media-committers next, 62dfd7c0e599), unloading the module
again after each round.

Before: 15 use-after-free reports in about 3300 rounds, from 10
different failing allocations (in vimc_sensor_add(), vimc_lens_add(),
and below __v4l2_device_register_subdev_nodes()).

After: the sweep ran to the end, 3272 rounds, 1237 of them with a
failed probe. Each of the 10 allocations that led to a report before
failed again at least 3 times. No KASAN report, no kmemleak report, and
the module loaded and unloaded in the rounds where probe succeeded.

The analysis of the KASAN report is mine. The sweep scripts and the
code change were written with the help of an LLM (Claude); I reviewed
and tested the change.

 drivers/media/test-drivers/vimc/vimc-core.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/media/test-drivers/vimc/vimc-core.c b/drivers/media/test-drivers/vimc/vimc-core.c
index fee0c7a09c4f..585ce7e9a507 100644
--- a/drivers/media/test-drivers/vimc/vimc-core.c
+++ b/drivers/media/test-drivers/vimc/vimc-core.c
@@ -256,8 +256,6 @@ static int vimc_add_subdevs(struct vimc_device *vimc)
 			dev_err(vimc->mdev.dev, "adding entity %s failed (%d)\n",
 				vimc->pipe_cfg->ents[i].name, err);
 			vimc->ent_devs[i] = NULL;
-			vimc_unregister_subdevs(vimc);
-			vimc_release_subdevs(vimc);
 			return err;
 		}
 	}
@@ -296,7 +294,7 @@ static int vimc_register_devices(struct vimc_device *vimc)
 	/* Invoke entity config hooks to initialize and register subdevs */
 	ret = vimc_add_subdevs(vimc);
 	if (ret)
-		goto err_free_ent_devs;
+		goto err_rm_subdevs;
 
 	/* Initialize links */
 	ret = vimc_create_links(vimc);
@@ -326,9 +324,16 @@ static int vimc_register_devices(struct vimc_device *vimc)
 	media_device_unregister(&vimc->mdev);
 err_rm_subdevs:
 	vimc_unregister_subdevs(vimc);
+	/*
+	 * The subdevs are embedded in the entities. Take them off the
+	 * v4l2_dev list before the entities are freed.
+	 */
+	v4l2_device_unregister(&vimc->v4l2_dev);
 	vimc_release_subdevs(vimc);
-err_free_ent_devs:
 	kfree(vimc->ent_devs);
+
+	return ret;
+
 err_v4l2_unregister:
 	v4l2_device_unregister(&vimc->v4l2_dev);
 

base-commit: 62dfd7c0e599b6f02392b117ee77a070796ad765
-- 
2.34.1

