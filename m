Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458868;
	b=YJj3KZMqGsZY5CbVWGUYlLf9iR5ctPjYvCMiAGYMfOoPYSCeB+iCLSg6HN2Jn4MdEL5m
	 vCaO4XphrbKiptTd55E1/OvZnWqg+9wcTNMRKFncaQVXMBkgBIs8iiWecejOhjknXPAIg
	 XqibV31I7Tgp5yaMYM9EROauAjH4lEEvIPqxi6Hd5X/Ic/0/LG+ghQcObFKRCBQZ+G1iG
	 0dFp+WNnxxeB4f47TVHINXt00JkuZnUc6K4oiVX3mHcEjAzMwgLZqpxe6jzge9Wt1Cm+M
	 xcphTtL5gPjd+UIrTWQGCnPc7J6BMrIJAwNphLvVDY+xfB/9HMIsjtmhoQd+1E59fIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458868;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=kqXpXWTBC0K26x6l8ZkjFZRJe/g2emTvc3nhuJZq+Dg=;
	b=Ft6UWEZMhV5u3rp3xZH/MRLaB560de0TziUwgQzem/I2RadaIpFyLg0P9Bwns+nOqctS
	 3xGDTEAafLtOeoCL21X2D0CnD0SaaqM6Hs1u8doduwAyUMAANRkNBscqp9CobSjZnYBXI
	 gUI9wF1eAXiPwWkqUQs3ElAWpiBDQl53E44Xoqh2Msd9E1v5mvqjwctjlCm2zJ3vwcBdF
	 ThiOuaEzRPdKGK+V7TaNYcP8sYvg07OMzlnZAMn+DovYx7PqUDeo4v9jzhZn8RQcrAyfz
	 lJHLCZf9hXDYeuXwQ3FOewsmDXNwjuONLKyiioaWntAdyn4sOP6tbIC1B8lKZq3bMVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="TaWNifB/";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093FD606A68D;
	Sat,  5 Dec 2026 08:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093FD606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TaWNifB/
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fd310863;
	Sat, 5 Dec 2026 16:21:03 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: maintainers@bluecherrydvr.com
Cc: ismael@iodev.co.uk,
	mchehab@kernel.org,
	bcollins@bluecherry.net,
	gregkh@suse.de,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phasta@kernel.org,
	hverkuil@kernel.org
Subject: [PATCH 1/2] media: solo6x10: Fix potential double free on encoder init failure
Date: Sat,  5 Dec 2026 16:20:56 +0800
Message-Id: <20261205082057.3036190-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205082057.3036190-1-202300460064@mail.sdu.edu.cn>
References: <20261205082057.3036190-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2454adc1003a2kunm9e92b6b471672
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCShlPVhlNSENLSkkeGEkdSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=TaWNifB/hKWQJ3oIHqbF0TtTcYSyBo2XQm58i+MxENURqUFwp5P8CFq7+e/Q3YnYFzQqgEv8P9QeNy2iwaCwNogEmyHjrWyJyYUIUhKh7QTwq5iw/H2ahaPxePnQwKbyfGgemvHA84uZgL2pX5SfLRJ94Gosvo7BPY+SH3fGbv0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=kqXpXWTBC0K26x6l8ZkjFZRJe/g2emTvc3nhuJZq+Dg=;
	h=date:mime-version:subject:message-id:from;

Partial encoder initialization frees the successful encoders but leaves
their pointers in v4l2_enc. The outer probe unwind visits those entries
again, including the failed entry containing an error pointer.

Clear both the failed entry and each freed encoder slot.

This issue was found by our static analysis tool under development.

Fixes: faa4fd2a0951 ("Staging: solo6x10: New driver (staging) for Softlogic 6x10")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/pci/solo6x10/solo6x10-v4l2-enc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/solo6x10/solo6x10-v4l2-enc.c b/drivers/media/pci/solo6x10/solo6x10-v4l2-enc.c
index 91b5c4161930..a4d7872ed869 100644
--- a/drivers/media/pci/solo6x10/solo6x10-v4l2-enc.c
+++ b/drivers/media/pci/solo6x10/solo6x10-v4l2-enc.c
@@ -1357,8 +1357,11 @@ int solo_enc_v4l2_init(struct solo_dev *solo_dev, unsigned nr)
 	if (i != solo_dev->nr_chans) {
 		int ret = PTR_ERR(solo_dev->v4l2_enc[i]);
 
-		while (i--)
+		solo_dev->v4l2_enc[i] = NULL;
+		while (i--) {
 			solo_enc_free(solo_dev->v4l2_enc[i]);
+			solo_dev->v4l2_enc[i] = NULL;
+		}
 		dma_free_coherent(&solo_dev->pdev->dev, solo_dev->vh_size,
 				  solo_dev->vh_buf, solo_dev->vh_dma);
 		solo_dev->vh_buf = NULL;
