Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437142;
	b=seZAIbmwgfAaOfJ4OPXXrFK7gLUnyVCbjyllVP3LXQS9ED34NqSWHGCIVshTkWDeQzM/
	 AaL3ODGBnPYFKEx4LKAQN8fnc31Zypcx8+bVTYTmJQ2XfTSCqcvhZWup1Y9eY2CxQlj66
	 vtCh/FrU88ldKOoYNlgs+gi5lWfZSaOCQGOK6zvoalKoC34En1Tjf2KYu6VMhprdAG6wF
	 deDKBtbP+Yq24+3tD+tSlM+9UPSzB0Pg9Pa2DPgej4sZFpH18WAX0UTHQgu1hnUwfbKxy
	 qNxOdH/9/Ds6zGyTebrjmELEO+XJFy8Ax9UsjISlYX7dh5JrNOi+DZqIwYFXUA+8Cqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437142;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XzBzMz5sdPfuU9mSSOl0g4knuwgtdkvB8zywUyKDX1Q=;
	b=nGdWhWJzno3AXhoSFtoPJ3rLM6Bk+un8paegNChJ9Dra5V67MgMeZDGQTSFRXmy52OMI
	 I9/ANK9vLB/Cjlc3Ru8Wt2jc2gWI8AwUTq9bLb39Lz9JiMfnOBvxPYhPzIEyOBtRlGfYd
	 yPjzQsd5Z7WQhDDiK04b9jtcbtmwO+p79FX/7uYzx7DpATJjQmGhvsRT2pxlx1eJjvPSf
	 0pVrUC9HpMIZcFArPzYU4DdNrzKQoHWzLZ0Q5wvQT3LkG78X3kA04mUiA1IvjHIsP63dm
	 WV5JkThhuJzslVO/y3ljPYJbM+ejOsUwGfpjiHZ2XWXvSY+rfRiokorfWrEevcB6OBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=CCBTsSDQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QMYf19Ft;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7448606A320
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 16:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7448606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=CCBTsSDQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QMYf19Ft
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 54C701D00064
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:05:41 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 16 Dec 2026 11:05:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797437140;
	 x=1797523540; bh=XzBzMz5sdPfuU9mSSOl0g4knuwgtdkvB8zywUyKDX1Q=; b=
	CCBTsSDQfg+yIHz5DcRfivwksr1tGUUVLaK4l+VGEfom+aZX/7XWvk05bU3dFwn8
	Z1LhQL5wRWVaHb8XkvYY9F40U5KWfvyQy3a6edq4m7x50pwEz6LwktCbGMB8tgJW
	kC+kY9KkfVuRBjYl6m3x9Kg3w/tuutAAkNgmLwhEqc+dyTPrOd1fLc5/IojZTYuM
	YmuwPipAj4jDRDNmhmFSh/g3cgzOprYtegMvXj/ssEEeagNDsJpvvBUm5wlocj4J
	W/qU5qELpbJmCRgW2/CdQXwhzDDzWpq9DPPNJ+S5Eqqn4XDBN8fXcurjNN83QtgG
	pATyMQApTIzbWweHakLQag==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797437140; x=
	1797523540; bh=XzBzMz5sdPfuU9mSSOl0g4knuwgtdkvB8zywUyKDX1Q=; b=Q
	MYf19Ft9rs378s40pKnM4e8/rP6jjTQHpSb8QHi4QjVZ0GctLjqFGXcm60GCasvU
	vfUNu8MHCa8WeaIPy1v3QhUdi0hIWdl1K9193wBuiseQGxjjWjt2yE3T8cRiByVo
	9sShoinYluskYuIlENWOXMydhAWUcOqswotXrY0T0e7+R1mRKdKWa3CXohJLGszz
	kIzf+44TKYM1V9cTVn8P23DeIKwKeKxa0mjN2+Dhd/gvwyzf5YR+9Db28VMkZVW5
	xb8duiuhoFv75OkItueFVUHMNWHmMi0yjLHfiW1wV6OwkTmop4V3fDDOy8zc3aro
	qRouBu4jKEo08VUuEQAXA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797437140; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:LsBm2pMDY4hbZ4SyqGE9o+TL+a5JiRIU/DGqEE+9Ar+5VNV
	Qe/ycFm3iL+HWMsQT3IEG0Wbkisb84ZUlGW8F92YlUpJHeZRvlZg13OzyoV4ylGf
	5ou5Za+qNpPOL7UrXnsSTpcUbRRqcr17HE/AnSoafbKhlf6j4EdyLCZBLngEZvM8
	WGxaqnSvsKK1jrbf2tT4EEoDOQ/ltxmKikXiw75LSbi5FRDNN1zcCJbTllJDSgoo
	TE7/+E32kqoweolgewRsOXivqzQZq18RE+zjynrWzLxntjDjmUODzp3lvhHwIr+T
	73vbnX4B2J6zlO6DyvG+AKbGh8l8TGM/o7jUYFQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:O/+uaN1bxpAqeyB2zfKM8/8z+jD4s04D/03t9En08Ds=:lUNtKgV0bnWNGWpKgkwlpjn0zf6CwwrlXbku537cal4=;
