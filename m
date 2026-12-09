Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781054;
	b=trFU3SIc6TAo3UjcyOo9swLAf3W99SIMiAFbHccEzCIRiQnGM8auZAzgqzZEhDRZoGji
	 aCf8a6PxdfSf1jSENTn2m+p2KYSzP8AJjdx9FFS//Fr9Gmww2g8VMHJum4/w+lJUiMcRw
	 CHZCl1KjZ1imeuxxtXgEubN3JxCxj9O0GB4ALvhNIWmAYgKQVcuEFeVnC4yZ7VkjwOdcu
	 6On84n0Cfv4d6JNYqT3V4PBmM1Klvno13F3eOuTZN6cZk7a9QgY4g/B3FT5VoOzd+W3AC
	 1pB83PMYxbXMbJnMOXbTJ8XyzPesch6ftA+XvHhyTdjGkr47HP4ZWP4xdiV3NZ4VgYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zrwInzLLf4EQ3Xux1IQ+bvl/EP+FGd7raUQQLaAe1N0=;
	b=De0jRCZ1swq+0Yx2i7iacuyztdTMFEtYvkuKSAyq1t71BLRmhtP7oSrG6gf1Vrez8UCa
	 Fp+R9D9wC2yifFLUyd75VoepoI92plO5NyY6F9kbhyIQHBFTlu78Hi91d1xuh7Ea7PvPi
	 D1rNG+7L2otfjtTK6jpjTZhlwF9FMV3afpHB11bsaGJ+9cIyWHAH6NimgKRDm2KCvkOAn
	 N4bMcyA17BgMEPiFDh4NtnxbSPdJ5thUJv7GgoR+sKHGV9GCBkOsDiAZbo7O3LiLGelZv
	 G0yxSRWRd+wCScNndTvmM3jpWMTG93C/ydh626xOFiRs4aUlvXXSFs+PiskvsudNPlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2kGE7Am;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA61606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 01:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2kGE7Am
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so190464eec.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 17:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796781053; x=1797385853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrwInzLLf4EQ3Xux1IQ+bvl/EP+FGd7raUQQLaAe1N0=;
        b=z2kGE7Am7iZYqcZgwqXCcZ+R/MgkQy4dCko64Gytqxql4YXvmlDSm6V44UrxS+ttPU
         ZptwIG2juwm5csKw2s0QP0/Ek8JJrGFYPJW7SiasdCVbplwAsKTp6b59iHWLru9nag5r
         CJU9ioutfINMGBzKiOgpgGEg2s4kPczSWTY3L9u44rI3XLLD+bVPAhCQhqbCWHnMSHTZ
         LArF3M6Qf3BSzevIdYJ/a+n5sDv26QKaZSqEe2yWxLWnsZBqPUilcK0dVJc80xeKBxZs
         lklgjrC8YuWAB8W9rdRgTIVip7YrUX6pqk1ZLQfcCxuCy/7pSHzigJXyp0h7Ck8wWHAc
         wmcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781053; x=1797385853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrwInzLLf4EQ3Xux1IQ+bvl/EP+FGd7raUQQLaAe1N0=;
        b=w+B4/hhhBwquVG5FKb/s8/TaRDxKYzucY68vHm+AMmJYssOtEekHecXSAybHnXPeA4
         hv2PkFzHjxd/e8l5U91ow58z2cxOTd9XbXnLJiy/TVHzZv/udJ36HumjoRKBg/6sKs43
         nApaA8Oaa2XYuiSv3+CdhR7M5oZA2NxQWdZQCNcZgYQfn2jt3iAJtA/MXFi5PlD1uRzC
         4sYmn8QZTli8NMZ4HvbqDJoPUn/n4XfA+3EIXw372Be/PaGOJJ7kW0EoQyTfabDrC+0X
         e0YTn6oqm2trE5rAL0+v2PoOcj1MVLk2v35KlysKDWF9JyXPGtl6dQrsk+YizLqisNjs
         +VZQ==
X-Gm-Message-State: AB4q+uHq+W1Jr5OXDxjVes9EYo2K7wzBU6F/ccdR/1hEVhi9rqapg3h2
	sExq+ePWnSes5aqOYlvG4kQxOPNp6P7cmxk7G/j+2aS4PXdICW/NlCdFC5ySaGva
X-Gm-Gg: AZFdTZfYPgBq9ly8DNHBbgxCGd21XzYJKC0YZhllsyL4Cu/zz3z4evicttytYcOhhrH
	8beim/6VB/ztzmGeWEJucAiy3iV6zVzTVHhUzdpSS3T/LlqY1AhawB+1/1SMnnlX+Ca3XlF+fDC
	O2zdwFpE5ovAL1BCxFhyfgwrMK5r8S/mrsDUkEwf4H1sMWyGm38ZjoU3Uu4KJ57Ez1klmuv4M5s
	xS/ZWTP3qcM/3lc+3/BRunny7mUTny6iUtAMlTgV3OKyeVGFA7rVmaUldjGkG4cMSlheyAnO/se
	UT+A4NuT7jbqDGmUNbnhCB+eV51FBMAW+hCiom+tMPdoNj7RyKsuXl4RLNHLwbp11r/27pCgupa
	8oVkfNQC57CVUMpoGzj2HhGUFMlh+sZsDTmffzqI8fsNWB0gNLL32h6QtQW3W7vgL1So6Lc474Q
	aXCnLZPclwLud+azqxkZoBJOoLiOGMYnb7EAhCilGNaPieX2H3tMsDv5H+O4dCFmJhi1XzYa4Ko
	vt5WeDQMis80zmWe5WulgHrl3gsp7wH2S4uIz95rOo5L14B79aaNKbge+AT0w0BqktCSrbmesur
	OHEh6omesYCb6GOIlbStgmH06FwoMIIuQqzxK21WsuTWBcqg40mfqN2QVe9jKHgT9/Bc/bT5gYJ
	qPLFxvGrGxw==
X-Received: by 2002:a05:7300:7315:b0:387:27c3:7fae with SMTP id 5a478bee46e88-389bc5c2742mr1596036eec.30.1796781053119;
        Tue, 08 Dec 2026 17:50:53 -0800 (PST)
Received: from Stonking ([106.192.69.214])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm2071112eec.16.2026.12.08.17.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:50:52 -0800 (PST)
From: Rohinthan P <rokinthanp03@gmail.com>
To: Olli Salonen <olli.salonen@iki.fi>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: sp2: check client for NULL before dereferencing in sp2_exit()
Date: Wed,  9 Dec 2026 07:18:46 +0530
Message-ID: <20261209014846.14103-1-rokinthanp03@gmail.com>
X-Mailer: git-send-email 2.55.0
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

sp2_exit() evaluates dev_dbg(&client->dev, ...) before checking
if (!client). Move the NULL check ahead of dev_dbg() so a NULL client
does not dereference before returning.

Signed-off-by: Rohinthan P <rokinthanp03@gmail.com>
---
 drivers/media/dvb-frontends/sp2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/dvb-frontends/sp2.c b/drivers/media/dvb-frontends/sp2.c
index 63dec4b..7a85b2c 100644
--- a/drivers/media/dvb-frontends/sp2.c
+++ b/drivers/media/dvb-frontends/sp2.c
@@ -346,11 +346,11 @@ static int sp2_exit(struct i2c_client *client)
 {
 	struct sp2 *s;
 
-	dev_dbg(&client->dev, "\n");
-
 	if (!client)
 		return 0;
 
+	dev_dbg(&client->dev, "\n");
+
 	s = i2c_get_clientdata(client);
 	if (!s)
 		return 0;
-- 
2.55.0

