Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437133;
	b=MwvyoRlhl9dgk1PQtNLz8V3RVNJd1Vd16HswI+QJJ6pOagrGp+rxbNZ612dnxXgqiYRC
	 dm3ySgmzeJ8FSmfe9hQwrICmVd7kxpM9SFQAxk3772dmCT5KIjAJmGsbJyiwqniN1pJQh
	 X3C708aZwu90ABT5MIzp3JaN0d1Jq1DNsD56jcTkUkIG4YHrA8kEU3ATE0W3xYFeNZKRN
	 a/Giq9/7cnfYDdLlZRHkZy/cIxrJonmS14adwgl8sCeg0+hErdAXt1o4Wr1zcZel3nuPb
	 oWXd2BHghhY7/xu15U7ngnEImIY4Je2UHGhV80Mx2u+mPpIgkNMDOiYj+VeLJrZc0Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437133;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HNaa9CUL64sJFsRaROOuqZCdlC/2f0IPsWOwWE9INhU=;
	b=JcFTqeuPR7ffMIuVme/2EJK1nDCPBtzWf+L6jANeVCaEeiasZMyNN3sZgK4+7TnmGJHq
	 CFa8dU55atzxtd6dyAaIS+tRm5LEyIIN/mU8feh6hqbS8M0Z/+wnNXiDcM7cEPgQUrM4v
	 oXk4QFdGap8HpAhmmwp04BvcYzcRjfEeV1O/n9nZcbc8cwM/F04Buazd6oBptmxiVwNax
	 FS6CgGsDLJoCmg4j2GsSpclUWRJQGxbhRdJ1AFNW3WInAzqoMcNYp4y1DnwtUemqLiS6h
	 YionrTfl7f4eVBrKZ0qOvkg8lT48AJpirkKe1jisrcJlvhceVyAhHpuyzhXXH2WOcEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b="PFB/fWPH";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FN5kKQUi;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFA4606A321
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 16:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFFA4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=PFB/fWPH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FN5kKQUi
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 2F11E1D00132
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:05:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 11:05:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797437131;
	 x=1797523531; bh=HNaa9CUL64sJFsRaROOuqZCdlC/2f0IPsWOwWE9INhU=; b=
	PFB/fWPH/pIcKtHwDVg53E38QhgMvomvcs+8nbcoDqGdcYn2FPS8G0VotbkgmuV4
	Tz+F5WE87z0PtYIdQytjT88wtkmGIjVrZNEwnsu/t/jXRVP6HZkBeBEGTMaX2Mob
	dB/nl5oprb7NooOA/iiKB7VdVgDwyR2Ci5Pk+eY/8kumcpmXFpngpg0kyaNBXk+l
	pAcejiH4QgwO/WFB7fXMHhMMS2anZsocXY4Mwn4QqBSiQpBXwUsuUJKNZ05+yxKV
	Qn9dpKElYAlZE8X3+DnZhzO3du+gpCENdDkbYIR6WV7zm3QxK8+blqjxKn9hlXsk
	rSrblcXC7Agr2dLioluVLg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797437131; x=
	1797523531; bh=HNaa9CUL64sJFsRaROOuqZCdlC/2f0IPsWOwWE9INhU=; b=F
	N5kKQUiYyCW6sNs2OTP/1jXRe2SEnpsk6Plsoh2yDcnkdLTfXwJ2xaXsOMvIcpVu
	4VpmPfxLTxiOLTiMBUEt3yNJ9U+Fb4U7c0gs3berqa/+fyfsoimnsk+I1smwboG4
	xrW8aTUGeJTkAHQzEL12ImHwNLzG3CBZbwYllDt+mqfMrYs3y2b89kZa0A86QbrL
	h0+WiHE+wEX4xMmpqy3+ltlaxTLxu1n4UsPhKlipKyPW49s0+YqaeVcBVX2h1ieT
	zsniak0fH/qTI4ls7Yc4ZPowWtDvqWioHKpHuyAKl4vKtkH8XnK2UAlu/1eTVyhX
	WgrBl8+ehzV8rJm9dtZeg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797437131; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:BE5d+1hwG7gbPVeZC+uRYI6Is0WCO5W5GLf075i21H3IMv0
	mZwmKJve4TGyD0Mx9fQi+78phtK8i198wctN+kO4lc9676PmaUaq7f2t/sYFJs4s
	NYu0Ii18Yy1cckKPiMhOoutIYbTKEyYszngLYZC07cALheKIagekXeK6QZTdmtjx
	OTlH6ktWjlcqArbzzCtY4wc2kv3DZ6OO679zKPw6r3pgDIX2cagWnF+ubSzZVUak
	YZ532pwDZPFelY2IxXi6TPzb+tMVXO1NmgNPE/rFtgngpkxHyXoLTq86GsMeNbyq
	G1R5Eegs6jab/4/86u4XJlfFO/NpnE+ViJi567w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BLAAhvJ8e8KfTTkvpeWcZBs86MQzV167fxT4vRnI1Z0=:8gMXelPST3G3F1N9F9O6hsrc2Vuxyyfv7BsoBsrSPHM=;
