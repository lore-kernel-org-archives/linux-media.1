Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630635;
	b=wPIJnFdi5p2d4I+JJXgYNH84zXUZs7BkyY88cATz3kOXuDjmtpDS97oL+ZEBOPWREXhB
	 cohBqmnE07ATy5ZDWp8/KnLACZv+dCSA+iyPsklcz6yfx0nzRv6Y8wtJLizl1I6LvHnvb
	 RY9u//+yWMjF2adGYGjZHcG93YfCx2bwRrhefhXwZN11H+Dmf5KRKtLs/cmSuy1DlXq+z
	 ZeVuadYbuhiJ2WCED22Ofde4QZaRpt70SvPkC8rcs6MXKfOtC+UqNr9nHrsdU4RFP3iKW
	 39U1RCq5rUXWbu+rWQOjxUcVsrHwo07Hf4GW3jrVlwYRONZPLphB8dWQsGds+SZM5Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vMyVwx5e7XmAY4Qk5+xyox6EJwXghSI2uU1Ck05wMG8=;
	b=l9Ap4t6XsJ+t8WY8L8NpWOLknWs1RdvADS9OO7kzmLe15dO4UeKNbjsBDXfQQyJ+1IZ3
	 CzDwBnJZPqBtlXHeeEdOu+tmAUVlEPTvwrxUr+oO8+VfGtrC33kP4DudZhrTgctgCBiT9
	 wfZb0HyYJ5udpiZK8vRwYRNaSpY7JDNzD8FduQOl8NXhyfxXw1ATS/S0Fn5LjZroztxwl
	 7XzyHqXFOz+k3/SXu3U4oGB03YTTujQTKJ53hPO7sq2lUEzAU/sf9Cs5ZJ59cVuS+RrsS
	 cbeKMBKmTsP4eQ5VXKU0OJNZXM7pRGIaolZk/N2eghrsMCdMU6pk5QkYj0uLlT0nuyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6evS3ys;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8983D60A5BDE
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8983D60A5BDE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6evS3ys
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so62996555e9.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630634; x=1799235434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMyVwx5e7XmAY4Qk5+xyox6EJwXghSI2uU1Ck05wMG8=;
        b=o6evS3ys0GetZUjSUxIXKFnV2B2BrBra+oOnMrJFqV6mujXXB22B4j0IzV+tNV+wJL
         JPdVfeA87oxs87b4Efq7lEzB3wjnCR5uXwnJsP4ao8YsMr0RmHBbkJGqUsdGphDe7P52
         HYseSrlzQ69ji+w9yS/t/ggHnLQqY0wjpW/FvwsV0y9tcDVNlHgxRd42moLDN3uxaJga
         kQ3+u5/LvX+4Url6XUOAQYgP4hRneFupWCGB4gN23u8nz96VSz/Qmykn0WxkACwxHy/L
         WSYb/p6cq1Ok0+2oVYKDBc3iXnvvFw0xpM/JEyUABhqxQEvWZ5HqZxJpZ1y7ljKc1iIe
         2GCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630634; x=1799235434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMyVwx5e7XmAY4Qk5+xyox6EJwXghSI2uU1Ck05wMG8=;
        b=R3IT7u5cLAk43ljQrO+44vQuBVRPzfkXBldBaMTj6gAZYgyWpI4WyyQBWpCtBPMju0
         THvZWWnbVLVziEhU3JojuAHMDxCm3ySeoEmfVbkIbh+smG8Iax7DbTbmOYWwusGMrLTb
         nBYCnilhGWc4cB8jUYTmRcN0WD+d/cZsBPEBYEXgCDnAot9GT40RUOzl7Rc6u/H2y581
         /LQ0dQQA68tGglv4i4LHPwhZPRfXXfMuZ9N1zieNgHLUX7zsDsmqBkjUj/NgL8iruadW
         VemGHxj7CFRnvJiYTOEBydyPFO06PSYRaUtrxGWQUyqVDN07inIlaqKTF6NuriTm4eQH
         fJ1w==
X-Gm-Message-State: AB4q+uH7IHKX+Bnch7TGZj7oWw6SVc0UHu0P6LHAuM8aYKZRP/LRDuBh
	2qxgGAdQPDvR9nt6ypJyZF6XouJxUdLLG4PidptDX3dQdfnk8MiynRH9GVIljiU8OJQ=
