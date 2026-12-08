Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749103;
	b=rNsXVsy9++q0Fh+muK8iUoX5Jm9VXATurcfcuO5gr78+18CdjRInFu4RpC50fY0zWxkt
	 eIxSh8g0rO9umi42HaScsg9JzWDVavzhLEjtF4lmFXFHfefsgSyAenbQ5C9LXtbgBoM18
	 gQitCMl7dAJgUCqGBBY+ZtHXlPtx/jg5loo30NPwdSe9GaNwKPhueFNyDKpB/CN1IVphR
	 KqKNGxBhsefxynuL9EkTNhmk03w0Q/tFmIoJ5xMvfEXwynKWOUQEyFSpQscUn5VbhVUuz
	 Q/hQBft23pQmP2Uw74SRPuLS5OEBYW0a6+jP7WY7LH25UIUbomtQYOaMficYyEcFlsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749103;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sedm3WTVeAi967UewygHGJ2/NJoZETxPw/fqQjYNX5U=;
	b=MgfUdRiKEJn7uyM2W/Tu+GoiUu09uKOnD8stVkoOd7+1w8WttvxiENr32LwVCJeSpLA1
	 0ucQXAjOK7GXCz39Gl3XAKeOlVI7DRG35KoR0yiB2C7/7sn8gG/i8YJIhmMKgT6oRt5v/
	 bRQ8IDXHfTX/9uBlsIktHRXvlvYpyMGiUv0LqSqZPZFn6Zh21o/QdAa1HHVyeWoje9AvI
	 FqocPtT1nR3egJw6sHDcjtTz88Icx9yjvTXQPs7FgzPGC8ZJ0F1YqjFoID9aJ1bgwMlNh
	 f6X3e8h8IHTL7BMcKFibV6KIGfmBGJvKlEKdvfsTm2SBR2/7SgoAgEEHQ5uocV9rJqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oN2dWBnv;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2786606A31D;
	Tue,  8 Dec 2026 16:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2786606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oN2dWBnv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796749100;
	bh=Y4jIyZ5fWrhNDj0PhwardFIz+wPRRXk2KGbqlQwkSok=;
	h=From:To:Cc:Subject:Date:From;
	b=oN2dWBnv8KI9qKQIMFAT1qiJFMvjn7BPhaffRbFLHaPEKT7PzVXw8t8AGAnlNoULp
	 S3dLLFKNHWLwLyS+5uPKWaMbV912n+NN+WJELIDLxTPDkDUsap9wS6DOD53zAxCAKH
	 3ibHoaBWm6pwBYh9R10wXH8GU+Nnl4y1H1yoNdQtIMU3BV77XTVU/0JCmrbDTbDAZZ
	 Wqz1G0S3179GPpkYz5QAQZb6Lu1VBTquj1We35mTAt7we0N+v6bs2yCaS8bgBEDPU5
	 ePafJunGyhZfLnUYqKiwlC9m2Zkg1Sj/TuwVmWaesIFhwKktGsM0BSYf/YmetmA4Yr
	 tsltKhX9kV3PA==
Received: from benjamin-XPS-13-9310.home (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7015117E0BDC;
	Tue, 08 Dec 2026 17:58:20 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kernel@collaboar.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v1 0/4] verisilicon: G1 rework coding style
Date: Tue,  8 Dec 2026 17:58:06 +0100
Message-ID: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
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

The codecs implemented for G1 hardware do not use the `hantro_reg`
structure to describe registers bitflieds, unlike the codecs
developed later for G2.
The series changes how hardware bitfields are described to unify
the coding style across the Verisilicon driver.
It also introduces a new way of programming the hardware: all values
are first written to memory and then copied to the hardware in a
single operation.
This new approach will be used in the next generation of hardware
to improve performance.

This series depends on:
- Simplify mv and rfc buffer allocation
  https://patchwork.linuxtv.org/project/linux-media/list/?series=35887

Regards,
Benjamin

Benjamin Gaignard (4):
  media: verisilicon: g1: rework VP8 codec
  media: verisilicon: g1: rework h264 codec
  media: verisilicon: g1: rework mpeg2 codec
  media: verisilicon: g1: rework post-processor

 drivers/media/platform/verisilicon/hantro.h   |  38 +
 .../media/platform/verisilicon/hantro_drv.c   |   6 +
 .../media/platform/verisilicon/hantro_g1.c    |  76 ++
 .../platform/verisilicon/hantro_g1_h264_dec.c | 294 ++++---
 .../verisilicon/hantro_g1_mpeg2_dec.c         | 204 ++---
 .../platform/verisilicon/hantro_g1_regs.h     | 777 ++++++++++--------
 .../platform/verisilicon/hantro_g1_vp8_dec.c  | 406 ++++-----
 .../platform/verisilicon/hantro_postproc.c    |  96 ---
 .../media/platform/verisilicon/imx8m_vpu_hw.c |   1 +
 9 files changed, 962 insertions(+), 936 deletions(-)

-- 
2.53.0

