Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862617;
	b=QYTSFyQ5Llaa69k6gOqpxp6+OHWCAN9Cfe3EhwpIMeT/FSO+aROQNDKVbuUiFnpAJU5L
	 24V8AulJfAVvrwuMRpghkpKEdN1fAb67vFUWZKh7ZyI7sQ0k5eiB6jgBU5pL+q8tcnE6H
	 mlWkzj2Mz9iMqq1Owc4jjldDxiwhajgSEJrGQ8PisdEyBdE7smUcX2NjgY1kSZsciNbRx
	 uH/ft/Ae8m24TDsxq40v2IBOp0qv9dfv+9bBSMITtcMXzH54SOEHWTjjVSXn8JZgwg2Mj
	 RHk3hBpJ9VwqqDoCN6aYCe6SL6p7wZWbYtgWJBg3z2eo4QI4bdkwmilDRLl7zOlJ9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HWH/oz+9FO1yc6KFeKNdGVEF2Gcf7P2P0fjTYsF0UTE=;
	b=vvRke9Wtnr11G5+gQQgCPWq1hw5lqVLlzb4MMDyJ4lELf4qulHeXNCUFg+58fXRlV7PB
	 Fu8BrZB0snxEURaSVRFXovflvsgmYrWvqH9KSoq1Zri2IQIecJtTSkHo77LXsUeQRwANf
	 ZWslthP/h6a1s7eLOFZVx/zgQg3ClCDX7Egucs07NMII/XwDysTQO9Wi1ZHfUL+fZiLxe
	 e1ASYdyQP/0jknnB2dQ/Pr+NEuTA2zQQ7ZvDn1Tmu5/fSuFPnH5qPWFpqhyNNUxWGXrYX
	 qhajBFA9TYpr7GY+6kOk01lbpFoNc0Yj5i8JvEiJXl3jRwPOre75Czv0rpPibwSKLcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2eytePT;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB614606A686
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 14:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB614606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2eytePT
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f743644693so4810195ad.3
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 06:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797862616; x=1798467416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWH/oz+9FO1yc6KFeKNdGVEF2Gcf7P2P0fjTYsF0UTE=;
        b=e2eytePTLUJ/+VJrgMw/DQMkAQ7/O3tCY/oOqVJ7cQhLsDmKHWmRO6vCzhSjHhBQo1
         uplpWBlsDLaqB7zDW2epRGHuPZonNH9eQXC5Cs+ecciPOMdMnq077CbdqZ2gqF/ZPoJ1
         r9TS+UsNyJJIja9Gh3NdAIXhoY9YWSDXAaV/aYyNF/C3ox23kKrDzxZ/NROs4zh8RR7Z
         b9cNyXFX9aby3TJwAlga0qoGN8C1+L51BghZTiNpXA7erKL5/OclCqS2rez2414McjbI
         8gj8OVryzvWUYIj/UlRKizgzIKrCAwbcjT6ws+q4R60rkPsfejX4P104fOT0/v3n6SAI
         NAew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862616; x=1798467416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWH/oz+9FO1yc6KFeKNdGVEF2Gcf7P2P0fjTYsF0UTE=;
        b=blr9e4kmsAYffIoVEHfFfi/r7YrA3S6GkSpbfBDy/d75iLf+uT5Jjd1CAjdxX7VJEx
         ZPGMPHAHdheCGVS5OMteueyDESZScbJTUYG2BXH+Un58amOZGDG0Oia5qpoyPgiw8hbo
         NZfaMijWVVrYBmvdqTJQFd5oeOXf+ZFc/4ePakgIuqFvie1E8QJzD6aMNdetrsH1qzBD
         NHnsuox03Y2mzZuRVtbVUT2VuzS6pzj8oZ6ZExcaazU7jv56AdkVY7HxQeZaxeULE3An
         6xUEP4MO4Dp2wCmpHhP1u7l3J0EE3JUT/DCHUIuv0HdVYHErUJARlMQIhtie5A2FdlTZ
         neAw==
X-Forwarded-Encrypted: i=1; AL+hErFBtqSHrNbKlK2a/9Iuj9o4kKBxLmHXKJqSows0GZcS5kcX7s+2Cf7yUd4uc95hSRRHP22UEySp5IVMMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBIFzCe8hJHW+imZ/YbRYA0y223CFBpygNXaZYB/wor2n2c+BK
	vfyb1AyEOlCOyIa/H6FQAt53Zdm2mnT4dF2yFxlHEQSuTVxGH4zJ8qM=
