Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693366;
	b=4oP+I2m6hNpV3R7cYvarchMAg3gXnSonbiqcLpsLylx9oZV000UFzarGZ3vd8JvW2FoV
	 7LI9MbWHSymKk5fsDIqTcgofY4y5EBEsXGbpNfBqa5/qnkKfW5l0OOVSWksdDX38muR+h
	 cWxDSuMxhSfL/GW/wSnI6r5lBsTV5Vt3JhY5W6a77v0amYQIspnyhpJRl24ilua6Fdu3H
	 YzWkt3taAU1++BTKoGT1unpmxPrDrNHEOTCf5vsD9v8jMdBjV2ZJxfWsfsW12fvKfy/ce
	 kLqtzvZyHZ2ahm+rL8+rdYcDfmQ19VYSAjm1McilSJqEM2YKnG7Nn8St5Bw2nWhwI1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OsKSSoMt/et7J/bSIaBTNvXZNaJhX0MrnKGprf30pEw=;
	b=GRDd6oho62Zmh7tLBWwBc4e3/NMn/KK2I4iLDd964+ggb3pmRxlmxUz3LZ+esM8mqNXi
	 Seiixk6izdykDgKmOyKWOgDgCn3ZYdllPUJ22nWOcP2z/a63PmDkIqPT/5Jpif3WN5sWt
	 P7afmtt0dyKqMqcLACEZaEMtRF1mI+eQqRmtaA/KeTIKTUlRe075CcEr3FlKS98m4y+n0
	 HC1St546d/MLupsbLm0Hma1oufmpFiU8tU9YPK6931eCk7Ws9d8UbUTUZPoWYgT50lLqs
	 tQ0bC+VYbei6x9f9PEUwBo1Uh3hmDRs1pqLGf1wy8r2iFVYZwNukIX+3EDPA66W358A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vr/Ridgt";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78158606A33D
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 15:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78158606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vr/Ridgt
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec860521d9so2301151f8f.3
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693365; x=1798298165; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OsKSSoMt/et7J/bSIaBTNvXZNaJhX0MrnKGprf30pEw=;
        b=vr/RidgtqXT95FyIozQYTkttaJ1sxU4ACqok3Qrm8UbvhftTge4QYK638OtzKcVr1M
         Yb5AQ6HnS+KPNN/1rZy5/n9eVu8edNHFsBSRnGaWD9NlmCmHKR5/qC4LdJLG7qs8trVD
         kIVLIjYJbLqJOGBq9JWedim5civGmEWuX7U9/YWYV3WSkqJHSuGwoFOhyVJPtmRAnmP3
         dp6wszBZTgEZ9QDk+UT9b3DEDItHdIUnK4xdyj70omw4vqxXS9M2Dq3e65yuMlE/HUsq
         lX5DQFoDS6F7p3t7E8iRUNxHIIf9St5Y6+/Vagoy40O0O5yg3ZUt303wa6mIHwzvay7d
         X+6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693365; x=1798298165;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OsKSSoMt/et7J/bSIaBTNvXZNaJhX0MrnKGprf30pEw=;
        b=zly+dcMVvpcpZSIjDB9l6lqSYYmGlmL71p5M/P01ly89NSiMpb65iHKQhAvsCy66iB
         HPFBZwoeFYYH6KdvZu122HM5fgSC+XslwQuO/TuejHjBDWxy6OTi6pBjTi4kuL0lMRET
         KaUwQYlCkK2ghs0dh+v4B8pm4vw10MPPMXv3AgNfdX0LslEDdZwOoeWzoqitY1qInhlk
         bcfgpDPwtIgLVfQq7lCqRIXx54lRGmSvAESqsb86iE/nJhxO+lTRDn7lCM3Bly0yOQER
         wszf3zy4ErzggXXD8sIXRtMBvay4ssYhOEhsJWywUoEJP9sLjaN2cUG8R4WAdwelgHwN
         0onw==
X-Gm-Message-State: AB4q+uEz8DoTE9oeMLYmz61Ls/RMmGh2HFDjSW70+P9gDHOW0zkFmznE
	p4kTM719f3+70kUFgernT981+/FCf2xbGDo/JwIF9YHzhtDjCUWyDXaqf64ACohW
