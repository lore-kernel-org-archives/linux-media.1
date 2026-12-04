Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386421;
	b=aR/kXG4t63JnYAnZzzTHqdAb2mwWjXoVSlTOFssj/sA/nMo1bG2Wl2Q15bnSV/bjaBHH
	 RdwZQXpumnmCr0CuaWh0hb+x8qYlyBxUFg8PL8H3Q5W431MgVh8ZqjGRPyG/sd4dOdIQF
	 sk/OlHcz+VjpipM3CtHsAb3OHzeJVibuNJ2nw2KkTlIsWorStL7aFQdfKZnhUaiBtuw/g
	 8m4LDvWhLI1y41jZDsBy744sUfh15J+X8pUW9hSc1RLZo12/eoDyjX2rsLquCtLSBI2c4
	 w6UwA6NDeCt4I+lBJrfjHKVBRuynh6gBzB4B46VyYH2YjP2v/a4xMJmtms1PH5sXpfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386421;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9KZY6tABUMw+yEdl8QBP1XkwrK7N9VUEboAYqaVlhSk=;
	b=DeTU4set94I6NsLWp6Ly2Mhqs7KVisyQz3PDThgcgOFRELIIC2b0dlmuAVj7bhZ9PfEJ
	 CmcxrvC2gqjmChVU6lK8T62DMhSC3rs07Jxr4miBU6a1TemvOer4v1JuUsJRNHTK4Gtru
	 AhzLUOqG1fz2889gpdK/16fWosjt1QNTt+ZieFpS2dEjG6vZwmv4vdNyjvB3184/Bnk4E
	 S2/KJNKFGoB7olGgjCv6THhoRxGLAFGr79eOoRiHOC/8mHQpKRcZdVGD2IQEIhHSgFB91
	 Mx7PpfpDPKr5YC8EM3+p/IB5fqzsB5I9O0vpQLXrd33vl0lYvKnmcq1hZxhPtJnKbDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="Vt/qGM8C";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E2A606A32D;
	Fri,  4 Dec 2026 12:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Vt/qGM8C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796386419;
	bh=Qi9cF91jpJvn30RmvvcGll0u5i1AqFk/amyK/jpDGqQ=;
	h=From:To:Cc:Subject:Date:From;
	b=Vt/qGM8CNvuXISTKaIQ09zJjPDenlFM5tpcnfRQGGLE4IBcmherT9m5vqJsIO+dFl
	 Rc+P+Fp4vKmrsumk3MkMkdtLB39Lf5vUaT+lLoUc2wqnD+rS3xnsYYvIlDMo44D+6/
	 q4+D/aeOR2ig/azaflZpmsjkkhsUoLs7Lgn5L7DR35OoBybDCtZLVUKUIXL5igCNYG
	 2/lo8QUGKZi5/glVRf9lv19KnPHFWmMmrEiVEAi0HpeNLPPcPo7Qpmv/dXlBduyScL
	 GlBdyMiY2fTBIfrFSJvHFYeV0exbjprnHgqbTueDLgEvDQ01yBa+sm3xU2JuV2sRp1
	 MgfSEXLbhk8lw==
Received: from benjamin-XPS-13-9310 (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 073D017E0056;
	Fri, 04 Dec 2026 13:13:39 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@collabora.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v3] media: verisilicon: AV1: Discard none supported profiles
Date: Fri,  4 Dec 2026 13:13:37 +0100
Message-ID: <20261204121337.121616-1-benjamin.gaignard@collabora.com>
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

AV1 hardware can only decode YUV420 pixel format. That means
that only profile 0 is supported.
Discard all other profiles when receiving AV1 sequence control and
inform userspace about hardware capabilities.

Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index ad77942096d48..bf6eba62ed70e 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -305,6 +305,8 @@ static int hantro_try_ctrl(struct v4l2_ctrl *ctrl)
 
 		if (sequence->bit_depth != 8 && sequence->bit_depth != 10)
 			return -EINVAL;
+		if (sequence->seq_profile != V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN)
+			return -EINVAL;
 	}
 
 	return 0;
@@ -613,6 +615,14 @@ static const struct hantro_ctrl controls[] = {
 		.cfg = {
 			.id = V4L2_CID_STATELESS_AV1_FILM_GRAIN,
 		},
+	}, {
+		.codec = HANTRO_AV1_DECODER,
+		.cfg = {
+			.id = V4L2_CID_MPEG_VIDEO_AV1_PROFILE,
+			.min = V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN,
+			.def = V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN,
+			.max = V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN,
+		},
 	},
 };
 
-- 
2.53.0