X-Gm-Gg: AZFdTZfyxwCnAvqjRj/wtDyNiMNyRBV4OwU5zdLf0bBwJMTuG75tVJ787fSuDjphgnQ
	qmVMowkC5j86XhOkC0KSYqY9xRNu8Ay410E7aHsBgRGl3/YDOwlN2xSfSIV5Ummdv1Vq/VMBgDY
	Z4YYAj9DKE72TIuvlIbYU1nw39zEKh7WikauepG/50x0qiXgRWHgHU5agDqGG2Kn/pMDpaaZ1QN
	AcFfVn30tc/jmDYMmoXRDm4Fyctlx1R4S5rDpJMkeHfbzf2I7ODvMjScFNQAEk+P7rhmtYm75yD
	qqglmCPH8xpR1WiTknY814FXaCjuMaX7GlWAETkhY4ZnPZGXPf7cYqs9MnXRQIOPC1Pr3NtFXJn
	8AGoBSdkrWEiw3ZnhZokJUVdgDK5mMDa6PYm5AbzNWCpIl73VQA5ppMGOXLi1LvaDNJTNV1d/Qi
	esoaKCS/V4jceTX+7cINzgDa6Hf32kXI1SkW2QEWHWO0K+eFW+vNViedTn6jO4YZU4f32eVxas0
	nGl6fsbQ3AC4v6YKFEFiroDN4tpLZRwg+MWGhIbclQVYMepRJaQ7WmY5l4Y5wyZGvdE/ROtB7/r
	Auc6i24Mm8/hZiqJRbYo8ZNdCV7Csq0/jFHw5dDkWMtYz4BZUNJBDdb90hgNwD4BibL+963c+FI
	6/ok5370vuRDo5Q==
X-Received: by 2002:a17:903:41c8:b0:2ed:38c0:3328 with SMTP id d9443c01a7336-2f58ccada71mr62485955ad.28.1797862616062;
        Mon, 21 Dec 2026 06:16:56 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:896f:a0a7:24c0:52b7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm46897415ad.21.2026.12.21.06.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:16:55 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] media: microchip-isc: unregister the media device on remove
Date: Mon, 21 Dec 2026 22:16:50 +0800
Message-ID: <20261215-vc-418-f9d2712d804225-1@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215-vc-418-f9d2712d804225-0@gmail.com>
References: <20261215-vc-418-f9d2712d804225-0@gmail.com>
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

isc_async_complete() registers the media device, but neither
microchip_isc_remove() nor microchip_xisc_remove() ever calls
media_device_unregister(). After root unbinds the ISC platform device
or unloads its driver, /dev/mediaN and its sysfs entry stay registered
while devres frees the isc_device that embeds the media_device. Any
process that then opens /dev/mediaN and issues an ioctl, or reads its
sysfs model attribute, accesses freed memory. The devnode, its minor
and its reference on the ISC device are leaked.

Unregister the media device in both remove functions after
microchip_isc_subdev_cleanup(). A notifier stays on the v4l2-async
list until v4l2_async_nf_unregister() removes it, and until then a
sensor that registers can still run .complete() and register the media
device again. If the sensor is still bound, unregistering the notifier
also calls .unbind(), which removes the video node before the media
device goes away.

isc_mc_cleanup() destroys the graph mutex and the entity ID allocator
that media_device_unregister() and every entity removal use, so move it
to the end, after v4l2_device_unregister() has also removed the scaler
entity. remove used to call it first, so the entity removals that
followed locked a destroyed mutex and freed IDs in a destroyed IDA.

media_device_unregister() does nothing if the notifier never completed.
remove only runs after probe succeeded, so media_device_init() has run.

Found by our LLM-integrated static analysis tool under development.

Fixes: 920b2665f392 ("media: microchip: microchip-isc: prepare for media controller support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_MEDIA_CONTROLLER=y, CONFIG_VIDEO_MICROCHIP_ISC=m, CONFIG_VIDEO_MICROCHIP_XISC=m (objects only, no new warnings).
Tested in QEMU with a fake sensor under KASAN and lock debugging, as described in the cover letter; not tested on SAMA5D2 or SAMA7G5 hardware.
Trigger: root unbinds the ISC platform device or unloads its driver after the sensor has bound; any process that can open /dev/mediaN or read its sysfs model attribute then reaches freed memory.

 drivers/media/platform/microchip/microchip-sama5d2-isc.c | 6 ++++--
 drivers/media/platform/microchip/microchip-sama7g5-isc.c | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-sama5d2-isc.c b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
index 1d029b2dbe06..65ec6d5f1bd9 100644
--- a/drivers/media/platform/microchip/microchip-sama5d2-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
@@ -623,12 +623,14 @@ static void microchip_isc_remove(struct platform_device *pdev)
 
 	pm_runtime_disable(&pdev->dev);
 
-	isc_mc_cleanup(isc);
-
 	microchip_isc_subdev_cleanup(isc);
 
+	media_device_unregister(&isc->mdev);
+
 	v4l2_device_unregister(&isc->v4l2_dev);
 
+	isc_mc_cleanup(isc);
+
 	clk_disable_unprepare(isc->ispck);
 	clk_disable_unprepare(isc->hclock);
 
diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
index 43f718303a68..b8ec24e658d7 100644
--- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
@@ -592,12 +592,14 @@ static void microchip_xisc_remove(struct platform_device *pdev)
 
 	pm_runtime_disable(&pdev->dev);
 
-	isc_mc_cleanup(isc);
-
 	microchip_isc_subdev_cleanup(isc);
 
+	media_device_unregister(&isc->mdev);
+
 	v4l2_device_unregister(&isc->v4l2_dev);
 
+	isc_mc_cleanup(isc);
+
 	clk_disable_unprepare(isc->hclock);
 
 	microchip_isc_clk_cleanup(isc);

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
