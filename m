Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154010;
	b=hZII3kktlsfba1OPXJxplOPNSC+EgU3pnPDzJz6U8yPVOrHfGTs1sB1DCHAdwn9dLhqH
	 JHnk3k3aJ+PTOVIWlWvybZYUrG0skdCyOI+V3OC6vrCeNM6UgAscc6yfgKJ7Dym6OJF+J
	 szmeOIxQlbbcVVkS3aC21dcl8Nq66fhybD+JtsWlHStRkxIeaRrcv98qn9TuoOhKwDOPE
	 K1waTqTi/t9UpaSHfzdJ6W9RgumOShyYFUr6eVW3MIlZQ9H8NvSQFXpqK4kYe2Bq+/N2n
	 E8eyYw9+Z5PJ/HIJproX7GFULII3K3xu1EW0Ie7cp79kIn2jflhhsPQn7lYCWgQ1YLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ie8Zwywr7f+FedFmPRdwkh4PvX1OHPbJn9yIzWICXfU=;
	b=HftvVGO7ARenHSSZTnxKWp3puWe6hJeA7zLuYiFVPgmzPJyH8xOIYz3Jn764f/r2CBMo
	 ohHXOoL2/NsBNJW1hGcdaMCwX/gfGa4dXkRrCzzIjPxIm+Jl5W0wGWLs/lEKnr5gwXOxd
	 c+KR6aInvVY86zP8YQQkRSD+pWrdr/ONeOa46uHwPqJsoExez+zGOPlP3AdaVMdIi65zw
	 5VuaKVRV7JdACIfCYVgUBHSNpUFWxzufF/8yFunCHkGnn/KX4Sge5ma8khAKl7U3UhH4M
	 XJw6VJ7AYnfIv9B5S2NARl12jYI3k6kmaviARxZbn+De1PBFVDdUSwMp7DljJbkA6xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMA3rlBS;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC83606A31A
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 23:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMA3rlBS
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so2648389f8f.2
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 15:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798154007; x=1798758807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ie8Zwywr7f+FedFmPRdwkh4PvX1OHPbJn9yIzWICXfU=;
        b=WMA3rlBS4FYVRvspdeV5JAlKK7U1NVVFVTrdUqVpuaf31EiDlQtKWLxIP/md6BUMWp
         PrzPN/S7ISJ6VG+/6gCFaqxSvQWGGWB+yLLF7eC6nVsbaKRaTAw++NhdeS5KMSpMxEF+
         Tts5YXwZ+PHawmZ7WW8OPDVA5sER7XXI1QjjiMbzTgrcoFavTiPywV4z5XZw2tM3uR8C
         m0EgyHQZD8zdzsT2SbZ6PKc1sLtUUb2j3BVwcn+jWhZ3HQ6yDWms5mpgQJ6ImnCFVlmK
         LjwGaLjTgkVE5/kTP54qZ+CiKVLTdhzz7DbvmLPLqpb68LesNZf6FxGifVjwaSeSmM/4
         /BLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154007; x=1798758807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ie8Zwywr7f+FedFmPRdwkh4PvX1OHPbJn9yIzWICXfU=;
        b=fKiVprP+V50wFdl1+jFPRIVFs90IuHTI6qQNrqi3PY4XR1ENEL6yokYq6y2skLZPLy
         UvsNIqvyBf42Gy1sqb6OIgyCjSa/JZA1yiQjicO11lbBU83mhLfp3N5aqXfXsBFWXlFM
         /dgaCoZR03pcF4DLfyIJ0ylDYA7qOdUyg4gx1FhJO62fgy/84D2L3pLcYOJYE9heaDOK
         uo/kKOt5JjwrOYwXlwCGN8vKwFGjbgfSvNt/qyNP7T87kX9AWI5/hhdXLw/alJBbgKFQ
         gBLM1KIRMFQT2NXnUUzYF47KJdL51z4+k7Fu/sK7ug9XDp2AwQExIOYUw+52MsL8RN1g
         7ZDQ==
X-Gm-Message-State: AB4q+uGV+9klFON7LWpwRxeyTg1B/hDaXAC/hGnLfqEAz8QD8Wh08VCg
	GmRhdpcHEfxmaj0vsEOi4suXSg2Ujwj3KT1yM31x5rH6d4cLXgY/8xSLIRGuXseeMjc=
X-Gm-Gg: AZFdTZdeE3GYevgmqlKXJ37peasTx6lIT/nFHe8M27NFe5GrKw1nc0zi4JhqJAyje2Y
	VeifXRTmxEHEtSQXjLMgxGgntwbHBWDb+GkpTbouVmkBLAsSZxHAau+ucIt+fZ3PG7KwvHgYC3n
	cIUPd7WhBV2M5sd9DtHNG4wi6+qNaA+Y1oN/ozYN9TUBImJDrUinakB9frZ/X9EaKF3c0E91vOg
	ExBpD4lNh3OWlksQm16+ITdOkIVKSGsnDCdcCZTzx3vYjB/LfNXpORlWKUtEVqOuJnJ7pQ+FGgj
	gZpYi/xRN8XT5eXy8lR54WPJI8ZS4/kq7BYY2SXV/O3RLoriYo7+EsQ0le1/D4YzG+g8xS8ynRz
	WlpEMVYmOkHGSpGSuiDN44PUhgPoAreAF4LWeo/GEJQNJXhbUP2Bg7UTXoPY8KYf+E11HDoW7ae
	W1yus+uf6Xg9DCCb13b6Boz2BwxtM2S3bEgRf4cNF+DQ/Ssn7IKm8wpk9DmH8Ukn+uG3jhR+mGT
	GAnonmadO8Tu/SDP9cD5k9vJdsN2ZIJHQfqDEQBFkxeyXecuf40IEdXxSMVRX8H9dnGv00JV5j/
	rXJKO7R/iaEpura7BwWcCvukW3zx8viTg/z9UPs26kQfZZXyxt59kCF/Gtw6de9ggjFUjFKSQOK
	3Q6sLXV4=
