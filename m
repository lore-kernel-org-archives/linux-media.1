Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391103;
	b=xeLSF9WwqYz+KlAfZLjwcIKR2UGjJQWWFrsBcFKshDd130Ot0ly/5Tw/CNWj6vtv6VO9
	 y6PJYQ0u0LwlqzuDNn4A4OkoKFt2lYvTpNbYJQULdwuU4735RJoNH8U+PubrTkMFpZO62
	 lLNQHYj9rd+OJHJ7SF2EQIkRdhFcWS7IV7+VgeGH2DUvGDbnRrDyaTxBlTkckRNdwFmln
	 AZcs4GytZetjQCpALp8rmAa1lpVsr0Q8S7xWqAafz3ALNzVF1kGF0lbyXQA0n+j4Z1yr5
	 UiNrDrqRvpv9gsikZkqXY3HHoALZJZNQYhqLgueSc4nKf4GFfpZRGs4rN6nOge7bfbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391103;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=X93BBXO2mC0Vl01Mj6LOiUROpq5J19OVRY7K8VX6lOo=;
	b=JqrQBLbs1+tIiklojA3itYX2GcGPhn477yEDyRHDPTIfjytVex7Qq5j7q79kbKEiT0ry
	 A5zGn8T7vJKTklZjGrRbi+eudFvAyi6POS933V3OsHbWpNbctcBFnxSJvrFUWPo83uO0r
	 2xSQnNhjRVZMoriwxoUSb5VkFEGeJp5H5Obzmat/MVKrOS1s/wUzuiEovQESQ+0/8Q0r/
	 zwhC0u5DKjFukqoUT2ocNxsCan4LxBTiuiJeuu3lNQ2ZW2ZqgNBOAxWI1VKRBJ90JjfRc
	 lp8zvlGKDWv0XExIx+7yPhooSRN1EB3XfJ48MXFj0PXZSLv4qJFkyVgy7f2BF8r5H4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YvaIw4d6;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C24606A68E;
	Fri,  4 Dec 2026 13:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C24606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YvaIw4d6
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc2e67fa;
	Fri, 4 Dec 2026 21:31:39 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: mchehab@kernel.org
Cc: hverkuil@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] media: saa7134-go7007: Fix potential boot firmware leak
Date: Fri,  4 Dec 2026 21:31:33 +0800
Message-Id: <20261204133134.1954814-2-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa24140dc9503a2kunmc1544a8c448b7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHxgfVkJDTxhPT0IdHkgfTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=YvaIw4d6Eab3EAVVkxUUjU1X6C5PFC1324STJrTQ/WpQqxAoV0gOy1yTLuO6+rwzhPIaC5y+3Ob1FddTVcXeun/0M04+Y/b/Yg+qu85/KIVPujcY78H28HenvV48RsgWDjrETOTYCxIWKVpWmT7mtGCpbwfmpGzaR0VhEkUYHao=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=X93BBXO2mC0Vl01Mj6LOiUROpq5J19OVRY7K8VX6lOo=;
	h=date:mime-version:subject:message-id:from;

A successful encoder boot leaves a firmware copy in go->boot_fw. Later
initialization failures free go directly, bypassing the normal release
callback that frees this buffer.

Free the cached firmware on the initialization error path.

This issue was found by our static analysis tool under development.

Fixes: 452015de2e2a ("[media] saa7134: add saa7134-go7007")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/pci/saa7134/saa7134-go7007.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/pci/saa7134/saa7134-go7007.c b/drivers/media/pci/saa7134/saa7134-go7007.c
index 1f4d771793a2..92925bb21518 100644
--- a/drivers/media/pci/saa7134/saa7134-go7007.c
+++ b/drivers/media/pci/saa7134/saa7134-go7007.c
@@ -466,6 +466,7 @@ static int saa7134_go7007_init(struct saa7134_dev *dev)
 	if (saa->bottom)
 		free_page((unsigned long)saa->bottom);
 	kfree(saa);
+	kfree(go->boot_fw);
 	kfree(go);
 	return -ENOMEM;
 }
-- 
2.34.1