X-ME-Sender: <xms:1LYia2njaoS_EgvtDKoXlMLSv9XDt5QvUa0mM3odeUJgzWQnfgwsvg>
    <xme:1LYia9-6Wl-YtfdDxnetutmAC78cRjnOlby-MCtVDb6n8avxFR6JiAi_anI593g8l
    vrH7KKIGJn6j7d8t3Yk6zOT6hSvvJCzk3-62N9UoelEAZB3zFy2VYGQ>
X-ME-Received: <xmr:1LYia8H_TkxaD1wcwThEndg8rpjErAL8MsyaNUReD2OxF_OJyHm7lgPYPGXy3SS4725R-ZyuEBtDrmgZT_Y4sL4V3m8X6sQ>
X-ME-Proxy-Cause: dmFkZTEa2AjA5A46m54Nk7k7lerhYe8IAekwkRhDW7KEqXuVX7/qSVBieWJKqV40U0CaWo
    ZPGU1sdndmhClKbat2kTgqLqvXkWTuPam5YO5Bxncg8pVD+Ifh9SAkJfpOOpaQg9MZ0TtL
    /qiPGR0j8QunY8HDe9aZfZfzerikiCVzXvUVs0JOiLURcvDj1b6c6tG0Olzx/3L5Z1j5YT
    vGXQThGUinsav9LGhASP9iAOx0MEe1qsNz5XZ4H/MnVnYT4TT6SqQty3UY2o2M0TuHTZVL
    5JfWy/0v4EDXVgyPSnF5HPbozAvUcrfyv/lWUjD+zeXxIz8Dv1eU7BPXGnBZOMzFXIRXZN
    TsfqGQxGNhyAdCSm8z87NGguaVprheIsuq1IQvh6QhPQLAQpjEgo5bruvu4uI+uoXxQOlz
    pDoVSwukzrnt/8o2hD4VH0A+I4K8MvMb6oHzV4t1UM/6CG/AaSPrbtCj2hSHdZX+3OTvhY
    LvFC3NoIzesBRB7YXnuyxZeEfFtbG9rtxmM5GaiEq2uK4HgU/rhXkyHBlV4fUPyHn1Heh3
    qoZcVaV8jx7h1EEP4aQzPya6oBnFfULm5TDnomGkFUhQUSfWGrDcTKspumpkImBkreKGGA
    WTXlpkv8vvF2AmVMsOzY1hxI4h/cfQXDdfcEBxeQAcQWJaXWbelJqclCnzZg
X-ME-Proxy: <xmx:1LYiaxLrHEhoggI_ad4eCwZ_a4nVFsvWG75_jhUqHoh_M1smfLnYzQ>
    <xmx:1LYia8lmgRsEHxkZYyZhzo8c19q3cYer0OZIclOD6RT6dBDV5KAjaQ>
    <xmx:1LYia6xe6JvMqBv9XfbI1Gc1mElYTOemEXqkQ9fXIHBL--P2nv2VeA>
    <xmx:1LYia2tKOckY8yGG1UNP3D0gG84exHHS5eHrLaagVbJr1GLEh6-d5A>
    <xmx:1LYia6zSasS8s-XCNpoKmUk9JFm4BlKOupxULiHgvrNJKFrzBt09iKyS>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 11:05:39 -0500 (EST)
