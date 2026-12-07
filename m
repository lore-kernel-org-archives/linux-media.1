Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652472;
	b=h4vzx9IdUUGdbKWNng7PPFAs5RQQWDKV1KSEQMIxorSwBHGclD4i6Z8+cs9w+a3t+5Dc
	 M2J/tkUp7zMbH1+jQ2MKqjWaVyBalyq4i2SHA34Jd5WAWwN1mU6NY9jzavyfYr9ksx89i
	 QcYHBOmPsc0jzl1O07IIewKNxQ7YZXp+kA9rwMTZ+OtroC13G7julboToD8A5muimxVKY
	 BxZs9xNiffDjwGAxxxfVxMNPllHPBWfN27JrzL6CHfXIXhOoPiC2MEZZ6jRKZ8nHeDjU4
	 IIqyBJ/Mww7ILzhZzXkjF3KO9lnGRNFGvEPF2yaPiIAWSI0bym9D1c8q5Bi+SfFXaiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652472;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G+KueMv5+z2sDY5I2j0yjlVbDUnZLD/Ii8hcum+5qcI=;
	b=BeBTtmfWqizy/tD4SCezsM+9FwrdBWUgzq0sDpHe0RKnH2YF643kDFn3K/2gXqdFtlaP
	 KmdlWJSA6SLed0ezjcPLFOnsyWGJNp06nAOYGIfEU9dO54PlE8aWRscVnw3VWm63msBLg
	 3wFO4RwO9Dg6NewF7jC01zIu/K1LfPboyScsbyrHyCxu67s4/Oatt+Laq/axeSLCUVAXv
	 pKPOkFwmD5B8ehpfiYPpZrkCBmlLjWbkxPEh7qiQ6vnHfLgFcgX2bpDDKvK7x+VJ+IqCQ
	 JcxlfGlm4cMbhZt1ZrUPHhKKWehubbQUgu5EV43/ucMoQywatU0QCWPfgPAKqB3FNUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Gp+rGrXL;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E56F606A32D;
	Mon,  7 Dec 2026 14:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E56F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Gp+rGrXL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796652470;
	bh=5quE2lMyCma8KRxbgOuwsmwh+xOp7WGV1493B/MbM+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Gp+rGrXLCoxPJ38Q+GwrVjPdjozVPALZ6aZ1GYpFLznt438qrPSjO9G3NpmNNkPnB
	 YchqhQtH/yfqVacl1qIqecIW0E30VxYSt6m+ZxdiXkdZK0WAQlRV3paS+vX5W/THgo
	 86WJBd1fP3p5cbpDGYfPbcGOUQTLhEMne//XInzc+vOQWsklz1K2WotlqWUW+s7eSf
	 QFgDtzXW6WAVgkZOLPH4Rx1BTFiR4vjneMwm/UZ1WMw0YKIw1ZELtjQnrracmRqW7e
	 Fu5fPisqganrC9geHojLrvltus0EnbbZLOc4EMHQqA4Ez2kkm9GM9UC/EozI2WAZfZ
	 T7Po9MxryLDnw==
Received: from benjamin-XPS-13-9310 (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 74E9D17E0E6C;
	Mon, 07 Dec 2026 15:07:50 +0100 (CET)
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
Subject: [PATCH v4 2/4] media: verisilicon: hevc: Be more accurate about motion vectors storage size
Date: Mon,  7 Dec 2026 15:07:41 +0100
Message-ID: <20261207140744.63544-3-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207140744.63544-1-benjamin.gaignard@collabora.com>
References: <20261207140744.63544-1-benjamin.gaignard@collabora.com>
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

Make sure to get enough space to store motion vectors in all cases.

Fixes: 4c1aaf097b83cf ("media: hantro: Fix G2/HEVC negotiated pixelformat")
Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
---
 drivers/media/platform/verisilicon/hantro_hw.h | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_hw.h b/drivers/media/platform/verisilicon/hantro_hw.h
index 823b42cfd7dc7..0caf46aeec4ff 100644
--- a/drivers/media/platform/verisilicon/hantro_hw.h
+++ b/drivers/media/platform/verisilicon/hantro_hw.h
@@ -502,11 +502,10 @@ hantro_h264_mv_size(unsigned int width, unsigned int height)
 static inline size_t
 hantro_hevc_mv_size(unsigned int width, unsigned int height)
 {
-	/*
-	 * A CTB can be 64x64, 32x32 or 16x16.
-	 * Allocated memory for the "worse" case: 16x16
-	 */
-	return width * height / 16;
+	unsigned int width64 = DIV_ROUND_UP(width, 64);
+	unsigned int height64 = DIV_ROUND_UP(height, 64);
+
+	return ALIGN(width64 * height64 * 256, 16);
 }
 
 static inline size_t
-- 
2.53.0

