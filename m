Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437128;
	b=mbtqq+kEAeuYxrP0EcWLU5sBJcQ7ig4b2Mmmdak/wln8qutR98Y2MBRBhdvrl7A2uZQD
	 mnw2dKsHXPX8jmWpRvrbIzg4TyWrSOr8vu5qzyQ6sYpNRZQcWvKD8mxNWn2sbes/ACxOt
	 MwKwBQBgmdzMRJ+/ONsj7MDHF+Z8I3TFZoSZMxF5q0e5Zsa3nzYAexDFQedhtUSthv2R+
	 jeCnQr+dWXrCESNa+lH+Ccuzpxt4kujCQcaMertYjiVUzPum21Ae7ZO59OrFtJkqr7C6Y
	 g7AY9xVO9vLB8JpES+xnhnddGFFG15arEnGSY+BGK7470pRa67IwzYVNf9x7gfIN9Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437128;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=C6YD3svCIzxLhU4z4ll92DHM7CLkIXaimKdrFE5A69I=;
	b=avaVER7GyoGJULCNi86MckzMvlmJqjj3IORi4kANCvz7jw3PVugMEoB5vVwmX+gjeSBa
	 pmmglb1mhxmpkNi4BmV3ezhfMGDoQBL6HEYRDIS5Z/QBSFlIdoErE7wvyS6LclE4g4im9
	 cNkfYaN3ryZVGpln82ILDIcU/z1+Yog05LontCrpcY3LBErExkTYnNd/B5st7vrBWZ4Ug
	 GF5JNRFPtkKfgvdMuZlvvDfpgQ4++zoSqezvbdHteawMRF9AVgN/9h+iLEKl6LXIXcxcd
	 OB87GzKEdjgoZJ91jpePYMb6jF++rDmt3qFdNkaFHdxv/Q6fFFv7Nxvc9PDPs86LetQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=IN5zDDJW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FEd7YcQX;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20FA606A320
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 16:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20FA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=IN5zDDJW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FEd7YcQX
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 3E5681D00095
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:05:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 11:05:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1797437125; x=1797523525; bh=C6
	YD3svCIzxLhU4z4ll92DHM7CLkIXaimKdrFE5A69I=; b=IN5zDDJWhXFS91ok1C
	HQ2oDUBhz6f2HChRaXVTxLlgOpcQNUvQyGLD6/A3k15QISbUM8pITqWdNwUuQ6rz
	Qe6fRyvinJ63ciExS2UUNxM8FIgEgC2DdFe3ohNOcoeoKbBcAdRE/VxHkTNCABRq
	lkSMHzJu9bA4iNiHo54NOloptTGEh+vaXKXXCIEdF41J+BsQxA2s8aovn452jy3/
	/xQ5TQXvekZ8a1kl9HjFC9Egn2cI91TDoyqNDPX/aWn9Va5OaglJOEEu/De6qUyo
	kdNjme8FVMzZIFJZoLNvRjh8WB8ITXuXqh3SLyxTFWLWn3hlaILrmhw/U7Q4MNzh
	SdPg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797437125; x=1797523525; bh=C6YD3svCIzxLhU4z4ll92DHM7CLk
	IXaimKdrFE5A69I=; b=FEd7YcQX0jKHo6ZZPWuzrA/Isjwwx5mew4fk05DTqJcD
	6ifnsJ1kibZwtWdZdH7kYT+7DKTeHX48DDJNxdrsugIDvoDgSloRICMu0uwFxAs7
	K25glCOS/8ZQQyb/Flv+pQXA9pArH0P2ePRWEe01dFBo6SAWC1caPxa9773XCcMG
	XgZ4DyaXm2zeM9xGw6Pzs6v2ppD65nJAf/hd2lJELCNqYz5XJQOHCfqPtwvjUTEy
	YXxNFCDSv2aWTApbs7b7+fETYcxD6uM58P1e/bym97apos79CfjwlIIyskWNxdcW
	5xIlktI7uFKVH7E30b6U3Z/PBKfSBH8NpPWnsJtCtw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797437125; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:r2+mi9j91Fnj5IiQNeSIu0+AfpUv5Sp7a9Qk6VqDayzQALB
	Es0t1tK+NaGxeJrxOYoGPH+gfY4AlEOKe6d111NRXAbV3U8WMM7nt95OhKznhuUb
	3s4LaMoGGflYa3L9X8/dUORfTrzSL8TxqssTLDxmCGej9B0ch82WELqzNxOt6Gzl
	R7JDNpiDJIVe9VUVYByX+i28o+m5ZODhotvWLe1sfLsdXBjBmsac0mxLFfeW1lL5
	5S6GzI+ZQTJGVNj11aKaaCtdVDyQQSlG9+fUG3ma0GTwlRNaKgW7G+8JimhpMePv
	8hn+uJ0kHAxxVxIXTgV6yn1Fru5jsazdRDaCVfw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:D5rV/Vh84vjrazv+rm1CXTe1yljd3onk15Au5oz6NK0=:GHewK807cmexDPDMSxzS7RQMgC+5gwyclsy6pX/Keeg=;
