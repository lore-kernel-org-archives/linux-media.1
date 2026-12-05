Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481991;
	b=enVW+Voym5J6b65im58K+ZJI4Rqg+nlK2YFFrWSa+xEror2tXouK18eUoo42HmruRulo
	 jBDGvWQPSLAtDPcdihb1ZH0stXTaUAAD4sgvZui2y7I38FffstipasMdRFiwGt6irtD6x
	 zD9Mtjwk1SNwAHuq0w5ddCTRktmZDu71eMxnbSJKOraCMbHGK8M9yCcJ1ZyyHy4Tt5j+5
	 MU0rukd+OD9MlpjTPUcxL809aTarB8RoYf21byGZLOEuy4kOh5twfeI9W7+tWWCTYz71m
	 S+UGDyeD1jalsAz//AXTasfouWuvmElGp6EexDLNK8iofiBgk+PTzq7A44gz0aC7nlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481991;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UHv6Bss0roQGXgpVQzYRHSyQzSwYBGjGPcSCrExgYt8=;
	b=gCVeyVHgomWzJ2lbDCF4sarRU1MWhh3Hht4QDXymCXXPlbgNBKSL3wOJZgMdw73frZQ7
	 MVJGUr7M1kPWjEd/lJv+bpHF8Bwr64b/LzoAmpoRB1si2AlRGcYceZIxest2lPSjfYu3j
	 0qzBDu/oCLyGC9cJylDJp/kdPCTMjNqd/kgsvV9gnEJsWSto9o8eesGpbR6mRlUJk6xRv
	 mWD2P7mgWwbFwkX70A5zUJ6QydreToWKz1KXoHkpf0Y1p+NFOaaf9eOBpG9zjbt+mO+j9
	 lFt4Hq1bKJXHVBD1BOE2XCTNUMcFrAs3ahaaduThZN9UGteJBYZuGPM+4RvGTJmaCpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=IuW5cBE8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TBx+0hhe;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966EE60A3808
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 14:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966EE60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=IuW5cBE8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TBx+0hhe
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id CBAA2EC02D5
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 09:46:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Sat, 05 Dec 2026 09:46:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796481989;
	 x=1796568389; bh=UHv6Bss0roQGXgpVQzYRHSyQzSwYBGjGPcSCrExgYt8=; b=
	IuW5cBE81bJZCl/NRTGE48fvN62C+1rrryXOWtRPSgJzLZrhN9fKt75LQWXKeaR9
	v2O19vyLJOpu6EKAhUL6pVBwhaK0pSXkQ2NX+5+sIlzWnKQRDXNnvL//NT+LwcCl
	w2uT29iaPxyTH1CDLircfAsloCEjEbzAlK4yo15iCDmpvQAbVn+y5V8dZfR5Xgb7
	/0whdJmmB6rixJzNZSPkaqM93uaecNNOlGoX8muQCOi1dl1BoleJmGIiTK25RDA2
	KkhMRS4MkU6ber/qXTLVg3QB0/vAhIjIy8LLkWBhyUD8FA9FpN5AX87CLmWwa/Gv
	ZkoIbxB48CXS5g+PKjI/Kg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796481989; x=
	1796568389; bh=UHv6Bss0roQGXgpVQzYRHSyQzSwYBGjGPcSCrExgYt8=; b=T
	Bx+0hhe8kgtxKSJTA4412tkZmFxPuIeiYENPNcVCUoWmM+LD8aDkGbiQECAbE3l6
	hWxZEg9wMlrikeLrchwVlx+HCfjMvFvb4e5KqlUxn+ndnhKiKNiqrMz8gQCZdezW
	k9wo6NwgTrZLhD+TRnfJvS+2CvZR2HuFh9UnqwoOQWX+Rahe/hOnRZu+XH5bAI4d
	1FZIKL9ixKAwRIeFJowrIjeFZUtuqSeYNnD1M0RNtFEUJMFMoc/K/w8dVdNrqYqK
	nfzdmw/caFcT3OyBqvHtiXanEmFyd7yUKD0tittUaWOGzhZEw4Ze6sDf65hS45wO
	eONtXarfWs1TC9St/40SQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796481989; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:DnskRFvip0PHP9tvZ5cUMqRDRWK7O1rnRvLxfMuwbx2ueaw
	g0S9A2C+OdJqOK0/qp0R59K2zafD/kBcIg5v9W/EkfOs9NZf5SmjaT7LVlpyMK+K
	t2/JkV9GBbEbHlsFJ7hqxodgN76B4z2GXzrjlKqCOSwDEdSFp3g3DrccQISm6yyA
	Xp53CXD17Q9QsFttymJzCKQmvv82y+0AeWT5xA5SGFVNz0LlgkGnPABUHJ+MiMrS
	6k4+mp3lVk66inkGGbDffQEjsrJeeMdFBUeNFyFWHPZzZofsXSAmuvA3GsC8EuF4
	Hlv/ZTduSeX3s1E7wht49x+x5/vl3ihpvlut1FA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:J/7FBoY3WSv6BkIQJ1IXX5PsMK1BhccW/CLmH77Cwn8=:xOG3zSDMDcLeQFUh1IhFu8Zusts5mC5uWxZE0xQE/i0=;
