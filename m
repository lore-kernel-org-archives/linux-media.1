Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652472;
	b=xRBmJc86NBMQTh41dL6dulCntgl7yOMsiUcPNg4aSzBPKgKF2UCXpm8Oj+MCLMWGduPi
	 JiGzRQOSGOZ+H4G1ZiJ+eN4XrAuUnk8ebhLYZAIvAqGaYz+U7asqatPYkV0SzZvT0mVJe
	 mBgjmEDXGxLOXg56AqcPwGY51G0pBr+eH1mTxSOhnWHs0teoYTMDLt/iKn1JhIUrRAEDu
	 T5izffO1aACpKXnLLjD5MpePnJVckpZRZkhbRtkNYfCT+n7nSAGjjvWizIOAoz1jZUB6y
	 LEMZXplFGTF+62BKghWDDuDUnPTSNuj7CfI7jHA1eJRY0lt4OFDehDqpvi3YSRgFYWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652472;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sQ+Klqf+zFL79q08jUuV4Pr1aIJEgm3LDyOVDVDdxng=;
	b=LvZSres6/xPdcJZsWuOM+gBedsb7r+v84Tf0bIXsX4hGBbg0wWP9cc6AAsh+YVcXBKXe
	 CY7TQ+7YLZUrva6LXoybYW5t8FNw36UO9uqU7G7Q6RQrtbYn04yVoa6OwnWajhxMg2C9x
	 +V4G8DJu8JWeQx/auW4e9lRRk2lHe5dDcNvkKVwlj04E4bi6EjTcnQmRLIDKW554RrbsT
	 vFUXtDD2CwiqLw63xa9JEq2uVH+KjESWk/Abi3Db/5beqetralGDdv7I5erTTnJYgO9Yh
	 hg53SHnbU5mbreJTCM5mbVKyCz7ghO+a2UjQxw9gqGhYGuPwDaJHf/0HgmBt6jvcwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="Rt3W/i8x";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C10A606A321;
	Mon,  7 Dec 2026 14:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C10A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Rt3W/i8x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796652469;
	bh=gP/pXRfErE9CW8/oVJK3Vg8LzVk71cblnF5hiPOnvOQ=;
	h=From:To:Cc:Subject:Date:From;
	b=Rt3W/i8xLmVcoEvGfT8CFJecFxDq7EPFnJMY4oH/1pe4XSIclLqVN9KjGgscWuez5
	 wq84AlTc14cplQfT2FVMqc/7G8ESOp3ieDDy1oQBtO7iXoNgdwD6PxQb/fnGca2raB
	 iy/PFYoUy43s73v7GurTZsb7qIM9Tjy4PMlabw1I9DhdpoP/HdUucHdeKVQolEfPhg
	 aCFjPhtnhnn0eSOt0gZ6NicJ7tCKP1REFlHH0eK+aLzjNvM0AZnfF58+ADCqRpppTJ
	 B1mBkPLRU4eRKE+7BuB31N/FXHUpVhQU509R/l2yR9ja01vb98RJ813TiwRP8wV6HL
	 LWT4+5svcMZJQ==
Received: from benjamin-XPS-13-9310 (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9E7B917E097F;
	Mon, 07 Dec 2026 15:07:49 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	heiko@sntech.de
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@collabora.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v4 0/4] Simplify mv and rfc buffer allocation
Date: Mon,  7 Dec 2026 15:07:39 +0100
Message-ID: <20261207140744.63544-1-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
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

So far motion vectors and reference frame compression data are stored
in the same buffer after the raw YUV.
It was working fine but this design won't fit with secure data path
because all these componement of the buffer aren't secure.
This series aim to simplify where motion vector and reference frame
compression pointers are store by using a common structure.
This also fix a bug in HEVC motion vector size computation which is only
visible when we stop allocating everything at once.
Last it introduces reference frame compression for VP9 on G2.

This series depends of:
- verisilicon: Get ride of useless structures
  https://patchwork.linuxtv.org/project/linux-media/list/?series=35308
- [RFC] media: verisilicon: hevc: Find the reference buffers by timestamp
  https://patchwork.linuxtv.org/project/linux-media/patch/20261129-hantro-hevc-ref-ts-v1-1-e0ef7325d3f3@gmail.com/

Regards,
Benjamin

Benjamin Gaignard (4):
  media: verisilicon: Use hantro_decoded_buffer struct to store all
    buffer addresses
  media: verisilicon: hevc: Be more accurate about motion vectors
    storage size
  media: verisilicon: Stop allocate mv and rfc buffers inside frame
    buffers
  media: verisilicon: Add RFC support for VP9

 drivers/media/platform/verisilicon/Kconfig    |   8 +
 drivers/media/platform/verisilicon/hantro.h   |  17 +-
 .../media/platform/verisilicon/hantro_drv.c   |  10 +-
 .../platform/verisilicon/hantro_g1_h264_dec.c |  15 +-
 .../verisilicon/hantro_g1_mpeg2_dec.c         |  22 +-
 .../platform/verisilicon/hantro_g1_vp8_dec.c  |  34 +-
 .../media/platform/verisilicon/hantro_g2.c    |  36 --
 .../platform/verisilicon/hantro_g2_hevc_dec.c |  61 ++--
 .../platform/verisilicon/hantro_g2_vp9_dec.c  |  26 +-
 .../media/platform/verisilicon/hantro_h264.c  |  13 +-
 .../media/platform/verisilicon/hantro_hw.h    |  94 +-----
 .../platform/verisilicon/hantro_postproc.c    |  29 +-
 .../media/platform/verisilicon/hantro_v4l2.c  | 310 ++++++++++++++++--
 .../media/platform/verisilicon/hantro_vp9.c   |   8 +
 .../verisilicon/rockchip_vpu2_hw_mpeg2_dec.c  |  22 +-
 .../verisilicon/rockchip_vpu2_hw_vp8_dec.c    |  34 +-
 16 files changed, 465 insertions(+), 274 deletions(-)

-- 
2.53.0

