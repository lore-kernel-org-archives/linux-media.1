Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386163;
	b=4w7Bx3eKj2ZjRGRu+SjrSr7oYKhe68322C+0JpGlxtB7RI3+3+DPDitunlORDiuOdviW
	 VUGtwQ9UkDKpNv6mdtAwNdJ8vg/c1TOv+KAydOYL4wUFjIjGXLqSLWCT8bst8z6Y7Pcjc
	 SD3n2HxcPJ4hl4Cw6iUxAfY/pUQiX8IouRMpG3iv41RjJARnVv0+GSR5GE0gO8HswMgQT
	 2AhzWZWa63KuqAjQgRdf1xH4+rtPl9/It9N07UvxGDMqlHJGYibkexSFzDQO90f1UQwi1
	 yvtokTDkyMbHfy154o/goLeMrp09mgfY3Z5SKbjvnJ80NIqB95ooO9t6Zr/YNtK//ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386163;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=46BmxBhDoZ2SaUrjqTvSHIMCbl211ew5ZC2KXOZo+UE=;
	b=tm4b89SjYCEiFNrtCaLPtOc40PdfaXlkWVOwJFavVXbhviifgkBXLQHoWAKSL7Qcqr8Q
	 WStmm4LQbRPdK8FUdubI4c/tsvQp3+PIhJzcEergsTCwrehVBj63xByTlmhSknmf6GHcH
	 T5X9DXh+074Z8YPIK+nBnSVBXidFvRiyBPg5nEcxSzvjoWLkJa4ZPgc/toGi2O84FYOVN
	 qXVA9sTQQDy05XBaSn0852hWHZD4NQXQKpNPm+NliqRd+JT97lwCJ9SHuj6Z0JOjRneD/
	 LY2udjeJYc0zkp5bn1hfsF7JdQPP1iz8nZLp1qETig9ePlb4mOcumOdNG3k8gpO1wiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="JPLkG/pj";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F74606A322;
	Fri,  4 Dec 2026 12:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F74606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JPLkG/pj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796386155;
	bh=SmENm6Cnp4oItvaFaBDEIfRx217G7g4ecGzkTEgvhBw=;
	h=From:To:Cc:Subject:Date:From;
	b=JPLkG/pj6f4D35UxbgJLRKCPG4IvQjM8tuCEEtkMnaGqg+0Y6qCgpc3uq1+2lEYAT
	 SysWlwM3lFiqFWh/N14go7FVegpCk2gzAIk74kA2nH2B+0Mk+E92UNAeWboAxcsPWn
	 Nrkjr320DfpBjhSUd3b8bA1xUZg3RF3JVr47vXH1vThpoN6P4zHShdWHFZgnVST6Xg
	 /ajc8Uo0P/l0qKmDbfi7K3iU8UKNuWtjbizSdhdMP0jhYqR8ecyvQWH60J85mbvN3L
	 0Gi8QVz7L8Bc4FjRoPcD+ntqsqEzvyOOC7v1S1MkI0gvU3t+cgHd6hntn60K9XBpSM
	 T7Q5ZnBq2Z98A==
Received: from benjamin-XPS-13-9310 (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0185717E0192;
	Fri, 04 Dec 2026 13:09:14 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@collabora.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v2] media: verisilicon: AV1: Discard none supported profiles
Date: Fri,  4 Dec 2026 13:09:09 +0100
Message-ID: <20261204120909.118989-1-benjamin.gaignard@collabora.com>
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
changes in v2:
- Add control to inform userspace of the hardware capabilities.

 drivers/media/platform/verisilicon/hantro_drv.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 56cb67846526c..bf6eba62ed70e 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -305,7 +305,7 @@ static int hantro_try_ctrl(struct v4l2_ctrl *ctrl)
 
 		if (sequence->bit_depth != 8 && sequence->bit_depth != 10)
 			return -EINVAL;
-		if (sequence->seq_profile != 0)
+		if (sequence->seq_profile != V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN)
 			return -EINVAL;
 	}
 
@@ -615,6 +615,14 @@ static const struct hantro_ctrl controls[] = {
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