From: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Date: Wed, 16 Dec 2026 17:04:56 +0100
Subject: [PATCH v3 3/4] media: rcar-isp: ispcore: Look at number of planes
 when programming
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
Message-Id: <20261216-v4l2-add-nv12-v3-3-cd8f71d9a192@ragnatech.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1159;
 i=niklas.soderlund+renesas@ragnatech.se; h=from:subject:message-id;
 bh=lUNtKgV0bnWNGWpKgkwlpjn0zf6CwwrlXbku537cal4=;
 b=owEBbQKS/ZANAwAKAQm0/3kE+U0kAcsmYgBrIrbCvGRjYuZXHZtWtgf2NGetvJLnkMkDf8zIs
 iWJwiOK5/eJAjMEAAEKAB0WIQRwy9J0OLNPX3a0+3gJtP95BPlNJAUCayK2wgAKCRAJtP95BPlN
 JBD3D/9srB+/Aa6hgYK0ushtAk7/4a4y3Ona/hL7SmmkAZexjxuOb5jKZelhbcMThZAU/8rW2sq
 azRB6xbHzvh5X8Rjq7YKeKPq5WMHKA8aZa7d7nu8IlPenFaDTIlMd0CcyUvJUlarDIAOCQdXHDN
 2SvnWdq6DlDlpRN9MAo6YR8xRBALa3i+kFPEhuefsO+1Otc2j3MhFkUtQByWs58h3HGA1tra40e
 +escfha7Vb3XfxHJkM1awPUH112S/i0ior24QG591KRz0huXakBGdgOmE+SmyKTNNNYLxYdkFrx
 8zvBDnSv0org6XyRD2OdMkyk53mliRoHT0HLSt8FRk+8EKNgHYnE8x09rOfhnWn983tIdXaU+ml
 2BUNiEVYq25Q3CIx2lF+SXjlZWrL+5f8uQRgVwnSVRDXVlqtinZMiicsHnQieaLZiEXCe2+ASwF
 pR5AbejIJ8u/jHkgvgp1SkppR21AjeUKKSjIYq4oA0orQEB858lc4aphYG7w7b/WJzFjQDxwaLw
 zbe6HWv26U+THaWZu7uzjF32FRz2ou+kYSU0tCfjsY+CxmGpbZJPYt0WoDPItaIQ1EkYcG757C+
 /kZw+N9PFbYNnNYe783R4+N26lHaqsPOVi6KUAnwXBRMsB0z+bLJn/xBOhD1F+tLP4PAChjfkPc
 ZRHaDVyv7s4NDSw==
X-Developer-Key: i=niklas.soderlund+renesas@ragnatech.se; a=openpgp;
 fpr=9976695FE98693307BF360A2F1591ABD9588DA5F

Instead of expanding a list of formats that uses two planes look at the
format information directly.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
Reviewed-by: Barnabás Pőcze <barnabas.pocze+renesas@ideasonboard.com>
---
* Changes since v1
- Use '< 2' instead of '!= 2' to be more future proof if we ever add 3
  planes support.
---
 drivers/media/platform/renesas/rcar-isp/core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
index 8908496c734e..5cd21134a2d7 100644
--- a/drivers/media/platform/renesas/rcar-isp/core.c
+++ b/drivers/media/platform/renesas/rcar-isp/core.c
@@ -126,8 +126,7 @@ static void risp_core_job_run_output(struct rcar_isp_core *core,
 		mem = vb2_dma_contig_plane_dma_addr(&buf->vb.vb2_buf, 0);
 		risp_core_write(core, reg, mem);
 
-		/* Only NV16 uses 2 planes. */
-		if (fmt->fmt.pix_mp.pixelformat != V4L2_PIX_FMT_NV16M)
+		if (fmt->fmt.pix_mp.num_planes < 2)
 			continue;
 
 		reg = ISPCORE_DMA_IMAGE_FRAME_BASE_ADDRESS_COMP1(0, frame);

-- 
2.56.1