X-ME-Sender: <xms:xbYia7FieI3tg7sFYHoVkkLwwpN51UaFhTXD1EPwYl1FzFi1tRdcyg>
    <xme:xbYia0uL-R7denYEX4R5v8SAo1EO1YGu3X8WlpllyVWXL63xIi6uSunBBmuz4pzlz
    77LZQ_tLRIKuPx4yaaIAwGJoGHdbuKlPg7LMjOP0KRDcUZhMJ5QHxCm>
X-ME-Received: <xmr:xbYiaxlCRRmgrSywsob2LhXzhE5Yfjp7D2isKw8kFZpbwX96jh5QetOWCW_EuXLPl0GmUksbCOKs4Y7nOlEUXrjKhxvcFGI>
X-ME-Proxy-Cause: dmFkZTGpIU77SyogbUJosGXVE8vjUKDA8TxTPe1R3gN1ubhB9KWGKQ17fIahEgtI9kPUt8
    9xDxGJERJ//Njg4GETJy10HBdMNd4Z4SBxCild9re/mYB+Ndv2roe8xZ/QNk3volt4i0FF
    JJLYiEnV3tGDIJ9FN/ofifvAlFnvTtYkU2ChE3fNWhcjTRCVT6aT3nxdMx6+nrLN3Y1oxe
    VC9PkWb+olFDl3DIMm8cvvJl5iHgY0AYQqE3MLIqT99/loBh5JPMCXXcX6EWkj+mrD6IEj
    SiGhXreGIElRj1L1Zz6fYItoNsmhMhwHVU5IQxu8Lx0PQhjQ9MVmF8jV0NQdTq/JTEbiJF
    GyqBzJVk562tJuqZyuLkWvp8rvExIuCK12r46amYnrb4PGKKcznVQN9ZFJtCX2yYyP8Rfo
    +bQXO0oq6hbav2M+qIbyrKyMMEIWgAecNa+0VBSOuLYBYaW/o9tyqR1VbJcnoRfm9PjX67
    fPuITHk8NXC5VCwvFhw9rq5fG9hifyWN/284kwJlRxQYSpFdaArzm93p9wnKeYWdt5I5rd
    4MH3LbaUJAwAt+c5QWE5/qzGqdDJItvkax0pcjpQJ6aRkutm6CnlFqtX3Bn+Vq7Hk5LufV
    pYRHOwZJfAQADfdtBaXpbnUI65ueBl+ZuoPAqM7uXPTSebIpf5ss0MqPbueA
X-ME-Proxy: <xmx:xbYia3OvICB1pEG8tCgiGVHY8Jd1texlC04wvY9XVVthouJoV69NGA>
    <xmx:xbYia9ylVjDUthQ9cjpSA_zLB3WJ2-xq6SqnVGz1MJ16DNt5l3reUQ>
    <xmx:xbYia8tqHziUEPbb6lD9spjj0EBTRYftxLVZpBsPcKzh5_1nn6zhIQ>
    <xmx:xbYia4bfoTCfMi6CkkmTmVy1Skhc_qBq78wB7HLCHuiRSFUS7u5lug>
    <xmx:xbYia_CO3mO8s1eR2XA903a3pW0me2XatWR3wc0xOmmLJ5XgBlZzraX3>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 11:05:24 -0500 (EST)
From: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Subject: [PATCH v3 0/4] media: rcar-isp: Add NV12M support and fix stride
Date: Wed, 16 Dec 2026 17:04:53 +0100
Message-Id: <20261216-v4l2-add-nv12-v3-0-cd8f71d9a192@ragnatech.se>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/13N3wrCIBTH8VcJrzP8N3Nd9R7RhdPjZoQLXVKMv
 Xu6iGCXX/idz5lRgughodNuRhGyT34MJfh+h8ygQw/Y29KIESYpoQ3O4s6wthaHTBlueaOsY52
 TokXl5hHB+dfqXa7fTs/uBmaqSF0MPk1jfK8PM627n91u7EwxwUIrceRSEd7Jc9R90BOY4ZAAV
 T6zP0Cp2AKsAJq7BoyzQtktsCzLBylTR+sAAQAA
