Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437138;
	b=MrLL2f+06duJg/BehsMTJXNg0F7c8ZfIPud5pJExYWlI6ffgPRE95O/D7S+9DSUx3D2T
	 Swc9oNLCGQnRIk6zHueyZWOfLTc6zC0WoV6UblC9XF5E+/KLddT/BNM+o5QefmSp36/+s
	 /opRRoVBAg2OmarZpwfV6wtEJss8ye0Ehe6+5H4QCFTmvQ2jMcwejiGnuCemKLcSQ3HzW
	 NDbofnD0CnvgOqDKrq3Jl9VVCJJ29tWxJ9yvlchH5UBiMkUT8dO6OfFFv8TsWn2sFuU2V
	 4ePfiZemWFLLOrgAWJGrOB4KjqCxOQ/nKxBWye3CsA3okELYe8boK9IwHEzn0NUG4/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437138;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QYwCW+mmQux0PKOxoa12Nlt9eRl3sFfznkpBRoqd2Dw=;
	b=Vr2tzM0x2XYsBUgWMLV9WCCE3Ubz3Buy+yVOtFvXc+JUSXi3Zj0pmc/trOwzuVlPMCCj
	 lwCGoZmsGO6my2VjmKcgBqOYDPPvbfoege16+xfQBMTLMRBtCR5NcEm2AoWHx+IRMeBUp
	 BWHM7YKmer9ShHI5PE+KM9/1hp2tk/d6WxmE2dVXDBm1EiSROKBGTk4auhzezdYQUg25y
	 lFmaEG7OsYPERd4LQDlwDbSEQKwFwZ51P48ZkSjgNd4XOGTsZZqTEP0LXX4FgTXBhEqBN
	 sN0xaOyOzgzjWdKM9clHO8QT9opDG2B7E2SEg1DFEqMjwUoEhE27RVGXKo8fqBnqpnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=st0ckSNQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0yfxkXUl;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9511606A322
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 16:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9511606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=st0ckSNQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0yfxkXUl
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DCDC37A015E
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:05:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 11:05:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797437135;
	 x=1797523535; bh=QYwCW+mmQux0PKOxoa12Nlt9eRl3sFfznkpBRoqd2Dw=; b=
	st0ckSNQE8CMUFBKDLtoAL9cQwU3McOi9wrEJ4eaY5O4f9iwBNsJ+xI9Uf9Cu2dX
	n+c4NBlEKe1UTmlGXeBPOu0WwFmL0kqMSUtJKJDmJjgCDKsAoBw1h+Zgel13DfB6
	wF09S3LO3xkY338aEedUjYsofzbJ02xIP0BGwP2ecesU/z5P/cwZxpkjKGP3jgJ2
	bkes7vs/OIgLmqZb2evcuY/Nurl+3Yj+nBvOUpehMSTrlTSuydsI5aEhuJr20M13
	GWLdL8uZA0OdWWkjSu1bKgCGU1J6jdE54jM3ZF1QyCpNq6zo0ae8z2rAtKJkl2c5
	ezdM9qIufevmvY6+jeEpQg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797437135; x=
	1797523535; bh=QYwCW+mmQux0PKOxoa12Nlt9eRl3sFfznkpBRoqd2Dw=; b=0
	yfxkXUlw5EbrC9AST5qDkPv+k+pfy0aYe0hxfPOOQHRlWc/nexQ/2BvgPBC8zN9m
	ApvjtMZdMY7/alkH6CIbi2FBfYlLkbG+UhiQjaSMpz95gAvc2Oyw57MQ2B5qv8h9
	3vD7IjMkp+++9y8Lvu2UTV9b5eV9/Du7TbjJPCc65lS1edMu/kiXSgQjI/iy9w16
	1EhtXyaJihA4iS3NigfWXOHVuNIWKz3FHA5nNTPuJGYc+grWnd4GWgCRd8RPAFjB
	8w21fsMdAlHYCNbOn+z8lTE4pRx1zlo/j0tA4eIlvV7tTTp9mdn7svLHpafi7+vP
	5PR3qKQHC79IpyCARzerg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797437135; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:gJC86LwA6a0rwXENcehNXcv+J/7pq1/jucfEpliEeDK2wLG
	PSS5X/i4JhfCdxCKV2E9AWeZrxSXahfPTlMg67n2yFx6kS8rAmj9aJjot3rqTGMO
	RIyJUlAjbm6JTceT04SeFBNq7HtWeAORo0JWObzhMQGqMoncvadZs2BposwJPd0h
	bhrXjlgwWbN0h5Kr8ytycbTRkvoPWL9T6ueyWDiokjZzVAGaHaT/XFDnudKXXhjK
	d7IqK7tgT7+L09cVbl0VtGxz1nHgRUBoyu0XERumS1xthS/eN97QLnYbd4VwDMOZ
	BELf/ebEPVEa5gHphGTZq2Kql/8S+YkFFGyLSZQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7v20y+83vo3BCXbVe6rAVQyqxZYQQfmGzVnBW09oQ4s=:kdWGAoHTvNvw8alWMtfMXdk+Qzj9oYh6HqCEPFqWuwo=;
