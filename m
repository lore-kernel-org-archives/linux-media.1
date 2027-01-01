Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762806;
	b=qU7CHqHf4p6f68O62FOwdptEj50NjObqjLaMZuWzKqoa3IY5jEQ1uWm2TPZnaoHPBE1g
	 ChUYrjqrXZfi5Nl5z1psslwX+2udBk/0cunicruGvwPbnSHoWZ0tFdoRnGB5HAbxlMjvx
	 o/N0c4gD/aeikzdUWU2FQG73OEc5ofMBEmq1606vxlcloS/kyJt/m0qT5eg2cHHtS6lb1
	 EpK+RKL3PyetOb7uwJadS0sTRccn/DDf64fSeNTLAvX6KnmO4BD5R1JwRp6MjPovp8k8l
	 9YsNKJhVOMMWBLj5EXF+wKcKAFHI3IYln2hy4tnO8pOqgRN9JliVwhmd9wZKrzRiENA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=24IdwrS9RIz4oCN185y05bP5HvM5mS7OstXj2vMuFdM=;
	b=Wg3+Mv+V18HkN8XzH3Kyy9r16WbZzsdcKR1ylJOUyLQ4Zx78kNvdOlU33eZbdXOTbgFu
	 M/QUkfURYho/DWfRoKZ3yfXQavquz7JEVLUIRwGbPfrm71WXC280QY/Dp2Z6r9czXsInG
	 z3GeBMFtvbXcabaWWtbRSXZScX61SZnxY+7gjaSGsco55GbdhEjVaGiueffWDMTj333WE
	 Kg6NcxoFCKTc8CCnQ82tyUEyI+7Cxdom7tB4okjJFT6twGuu7m5MFTSIvv+ci4UaGdO+t
	 VMXi11rDSeirVhmb1n4fb1J+aAGLpxi5p8FN7ULWzjnzxageumgymeYEtapZVzUgYYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BAJZTD/Y";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6624D606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 00:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6624D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAJZTD/Y
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so59301265e9.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762805; x=1799367605; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=24IdwrS9RIz4oCN185y05bP5HvM5mS7OstXj2vMuFdM=;
        b=BAJZTD/YUHEGEktUqK8y912TSoglCYV5g3ckRokNfGsOvtIzMx+I9vIqLu/hXTQLkL
         8WbcqpyatRJib6cWAUY8JboinmlZdXq0Q3kZE83B1IvSRmHahaDO+18fNaJ01PTj/mgb
         wqaR7jIpXZrKwI2SJb2cPl1elNjTRy36hJrb1U4Yh1ZJ3h61QfDHtQ/nLBo270cXDRJR
         4a0YvLIQr0wm+T9V548bb6fxTJbwHnjk7gE5/nzVomHzp5yNBuG7VQ9eMkPF80Va2eua
         vlyHLOLqPkzeHj2rIkcQsICeB79ylfQ5/F+/KUSdDeR87KfbOkmDbaDEsNieNkWDybdV
         u2Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762805; x=1799367605;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=24IdwrS9RIz4oCN185y05bP5HvM5mS7OstXj2vMuFdM=;
        b=CFNjvHv779Avc6xRpEL/HIIBGnhnc6ktcS9wdjasIqZb8yW8Y4McU/dWwrCNQ154rf
         ytQ6g5Y5ycgcg/asYBym4pfPMoEfst8X1fu3xf03v+Bf183JCKCn+0B2qQacbSID54ek
         syxh91HrBs0SV3YxpjBttjM4gZJILHeidoNI+TzNo60bMgw+4vekfr8COKGmfx1W3P95
         MGnqfIWMIQaMnPWKZORyGzRfl++XxsxW+pZw+f7qmgowHjLCWKkbJW9icIMHU22mGGDO
         T5BGdAo9y4iLEiQmQg5xd5iZT7YnKOg1O7ZsgHyjELemtN9ijAxK/cS5Jv/v9zK87yKw
         398w==
X-Forwarded-Encrypted: i=1; AL+hErGU+Pj0bKigAHumF0X3n9UlIiR+jV9b9v+6EY2/i53a54QBCKV/afFCSDBK9f5ep/EtbDx8CIZjghSU/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4bLV7uHLyHWQoAnKC4FyXrRagpRqNw/NL0QDmoqE8NU45b43s
	5CjwO24G1KntbfgC5qKr3OTLlKWOTWgqmfI+VOmbcQlqeaJSayfA3mqb
