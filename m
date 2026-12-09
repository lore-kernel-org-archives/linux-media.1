Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805476;
	b=MgO1fbtZmi+okWKXaRPfbm3OSER8309xQXrrfY5Oe2pL5Ea98FR0Kz79QNBszhtUVulK
	 1xhbeRJq5wme3DyhjFdt871NjVT+8DoHy2uG6lIJggk//V0qtgEs/cjwty9rposKFbAV1
	 /hI/8JWVJ88FgSWLfsJyeIv/Va5he4kd/dP33mbZXzJbYi8tuPW6MWE5+Q9Dj4brBeDBl
	 RJSpJ11zERCXFGhavHVvbl9I60VVNkOwm1KAj3yxxWEJ5+GhfKZYfGMK7lREFGcvXPWxv
	 UkGTTwVyvkcnsct+dwq5jfmqlxLuFAy6Ic2Hb165i5O2BNrMjMA2NSIlRdsDVCVh9CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AMisTLc2jNJURpeL5xnggvzURl9tfeMQt3TAskXcTrQ=;
	b=m6219HMskhFTP/GwCTABR5yKd1fw3xheS30YS5J0VNWN+Sb8GOL2t1tL+j55DHT5D903
	 4SlTjQsuUmz4F8q8LiwfE4QqVyvykZh4BUT+UqmHSO5NIB4b2oYTsM7aT4T1mcGup2FtB
	 SQFS476JT5T/7bHoIf/2Uav1EKv23HnCJuqLjNhK97eBdOXrfa9yVy/29Q+TAO/sIdC/d
	 ebuq45d8Bvm5XNXnPtTt9c+TVXGzHdadaq30zZo2Jf6s4S2r5gJFXq13eFgRiL06WYDGZ
	 JQ2zdEDWG9p0cN2aA5LuL/lQRANctRVCXnEchIhOhVXUqE6e3gaAt4iau8YEY1oJSzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlZsft3F;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C1B606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 08:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlZsft3F
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so264814eec.1
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 00:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805475; x=1797410275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AMisTLc2jNJURpeL5xnggvzURl9tfeMQt3TAskXcTrQ=;
        b=NlZsft3FSy+EMokXDaE90rE/nqcaRFZxUFxB2Jg8ii2mehrvCt40X+htgpX94/JrjY
         svhzDFKBsRH2sWglt8x5E32v/6phEL84OgOdjNOAdX/v5Rfm0SPEuJnB/Z9VwGPsJGO/
         yOqIcSf7N34Tg7gWlIlvhlZBGcaH7FzFzt2C99aOIwO5JMPuJbjVeQyBHkt4iatJEFqJ
         lyN/EeQf+A+wVNd9k93tr3j34+GQYB0RqG0+e9n4sXzBbJMEAnj/2CjGNQUDMupUsgIX
         2CXPJ5j4ePWoYtT8fALhg8Z+s+0EGKkIrf3xNfqVXY54KpufyWNmpBf1EtPIOT3XED8o
         y8LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805475; x=1797410275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMisTLc2jNJURpeL5xnggvzURl9tfeMQt3TAskXcTrQ=;
        b=GjKyyYyYzfkD1P2rQKktxKGJpdSgIXp76jnSpU87pN6RSJ2f+t/MWO/7YAb1DwC0Jo
         BorlHONcuOegJjAFQ9MeiAT0mPHlqPvTGlFVpX6opoqDImsOONR0OFDHEJgc27vSS02u
         +h9wtgFItXOFKqsOaLbgSBoak397v0pBqhOnM3cJLgu7X5O2yYt0h3YORA1wntQ2OiXu
         UXIrWZNZhWKwfkFXo6+vezL/pYd3fz0AzOvtEeTTi976sr76mdUMeCtT0XwCIgaacKBp
         if91+WnqhqBaco1wXz1WYGdoRbOZwXhkLsThCNLMc36HPXrZ5b9DW635fVTnc/6HHwmk
         +nLA==
X-Forwarded-Encrypted: i=1; AL+hErExwNr7RU24zW5dpdWGwM7lmPYElgHnmEGNyxnYJ1Vsce5WwkP+Gf2mWb/4dm1nS3It83AXnddVV7oO2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHrKZ4VFiCJewUVLgijflGy1A2xHpXJf0HWIWHnzn2UTdHwiu0l
	iPi+EPvecARZvM2dCj8oqfQpVj2LftVQtJX9bzFPyy9N9eC0nXJbNqXI