X-Gm-Gg: AZFdTZcrtJkzLsHaXyxm1FSaISvY6Kg8CcT/Ukyhzgoh+4eTdE5Cu+i2tIPlTH3NhoV
	T+P26OFxcO2oNV3UgvpXpqYOcu9rEZ2weFZmehcQ34NmsgFZMUOzImI8nJj3KgvQs8vbhzUmnDc
	G9wQkMTbmNVvRO5c1kW0TR9GOzWEE2R/XfxF8da+4kiOumHiohZeS/kZPaWCLHDbNUTX0cfBK1t
	KAgQtmk3EK4ieBj0bDSG73qPiMEJFYgfbLu/RPvfbyGABUjbrXWbmUClAZA37fTr8AvnonNygVT
	dyvDEwImfmIkOw08bOmUg9cL790l7zrSD3rLQCqBmJhnkR2sRDfFFB1ID1iiuRBiHyxMmD0Ke/7
	dSiH4anQtqpX22ZFMt8gFXCy9P8k0Sf6eC5bsOKhwSqxmIf63POzXdbfiLOTRFjcqLx/NW4isZS
	LOsI2KAZp0GrdX2xXkYauXzpzZvW5+8vqd7SszzeIOgVsaeBiBc+eTLbn6PxE6621P1gAffH5fX
	7qQQRti5MDwLJsNFrpshh9iX/qZquvYOR0gx7uV0eBB2DqNLDmavgycFq2HbSb/WocxZmOnrhJ2
	t1XqaniPBJBJcSVwppubWWgtRUX9X7oL7eiv3beJt0CGTPpLZq7AlyEwyb/NCtBlJjaIKoS5npr
	VFFQTJ4Mm3KKKopFlGiHrpJtU0xI57j0hGKSgWFktkEeyLmMjv+8zwoJxNNvcnFCBW++uPvU=
X-Received: by 2002:a5d:64c8:0:b0:4ef:797e:e15e with SMTP id ffacd0b85a97d-4ef797ee1admr1132484f8f.51.1797693364767;
        Sat, 19 Dec 2026 07:16:04 -0800 (PST)
Received: from PC-Marco.local ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c68sm5131759f8f.25.2026.12.19.07.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:16:04 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Subject: [PATCH v4 0/5] media: i2c: ov5693: Fix mode changes, flips and
 autosuspend
Date: Sat, 19 Dec 2026 16:15:54 +0100
Message-Id: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNTQ7CIBAF4Ks0rMXAYCm48h7GBT+jxWgxRYmm6
 d2ldaFp4vJl3vdmIAn7gIlsq4H0mEMKsSths6qIa013Qhp8yQQYSM6goTHXUgt6DE9MVKED3dS
 gtDCkkFuP86GI/eGT08Oe0d2njanRhnSP/Wv+l/nU+zOdOWVUOGUsN8jZxu9OVxMuaxevZJrO8
 Iv1AkPBUIP0jeWCCbbE4os5qAUWBVvnPZda18rKXzyO4xsy9kHgNAEAAA==
X-Change-ID: 20261027-ov5693-fixes-8ec29752893a
To: Daniel Scally <dan.scally@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>, 
 Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>, 
 "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org, 
 Marco Ziliani <rylos78@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693363; l=5460;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=1fFB6nsBr5DewzU06mP2h5qRFWgJ+fyzozDhyrXCw6g=;
 b=z1kJX/qF+87iHhCcuX22c1dYHKSTMlA9kLwAAUp5ocaV7K4Gbn0DWJ1kxQpqWkhxqu9b1MgGE
 Q/y71ZtiP8TD9j/f2fLPYEkd6JlpUTsOOSdxB+MPvrjsqILfRane0LV
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

Fixes for the ov5693, found while getting the front camera of the
Microsoft Surface Pro 5 (IPU3) to work, and since tested on IPU6 and
IPU4P Surfaces as well.

Patch 1 initialises the try state: without an init_state operation the
try crop rectangle is 0x0, and set_fmt() on the try state divides by
zero (reported by Tony Garcia).

Patch 2 drops the registers that the driver programs itself from the
global register list, as Sakari asked in the v2 review: the low byte of
the analogue gain and the FORMAT1/FORMAT2 registers. The driver now
writes the non-flip bits of FORMAT1/FORMAT2 in full.

Patch 3 moves the software reset, the global registers and the mode
from runtime resume to stream start, as Hans suggested, so that a
format change reaches a sensor that stays powered between streams
(autosuspend delay, runtime PM disabled).

Patch 4 keeps the reported SBGGR10 order when a single flip is enabled
at full resolution: each flip moves the Bayer phase by one column, so
the output window is shifted by one column when hflip XOR vflip.

