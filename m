Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043809;
	b=ujNNnPJdYBURiTG0jqdhYTbT0AUlSrsLJJAX2VqE0xGep69D5P44fNUHz30g49VS8ZoY
	 fbKTjR/d/ipAH56JYY6rvwFAOzxbKu2lOpx4CD3wsVrdAQPNeDwwhsp4DhLGznwa5Alpi
	 JLajUNJIyFgZBLKNyQqvQpbpXR96MyKh+wvVjdKqSOYyKzS40Fz0FeryknlNN4UsIGA41
	 fv35lt0SVbsIiiyQa9CW6MqJwYllogQMUTSFDRo1dvf5WthjofmmKGCnmWT7CQruG6JE5
	 skyDflp5EuUS1O1nIrY4j5ZjjPYZj1d4UrK4wpfFwVhqJ8YzTLwANS5552qTaUPONwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043809;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y2iKvhJax8688gjSfXeeocKf6ePs4UxNkXz843+SbS8=;
	b=ilMRre0Vh2/zYXX2aOz4CCay8s+fCl0EXhc0UO207n8o+EXGeEOE+xyEeqpKiclInWjv
	 WRLGFhG6f5V8e1P69eLfgaQvuWgD6ZNRf4WlRdz4cKJtOICRF5pMmKGagHN5wtkRn/nLt
	 Cm+WKgU3+/XubcSoXzGYv0NKZiurM/qFV19mKZAGzn2vTDGRIb2JbiGE7XkZRM9F5KAu/
	 X5+4oARlrXgwEaVpm8ljmrwvLpkUwLkaDcNVOsCQVd/y3WYEF0Y8Pk4RRAilkHN3IyYeX
	 Qcm4Mw5ZKxiwfkthKjyH2JxV4Enh1RieFUxw1EH8ETILKx7xFsQKlVvyWyHU1w8gZsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULv8dJ+F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E4760A261C;
	Mon, 30 Nov 2026 13:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULv8dJ+F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043809;
	b=TnvK2jSF+axLfHk520hBo38Ff6Uc5fFvFvr7OI1iMA9CSiury4A9qR6MTHTYXJ2aoS3I
	 WWb2V9Lfk5OK6vFFkeTIoGW03+5OxeUTOJsr/KBC3dKv5sMfdpbeaAhny0IfNj39WS1NN
	 sZiYlzfGpYCXrMFLYxoHbVJpVfKSYK8J4g1L0CXKr9Cr2pgGan4Hp/9qsMxY+JBpTZdbg
	 7KT3OxZi5oS/nhWt9WJILDpUzEt/mWOhVlCm/m3bR1dYNCDAWoQuNJ6391pa1YePmd7lJ
	 M6hykpC57fKkVZBNzFIanrxHeHVRCRAzWC0QT29ECPu3Lo4XaZj/z5iMpnWcbGp3pog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043809;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y2iKvhJax8688gjSfXeeocKf6ePs4UxNkXz843+SbS8=;
	b=BtmncookPQnR1DvGZt/Q9soD6HUBCRQgeZZOz7wwQkPw5FGKlqT2cUiYYOFDnjxHjLCE
	 p+tIsodgeQNJWoyafudvu60cJCtrna3Oab/vOfqs1Eh2u9z+UR1ZMtuopqd0C6MHlAYsA
	 oWMRoTb9sETkcgeGRUoRgRtQMRqTGGqvj8O0fHAN1wLX8NSsUp0Ncbrg+rLSew7KIxw4u
	 V+2+5YiTRbY3LxVN52dRjo7JSyK/FBusHxFAlGSkpmuAH3aywUWZpYPPmKG+Kb430/eOc
	 ChQXj6731gOt7aJjJQdNQn1U2hpmoNyppssHVWeMj08WjkzO025WIuCJjO5RUaoJ5Mg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F5471F00926;
	Mon, 30 Nov 2026 13:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043809;
	bh=Y2iKvhJax8688gjSfXeeocKf6ePs4UxNkXz843+SbS8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ULv8dJ+Fz1gQdZbnSodjOBt9mqQnZfLKvdpisbCHNvpwqRmO5IMbSoBUo9Sw3kJy8
	 SOpi7nqldhrCaLoZQ4r0/P8MiHp8XvR5qFxeIz/BjD1HFrG99OM5LyU9Z9bzlV4SPf
	 e37yLlOda/Xzeg7jFo+UbkrzY441OezzNkn4/Lum8m6j9xucomVMa93J2cKpeS+gQP
	 dvlX7D6Xlj4iPN8Xnkoayrqz70gEQLTBHJHEeDpTP7KDLhKNnzsVzd+escrFymYrOM
	 TcEeidaFGUdtWPKr6c9ovN6nhzlrwBQHedPBxirk+/SdXeUq/IwWHpHoxh8ZjJVC9H
	 2P6BUWpQ+uajA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D55BF4E897;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:38 +0900
Subject: [PATCH 7/7] media: s5p-mfc: do not fail V4L2_DEC_CMD_STOP when not
 streaming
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
Message-Id: <20261130-s5p-mfc-seek-v1-7-6787e278c1d1@docomonet.jp>
References: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
In-Reply-To: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
To: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Kyngmin Park <kyungmin.park@samsung.com>, 
 Kamil Debski <k.debski@samsung.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=1464;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=32yxRqV/u/qwk5znMoYrDcAz5suMgPsyf9E314Ibof0=;
 b=DhrdoHkXvdb9C85K2RIe0J8be4vSkKn8aJn/IufC8q2f/XbHjDCJdvwtDweXx8mA1ONJsrROi
 xZeGSKqJG6fAID+78KzlB3SCr2zFL29Gy2aGphER32tJV4dZ/aZIaq8
X-Developer-Key: i=y-asai.0816@docomonet.jp; a=ed25519;
 pk=jkd95ViSn8i/X3oPMHYG1A8mae8IOwOKGE64kzLqC5c=
X-Endpoint-Received: by B4 Relay for y-asai.0816@docomonet.jp/20261004 with
 auth_id=1110
X-Original-From: Shigeaki Asai <y-asai.0816@docomonet.jp>
Reply-To: y-asai.0816@docomonet.jp
Content-Transfer-Encoding: 7bit

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

The stateful decoder interface says that VIDIOC_DECODER_CMD with
V4L2_DEC_CMD_STOP does not fail if a queue is not streaming; it only
does not start the drain sequence. The driver returns -EINVAL when the
OUTPUT queue is not streaming, so v4l2-compliance reports:

  fail: v4l2-test-codecs.cpp(165): ret
  test VIDIOC_(TRY_)DECODER_CMD: FAIL

Return 0 in that case, without starting the drain sequence.

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg and
v4l2-compliance 1.32.0 on a 7.3.4 kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Fixes: a34026e75bd1 ("[media] s5p-mfc: Add support for EOS command and EOS event in video decoder")
Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
index 6b52617254d9..211301d902c3 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
@@ -885,7 +885,7 @@ static int vidioc_decoder_cmd(struct file *file, void *priv,
 			return -EINVAL;
 
 		if (!vb2_is_streaming(&ctx->vq_src))
-			return -EINVAL;
+			return 0;
 
 		spin_lock_irqsave(&dev->irqlock, flags);
 		if (list_empty(&ctx->src_queue)) {

-- 
2.43.0


