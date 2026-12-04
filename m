Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391110;
	b=au2X0tRstqlYvYQMgSbRcP1TVOD24k3uBRN+wA2GLHUbZWV/iszjWF1GVVApJspjdVd3
	 TCZFLsZHjc+dltdohaWZCYkh1iuOyPCKatH0kCRPbqxF5F1imJgiQ1fV5yIahSEkPFSv/
	 hEKBGyxjsqczmXCA7kdzfaGkNRw1aKj2pq6IQb6DZ3gU6jSo6dMP841qhF6baNIQN7R7k
	 ZC4ymy4TzUv0TwyONZbWk5K6nMKCT58utVnPFv59RZbiylXsQeVQO2/5B8A5R+WM/ob/z
	 LCECbJdefWU3haBQajniMAXtHc9Q2k4hVhqI87UWQp51Xhw21ckeIa7RmTCSYmz0H2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391110;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Wo47aGUYqIk8YOBUbuW1b6pECu/6nvgd2jgff1eTjeQ=;
	b=W/h8qkhnzpkU8cCEiYkL82SLMFUz4sETrzVmvvcIyRDZ82Fbj7MUql2GtH6m7Xf2dnD9
	 HVxTSUCXsyV5eZ2cQ1zrh7g5pbPrDrbodR049xjMtqdUib1Ax7BdSHZpUERCT1hHGddlb
	 N9Kx1woJt63ovjYgpwfY2owjAX3y7JEuuhOvAQVSIOkrjLAWoC4J1RjCZaS4iiM+Tnqkp
	 yZykjkPbuGMfB9bcZlwreTZhWOHeCn/Z1vi+gNROYqR4IWytFLezEOs6y2lWvB3cOc+65
	 bsbZWZtAdCyhhc0R3LWPChC8JyRhUa0NHlsmwqjN71ok5LOFfWafZ90Jr0exlpojBHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=NG+QlTs2;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097F7606A322;
	Fri,  4 Dec 2026 13:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=NG+QlTs2
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc2e689c;
	Fri, 4 Dec 2026 21:31:45 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: mchehab@kernel.org
Cc: hverkuil@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: go7007-usb: Fix potential boot firmware leak
Date: Fri,  4 Dec 2026 21:31:34 +0800
Message-Id: <20261204133134.1954814-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204133134.1954814-1-202300460064@mail.sdu.edu.cn>
References: <20261204133134.1954814-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa24140f21e03a2kunmc1544a8c448c7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHUxPVkkZS05ITUgfSxhLTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=NG+QlTs2akXOLgEkfUeyNx5d3uLTfR+Z06aEZeX3odwFrGgZGv0kOOQQ+d5gM4+qr2QKQt7I1cjRRyDqGH2K9IEwi7bolAxjKRFHwmKypf0VwpsnlFFo9nFgi6t1FmFw2DU1RmJEav29MhfCLzKplSJzdvg6nvklyupJ5ImpofQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Wo47aGUYqIk8YOBUbuW1b6pECu/6nvgd2jgff1eTjeQ=;
	h=date:mime-version:subject:message-id:from;

A successful encoder boot leaves a firmware copy in go->boot_fw. Later
initialization failures free go directly, bypassing the normal release
callback that frees this buffer.

Free the cached firmware on the initialization error path.

This issue was found by our static analysis tool under development.

Fixes: 95ef39403f89 ("[media] go7007: remember boot firmware")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/usb/go7007/go7007-usb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/usb/go7007/go7007-usb.c b/drivers/media/usb/go7007/go7007-usb.c
index dc5b8750a110..e143a51f4e43 100644
--- a/drivers/media/usb/go7007/go7007-usb.c
+++ b/drivers/media/usb/go7007/go7007-usb.c
@@ -1329,6 +1329,7 @@ static int go7007_usb_probe(struct usb_interface *intf,
 	if (go->i2c_adapter_online)
 		i2c_del_adapter(&go->i2c_adapter);
 	go7007_usb_release(go);
+	kfree(go->boot_fw);
 	kfree(go);
 	return -ENOMEM;
 }
-- 
2.34.1

