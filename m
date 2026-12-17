Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545760;
	b=WnGqoe8c9hz7XIKGiUD1eR6NL5t91NLKo7ulsMAlUY1CzYR97iPkvdQpopi4fDIX5YGR
	 ZNuEO4EIgu7mHrYnOv+tG3bSS9640w8qDOK99XvCtEEtrzXgpnJF3Icrrlvl402msr/qY
	 rV6wNLKTxslayn8Ep3+nRYbj4m1dmTmiesMfNYRWrCQ07/4R2Pktk5huGQ+lXsFP0g/ft
	 Ii8i9T6gci3cUx/JEBNil0ZXbJXvxoCjwL9Z7ktDbKujZe4xEjmEr6E39AYnH3srU88vX
	 W6HWQfT/oRaD8CfxfkwxbMIBh4Nm9YKvQYifBVju025ZLkq3O50iPMaAb1bwd1vhRsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=BLyypI+0ZJkxK2EotDm6Q75rEIc5RM1oBli3D4aEmKA=;
	b=kTEYMMuUv7FXnhjxYUCeIiFH8Ih+XAlxnhdlYEGtDLNyB4tEEamLF7AxgBZySxF1sh0b
	 GGH4VSSbmmX7DDiP/rAjgHDrZGzGygwHob+dRAcVpMWxWZ0VfA2osPmmFuvVhOrjnqYCy
	 8NbPuBCV8H4eOCNdw9iuGv08hlmnNFSRXsH82b81QqgHVWlCKXvfTDoaRCiRmRhpOX9VA
	 Fdj0NdRu81oxKppYBvACOLnUDydLWBzLNKQnDJbduYdqruRIp75N+hAZPsnXOd0f3Nqqe
	 Ivw4iG4zHYxklc1N60AnrSnZ8lM8/AHfAU19TWQWdSAmXO5b/rfHDzkdbPyRNi0UDeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoL75i4x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B04606A329
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 22:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B04606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoL75i4x
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so647051a91.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 14:16:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545759; cv=none;
        d=google.com; s=arc-20260327;
        b=fQNGZCDuAZbw8N2tweNX3nGE4zHcSyhU/qlOjjNIdWjY3UaxbGlftLlyRA3mLzAhfK
         6pC0r1K5VgS8vH66bAWZlEfHEC1j78uT/HJv82BbAHfqdXPKKpJgVMDrFQv4KuQLPgSJ
         sKelN8ZtTN0OrWn14HvcLpyL6WsInJhoRX2cNEJfdmvXRF5wzcpAJ4FdF64uYbbS8MLW
         XQucoxtbUgpSvMfXLnmIN3ADQ0JuqOoiMdBRjLaY+q3EcV3TW+ByPTthp9ZdztNEhF1g
         JMpcyg7c4dl8OSdB9H8TNsKSCahFkEUI2aL7R+znd5jSrQeiWOkGHSIgmcibMLNTR5q3
         pjzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=BLyypI+0ZJkxK2EotDm6Q75rEIc5RM1oBli3D4aEmKA=;
        fh=9U8E2zKTv24VBdTaUhTxDtMF2LgdNA662RnUUIphd7s=;
        b=ijFCcj/sPMMYYOUAb5xVMNfIMm+f83iaNLXo4lPUGLjK2N3HtTF2vnvcd+By59YmJf
         wxtkL4eeouse4dN2zuP1CJKYoVaXMvLnMmf0r18uad5q14uXSpHfxl107TGEQAC6bYuE
         +OSpUwVJkRxWSv9ZmV2chAZmlIpiLULaJoP8ZgG70ypt+Vunav+JhBltRdV9iHiLQUwI
         baqOW87kIVV0YJ9gYrlEU/h3cX3wYDlK4sFyRoILlpIf1zkl0EA7TL3q3aZKlN0X/esm
         BfVWtC/CrQTI6OZP3hVXRPOmqflBi4EVfdVecsr161T0Kz6ZeNC+b8wohiEcdVnWfwA3
         rT1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545759; x=1798150559; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BLyypI+0ZJkxK2EotDm6Q75rEIc5RM1oBli3D4aEmKA=;
        b=PoL75i4x6PmIyLCeEfd2vGmqj3AhvERdXZvVgw/1wU8E5rRsMH8dqPv8P3JIbyK+bq
         98bq/DmxdIHUD19JJu7X4zE4nS6CwQ8I7dUkNnP48j7HRLpHkHKGfcIB6UnE5dIq/zwH
         ccKQ3KnYgkwSDJ9dU3QTcZouMpiKE9XFAwPq/hXs/hJOiKIYGc3nqIY8/KHc8LEsj7yc
         0AjiHgC+ioT09pn8RvpB6ICQXeebBlbmNZktPcdttRWaVpaRQxH0Vb6ShMz0qc9oZg/U
         0R+NBKlbjB7fmg3Ikx79mdgwcZffJfwjlzCitzcyZRkontta/vC59RQj24KKX88zJ4je
         VfGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545759; x=1798150559;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BLyypI+0ZJkxK2EotDm6Q75rEIc5RM1oBli3D4aEmKA=;
        b=JKznQOrZ/ke7ziwhzyBan97SBrvMFM2WKGmeOG2WKOZ8+cYsaIs4ldHSorzmkWRmjg
         5GPKL4OQ1YW8V1zBE8hLYOeewa+j7RanTKgaPp33HQkEybeZcNadFcO214gnC8katnhl
         ax7DYNDWRSpwZ5j+9hiaY66Y26H3PHchfK+LFG3YAs+/o5nyyepK+LwAJXOmFnfeBYRQ
         wltpUY61M08KIunB9rg4MG4fFgKmbttPLjZMbU4nnZlt/kcuyPY020jfYvtFv94r8ASx
         cVbBO2Lfg0lUt6mROnQ2d0nqOXHe3gzWrJ81whHDvWSc8GhYxcMIPBiCInLOfEcabI2I
         10lA==