X-ME-Sender: <xms:z7Yia1uvNbsyEydk1UXTcPsuQg4ZRQdNHvcE6Mi8gPZBtghcEGLGrQ>
    <xme:z7Yia63rK8SV3HzJ2Ow-NyK-8kvt9pToSx0MnxpReeKyPqSKmN8vtk2toI3nkribi
    Wv2uPBQl8vlfurR_6PkOJIteNcU20UdmJP1lsXuFtf71gOGzyum73A>
X-ME-Received: <xmr:z7Yia9NXqIhl7DPV9UWlsJjBsu6mhsXv70MlW0L7VgMrF0C10QkbKnJQw30pOwhswwkcVWpRV1XTeJh0LpAwOxL-24uur3I>
X-ME-Proxy-Cause: dmFkZTEa2AjA5A46m54Nk7k7lerhYe8IAekwkRhDW7KEqXuVX7/qSVBieWJKqV40U0CaWo
    ZPGU1sdndmhClKbat2kTgqLqvXkWTuPam5YO5Bxncg8pVD+Ifh9SAkJfpOOpaQg9MZ0TtL
    /qiPGR0j8QunY8HDe9aZfZfzerikiCVzXvUVs0JOiLURcvDj1b6c6tG0Olzx/3L5Z1j5YT
    vGXQThGUinsav9LGhASP9iAOx0MEe1qsNz5XZ4H/MnVnYT4TT6SqQty3UY2o2M0TuHTZVL
    5JfWy/0v4EDXVgyPSnF5HPbozAvUcrfyv/lWUjD+zeXxIz8Dv1eU7BPXGnBZOMzFXIRXVZ
    t9KED+dhBgDAyQ1tPluI/i1qm4Ng9D/EOMiuEJf6i2n5R26XjfH05kyYcFLqpxhmn2vGIY
    73QwHYMi71xKwbVLE6QfJueFa0VwTUdKS1DZKuxeGVM3QorudPDZjb1STE//HAV54FvgUZ
    Y5boQtzjFkkpr4dLWghNJwt178tm1XG4ybUMMAQO/1ZgrjXoGgzsODIYRBasOU3kyT7Fmh
    6KpGVOA1bm1EwEyUfGqtoRHcKF1kFAHO0unHWFsNtrLLOcLJRvO8yu5FuaGOQoIKQ/f4/H
    Fb712rRtAf6iZ6raXgwkNt9B13CFmGrg4tF2pTiabdHcMasHEK43Wlkr/Kig
X-ME-Proxy: <xmx:z7Yia6ULTuafDFfcE4xg-G_OTRM0pp91rqGXYlOVS3XvYUPP68sErA>
    <xmx:z7YiaybTk6yaIH2KXyKcjFC_eA7Vkpi8t-KssZ0EVBpwWvhBC75yrA>
    <xmx:z7Yia00vFAEy3bKqDn2hsseM49UQ8P_VspX88N_OBZt0AdR2HfjlmA>
    <xmx:z7Yia-BWPo0mECS_-YS1V3C7eVGFGDyfxs3peAXyBvH3yqbKXhAtag>
    <xmx:z7YiaxrOWmKx_cqfJfG-4w9TC2cJNUl2YmvOB-9Uarxq-GiidCrhXdHb>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 11:05:34 -0500 (EST)
From: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Date: Wed, 16 Dec 2026 17:04:55 +0100
Subject: [PATCH v3 2/4] media: rcar-isp: ispcore: Update image data flush
 settings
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
Message-Id: <20261216-v4l2-add-nv12-v3-2-cd8f71d9a192@ragnatech.se>
References: <20261216-v4l2-add-nv12-v3-0-cd8f71d9a192@ragnatech.se>
In-Reply-To: <20261216-v4l2-add-nv12-v3-0-cd8f71d9a192@ragnatech.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3501;
 i=niklas.soderlund+renesas@ragnatech.se; h=from:subject:message-id;
 bh=kdWGAoHTvNvw8alWMtfMXdk+Qzj9oYh6HqCEPFqWuwo=;
 b=owEBbQKS/ZANAwAKAQm0/3kE+U0kAcsmYgBrIrbCif5/WkgCOseHiJFN/4U/4Uqck2cXsU4jn
 8L+r0en51OJAjMEAAEKAB0WIQRwy9J0OLNPX3a0+3gJtP95BPlNJAUCayK2wgAKCRAJtP95BPlN
 JCydD/0ZmDD39xr8x7aeLpIwAf8IRTL1QU74I5AwRcVtxOdNBzIrB0grd9tJtW5MQcff84THNNY
 K0sxkiDs1lJ6pkGpKo3nZqTzrp1rkqG+11PWtdScFRaOerMl/85Ff17pCU9vtyaODh1+/05hi8K
 ZPSM7Mc+rCC8GrPwnS75z4QYJa08MwhVcasDyZbmj3lDi2du8WGHJ5lby8RTu8H0lsLU9zI3l1n
 TokyPsN4FVRByz2r/7sF2UKAyVQNeUfpKYasK+FtRVUF+dFkZBsbcWaarITOsL7bo57Sz8VuIdQ
 VIEAIuokC+ayJv0X0UVrWFPMTUpkOGbBLEBysobi7q3547tXe12y74dJ3392lR2ZTHUhSJoECIw
 DwAUxDS6pXQIPd9uDh+LEEQEMjFpLFjO7+d4iSVQergUGjpIdRrnUfOJ8DaD9N0cvh8YFwWzB3l
 TFM2CPNT9UUD2ZK0gfEPVTa06+hNwYovB2BhHX1U1+sXoXhyUIbY/MJjZxuNJMv9MdINmRwmGqV
 3nqo5s+vjjdSUV8nF8LeqE/wKPwIRJSiArdUTRQL+j/RQUXdqpNwXBKlAUpPkpWwncgP2lI7tXX
 MbKp/bGp0r4Sec9cLvYkmg7r2J5aD85DOW/pCpO5wNQIbvoTLggZPvfCzYYWVTrifAjZoVa3qnd
 ecy2a8DQrTMugYg==
