Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629820;
	b=ngsCysH+oKhgounk0ZedptXl7sUrkzxRvWycstnvUX9P+SUfDZTCGwR2n3IVhPmnTUgQ
	 o7FNlkiLXqvw/u+N5zyhAfcNQDqN9t9Y1C24//K6VKQKW2EzW3pe+xVDoH3+t+xd7y58h
	 DiQIcreNUNDDmDMUFGUcoBaHp4iV/dvuxFIchQpm0pqUt9HSK4dFxUxFxAED+IWZhI9qx
	 /QqbxtSVrlVORgYNjRJtJLnL566TSwIRAeJmofuK/iDg4b4/EB9Md7V8mPLcle4IOdO2X
	 tDaXVsMBJCNvGoa8AP8gb2v7naoroZDpiIql2vlvDjt8KwfyB7UTOfvbe+9fk3l2XHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629820;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nR8fQ1V0uAEFyPkyH9klAVkvkc4Pdsy3TzeT79ISnr8=;
	b=j8T2l8K/A0YT8sBWbZzNznrbqR2ticzZP46ZScRwNVtWaG37cF3Nx8JwJZ3JaeRZgufz
	 mzmYOouPyaTQ9VmHZk4q1pQxXcoHtSHOKx3ptIjkhwYk5n+GAr/0+Or05XcNRqU/JNzh9
	 QklOL6VQ6QYAIJyEeJ08wtT2jWwYZh+mYPUCKOjyfLSOYbvAWSTDyi2f86bbbgXc6xkuL
	 kfrDEEOd8zm1D3Yo5xCj2yI/tdFbFs9wPi7zixWFVwWfNbE323sFjjORPNWeeOubfUpHt
	 NqYy0PBPvBZ8Pa+Sh5NTaZx/rcBcd4fKjc0z5sgHlxNsjdlJGpEr/Q4n0AYcP17J+Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drkg7rCX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CF3606A31D;
	Mon,  7 Dec 2026 07:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drkg7rCX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796629820;
	b=VcHjp2ALI99XNahSzXzIWRstAA8Cm4R9mLjBkF5KYBspJ/XDG/uCmD05UMRX1VuS4pdt
	 pJWFdebhKcq3qFgQyvn6DJSfLJaRY8wyGb278Az3ErByOHIyX+wIZw/3CBVXWURtqx9W6
	 19cvN9tYOwp3V/ytekXRrJsdzuBAotu+wmgLfgzSbrYuEQDhBkFpx1fh+cy1N2bFTIn08
	 Thn465dZVroXPpde2SyUgFHsjhlSvmiU9XGocz1/eXrst2mjtLIdE9CC0B3bqYJP6ArZq
	 iDY9AGg4cohqSjv0s+DsqPfX5BTOkOeyTXGYBj0MzDT0v6UxLdmJbX5SwyLZLN9nS+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629820;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nR8fQ1V0uAEFyPkyH9klAVkvkc4Pdsy3TzeT79ISnr8=;
	b=YaZSjxgdM+Xlp3jFMt1RRTxEklmjiIr6vIqTmNneSJgN0F0fS1AwFABKI3GtFjImwjxs
	 jL4kD9LNrDe0C7xI2bAs+nUIqwX8kVWTy+6KJ+/fZ5loI2JXPtlBKG+d3LHEUJpdE2Phk
	 wD2Bp7NTzRufznpHg6+xqx6zMpodqW17R4i2YW1L0WGGkrbWZ7tTFXB/9Bde67zNiz/gn
	 A3dw/oxlpI5obfYXj4dhQE/cmIbPl6PmDD+kHq86IvCSslk4iPTA1nSi+Sr2+qnTfVsUo
	 yh0maBNlrlEnLhNQpxzWXZp5wx/7j9bE+wKHjpQv8mv9oraPjtLlE/FsJhdQ36RkREw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87BCF1F00936;
	Mon,  7 Dec 2026 07:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629820;
	bh=nR8fQ1V0uAEFyPkyH9klAVkvkc4Pdsy3TzeT79ISnr8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=drkg7rCXNtL8ZRQaCci91+cG+q2MeWJCm99M0aBWIZZkY0ZqjDQYe3su83xmdAd7u
	 kfb2zqlztTbdmsIdSjDHvbM5HJZPwBSpheqgLEbUIq0mWsegnGjbnaL35PyHhf0Nlg
	 7i0TUPX2bAbl80ZXWANLeTJ0ClJpva3F9JipuBywM3cyTSDjiwECWi4scDgPsH+baY
	 DJ7Rtrei5hvdH1HwZl31xP/zmqW+FUB2D40cxBxom7qd3GmJPxPcyZsu7hbWM+nIGI
	 RNO/uA2ISnb8nqZ7CDZ95cRkQTnopmKO9b+rvXPsEgk9H1tDYYF8EHq9PiHBNPAbC8
	 3uyfpK5a558vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DDC2750B64;
	Mon,  7 Dec 2026 07:50:18 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 08:50:18 +0100
