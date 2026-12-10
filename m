Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916165;
	b=zeEgVaKcENCYWbUmpnfepvCLVH22Wu5olJS6wMg+BCnDXSn8OLEdDxqXPK/+3GOH/7lZ
	 CwGRmb1AJLVZzz0l76LqEI+x4AcavV6sMp3pA698CfkYwqQSLzy8C7J6y1dG0HNY1ktOi
	 A7AFEdazf8lFDlUTcP4aeTx+03ofR7VoSulULa+03/gcoKZiVYlPonap42DDOmip5Z6zG
	 X7ntogzSiTb/Tb71oOktczDCcGKsdTbn+1Bg01hiLkGyejIVNSTV66tq8Zfp283Ko/O1u
	 dTshMyAitBo1nGi3FP0ofyfXdMK8/zo/Wf2n6wQ3Zh+XTBFRKvtKQbqSk/b6On+Xyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916165;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=wMbjlRQUYy5p4wOByF03jEZvKrefFF7XnWNRW7spWPo=;
	b=bhURNH9wELTrppiQBBTRnQWZF+6NhcLbvPIFr32XytEUSRVB/wpH6Zw6oDMLirD/rUnz
	 74INwqCPqvzoSDyDdhxKD7uAmMek1NGzIF/C4HnUt3Fs/DVWT974UdUiosFMQIBTn6AYL
	 E9epYlbTeE0bRteD9PW7xoVK7tUJCc7SH8NGetgzErl6A0lJOBpdAQfk2a7pYchUpmZi0
	 3vYUaCsYS1koaa0SNeu6CQH5Ksi4gk5BAdcIpN9tGMehejFiicHXwX36Ksh2dHqKU/oQe
	 L5y4YfLsSic6UpwYZrVGVWaRfXDG1wv7wCDj3L4S8hrW2U1il0MDzf+VllM8/InhYhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=V9ddvS5+;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BAA606A335;
	Thu, 10 Dec 2026 15:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BAA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=V9ddvS5+
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079c3355;
	Thu, 10 Dec 2026 23:22:40 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: laurent.pinchart@ideasonboard.com
Cc: kieran.bingham+renesas@ideasonboard.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: vsp1: Fix potential CLU entity leak on pool failure
Date: Thu, 10 Dec 2026 23:22:35 +0800
Message-ID: <20261210152236.445219-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210152236.445219-1-202300460064@mail.sdu.edu.cn>
References: <20261210152236.445219-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2608ca82e03a2kunmc188013588fd8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ09NVh0eTRkdGBlMHUweQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=V9ddvS5+ky+BZx/yWPEzfNijAA/jo2Sz+lZYVtE4V+Pw5sRXtQ4aIVLLkpSdKGnuKS+NrXwLH6618xrEQkGD4ZRXv6pKip4qq79GAFNlmef4ZZMunENt3Y0et2iPji3JrvQOIziyREOLDN0OA5T14TVvVSlsgMzjsCJSHym4idU=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=wMbjlRQUYy5p4wOByF03jEZvKrefFF7XnWNRW7spWPo=;
	h=date:mime-version:subject:message-id:from;

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

The entity is initialized before its display-list body pool is allocated.
On pool allocation failure the constructor returns before the entity is
added to the device list, so the outer unwind cannot destroy it.

Destroy the initialized entity before returning the error.

This issue was found by our static analysis tool under development.

Fixes: 5d7936b8e27d ("media: vsp1: Convert display lists to use new body pool")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/platform/renesas/vsp1/vsp1_clu.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/renesas/vsp1/vsp1_clu.c b/drivers/media/platform/renesas/vsp1/vsp1_clu.c
index 4b7d07d730da..4c21b0a5e616 100644
--- a/drivers/media/platform/renesas/vsp1/vsp1_clu.c
+++ b/drivers/media/platform/renesas/vsp1/vsp1_clu.c
@@ -234,8 +234,10 @@ struct vsp1_clu *vsp1_clu_create(struct vsp1_device *vsp1)
 	 */
 	clu->pool = vsp1_dl_body_pool_create(clu->entity.vsp1, 3, CLU_SIZE + 1,
 					     0);
-	if (!clu->pool)
+	if (!clu->pool) {
+		vsp1_entity_destroy(&clu->entity);
 		return ERR_PTR(-ENOMEM);
+	}
 
 	/* Initialize the control handler. */
 	v4l2_ctrl_handler_init(&clu->ctrls, 2);