X-Received: by 2002:a05:6000:240b:b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4f005e12b04mr18715291f8f.17.1798154007427;
        Thu, 24 Dec 2026 15:13:27 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:d809:df00:be24:11ff:feb8:d61])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm15117859f8f.45.2026.12.24.15.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:13:27 -0800 (PST)
From: Miltiadis Xynopoulos <miltos211@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	linux-kernel@vger.kernel.org,
	Miltiadis Xynopoulos <miltos211@gmail.com>
Subject: [PATCH] media: cx231xx: make the card= module option work
Date: Fri, 25 Dec 2026 01:13:16 +0200
Message-ID: <20261224231316.90868-1-miltos211@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The driver has a card= option to choose the board by hand, but never
reads it. The value shows up in /sys/module/cx231xx/parameters/card and
nothing else happens. The option is most useful for a device that is not
in the list yet.

Use it in the probe, the same way em28xx does. Numbers that are not in the
board list are ignored, and nothing changes without the option. Move it to
cx231xx-cards.c, where it is used.

Someone who has a card= setting that did nothing so far will get that
board now.

Tested on 6.12.122 with an AVerMedia H830 (07ca:0830) and a minimal board
entry, because the H830 is not supported yet. With card=22 the driver
said "AVerMedia H830" before and says "Terratec Grabby" now. Without the
option and with card=99 it still finds the H830. Only build tested on the
media tree.

I found and fixed this together with Claude while working on H830 support.

Fixes: e0d3bafd0258 ("V4L/DVB (10954): Add cx231xx USB driver")
Signed-off-by: Miltiadis Xynopoulos <miltos211@gmail.com>
---
The minimal board entry:
https://github.com/miltos211/avermedia-h830-linux/blob/9dc702b7f972/tests/kernel-bugs/h830-entry.patch

It is part of my out-of-tree driver for the H830, with DVB-T and FM radio:
https://github.com/miltos211/avermedia-h830-linux

This is independent of my patch "media: cx231xx: send the register address
with long I2C reads". They apply in any order.

 drivers/media/usb/cx231xx/cx231xx-cards.c | 6 ++++++
 drivers/media/usb/cx231xx/cx231xx-video.c | 3 ---
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/media/usb/cx231xx/cx231xx-cards.c b/drivers/media/usb/cx231xx/cx231xx-cards.c
index e24c29996..3520ad901 100644
--- a/drivers/media/usb/cx231xx/cx231xx-cards.c
+++ b/drivers/media/usb/cx231xx/cx231xx-cards.c
@@ -24,6 +24,10 @@
 #include "tda18271.h"
 
 
+static unsigned int card[] = {[0 ... (CX231XX_MAXBOARDS - 1)] = -1U };
+module_param_array(card, int, NULL, 0444);
+MODULE_PARM_DESC(card, "card type");
+
 static int tuner = -1;
 module_param(tuner, int, 0444);
 MODULE_PARM_DESC(tuner, "tuner type");
@@ -1739,6 +1743,8 @@ static int cx231xx_usb_probe(struct usb_interface *interface,
 	snprintf(dev->name, 29, "cx231xx #%d", nr);
 	dev->devno = nr;
 	dev->model = id->driver_info;
+	if (card[nr] < ARRAY_SIZE(cx231xx_boards))
+		dev->model = card[nr];
 	dev->video_mode.alt = -1;
 	dev->dev = d;
 
diff --git a/drivers/media/usb/cx231xx/cx231xx-video.c b/drivers/media/usb/cx231xx/cx231xx-video.c
index 83809528d..939eaef0d 100644
--- a/drivers/media/usb/cx231xx/cx231xx-video.c
+++ b/drivers/media/usb/cx231xx/cx231xx-video.c
@@ -58,17 +58,14 @@ MODULE_DESCRIPTION(DRIVER_DESC);
 MODULE_LICENSE("GPL");
 MODULE_VERSION(CX231XX_VERSION);
 
-static unsigned int card[]     = {[0 ... (CX231XX_MAXBOARDS - 1)] = -1U };
 static unsigned int video_nr[] = {[0 ... (CX231XX_MAXBOARDS - 1)] = -1U };
 static unsigned int vbi_nr[]   = {[0 ... (CX231XX_MAXBOARDS - 1)] = -1U };
 static unsigned int radio_nr[] = {[0 ... (CX231XX_MAXBOARDS - 1)] = -1U };
 
-module_param_array(card, int, NULL, 0444);
 module_param_array(video_nr, int, NULL, 0444);
 module_param_array(vbi_nr, int, NULL, 0444);
 module_param_array(radio_nr, int, NULL, 0444);
 
-MODULE_PARM_DESC(card, "card type");
 MODULE_PARM_DESC(video_nr, "video device numbers");
 MODULE_PARM_DESC(vbi_nr, "vbi device numbers");
 MODULE_PARM_DESC(radio_nr, "radio device numbers");

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.47.3