X-Gm-Gg: AZFdTZfFHLq5fTfa6/NyhGl647xNt6cJ/Ehj9N4d6MFUB8PvgcsM4S1AFCGjhi0tdVc
	M/3BWQNTgO+WBubB4WPH/tWIiXQW+Sr2BBBQUrTDZaVUFubTrW4pnUwz41/H+n7A9cEVtjQ+aao
	H0Vn01Nf9x2Lw56MliOEKAjvVjXjKP0mZOwy4Y1eWFzM8RvrD0FF7CC7jvyrXgCt5Te1cEhgS4P
	F8T3+2u0ulvw/OtAH349Nj4FnaYBOasK2kpDeOtqHFmRHb5CgHO2LyTopLHlrclCBWZ/YFW968q
	PzhTZZpxDLsP8YpmGNl3I0fe7b+uzZpGZ63JlzttJNTIp/Q3Mu3tykD5vlpxNYYZ+DDRd6WJpev
	VAnIBiL0KFiSjqQKwwtC+Vs8zucfhGMAFr59BV9g9Z0/LDvNIgcFvrA5Pulo+DkrhVQXSJeA3n1
	qkXrN0USK9MIumKFEbl+Zf945ewg4i0zB7yIGQNcQhfh4vzHG1CexgaRGzAv22DBnCl+nbH9c6Y
	nIRcbwVt4LbUbsvvpeil+vdyUlQst5mCltwbuACf39PEvedMLSQ7gJdFQDTCgU7joYQ2QbQEuzW
	3r2nmc6j7IZA/ArE0ozkn/U7dg==
X-Received: by 2002:a05:693c:8811:20b0:387:4814:2c64 with SMTP id 5a478bee46e88-389bc5b62c9mr1766350eec.24.1796805474850;
        Wed, 09 Dec 2026 00:37:54 -0800 (PST)
Received: from MS-A2.. ([38.103.200.64])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm6163951eec.15.2026.12.09.00.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:37:54 -0800 (PST)
From: liruijian <li.richking@gmail.com>
To: sakari.ailus@linux.intel.com,
	antti.laakso@linux.intel.com,
	mchehab@kernel.org
Cc: liruijian <li.richking@gmail.com>,
	tarang.raval@siliconsignals.io,
	hverkuil+cisco@kernel.org,
	kees+treewide@kernel.org,
	hao.yao@intel.com,
	johannes.goede@oss.qualcomm.com,
	linux-media@vger.kernel.org
Subject: [PATCH] media: ov05c10: fix control handler leak on error
Date: Wed,  9 Dec 2026 16:37:37 +0800
Message-ID: <20261209083737.73559-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If control creation fails, ov05c10_init_controls() returns before
assigning the handler to the subdev. Probe then jumps straight to power
off, leaving the handler's buckets and any controls allocated so far
behind.

Save the error and free the partially initialized handler before
returning it.

Claude and Codex helped identify the leak, draft the change and its
description, and review the error paths.

Fixes: 8e757b5e7743 ("media: i2c: Add Omnivision ov05c10 sensor driver")
Signed-off-by: liruijian <li.richking@gmail.com>
---
Build-tested the driver object on arm64 with GCC 13.3.0 and W=1
(next-20261207). No hardware test was run.

 drivers/media/i2c/ov05c10.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov05c10.c b/drivers/media/i2c/ov05c10.c
index 4a4e8f97c178..4685829d271d 100644
--- a/drivers/media/i2c/ov05c10.c
+++ b/drivers/media/i2c/ov05c10.c
@@ -469,8 +469,11 @@ static int ov05c10_init_controls(struct ov05c10 *ov05c10)
 
 	v4l2_ctrl_new_fwnode_properties(ctrl_hdlr, &ov05c10_ctrl_ops, &props);
 
-	if (ctrl_hdlr->error)
-		return ctrl_hdlr->error;
+	if (ctrl_hdlr->error) {
+		ret = ctrl_hdlr->error;
+		v4l2_ctrl_handler_free(ctrl_hdlr);
+		return ret;
+	}
 
 	link_freq->flags |= V4L2_CTRL_FLAG_READ_ONLY;
 	ov05c10->hblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
-- 
2.43.0