X-ME-Sender: <xms:xSMUax8QjJuRWMW6VfUzYtAohpOsQnSbKQ1bYpI_BGQhSvoEH5f53g>
    <xme:xSMUawrW4l6A82SYey6RrFiUQru_Y83eQ3p2xufQ-NfPsBnNPHfGPvtEj4dqdBrPR
    XbqSDSabMsDA14KG8yrmwoJtsIHNRDLz-nbUzQdhQ4eCRkk6GCazLrb>
X-ME-Received: <xmr:xSMUa-CUIj60KrBCBhEVJNEMkMf_nwB93OMi16HlRHDSetUj-uFIECr4qVZEUJbp33cqm5BC1nXrXfTmrwe9tAjMiPtnE7Y>
X-ME-Proxy-Cause: dmFkZTFqts+VoMpKpG9KWKgM9j0MwK1OEh0OKmXCcLHfKJm3OYxno3w9PgPGfgOnLQ0q6v
    OaHRd3NWz5gPhDfK3a+WbZek9OTqcSnZuU0Tm9IHxK0WNH79dHnB9pAvX/HajM4TTBme2q
    63ckyAmr+MzzyuJoEH89jEjK1h/9CVhxqyxDmODf98q3Cd+1AXOYRmH8oMT+buCAafM9d3
    8iNhtMO3O1vqO9qZOYuZ4ekpW44Zm9R8rorWWRP4+IdrvrkrLDvRm2vV6oGoh3spQfPfrg
    da8UugT/uoGS1Bl4z4A3FndQJUYwB2SDKa97myZkcwob+l1zCpYc8zMOGKVwxAa4uO+2iC
    XJ+bDIvAP8JVJUaTyBWxaZmdm0l0GoIZSBKCCQxYJmAQ596ju+9aTrwJ+sUCGDQle4yxgn
    mf0mNGFxTfFfALRintBV9Ot7yrBEE3YWdHGEegHX5YUiGgiXmLn9EvNqr/mZpDMSrQW4eh
    Ry9D0qAIVl8kNUF+Jh6k5YgDUcGnV3+MuGJ4ZbIJVYYY55wfCQ/+X+nVgwxn/L8qK/jLbX
    DmhvaKnYW79FSsGPvDimg0cxw8uA8cEQ6ZTT/YCzSu6rlX5WmWv5zaNbR6jW3Vc8BpT8+c
    LkZpGq47I7WY/eEPTy8leg7U0EFfqV2pFd6P3YI7ImWq7GS0pr3U0kiwcohw