X-Change-ID: 20261015-v4l2-add-nv12-9358df2bf649
To: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>, 
 Jai Luthra <jai.luthra+renesas@ideasonboard.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 =?utf-8?q?Barnab=C3=A1s_P=C5=91cze?= <barnabas.pocze+renesas@ideasonboard.com>, 
 Yusuke Goda <yusuke.goda.sx@renesas.com>, 
 Yuya Hamamachi <yuya.hamamachi.sx@renesas.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3034;
 i=niklas.soderlund+renesas@ragnatech.se; h=from:subject:message-id;
 bh=GHewK807cmexDPDMSxzS7RQMgC+5gwyclsy6pX/Keeg=;
 b=owEBbQKS/ZANAwAKAQm0/3kE+U0kAcsmYgBrIra+2VJ49jGj467+ORMu3NYMXasHqZ7C5jNXY
 yFct28trnmJAjMEAAEKAB0WIQRwy9J0OLNPX3a0+3gJtP95BPlNJAUCayK2vgAKCRAJtP95BPlN
 JKvWD/9prd0oRHguDnwP5FEaPYRexU2fT2xA/e0E+FhL29QM845SPpZc+G6cvjUGNHwEQ4L+s9n
 rHvQBH5TprDFNUCxYbRcqpv/bRUZRLm0wWB25GRivjfQNuFwZPPGO9kn6DKtSpN9/qleSI0gmF0
 pAVHk8CXyMVTQhZUknOMyNZv4oHD1eY6oiMwbj73KdkSHC4kMyNhIf5dTLS3elY15WWbRPZJcLq
 YAkUJhhA7Fo6Wva/wyrR7OVhT65L7alMqyW8kiXCI17AgAYrqKu99ox6YhdoXJQp8Aksyp0hj3d
 iAjvt8auMbXhMvNYJSk2fJRYyXjJcsfsUCgp8/QDo7noGsilR5z7ni/ZQc+BL506oHn31+xjnR+
 UHiC1tNlYyW1Oy3kOVRozNBI+NQWkxJD88fXFw3K6htvQsXRAZhrSu9BvYtrce2+PDw/7Y6QHWr
 JsSKBS2KO5SpOhXib4k5G7RmK8h1C/2edkdtbKx+I/kAWrUdkmWd48XQ16PnqTXJSUfQEGUbFiq
 GXoH2277CWEduBjU3iHGr9CziXJ0grfWJiuQhbLSBCpHaxhRDbrL3NQhWmAKuWt9nE7phms4hDr
 eUbQ71qxUG8E5r65mlUXpOVaHmSjb2tg8MF5hsMugEIrCi0oNGRhu2eFqiezl+xK0COo2Oh7s31
 9oW/v9SrZ0c/MBQ==
X-Developer-Key: i=niklas.soderlund+renesas@ragnatech.se; a=openpgp;
 fpr=9976695FE98693307BF360A2F1591ABD9588DA5F

Hello,

The main part of this series aims to add NV12M output format support and 
there is a small drive-by fix to honor the image stride from input 
images in patch 1/4.

Patch 2/4 address a confusion around how much data was needed to flush 
out all pixels to the output buffer. Later versions of the datasheet 
makes it use clear and how it relates to image strides.

Patch 3/4 is a quality of life fix where the current driver looks at the 
pixelformat to figure out how many planes are used. As it only supports 
RGB (1 plane) and NV16M (2 plane) this worked, but before adding NV12M 
(2 plane) look at the correct field so we don't have to maintain a list 
of pixelformats that have two planes ourself.

Finally patch 4/4 adds NV12M support.

For readers comparing the DMA configuration with the datasheet this
driver takes the CbCr data from even lines, compared to odd lines in the
datasheet example. The reason for this is that if odd lines are used the
first even line adds half a NV12 line of padding at the start of the
CbCr plane. To counter this the CbCr plane would need a padding line at
the start of the plane which is not supported, or we would need to set
the plane start address half a line before the buffer actually starts
and potentially corrupt memory as we write blank bytes outside our
buffer.

Tested on V4H SparrowHawk without any regressions and the output frames 
looks good.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
Changes in v3:
- See each patch.
- Link to v2: https://patch.msgid.link/20261114-v4l2-add-nv12-v2-0-a3f5ecfd48d6@ragnatech.se

Changes in v2:
- See each patch.
- Link to v1: https://patch.msgid.link/20261019-v4l2-add-nv12-v1-0-4a84736803b6@ragnatech.se

To: Niklas Söderlund <niklas.soderlund@ragnatech.se>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Geert Uytterhoeven <geert+renesas@glider.be>
To: Magnus Damm <magnus.damm@gmail.com>
To: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Barnabás Pőcze <barnabas.pocze+renesas@ideasonboard.com>
Cc: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
Cc: linux-media@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Niklas Söderlund (3):
      media: rcar-isp: ispcore: Update image data flush settings
      media: rcar-isp: ispcore: Look at number of planes when programming
      media: rcar-isp: ispcore: Add NV12M support

Yuya Hamamachi (1):
      media: rcar-isp: ispcore: Honour requested bytesperline on RAW input

 drivers/media/platform/renesas/rcar-isp/core-io.c | 62 ++++++++++++++++++++---
 drivers/media/platform/renesas/rcar-isp/core.c    | 45 ++++++++++++++--
 2 files changed, 98 insertions(+), 9 deletions(-)
---
base-commit: cd17123fd198f7af5395cdbcd698dbaa7c492de2
change-id: 20261015-v4l2-add-nv12-9358df2bf649

Best regards,
--  
Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>