X-Gm-Gg: AZFdTZc+HZPzHMCnId1rwC337xy3BiI+zTUmR/HdjAXZj7+E+iA4+2NHApvnk4PMnc9
	oRZDWbCQI3UQTgh2YNiYKAybGRo5OWqGzRVRBoZojfdHGTat3yYjR7DF5T6fIMu+F+WPqkCX+9P
	VXD0GlF12LwhRvMiTKy+HMWKAFxNqrBKCFQSiRehHGlyDhMIf09uZuZzBgSE0YbZQykXfZGouuf
	AC6rLJHrZOxQP/Nz+ShcGkhSqufGVEhK3OQTRbBaAlQ6jL3bmubb3YmRU0VaULW22FYkxPDMf8u
	tX3yMC6mIkxUjD+cP6W8h8KA06VJ1L85bZm6ubQextQ6jQ3buasL/k5zrlgHdedpqkN9LFBE0vc
	6u4woiBO/Gd0W0lxk1jarwW8y63HjX/PB4+prd7mmts7HHSMtniBi53lay33Z8eio4Y/ub2TQ9O
	zZTnFXK0b9TIvqc0NQmgwsjRMsGCqbZDd0cBISCu7yOoKQf/fn1Od6Jpj+EiD9UOk9h59CjFLao
	/8ZdIPr9lgLNYn9qvlo0P722k6VMLWELSeOlvLbjL83aJnD/UkH8mJDMAWFmHF1dNVzOeeqEWpd
	0SZgh56UCn5GCeRApgUUjEQt1HVy/mJzjLIR5CMfrzVlS364lIDqtEF9Dg==
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr508911035e9.12.1798762804890;
        Thu, 31 Dec 2026 16:20:04 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:04 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/4] media: verisilicon: G2 decoder buffer size checks
Date: Fri, 01 Jan 2027 03:19:57 +0300
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB0w0bSlVxEXJp3oiGjJJCKId
 zety+/B+w8QCkwC7+KAQBsLr0uGKgtwY78MhPzJBl3ph9K1wjzGsOJIm8PIM6FNXtA8X8Y0tjG
 +spC/30Ce93+37W5LshO5+IvBeV4ug3j6eQAAAA==
X-Change-ID: 20261231-hantro-hevc-tile-bufs-578554b45f0b
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Arun Iyengar <aiyengar1990@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=2203;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=fSGnzMwAyK7WMkGmqTBX5qg1WoTsZwOIVHY6Fh3LroU=;
 b=wMy4RgUItUjX+quuFnF6JNeADWoKjlAc8FZBTqIO4QA5/OeEknWFSTZeWxl2f0aILD8V5nYBC
 8cVeDKrtMFTDYvzBrPvNz4FiIXz7nPDTwY9SQ9VIekXU6P3YuwMe6Gt
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Three places where the G2 decoder can be programmed to write past a
buffer, and one unchecked allocation:

1. The HEVC tile filter, SAO and BSD buffers are reused as long as the
   number of tile columns doesn't grow, although their sizes also depend
   on the frame height and bit depth. Same pattern as 958a92eea8
   ("media: verisilicon: Check every VPU981 AV1 tile column buffer
   before reusing them").
2. The VP9 frame size is not checked against the decoded format, unlike
   rkvdec and the AV1 fix 02b3ccdb74a7.
3. The HEVC SPS size is only checked for NV12_4L4.
4. hantro_hevc_dec_init() loses the result of the tile_sizes
   allocation (new in this merge window, so no stable tag).

The overruns are device writes; on i.MX8MQ the G2 core has no IOMMU.

For 2 and 3 the check uses the decoded (reference) format rather than
the CAPTURE format, since that is what the chroma and motion vector
offsets are computed from. ctx->ref_fmt was added in db300ab0e9d3
("media: verisilicon: Store reference frames pixels format"), merged
for v6.14, so older stable trees would need ctx->dst_fmt in its place.

Arun, Cc'ing you since you're working on the CAPTURE size checks in this
driver; these are about the frame size and the auxiliary buffers rather
than the CAPTURE buffer size.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
arm64. Not tested on hardware.

---
Orkun Emin Sarı (4):
      media: verisilicon: hevc: Reallocate the tile buffers when they are too small
      media: verisilicon: Reject G2 VP9 frames larger than the decoded format
      media: verisilicon: Reject HEVC pictures larger than the decoded format
      media: verisilicon: hevc: Check the tile sizes buffer allocation

 .../media/platform/verisilicon/hantro_g2_vp9_dec.c |  8 ++++
 drivers/media/platform/verisilicon/hantro_hevc.c   | 44 ++++++++++++++++------
 drivers/media/platform/verisilicon/hantro_hw.h     |  2 -
 3 files changed, 40 insertions(+), 14 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-hantro-hevc-tile-bufs-578554b45f0b

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