X-ME-Proxy: <xmx:xSMUa6ynyAPFjYUjXa05cRRC9peO1_JT6F-D-wotYvL6pBjCBEkRjg>
    <xmx:xSMUaz3I54jTElzYTiyGFf8fs3uNV3lf-JLSlEsvFBHQ57b3nUXZ-g>
    <xmx:xSMUayx-gpXebe-tYgovJW2zZw2AV_Owd3TrYadfIzLW5GmIhazHEw>
    <xmx:xSMUayEVMKbOxeWdKFftLw9v4zel7cJgLhVOgef1hPOugOjT9Jekpw>
    <xmx:xSMUa3A-gexu59RbY728pxJjJZgTCPYJopQz-YdyZGlDI7FAWogdtUQp>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 09:46:29 -0500 (EST)
From: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Date: Sat, 05 Dec 2026 15:46:08 +0100
Subject: [PATCH v3 1/3] media: uapi: videodev2: Add 20-bit Bayer formats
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-v4l2-add-raw-pix-v3-1-675e105dda32@ragnatech.se>
References: <20261205-v4l2-add-raw-pix-v3-0-675e105dda32@ragnatech.se>
In-Reply-To: <20261205-v4l2-add-raw-pix-v3-0-675e105dda32@ragnatech.se>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8140;
 i=niklas.soderlund+renesas@ragnatech.se; h=from:subject:message-id;
 bh=xOG3zSDMDcLeQFUh1IhFu8Zusts5mC5uWxZE0xQE/i0=;
 b=owEBbQKS/ZANAwAKAQm0/3kE+U0kAcsmYgBrFCPA++B7K9SBPKS/FyZ9g1+7tD7wK8xvql4P3
 cPezCPUQxqJAjMEAAEKAB0WIQRwy9J0OLNPX3a0+3gJtP95BPlNJAUCaxQjwAAKCRAJtP95BPlN
 JIVpD/0fFyaUNQynp6DL+790cOdvCmlC6NkB1DvaLQmBRw6GCC/62jwzMfzq5PB+23U1/9b/30F
 DY693sMkvB6cXMjQojFlbWCKp0285o+rN1dOFwtq6SvsryXjAq+olaQLzr7YaKkND+EdcXrW5w1
 9gWTjnzMYIJSuwqM8cBtQ1zV8a694iseygsm5YzagtE3D0QQqc0LLB1Sd0cr/d60/7xoms7C1GY
 tmoYW+wa9VzTpCaDwGn6HcbXbmagi5jqMUrN95pv/UZAaUTaDt2FjcC9BC3c5+htY0ep23qn03e
 lNdSdFrXLxCcSmTWGZwf7TUDHY2r5VXcEwuqUF/stPf0H/fePmBq3laN70RpcXP+qpXnThMaXTE
 GuhNf7wM8Us3XLC4jGJKUEUBCsfFEB+9GrQ8bJ1a4iQPfuNN1uQdiMtlHtd0w9/JEb5JAxZDVyK
 HqY4XC8wNM3eohCF/y/8x7y8jFlHR022yWy5Ui9QMaExvodFg7mrPyyvDJkDjewYFcba/ckUUgM
 a56DeEbOjuT4ORDSZuS5CqytzmPCp5l1UZ0d62hVPU0c24r4CB4digSabEartnwlatlLPtHy+dL
 LzahcxFNWo6wqb758Pe3s6wUX/Cnm5Yl5H2LPGltlODIpJGc08T8+cy4o/8M9n7BZUTBPvRHEFX
 8/MxH8ZGQPAxnpg==
X-Developer-Key: i=niklas.soderlund+renesas@ragnatech.se; a=openpgp;
 fpr=9976695FE98693307BF360A2F1591ABD9588DA5F

Add 20-bit Bayer formats and documentation.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
* Changes since v2
- Extend documentation with unused bits.
- Add all permutations to v4l2_format_info()

* Changes since v1
- Use same table format example as for other Bayer formats.
- Add format to v4l2_format_info()
---
 .../userspace-api/media/v4l/pixfmt-bayer.rst       |   1 +
 .../userspace-api/media/v4l/pixfmt-srggb20.rst     | 103 +++++++++++++++++++++
 drivers/media/v4l2-core/v4l2-common.c              |   4 +
 drivers/media/v4l2-core/v4l2-ioctl.c               |   4 +
 include/uapi/linux/videodev2.h                     |   4 +
 5 files changed, 116 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst b/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst
index 8b4e413177f5..b93e66d6a27e 100644
--- a/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst
+++ b/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst
@@ -33,3 +33,4 @@ orders. See also `the Wikipedia article on Bayer filter
     pixfmt-srggb14
     pixfmt-srggb14p
     pixfmt-srggb16
+    pixfmt-srggb20
diff --git a/Documentation/userspace-api/media/v4l/pixfmt-srggb20.rst b/Documentation/userspace-api/media/v4l/pixfmt-srggb20.rst
new file mode 100644
index 000000000000..0edc97c0d73d
--- /dev/null
+++ b/Documentation/userspace-api/media/v4l/pixfmt-srggb20.rst
@@ -0,0 +1,103 @@
+.. SPDX-License-Identifier: GFDL-1.1-no-invariants-or-later
+.. c:namespace:: V4L
+
+.. _V4L2-PIX-FMT-SRGGB20:
+.. _v4l2-pix-fmt-sbggr20:
+.. _v4l2-pix-fmt-sgbrg20:
+.. _v4l2-pix-fmt-sgrbg20:
+
+***************************************************************************************************************************
+V4L2_PIX_FMT_SBGGR20 ('BG20'), V4L2_PIX_FMT_SGBRG20 ('GB20'), V4L2_PIX_FMT_SGRBG20 ('GR20'), V4L2_PIX_FMT_SRGGB20 ('RG20'),
+***************************************************************************************************************************
+
+
+====================
+20-bit Bayer formats
+====================
+
+
+Description
+===========
+
+These four pixel formats are raw sRGB / Bayer formats with 20 bits per sample.
+Each sample is stored in a 32-bit word, with 12 unused high bits filled with
+zeros. Each n-pixel row contains n/2 green samples and n/2 blue or red samples,
+with alternating red and blue rows. Bytes are stored in memory in little endian
+order. They are conventionally described as GRGR... BGBG..., RGRG... GBGB...,
+etc. Below is an example of a small V4L2_PIX_FMT_SBGGR20 image:
+
+**Byte Order.**
+Each cell is one byte, the 12 most significant bits in the high bytes are 0.
+
+.. flat-table::
+    :header-rows:  0
+    :stub-columns: 0
+
+    * - start + 0:
+      - B\ :sub:`00`
+      - B\ :sub:`00`
+      - B\ :sub:`00`
+      - B\ :sub:`00`
+      - G\ :sub:`01`
+      - G\ :sub:`01`
+      - G\ :sub:`01`
+      - G\ :sub:`01`
+      - B\ :sub:`02`
+      - B\ :sub:`02`
+      - B\ :sub:`02`
+      - B\ :sub:`02`
+      - G\ :sub:`03`
+      - G\ :sub:`03`
+      - G\ :sub:`03`
+      - G\ :sub:`03`
+    * - start + 16:
+      - G\ :sub:`10`
+      - G\ :sub:`10`
+      - G\ :sub:`10`
+      - G\ :sub:`10`
+      - R\ :sub:`11`
+      - R\ :sub:`11`
+      - R\ :sub:`11`
+      - R\ :sub:`11`
+      - G\ :sub:`12`
+      - G\ :sub:`12`
+      - G\ :sub:`12`
+      - G\ :sub:`12`
+      - R\ :sub:`13`
+      - R\ :sub:`13`
+      - R\ :sub:`13`
+      - R\ :sub:`13`
+    * - start + 32:
+      - B\ :sub:`20`
+      - B\ :sub:`20`
+      - B\ :sub:`20`
+      - B\ :sub:`20`
+      - G\ :sub:`21`
+      - G\ :sub:`21`
+      - G\ :sub:`21`
+      - G\ :sub:`21`
+      - B\ :sub:`22`
+      - B\ :sub:`22`
+      - B\ :sub:`22`
+      - B\ :sub:`22`
+      - G\ :sub:`23`
+      - G\ :sub:`23`
+      - G\ :sub:`23`
+      - G\ :sub:`23`
+    * - start + 48:
+      - G\ :sub:`30`
+      - G\ :sub:`30`
+      - G\ :sub:`30`
+      - G\ :sub:`30`
+      - R\ :sub:`31`
+      - R\ :sub:`31`
+      - R\ :sub:`31`
+      - R\ :sub:`31`
+      - G\ :sub:`32`
+      - G\ :sub:`32`
+      - G\ :sub:`32`
+      - G\ :sub:`32`
+      - R\ :sub:`33`
+      - R\ :sub:`33`
+      - R\ :sub:`33`
+      - R\ :sub:`33`
diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-core/v4l2-common.c
index 11ab684024c5..4850d22099c9 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -402,6 +402,10 @@ const struct v4l2_format_info *v4l2_format_info(u32 format)
 		{ .format = V4L2_PIX_FMT_SGBRG16,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 2, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 		{ .format = V4L2_PIX_FMT_SGRBG16,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 2, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 		{ .format = V4L2_PIX_FMT_SRGGB16,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 2, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SBGGR20,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SGBRG20,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SGRBG20,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SRGGB20,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 
 		/* Renesas Camera Data Receiver Unit formats, bayer order agnostic */
 		{ .format = V4L2_PIX_FMT_RAW_CRU10,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 8, 0, 0, 0 }, .bpp_div = { 6, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index b7d248ab7db2..6630ec764245 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1434,6 +1434,10 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 	case V4L2_PIX_FMT_SGBRG16:	descr = "16-bit Bayer GBGB/RGRG"; break;
 	case V4L2_PIX_FMT_SGRBG16:	descr = "16-bit Bayer GRGR/BGBG"; break;
 	case V4L2_PIX_FMT_SRGGB16:	descr = "16-bit Bayer RGRG/GBGB"; break;
+	case V4L2_PIX_FMT_SBGGR20:	descr = "20-bit Bayer BGBG/GRGR"; break;
+	case V4L2_PIX_FMT_SGBRG20:	descr = "20-bit Bayer GBGB/RGRG"; break;
+	case V4L2_PIX_FMT_SGRBG20:	descr = "20-bit Bayer GRGR/BGBG"; break;
+	case V4L2_PIX_FMT_SRGGB20:	descr = "20-bit Bayer RGRG/GBGB"; break;
 	case V4L2_PIX_FMT_RAW_CRU20:	descr = "14-bit Raw CRU Packed"; break;
 	case V4L2_PIX_FMT_SN9C20X_I420:	descr = "GSPCA SN9C20X I420"; break;
 	case V4L2_PIX_FMT_SPCA501:	descr = "GSPCA SPCA501"; break;
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 5373dba640fa..85a32dee4e21 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -744,6 +744,10 @@ struct v4l2_pix_format {
 #define V4L2_PIX_FMT_SGBRG16 v4l2_fourcc('G', 'B', '1', '6') /* 16  GBGB.. RGRG.. */
 #define V4L2_PIX_FMT_SGRBG16 v4l2_fourcc('G', 'R', '1', '6') /* 16  GRGR.. BGBG.. */
 #define V4L2_PIX_FMT_SRGGB16 v4l2_fourcc('R', 'G', '1', '6') /* 16  RGRG.. GBGB.. */
+#define V4L2_PIX_FMT_SBGGR20 v4l2_fourcc('B', 'G', '2', '0') /* 20  BGBG.. GRGR.. */
+#define V4L2_PIX_FMT_SGBRG20 v4l2_fourcc('G', 'B', '2', '0') /* 20  GBGB.. RGRG.. */
+#define V4L2_PIX_FMT_SGRBG20 v4l2_fourcc('G', 'R', '2', '0') /* 20  GRGR.. BGBG.. */
+#define V4L2_PIX_FMT_SRGGB20 v4l2_fourcc('R', 'G', '2', '0') /* 20  RGRG.. GBGB.. */
 
 /* HSV formats */
 #define V4L2_PIX_FMT_HSV24 v4l2_fourcc('H', 'S', 'V', '3')

-- 
2.56.1

