Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141725;
	b=Ljcg7R7CwUQgveAvVpvCQsfJQelppeHSIp5uMOYVc9FBotR7IWVNoBPkdaKbNAtJNab4
	 SBkq8QG/1SumB+Tdi3b9sUZXCHCzYNvU6H3Z/HdkbBFqDuUnvuSDY3q+Yxsc3RlaeRLOL
	 TaEKgKjT9qWXAk5NDKxQLZwh5muyvOhk1Q9XxVRCGT2kG6NwvULylOpTFXOdNuitxFRwj
	 VYioPHIb9bHz1AS+JHCEgsRJ3K1wt1RmRHrLiG2DJw9oXU1gzy+hCot66xjBZCIaxQzyH
	 m29njyLetWVrAB9nhAOb5s4zmwvBlk8sAtM+BwrqfPLH06iG1Tl9UylKuWCgmPEx7rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141725;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=BezpjV/OTSHQc53xa4uJd/qwe8qu59KhikglS+lZbnA=;
	b=ns731e2lCt5wpMh20FJJ5K1CGiXFc8IXZENC2N18W9dVh+Z4Vhhwx94YbTaLwWtsdaFn
	 j52pPoPS4H6rk1GKOXIOK1SZUFrfswk5zQJO1cXYFNu3slm+/6TEvoH4hZcrBpi2Zw+oc
	 yXb1PpSs3oot61EZlEIh7zTWo1ZBZhYB7rUvhbDpBm4JasdRyV4Xrvwjg6FiGPGgEvMqM
	 L98mMJfBInqhMUtJboibQFkCkpEEy4nIjD8Z/Ce9zCTOE5Fqe4PgTAEkwvPU1g452FIYI
	 L5P8V6TPCo0tuWD3Qe3AzxIeRCkemKnNOy60i3rtseWY8MbEPitSCMqtRpue7CbgqrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lVeE65h9;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DC2606A327;
	Sun, 13 Dec 2026 06:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4DC2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lVeE65h9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Be
	zpjV/OTSHQc53xa4uJd/qwe8qu59KhikglS+lZbnA=; b=lVeE65h9L3FdamYFbu
	i2/QnySzC7I3ZTVwvonlIyNihJnDPfKPlJ/G+xMylnmf+hZg7e0Q+aCZjtahP7X8
	/OrMDxkWQjUT14APsAkiiZNPacSIAiHkAxDj/vjAwVu5o2c4QEh/kZ9cIRkPE1JU
	ALb+HGx3zwG6sMHz0rPp8LWjU=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgAXhHiqNB5rt7ZRKQ--.41746S2;
	Sun, 13 Dec 2026 14:01:15 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: tiffany.lin@mediatek.com,
	andrew-ct.chen@mediatek.com,
	yunfei.dong@mediatek.com,
	mchehab@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] media: mediatek: vcodec: Fix VP8 working buffer leak on init failure
Date: Sun, 13 Dec 2026 14:01:12 +0800
Message-Id: <20261213060112.946974-1-fuwh1120@163.com>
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
X-CM-TRANSID:PCgvCgAXhHiqNB5rt7ZRKQ--.41746S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrurWxKFW5Zw1fXr1rAF1xuFg_yoW8JF1Dpr
	s8KrW7uFWjyFsFvr48Jw48Cay5C3ySgFW8Ww1j9343AryYqF4xXryvya45CrZ7AFsa9a45
	Zr1q9w17XrWavF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U88nwUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7QuZOWseNKvI0wAA33

vdec_vp8_slice_alloc_working_buf() allocates four working buffers.
If a later allocation fails, vdec_vp8_slice_init() frees the instance
without freeing the buffers already allocated.

Call vdec_vp8_slice_free_working_buf() on the error path as done in
vdec_vp8_slice_deinit().

Found it by a self-developed static analysis tool and compile-test passed.

Fixes: 7a7ae26fd458 ("media: mediatek: vcodec: support stateless VP8 decoding")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 .../platform/mediatek/vcodec/decoder/vdec/vdec_vp8_req_if.c      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_req_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_req_if.c
index 391e789a5a13..6d9b92a470f9 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_req_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_req_if.c
@@ -309,6 +309,7 @@ static int vdec_vp8_slice_init(struct mtk_vcodec_dec_ctx *ctx)
 
 error_deinit:
 	vpu_dec_deinit(&inst->vpu);
+	vdec_vp8_slice_free_working_buf(inst);
 error_free_inst:
 	kfree(inst);
 	return err;
-- 
2.25.1