X-ME-Sender: <xms:yrYia1ECKN8AWCTIvz9eB6GrGc7tMNVGNa7rOuA-LgqVi62VRigKrg>
    <xme:yrYia2tCqpcwGWSbJy3-KscofqKrnKXphO0i0jWucvE6bg5YYQ4piz19v_wYcS564
    NZJZ00UN-rfFY9ZjCVSHQL7hK8Q-jWfYeGTfwz3w2aOiwwhoQ4wSWQ>
X-ME-Received: <xmr:yrYia7n6idLs4Zb7dAz48CaXdl11uFg4vqPVHY9LVwf1vhPIrkwCt-3OBDl28KUtRxHsb5dvmw1xo2p4YI57dWcbt6zlyC0>
X-ME-Proxy-Cause: dmFkZTEa2AjA5A46m54Nk7k7lerhYe8IAekwkRhDW7KEqXuVX7/qSVBieWJKqV40U0CaWo
    ZPGU1sdndmhClKbat2kTgqLqvXkWTuPam5YO5Bxncg8pVD+Ifh9SAkJfpOOpaQg9MZ0TtL
    /qiPGR0j8QunY8HDe9aZfZfzerikiCVzXvUVs0JOiLURcvDj1b6c6tG0Olzx/3L5Z1j5YT
    vGXQThGUinsav9LGhASP9iAOx0MEe1qsNz5XZ4H/MnVnYT4TT6SqQty3UY2o2M0TuHTZVL
    5JfWy/0v4EDXVgyPSnF5HPbozAvUcrfyv/lWUjD+zeXxIz8Dv1eU7BPXGnBZOMzFXIRXPV
    bEckGSqz+zyi/WCwi5YPow7FZHXjuEKlf12MHuWIV1hTk4Vg+bu0nsuHvNgUAbYN7u67L8
    fbANJRIaQR+Pm7WS7WEXHVyFmk7Lvs/NyEabU6YnIXV0BLeKXIEMBMBHqURrVz1WCyzjuj
    L6ZbU/vr2BzGubvRGnBfwUUfUeFb8KuJ1pVRJ4EYzH79cFTElvDV5tFVcE9PXNRneujjKq
    ICG6/BC+CzXT+b/dudEC2nSOQpZSdzBr4gWyhIOxaTHa+UK9K0YMphdSEn6/XZn3MDc9WY
    q2KmlljVXXKIAKWG6qKzsGN+Au8OLgyXY8cVcF4jCkyNHmmkXUwDiugZ6nOg
X-ME-Proxy: <xmx:yrYia5MLw7MrM73G6jPSrKhpedm7JehWm1qJy6R6zLiYQJSD1uPLNQ>
    <xmx:yrYia3yfvJi89oKvSg-Y4jBbJNdjSk_d4dQI7vKy0n1gUzC8ZE9vkw>
    <xmx:yrYia-tzUClwmJ1p3qVGWEyF9V4-8cS2QkCxCtKVkbZJ8_GATqx39A>
    <xmx:yrYiayaCNRoSkSAWqNciU8J-ea_OVxuV3G2AkCd0d0m4-urD612a8g>
    <xmx:y7Yia5CWFij7kMhwg3b3_omuFQ2Z7P067lVWdN6Tsq7NEudiK2tU0Y0n>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 11:05:29 -0500 (EST)