X-Forwarded-Encrypted: i=1; AL+hErElavp18iyzwpJd6aLfivt0gCRJYOFgCThpCvWS0UsqRjJn8mBjFojLgY196cC7a5UMlmX7JqOW1gfs/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHeV91xw0whs/zHW1TO83luzf6K+ig+B3EiY038ChxNDUjGErmi
	ck6Fq1jFZoqtKYFx3fLPNxxGjfQshfOuNnPPGnzhr/fVRWiiwjmFzKXp0M0crGa09jxDXMYXF3U
	X0B+e4vjaktIYEQG5UKB3I127kh2E0g0=
X-Gm-Gg: AZFdTZfPrGIr2KUINEE7BNZ256oSkuFot9yyPqDJloxMONH7wA+Im05wJigB1bH+14d
	ipT3xomXNxw4QdYg7TXu1kgt7/kMES4IsVf9NlUnMzg9SlzOIaduiJRdGnaNfrfQ4ZPajIJPAF3
	baoyyf8OGOjd6vVAUVH7Qr1WOAUDF6EnGphRhPi5XYWXh5x65tV24IQ2fJJ4vzPvt2tyEq/AYBL
	FVvZXH0rQBhJ4q5kQfE1TEKBng37uN9TP/b9eOP9RFmwRc4PbmLFvHTmDihwtS5+JaNT9OgUIwg
	lc2eQl0CCPpi8lU2z/jGSJkTHCQvCQRDWyc4Bd6c26pDVL9FPXjq6fv6T0lZJ6G/gIrBOg+P+H5
	L96gt2k/ghiUvvRlQH/biu1eAYaG6pCA8ZN84Z9DFCPdzC9mR6j8es0nKwSJB/ZLwLg==
X-Received: by 2002:a17:90b:3988:b0:3b9:6027:7e52 with SMTP id
 98e67ed59e1d1-3b98f67974bmr64569a91.13.1797545759511; Thu, 17 Dec 2026
 14:15:59 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:15:58 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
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
Date: Thu, 17 Dec 2026 14:15:58 -0800
X-Gm-Features: Aa3M54rHo3wZ90BRtlVkcA40ivPExy481R98OY49Lf8JkkGRbyjBeyu1fspPjgY
Message-ID: <CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com>
Subject: [PATCH 0/2] media: i2c: ov13b10/ov8856: implement get_selection pad op
To: Sakari Ailus <sakari.ailus@linux.intel.com>, Arec Kao <arec.kao@intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Both the OV13B10 and OV8856 sensor drivers lack the V4L2 subdev
get_selection pad operation.  libcamera consequently logs ENOTTY for
targets CROP_BOUNDS (2), CROP_DEFAULT (1) and CROP (0) and falls back
to guessed pixel array dimensions.

Patch 1 implements ov13b10_get_selection() and per-mode crop data for
OV13B10.  Patch 2 does the same for OV8856.  Each driver reports
V4L2_SEL_TGT_NATIVE_SIZE, V4L2_SEL_TGT_CROP_BOUNDS,
V4L2_SEL_TGT_CROP_DEFAULT and per-mode V4L2_SEL_TGT_CROP for active and
try states.  Crop rectangles are derived from the sensor window
registers (0x3800..0x3814) in native array coordinates, and try crop is
initialized on open and updated on V4L2_SUBDEV_FORMAT_TRY.

The patches were generated against torvalds/linux master and also
verified to apply on linux-next
(<4ec6bc80cce1534fe02ad10f031a47952b7affa7>) with the current ov13b10
and ov8856 files.

The corresponding downstream implementation was tested on Xiaomi Mi Pad 5
Pro (xiaomi-elish, SM8250, CSOT panel):
- libcamera 0.7.2 no longer logs "Unable to get rectangle 2/1/0 ...
  Inappropriate ioctl for device" for either sensor and no longer falls
  back to uncalibrated.yaml.
- cam -c1 -p reports OV13B10 PixelArrayActiveAreas=(16,16)/4208x3120;
  cam -c2 -p reports OV8856 active area (8,8)/3280x2464.
- Camera enumeration and PipeWire video capture paths were exercised on
  the device.

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>

Jialin Yang (2):
  media: i2c: ov13b10: implement get_selection pad op
  media: i2c: ov8856: implement get_selection pad op

 drivers/media/i2c/ov13b10.c | 91 ++++++++++++++++++++++++++++++++++++-
 drivers/media/i2c/ov8856.c  | 88 ++++++++++++++++++++++++++++++++++-
 2 files changed, 177 insertions(+), 2 deletions(-)

base-commit: 426c963dc35117b206c5e74993efa201c8e8db85
-- 
2.56.1