Patch 5 drops the usage count at stream stop with
pm_runtime_put_autosuspend(), so that the autosuspend delay counts from
stream stop rather than from the last resume.

The patches come from the linux-surface tree [1]. This version was
tested on a Surface Pro 5 (IPU3), with the media next driver plus this
series built for the running kernel: red and blue land on the BGGR
positions with all four flip combinations (checked against a screen
filled with pure red, then pure blue), 16 changes between 2592x1944 and
a 1920x1080 crop with the sensor kept powered all stream the new
format, a format set during the autosuspend delay is streamed, set_fmt()
on the try state no longer oopses, a full-width crop at the right edge
of the array streams with a single flip, the sensor suspends about
1.09 s after stream stop with the default 1 s delay, and libcamera's
cam streams both cameras.

I used an AI coding assistant to draft these patches and the changelogs;
I reviewed them and can answer for them.

[1] https://github.com/linux-surface/kernel/pull/181

Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
Changes in v4:
- New patch 1: initialise the try state, fixing a divide error in
  set_fmt() on the try state (Tony)
- Patch 3 (was 2): reworked as Hans suggested: ov5693_sensor_init() is
  gone, runtime resume only powers the sensor up, and s_stream(1) does
  the software reset and writes the global registers and the mode under
  the lock before the control handler setup. The -EBUSY checks and the
  set_fmt()/set_selection() writes of v3 are dropped. Tested-by tags
  dropped, since the code changed
- Patch 4 (was 3): when the crop already reaches the right edge of the
  pixel array, move its start two columns to the left for the shifted
  window instead of widening it past the array, which broke the stream
  (found by irishchug on the linux-surface tree). Crops away from the
  edge are unchanged, so the Tested-by tags are kept. Changelog now
  describes the red/blue test, which shows that the vertical flip moves
  the column phase, not the row phase (Hans)
- Patch 5 (was 4): dropped the last paragraph and reworded the sentence
  about format changes for the new patch 3 (Hans)
- Collected Hans' Reviewed-by on patches 2 and 5, and Tony's Tested-by
  for v3
- Link to v3: https://patch.msgid.link/20261128-ov5693-fixes-v3-0-bcdd169958b6@gmail.com

Changes in v3:
- New patch 1: keep the registers the driver programs out of the global
  register list (Sakari)
- Patch 2 (was 1): write the mode registers on power-on as before and
  from set_fmt()/set_selection() when the sensor is powered, instead of
  on every stream start; return -EBUSY for active format and crop
  changes while streaming (Sakari). Tested-by tags dropped, since the
  code changed
- Patch 3 (was 2): unchanged; the window offset vs
  V4L2_CTRL_FLAG_MODIFY_LAYOUT question from v1 is still open (Dan)
- Patch 4 (was 3): changelog updated for the new patch 2
- Link to v2: https://patch.msgid.link/20261029-ov5693-fixes-v2-0-2526d7b13030@gmail.com

Changes in v2:
- Patch 1: move ov5693_mode_configure() from ov5693_sensor_init() to
  ov5693_s_stream() rather than calling it in both, and shorten the
  commit message (Dan)
- Patch 1: Tested-by tags not carried over, since the code changed
- Patch 2: unchanged; whether to shift the window or to use
  V4L2_CTRL_FLAG_MODIFY_LAYOUT is still being discussed on v1, happy
  to switch if that is preferred (Dan)
- Patches 2 and 3: collected Reviewed-by and Tested-by tags
- Retested the series on the Surface Pro 5 (IPU3)
- Link to v1: https://patch.msgid.link/20261027-ov5693-fixes-v1-0-3c8ab1ae104d@gmail.com

---
Marco Ziliani (5):
      media: i2c: ov5693: Initialise the try state
      media: i2c: ov5693: Keep driver-managed registers out of the global list
      media: i2c: ov5693: Program the sensor at stream start
      media: i2c: ov5693: Keep the Bayer order when flipping at full resolution
      media: i2c: ov5693: Use autosuspend when stopping the stream

 drivers/media/i2c/ov5693.c | 190 +++++++++++++++++++++++++++------------------
 1 file changed, 116 insertions(+), 74 deletions(-)
---
base-commit: d7e7bca7169873b46e857c025c10f3336c1258d8
change-id: 20261027-ov5693-fixes-8ec29752893a

Best regards,
--  
Marco Ziliani <rylos78@gmail.com>