X-Developer-Key: i=niklas.soderlund+renesas@ragnatech.se; a=openpgp;
 fpr=9976695FE98693307BF360A2F1591ABD9588DA5F

Later versions of the datasheet have an updated chapter on how the image
out flush settings works. The unit is in pixels, not bytes as fist
understood. And there must be space in the output buffer to write the
flush bytes too.

Extend each plane with two extra lines to make room for the flush out
write and use the correct unit (pixels) for the flush out setting.

The exact flush out padding is not exactly two lines but defined as,

  FLUSH[pixels] = ALIGN(WIDTH[pixels], 256)

  PADDING[bytes] = ALIGN(BPP[bytes] * WIDTH[pixels], 256) - BPP[bytes] * WIDTH[pixels] + BPP[bytes] * FLUSH[pixels]

To keep it simple add two lines.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
* Changes since v2
- Extend only sizeimage instead of bytesperline to not waste space by
  extrema padding, which is only really needed on the last line of each
  plane,

* Changes since v1
- Fix spelling of capture.
---
 drivers/media/platform/renesas/rcar-isp/core-io.c | 12 ++++++++----
 drivers/media/platform/renesas/rcar-isp/core.c    |  2 +-
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index cc538e984aa1..b476968c873f 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -728,7 +728,8 @@ static const struct v4l2_pix_format_mplane risp_io_capture_default_format = {
 	.plane_fmt = {
 		[0] = {
 			.bytesperline = ALIGN(1920 * 4, 256),
-			.sizeimage = ALIGN(1920 * 4, 256) * 1080,
+			/* Add two lines for flush out */
+			.sizeimage = ALIGN(1920 * 4, 256) * 1082,
 		},
 	},
 };
@@ -750,16 +751,19 @@ static void risp_io_capture_try_format(struct rcar_isp_core_io *io,
 		pix->quantization = V4L2_QUANTIZATION_LIM_RANGE;
 		pix->num_planes = 2;
 		pix->plane_fmt[0].bytesperline = ALIGN(pix->width, 256);
-		pix->plane_fmt[0].sizeimage = pix->plane_fmt[0].bytesperline * pix->height;
+		/* Add two lines for flush out */
+		pix->plane_fmt[0].sizeimage = pix->plane_fmt[0].bytesperline * (pix->height + 2);
 		pix->plane_fmt[1].bytesperline = ALIGN(pix->width, 256);
-		pix->plane_fmt[1].sizeimage = pix->plane_fmt[1].bytesperline * pix->height;
+		/* Add two lines for flush out */
+		pix->plane_fmt[1].sizeimage = pix->plane_fmt[1].bytesperline * (pix->height + 2);
 		break;
 	default:
 		pix->pixelformat = V4L2_PIX_FMT_XBGR32;
 		pix->quantization = V4L2_QUANTIZATION_FULL_RANGE;
 		pix->num_planes = 1;
 		pix->plane_fmt[0].bytesperline = ALIGN(pix->width * 4, 256);
-		pix->plane_fmt[0].sizeimage = pix->plane_fmt[0].bytesperline * pix->height;
+		/* Add two lines for flush out */
+		pix->plane_fmt[0].sizeimage = pix->plane_fmt[0].bytesperline * (pix->height + 2);
 		break;
 	}
 }
diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
index 586a5adbedfa..8908496c734e 100644
--- a/drivers/media/platform/renesas/rcar-isp/core.c
+++ b/drivers/media/platform/renesas/rcar-isp/core.c
@@ -398,7 +398,7 @@ static int risp_core_config_output(struct rcar_isp_core *core,
 
 	/* Set image out flush EOF. */
 	risp_core_write(core, ISPCORE_DMA_IMAGE_FLUSH_OUT_REG(index),
-			pix->plane_fmt[0].bytesperline <<
+			ALIGN(pix->width, 256) <<
 			ISPCORE_DMA_IMAGE_FLUSH_OUT_PADDING_PIXEL_EOF_SHIFT);
 
 	/* Enable DMA and set burst length. */

-- 
2.56.1