Subject: [PATCH] media: i2c: ov13858: clamp minimum analogue and digital
 gain to 1x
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
Message-Id: <20261207-ov13858-min-gain-v1-1-92e5063f7846@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3fwyQ2MLUwvd3Mw83fREIJFqkWxsbJhoYmJgaKEE1FZQlJqWWQE
 2MjoWwi8uTcpKTS4BmaNUWwsAEMAk63QAAAA=
X-Change-ID: 20261207-ov13858-min-gain-e8c331a44018
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Sergey Lebedev <lsa.uz@pm.me>, 
 George Neacsu <geocausa@gmail.com>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796629818; l=2154;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=z1QAV9SSlevNE8F0xILgB617r6inS5ASnu3PHcnzx4g=;
 b=YZJpH9hG093damSk0Vtd22qw2qONbW+XHP91mdBmnZ2lD6BpR/BPUzMS0/Wrk2MfYloviOSbU
 Rosi9N1eq4PDFFocpcM8NeZrQWZ0MejNej42zK4T4ZJ/ZPWMWRLi5px
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

OV13858_ANA_GAIN_MIN and OV13858_DGTL_GAIN_MIN are both set to 0, even
though unity gain (1.0x) on the OV13858 is 0x80 (128, Q7 fixed-point in
register 0x3508) for analogue gain and 1024 (0x400, Q10 fixed-point in
MWB registers 0x5100/0x5102/0x5104) for digital gain.

When an auto-exposure / auto-gain loop such as libcamera's SoftISP AGC
queries V4L2_CID_ANALOGUE_GAIN or V4L2_CID_DIGITAL_GAIN minimum and
drives gain toward 0 in bright scenes, the sensor outputs black frames.

Clamp OV13858_ANA_GAIN_MIN to 0x80 and OV13858_DGTL_GAIN_MIN to 1024,
matching ov13b10 and ov08x40. Verified on a Microsoft Surface Pro X SQ2
(SC8180X).

Fixes: 5fcf092e0c9f ("[media] ov13858: add support for OV13858 sensor")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Note: Sergey Lebedev's in-flight patch ("media: i2c: ov13858: cap
analogue gain at 15.5x", [1]) touches the adjacent OV13858_ANA_GAIN_MAX
line.

[1] https://lore.kernel.org/linux-media/20261129090413.57128-1-lsa.uz@pm.me/
---
 drivers/media/i2c/ov13858.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov13858.c b/drivers/media/i2c/ov13858.c
index f3f12e8f00de..a4823b4b703b 100644
--- a/drivers/media/i2c/ov13858.c
+++ b/drivers/media/i2c/ov13858.c
@@ -62,7 +62,7 @@
 
 /* Analog gain control */
 #define OV13858_REG_ANALOG_GAIN		0x3508
-#define OV13858_ANA_GAIN_MIN		0
+#define OV13858_ANA_GAIN_MIN		0x80
 #define OV13858_ANA_GAIN_MAX		0x1fff
 #define OV13858_ANA_GAIN_STEP		1
 #define OV13858_ANA_GAIN_DEFAULT	0x80
@@ -71,7 +71,7 @@
 #define OV13858_REG_B_MWB_GAIN		0x5100
 #define OV13858_REG_G_MWB_GAIN		0x5102
 #define OV13858_REG_R_MWB_GAIN		0x5104
-#define OV13858_DGTL_GAIN_MIN		0
+#define OV13858_DGTL_GAIN_MIN		1024	/* Min = 1 X */
 #define OV13858_DGTL_GAIN_MAX		16384	/* Max = 16 X */
 #define OV13858_DGTL_GAIN_DEFAULT	1024	/* Default gain = 1 X */
 #define OV13858_DGTL_GAIN_STEP		1	/* Each step = 1/1024 */

---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261207-ov13858-min-gain-e8c331a44018

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


