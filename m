Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036253;
	b=H6s25+ghMgneI1pKTRXA0pVZM7fy3BVnS4dUAzHDNTAFGTEpdSeQ0vOPKQ+K3JhF5KDG
	 Bk88tqX/WheWVGvRJLBIMqQxFgD9ZR4Pg5g4gl/65+ZsbMBSYHh/NSuSGCIhX03abk7CD
	 wapQXkDqEG7bqKZ7ThqGTDTrxTwb+OWzKGwsk8MhO2gyUN66I/nHg8sA15fU4gPL9f9MT
	 vAGzIzPPRg0AAu+EmvlwchS06wyoxo+7hyYM+zR6/oI/OsC6Dkg5pXMdbhnJSB4q9Tzfv
	 /1I9y9+NHUv4cb4QcG4R1DdE04Grcz4rVMgZB6xctNHBCyW0rY68oSgCIwp+WZMXcGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036253;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=RScSdb102mADMlzQPxULfNExpEq2fO6dIplxaglSi08=;
	b=bL2I5YSKwBhQRkgHLRwF2perzl2PNcB4ZLPzPDo58TLH1bOvEI1lGjJ7uEUHztD/LxRB
	 6fhEeNxgFUwPpLEMT6lC/FiETR1SJj3ZgTJ3VLV05CZ9T8GVP7TfaN/VKQmITrDSt6md3
	 t1RTiMHlxtUsGrru0dyM+zMrP5bmgtwjUmM+6+yENGCx5rBqKnQgblSlWo+LAbUARuqhf
	 ro1kJNWYBLH36YdF3LYG+1b6ZDPtDJAYR7yGF7tTWLMhysqTjysa7t0SRkxau9eIOdcd0
	 MQZcAb5adaQeIfK99LPipO0zUSyFCv4ffq9IOdLZQxrTpNoqozbETGMeVa7uNRFyYSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZDogyP1B;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3D9606A327;
	Mon, 30 Nov 2026 10:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3D9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZDogyP1B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=RS
	cSdb102mADMlzQPxULfNExpEq2fO6dIplxaglSi08=; b=ZDogyP1B54pdtLhduo
	BmqMlUQm08FxkQWxNNS3F9WVIfXYvMk4q3k4mf7UMRdlM4AGdimWwX2VdAtpY6SW
	kzS9/AaJSoldga6Cl9PJ54CVaauneMK3V0FkG96YbnU11mUPNpTka8klARWhQnGp
	98STgLYKC9EGemrDk9EwrfWdM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3f4pvVg1rkI5pIA--.50613S2;
	Mon, 30 Nov 2026 18:56:48 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: prabhakar.mahadev-lad.rj@bp.renesas.com,
	jacopo.mondi@ideasonboard.com,
	mchehab@kernel.org,
	sakari.ailus@linux.intel.com
Cc: linux-renesas-soc@vger.kernel.org,
	linux-media@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] media: rzg2l-csi2: Fix notifier cleanup on probe failures
Date: Mon, 30 Nov 2026 18:56:42 +0800
Message-Id: <20261130105642.2449442-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PCgvCgD3f4pvVg1rkI5pIA--.50613S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7try5Cw18GryfAw4DWw43GFg_yoW8Ar17pF
	4DXay2yFWDWa1jgw48Jw1UuFZ5A3sagF9rGr47uw1xZ398Jr4qqryftayaqryv9r4kt3W2
	yw4jqr45uF45ZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pM1v3UUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RDPPmsNVnBirgAA3A

rzg2l_csi2_parse_dt() registers an notifier, but some subsequent
failures leave the notifier registered and resources unreleased.
This may also lead to a use-after-free since the notifier is in
the device's private data.

Fix this by routing these failures through the existing error_async
label. The media entity remains zero-initialized on the first two
failure paths, for which media_entity_cleanup() is documented to
be safe.

Fixes: 51e8415e39a9 ("media: platform: Add Renesas RZ/G2L MIPI CSI-2 receiver driver")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
index 64650dafb22a..6415e94bcc01 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
@@ -948,11 +948,11 @@ static int rzg2l_csi2_probe(struct platform_device *pdev)
 
 	ret = devm_pm_runtime_enable(dev);
 	if (ret)
-		return ret;
+		goto error_async;
 
 	ret = rzg2l_validate_csi2_lanes(csi2);
 	if (ret)
-		return ret;
+		goto error_async;
 
 	csi2->subdev.dev = dev;
 	v4l2_subdev_init(&csi2->subdev, &rzg2l_csi2_subdev_ops);
@@ -977,7 +977,7 @@ static int rzg2l_csi2_probe(struct platform_device *pdev)
 	ret = media_entity_pads_init(&csi2->subdev.entity, ARRAY_SIZE(csi2->pads),
 				     csi2->pads);
 	if (ret)
-		return ret;
+		goto error_async;
 
 	ret = v4l2_subdev_init_finalize(&csi2->subdev);
 	if (ret < 0)
-- 
2.25.1