From: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Date: Wed, 16 Dec 2026 17:04:54 +0100
Subject: [PATCH v3 1/4] media: rcar-isp: ispcore: Honour requested
 bytesperline on RAW input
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
Message-Id: <20261216-v4l2-add-nv12-v3-1-cd8f71d9a192@ragnatech.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2571;
 i=niklas.soderlund+renesas@ragnatech.se; h=from:subject:message-id;
 bh=Tw2V5J/+LU+HbQ5UjvljBAz3JR2q0V6Gv+UWf4XtDHU=;
 b=owEBbQKS/ZANAwAKAQm0/3kE+U0kAcsmYgBrIrbCemepLi8uEhbIK47PCBQO1Rpv4zEkH7BwX
 hehIOWvnKSJAjMEAAEKAB0WIQRwy9J0OLNPX3a0+3gJtP95BPlNJAUCayK2wgAKCRAJtP95BPlN
 JOtgD/4wpsVwDndvgFqMMHAdGZTt0TIMfcg5D7Tpgq8p/2aRKk5UcofUvaI37zA7RmFHk2xuDS0
 onikoPPrxlY5//BxMFRtW0Nx5/yZU0Z1Qx60vb1+xh13bSFdxMQ2/jwke7lrf3cRm4kwLdnKDBs
 Fbvvy5G6JsnDyp1/kDFSeMxsp1zrd17ebz1mjgM0s6jP3ZdmoMavdkgk501g6obcjBFBgAuagnl
 gIEOi2APboSrRe+u+/8qbQ/v8Dmu9epjmtvC9gprXQlDmISGFYHVq8AoOmePByH1qny4dc/i4Tx
 9BJhJudzEyetAFAKOW686BR+T1AXkFRasRwISfWidGHUBWV0o0OM9lc1L1jU1nOxMj7uK7h4plW
 uSU0ope6zneZTHHD/quhU/nr7ZCP4H0u18EW0k7vBJSVe9cKlygroZ/+pdS7UErXU/M6Z+orCMS
 hhNBzSx+5CJ4ZJPNS6zDibmqUykTdAtY7KwRd4KRQM6bH+wOzDJTze3JSAYg2x27oLxKqrKGGuy
 nzbC8//ad/UhFEMk4VaY1N4EH6EtSi4woaAUwrh1kU2pvnyUHTwtGgWyrrEUlmny41PujS7uzso
 yk1N6mTabNa7s3bFmBTMSMMzFz4QS+soVaSC7XnQlYi5iPF4HyUJl7d0f4viyYn7KXhoigcGguh
 xwsZayiwhBTtCGg==
X-Developer-Key: i=niklas.soderlund+renesas@ragnatech.se; a=openpgp;
 fpr=9976695FE98693307BF360A2F1591ABD9588DA5F

From: Yuya Hamamachi <yuya.hamamachi.sx@renesas.com>

The RAW input video device always overwrote the bytesperline requested
by userspace with width * bpp. The input buffers are however shared with
the VIN, which may use a larger line stride (for example 3296 instead of
3280 bytes for a 1640 pixel wide 10 bit image). The dmabuf exported by
the ISP was then smaller than the VIN buffer size, and queueing it to
the VIN failed with -EINVAL:

  __prepare_dmabuf: invalid dmabuf length 4042752 for plane 0,
  minimum length 4060672

Use the requested bytesperline if it is larger than the minimum.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Signed-off-by: Yuya Hamamachi <yuya.hamamachi.sx@renesas.com>
[Niklas: Use clamp(..) instead of if statements]
Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
* Changes since v1
- Added fixes tag.

* Changes since v1
- Use clamp() instead of max(min()).
- Upper limit at SZ_64K - 1, not SZ_64K.
---
 drivers/media/platform/renesas/rcar-isp/core-io.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index b60b91f43d42..cc538e984aa1 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -5,6 +5,8 @@
  * Copyright (C) 2026 Ragnatech AB
  */
 
+#include <linux/sizes.h>
+
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-event.h>
 #include <media/v4l2-ioctl.h>
@@ -335,6 +337,7 @@ static void risp_io_input_try_format(struct rcar_isp_core_io *io,
 				     struct v4l2_pix_format_mplane *pix)
 {
 	unsigned int bpp = 0;
+	unsigned int bpl;
 
 	v4l_bound_align_image(&pix->width, RISP_MIN_WIDTH, RISP_MAX_WIDTH, RISP_SIZE_ALIGNMENT,
 			      &pix->height, RISP_MIN_HEIGHT, RISP_MAX_HEIGHT, RISP_SIZE_ALIGNMENT,
@@ -352,11 +355,17 @@ static void risp_io_input_try_format(struct rcar_isp_core_io *io,
 		bpp = risp_io_input_formats[0].bpp;
 	}
 
+	/*
+	 * Honour the line stride requested by userspace, the buffers are
+	 * shared with the VIN which may use a larger stride than the minimum.
+	 */
+	bpl = clamp(pix->plane_fmt[0].bytesperline, pix->width * bpp, SZ_64K - 1);
+
 	pix->field = V4L2_FIELD_NONE;
 	pix->colorspace = V4L2_COLORSPACE_RAW;
 
 	pix->num_planes = 1;
-	pix->plane_fmt[0].bytesperline = pix->width * bpp;
+	pix->plane_fmt[0].bytesperline = bpl;
 	pix->plane_fmt[0].sizeimage = pix->plane_fmt[0].bytesperline * pix->height;
 }
 

-- 
2.56.1

