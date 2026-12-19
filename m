Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648235;
	b=d3RUHEzal0sfZXHmBx/KtTqP0K117kgLhw3yxxVM/7JQYn70YwFoWi8azTAwxRcBoAx9
	 J1FmQYEHfzfjWyoHB9pGaB/738tkQEIE4w6/3J8K9tviu0WJY1QUfxqY8jmJwPeqOAMQC
	 WJ01Ob5gjAWtDScEY8ek100SbsXX+64YdNBW4O8H6LYLeyqPygmvfXQVXqOl39/zUPB+T
	 zuLZLNl1o1gjI4rlUn+5x5djkg++xShD4nusD0BuaJkQ97+4pU34x8rcesOqPG+mY7AMC
	 dxkgBbiJoHM4PbUzKMBgPN2Ln66/5e8/L2Q3Gw3ylwHa9dPrREhwdNEMcm1B6/i6ujA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=;
	b=EIwlXK9cEIUjupnjyGRfbH31gveph/EtJUWDlfxf1sZKaL36MP0N9X+wOxx4AjXTUku+
	 daNyDGW3YH+muc7czWAhFe4fFTlRZz1WohsAWilQOS9+mkaI78bgu3juaOf649vt4WhOe
	 KMpXriIydu0O0XEiXbbZ4Otwu87WEFM2O4z9iqjqcaXGjERQt+L7G3XAx9CMA4dpfUs/H
	 5hvotFiXIxjJohhcPR/tOq2igQjHjpEmGsankf6sVz+yvD70A32KTr8z8DA/J84dQgHoB
	 lzVcoQMujtwbJKnaqS5eviRqXVnLAcvUCTspSgycsx4bL1O4sgavdBi2m8haRAtUXAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvgFW+0d;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7163606A32E
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 02:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7163606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvgFW+0d
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1202055a91.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 18:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648234; x=1798253034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=;
        b=mvgFW+0dbEvGDlwMtKMFdInVvFptj+Vy5Ev0+7+svN2JurnaGu9Uw6VsZApMLMKzK3
         sQb9qpcbJGHBLFYmFTaN13DusBIstzEj5IhVKYS7lg7JB4rQNRKshPbbcQ29fjRfQsm0
         F9hXCh5CbId7+XOcg7PF48W6QXusLbU2/9fnIK17213Hx9RmmFiFC+0SjZxy9Ll0KRUb
         rPuwJZDjVLvCYeNB+4Bju9ikdiI+PtBZ5FSgCGtwx0R9/vwFOdBJK/n3KwfAcv5orWui
         fCr9vfG/qHg8kfVGBEN/Cap4lL/8RzJwMPe+Zq7jOFZZnQf7ejLtQa+B8hreoQfhmxJu
         VFrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648234; x=1798253034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=;
        b=qtVhxf7am+LuWWMU0LMTHyuDfICIkVoNw27jKaQeSFvYACXSde+OpYND55xNF7j6xx
         4zQFhY5lg8RGeOp4+Vkjrvk9MFtLH0iB9HRcOyTsDHSGaPSvIvtkSklEXZ4/4g0NhEP6
         t9WBI92DrfB9MMgNSZ8ETYG25n4GxKnantkwVVE+Y8bvbVwC9fZObfa5GN9BOIhbIY/M
         IzwQi45Amkkfk8u1FFeRBfmLtSHArAkK6823rcxiz/Z40YHVOdA2IdziJY2SXG03L3sG
         h1j4hU0C/V59Ov7suGTkneXuyOn3vbHtQZ5ae3XxEjjAgJWXg9dsBmYgXk81Eq3oZoSz
         Qftw==
X-Forwarded-Encrypted: i=1; AL+hErHb0shSUNUyTFwsPYXnmHSpFEGOGC4cmHQzLXks5q7ZtN9d1mWAVV09yZnA+wC2Lh9UUhWI/L7HuRVS+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEEBqUi7U51nT4mQev2YuKc4oC3ExzuQmyfHumOLqgRr+HgcSqR
	Amd4gc4DsWVSpAk7+60bvgExzbi8MD1u8sl5Q8guwPYN5kScUK2vvC+S