X-Gm-Gg: AZFdTZesside9zlfUSYOM4tr2W+ewRl98sLXntbgao4NVccc7RlqCpk7MGNLn+QKKMW
	PU/fvN/uGtG7JAnynPl+soy/ELp87i5NVBiFlFqQY9UOX2jgUd5r7btP3mhxt8+XOvIxsReXcNq
	Fs5h5MLeosqfrYpWURH9G/NRBUTFVbKRURI41CTVCSMNy6mwmyxrluHzyb90YsoXyniSwI+sPhr
	gSZQqlWS9yhQD+3JQVG+3uAzDfLmZ3vqptW+0LaIfxUgr4oGXb5++p8/w+CYF+eAZ+g5RIyDjNE
	jfpMhHhLDkhg+b2/XyMYavyJTA+9TpKAZ0VrxzwcjbspuVRl7dIQnQbUhPox1mwJ1WfvrA8Q+Ts
	kVUbbOVOnesEGs5vhrlRXfurZLpsJSQZbpXdVmKIEbl05eMSynPuMSZVpYfDK8cHSd+tcFhB0x0
	1Vx5p/zsPevolnW1mgY6d1r4Ta85dy4zuAOFd1947JZKxwhaynml0IrBiU1bYo1iPfAeIbggtKe
	F/40dXL2KI+xKxpDv+ymBO1gvj5n/heZ3v6W9Ytw9O2ONbmuWuxQvPRBycpxn7f34oAIvnLHQ9q
	1xV2/WSc0NuLaoI3PA7Tik865Mnl8N0bPA6RGQC0+HQVDW4FzJLyGRzp9rUeWoBrSSnpp/r7HFP
	xFygDkYNSsbYE8CsK08l86ua5dBfas8X/3WzIqe84PYCNAYYgjdHqJYWJ2bST1Ms6RA5C/0uX
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdcf8aae73mr397728315e9.14.1798630633890;
        Wed, 30 Dec 2026 03:37:13 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm863584605e9.5.2026.12.30.03.37.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:12 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: rockchip: rkcif: Fix RGB888 format mapping on CSI-2
Date: Wed, 30 Dec 2026 12:37:09 +0100
Message-ID: <20261230113709.1817123-3-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113709.1817123-1-b2rancourt@gmail.com>
References: <20261230113709.1817123-1-b2rancourt@gmail.com>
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

The MEDIA_BUS_FMT_RGB888_1X24 code describes CSI-2 RGB888, which
sends the blue component first. The CSI-2 capture path preserves
the byte order, but the output format table associates that bus
code with V4L2_PIX_FMT_RGB24, which describes red first in memory.

Use V4L2_PIX_FMT_BGR24 for MEDIA_BUS_FMT_RGB888_1X24 and swap the
reverse association as well, as done in bcm2835-unicam. Warn once
on the old combinations while continuing to accept them, since
applications may already compensate for the component order.

On an RK3566 with a TC358743 bridge at 1280x720p60, enumerating
formats for MEDIA_BUS_FMT_RGB888_1X24 now returns BGR3. With color
bars, the sampled components are in B, G, R order and match the
reference to within one level per component. Selecting the old
RGB3 combination still streams and produces the warning.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../platform/rockchip/rkcif/rkcif-capture-mipi.c  |  4 ++--
 .../media/platform/rockchip/rkcif/rkcif-stream.c  | 15 +++++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index d3e396a..0e0839b 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -120,7 +120,7 @@ static const struct rkcif_output_fmt mipi_out_fmts[] = {
 	},
 	/* RGB formats */
 	{
-		.fourcc = V4L2_PIX_FMT_RGB24,
+		.fourcc = V4L2_PIX_FMT_BGR24,
 		.mbus_code = MEDIA_BUS_FMT_RGB888_1X24,
 		.depth = 24,
 		.cplanes = 1,
@@ -130,7 +130,7 @@ static const struct rkcif_output_fmt mipi_out_fmts[] = {
 		},
 	},
 	{
-		.fourcc = V4L2_PIX_FMT_BGR24,
+		.fourcc = V4L2_PIX_FMT_RGB24,
 		.mbus_code = MEDIA_BUS_FMT_BGR888_1X24,
 		.depth = 24,
 		.cplanes = 1,
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
index b117ba5..b800cae 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -470,6 +470,7 @@ static int rkcif_stream_link_validate(struct media_link *link)
 {
 	struct video_device *vdev =
 		media_entity_to_video_device(link->sink->entity);
+	const struct rkcif_output_fmt *fmt;
 	struct v4l2_mbus_framefmt *source_fmt;
 	struct v4l2_subdev *sd;
 	struct v4l2_subdev_state *state;
@@ -499,6 +500,20 @@ static int rkcif_stream_link_validate(struct media_link *link)
 		goto out;
 	}
 
+	/*
+	 * Accept the old RGB24/BGR24 mappings for applications that already
+	 * account for the component order themselves.
+	 */
+	fmt = rkcif_stream_find_output_fmt(stream, false, stream->pix.pixelformat);
+	if (stream->interface->type == RKCIF_IF_MIPI && fmt &&
+	    fmt->mipi.type == RKCIF_MIPI_TYPE_RGB888 &&
+	    (source_fmt->code == MEDIA_BUS_FMT_RGB888_1X24 ||
+	     source_fmt->code == MEDIA_BUS_FMT_BGR888_1X24) &&
+	    fmt->mbus_code != source_fmt->code)
+		dev_warn_once(stream->rkcif->dev,
+			      "Incorrect pixel format %p4cc for media bus code 0x%04x\n",
+			      &fmt->fourcc, source_fmt->code);
+
 	ret = 0;
 
 out:
-- 
2.56.1

