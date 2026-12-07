Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.224.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649317;
	b=J5ft1V3hhqWRPkqgxwSVEwYuObR83ynnelsVKi1W0Ykk6ryvFPzBX2rbCfVORYJO9K8A
	 Kj+CaOZPQgzTDMWfLYkRvhJbJ5oHL/X91GhxTeaejs2IUoXJceWIaLLjZsWGev4l0m1HN
	 iklFQQLUbYm+WkrJye23g9OJTtBB2V1YfvDWpfqVzDPp4QYF/AhqT9BQXTQajWwjVFsJS
	 lBT+aVs6crVOcTlKM90WYcT81llEWEQgiEOVLGIvdEAWzZfSLO0FhyL6E6GFHzSDTJMC6
	 nP6nq6eBRBIo8PsEKpYImvOg3TRAVhJrqvnjvKAS56HevHSmi7hPq0VgCrLbh8SnOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649317;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Yl5FHYP0K9V/SW7kvMH22vKVKbGwOBXN8ivDncxDXh0=;
	b=cZIjuVp8qEI1IXjmS6q3mGXeON82p5O/ytx8LiOuUwtujt1ylvyLyLwPyfj48SZEO7ig
	 /odfM0OshAuk5bulQK5r6bPaQWesSVkVeRjpvHFPONlOo6sMkrVK8+rmekTmLteNBXiyG
	 /s2/9V+59G3Cp79470RUFQkcbw46Yan5+ZTtLRdJka+yJagBs46KLHithFsVvcg6ziNe1
	 U5V7eDIcLfix+jJ60iuL002HOwOdg0jzRsMkNXC4FZJXgIDknZB1QwIiAclK7Mrp1Shjv
	 BePcSgFwtwOgiVirp+VjPjfPIIQlVBRZUu5M20tBXVyH5l9ynK4gK8wev6VH459LwJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ptr1337.dev;
	spf=pass smtp.mailfrom=ptr1337.dev;
	dkim=pass header.d=ptr1337.dev header.i=@ptr1337.dev header.a=rsa-sha256 header.s=dkim header.b=EqaZthis;
	arc=none smtp.remote-ip=202.61.224.105
Received: from mail.ptr1337.dev (mail.ptr1337.dev [202.61.224.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92156606A322
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 13:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92156606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ptr1337.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ptr1337.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ptr1337.dev header.i=@ptr1337.dev header.a=rsa-sha256 header.s=dkim header.b=EqaZthis
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0E4D82825BF;
	Mon, 07 Dec 2026 14:15:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ptr1337.dev; s=dkim;
	t=1796649304; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Yl5FHYP0K9V/SW7kvMH22vKVKbGwOBXN8ivDncxDXh0=;
	b=EqaZthisuxSTbUBID2jDlGGqg5MuQJ/jvinPhysT+jeZPzZwO0cF8Xcp/aVe1YTuOOff1z
	Kf7xFD0Hs+wX2tHWpLgnXwErW5HpkO8dUKdyw5tGf3orqJ0QrB6Al3dISdtsFgE0U7PKPy
	Ibwv3Byt6EQzBrN9micoELVp6GchPaU3e9YgNoD62m4Ml/fO0ju3FvxlN4Rr0VQJLbliNW
	xUsMdnEAncvUDcUI5WbeEL0Uy0ZcJYoiptvPj5vGKQyXWZK+YG54U4O3gSixlVYe0NJ806
	38ZwhCBEJMByS2McZCe73WC5EXF32+a3kPkUeUlswDgaU07U6Sm4bctwQ28A1Q==
From: Peter Jung <admin@ptr1337.dev>
To: Cosmin Tanislav <cosmin.tanislav@analog.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	Peter Jung <admin@ptr1337.dev>
Subject: [PATCH] media: i2c: max96717: fix field_prep() value overflow in pin config
Date: Mon,  7 Dec 2026 14:14:49 +0100
Message-ID: <20261207131449.418389-1-admin@ptr1337.dev>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

max96717_conf_pin_config_set_one() disables a single-bit GPIO setting
by passing ~en_val to field_prep(). en_val is 0 or 1, so ~en_val is
0xffffffff or 0xfffffffe, which does not fit in the 1-bit fields used
on this path. At runtime field_prep() masks the value, so the right
bit is written.

When the compiler inlines max96717_get_pin_config_reg() and the mask
becomes a compile-time constant, field_prep() switches to
__FIELD_PREP(), whose compile-time check rejects the value. A Clang
build with AutoFDO fails at link time:

  ld.lld: error: call to __compiletime_assert_558 marked "dontcall-error": field_prep: value too large for the field

Use !en_val instead. Every mask on this path is a single bit and en_val
is always 0 or 1, so the written register value is unchanged.

Fixes: ea15bcd94f0f ("media: i2c: maxim-serdes: add MAX96717 driver")
Signed-off-by: Peter Jung <admin@ptr1337.dev>
---
 drivers/media/i2c/maxim-serdes/max96717.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/maxim-serdes/max96717.c b/drivers/media/i2c/maxim-serdes/max96717.c
index c76d092a3019..be430879027b 100644
--- a/drivers/media/i2c/maxim-serdes/max96717.c
+++ b/drivers/media/i2c/maxim-serdes/max96717.c
@@ -604,7 +604,7 @@ static int max96717_conf_pin_config_set_one(struct max96717_priv *priv,
 	case PIN_CONFIG_OUTPUT_ENABLE:
 	case PIN_CONFIG_INPUT_ENABLE:
 	case PIN_CONFIG_LEVEL:
-		val = field_prep(mask, arg ? en_val : ~en_val);
+		val = field_prep(mask, arg ? en_val : !en_val);
 
 		ret = regmap_update_bits(priv->regmap, reg, mask, val);
 		break;
-- 
2.56.1