X-Gm-Gg: AZFdTZfwo0asCmufA3wkzv2upRcUDlJUnxegc9L2G/FrYzoE//m09aWAGJgzFqKkcA4
	jvbUlU5qRFrxpoITGc8l/9EB/lGefN+PUewKrGiRdWKggML7X9Cb+Xcb2Hjmri8rEsQfwsL0u4A
	LhMcZqDgfp+GDfQUuApcSYzfh1MIyQ5I2PE4MPlf12DO0yU5DmLtLdbV9APLcu6XhVcIkK+dMwI
	pA3blpXWXtTATfbqpkFIQJQb43aDvipurkHLNhpesE9GGeNobysGycwyayWbgFjPWYfe6QxXUuS
	n/b9UPxOtf4RViyqcqDz8Dnkex8UfSxI2k4Vbu6hUEuUqG/grEGiR4UylB48BxCxkBN6Ahlf6gu
	Xx+D/tVF43Ger2ujex9lSIc4XG8MqwaoslNYTEh1jB/dLSqIhzVUdm9hmife0jMkLNI/ip6SfEw
	3VaXNFqAEYS6+CH4dbVm0/hmC4pZbal9Pfe6ozSJlXxolJv1Pby5U0ZDbunxfdhnnyeJK3Bhazq
	RwUwnD4GPLdlyMeKNYJmZMSCXEdb3xD3M5JmIiRapMmGrpwcvNX2L3DynnbvSv6aPfYROpbhaQY
	EsdXkzzCT4mcxFn95U5Zrm+6j3e+rrNs8B4lb/LW2w7KNa8PwSRMveAR1heSRpwVDHbav3LrKdt
	rZxchZ17AM+4IsQ==
X-Received: by 2002:a17:90b:3c88:b0:3b9:4abb:b3de with SMTP id 98e67ed59e1d1-3b9b696208amr277263a91.42.1797648234030;
        Fri, 18 Dec 2026 18:43:54 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n058152046078.netvigator.com. [58.152.46.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm3667419a91.3.2026.12.18.18.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:43:53 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Dawei Feng <dawei.feng@seu.edu.cn>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] media: bcm2835-unicam: Clear dummy_buf_cpu_addr after dma_free_coherent()
Date: Sat, 19 Dec 2026 10:43:40 +0800
Message-ID: <20261219024340.2243100-2-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219024340.2243100-1-0xbeac@gmail.com>
References: <20261219024340.2243100-1-0xbeac@gmail.com>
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

On the err_dma_free path in unicam_register_node(), dma_free_coherent()
frees node->dummy_buf_cpu_addr without clearing it to NULL. When
unicam_unregister_nodes() subsequently runs during unwind or
unicam_remove(), it sees a non-NULL dummy_buf_cpu_addr and calls
dma_free_coherent() a second time on the same buffer:

  DMA-API: device driver tries to free DMA memory it has not allocated
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   unicam_unregister_nodes
   unicam_async_complete

Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
Cc: stable@vger.kernel.org
Cc: Dawei Feng <dawei.feng@seu.edu.cn>
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Split out into a separate patch, drop the redundant change summary, and
  move the note about the earlier unmerged patch below ---, per Dave
  Stevenson's review.
- Note: an earlier unmerged patch addressing this same dummy_buf_cpu_addr
  double-free was posted at
  https://lore.kernel.org/all/20260515152529.1007540-1-dawei.feng@seu.edu.cn/
  (Dawei Feng is CC'd).
- v1: https://lore.kernel.org/linux-media/20261214171834.68328-1-0xbeac@gmail.com/
 drivers/media/platform/broadcom/bcm2835-unicam.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
index 6cb284b..2832fce 100644
--- a/drivers/media/platform/broadcom/bcm2835-unicam.c
+++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
@@ -2362,6 +2362,7 @@ err_dma_free:
 	dma_free_coherent(unicam->dev, node->dummy_buf.size,
 			  node->dummy_buf_cpu_addr,
 			  node->dummy_buf.dma_addr);
+	node->dummy_buf_cpu_addr = NULL;
 err_entity_cleanup:
 	media_entity_cleanup(&vdev->entity);
 err_unicam_put:
@@ -2381,10 +2382,12 @@ static void unicam_unregister_nodes(struct unicam_device *unicam)
 			node->registered = false;
 		}
 
-		if (node->dummy_buf_cpu_addr)
+		if (node->dummy_buf_cpu_addr) {
 			dma_free_coherent(unicam->dev, node->dummy_buf.size,
 					  node->dummy_buf_cpu_addr,
 					  node->dummy_buf.dma_addr);
+			node->dummy_buf_cpu_addr = NULL;
+		}
 	}
 }
 
-- 
2.53.0

