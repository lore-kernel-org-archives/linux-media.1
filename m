Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916164;
	b=A2Xk2fllU6qUsAQuGy7coEcdILYuu+hVlQuyZ7YhK4PNRDrSUMJXgL17EvC+bDOP+FTp
	 5aWeNGWiIDqD0hv2tNAMhT4dExhyDsYOQfmLJeOy190aapmksuj7HR2HRhv1kHy/GkX4/
	 Af0ptmO5yh/Syan6nDuW6Cs28O9Cf3UUld99J8iHFFMSnwWIAf8OqTpmtWHO5WxB5hCKQ
	 ItOyjgRS626o/2mAytCqCdaWrJHOs0MIAKevO0ZkGTSuRltON+tnhVrG2FQ/VLxObR1Bw
	 1JK6ahS+BOSyfITsy8qsJhQDDrLwGbEo8l0MvNujW9fwr8sFQ4DSICnEffq44Mvsf7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916164;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=nAl3zBgs+VKDm8ySUTdEtIXqd/A+LczhLzywRwsnDYU=;
	b=S+A5YLN5rzGq3wVRIaVq/OapcTtuPs6jlYCRJ7AWU+9hTWrBPUF9fnmwj2NxcMLy5faX
	 gCvwcvtdcrLLidDd2P7+z8FNQJ5paX5iM8HKDbd7czaJDmia68vMcWlSO3CuIzDeLFWVw
	 aMhlYQTyOb7pX0CpBBSHLyo7b9wuRZzzeJM3INcDt4LhIM8uv45qB2HrbzlKQlUBIMiHz
	 oYrW3QkGA7kUEvZcsOCJxgfr4dh1RJYTmFeGGF6X/Y+jSoPDtEubHlwLurh9UtqqeI1CE
	 Irsx2VNmf4VeKMVln5wpxfAD1QIpbq8M6Z5IqmB3N9qmv8sRZGkCkiizMkIgKc7FlkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ev1paIIp;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C46606A331;
	Thu, 10 Dec 2026 15:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7C46606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ev1paIIp
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079c4a1c;
	Thu, 10 Dec 2026 23:22:39 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: laurent.pinchart@ideasonboard.com
Cc: kieran.bingham+renesas@ideasonboard.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] media: vsp1: Fix potential LUT entity leak on pool failure
Date: Thu, 10 Dec 2026 23:22:34 +0800
Message-ID: <20261210152236.445219-2-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2608ca42503a2kunmc188013588fd4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGkwYVk4eQk9CGU1OSE1DHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=ev1paIIpQSJ0LoPVIMa1RcEUVlt+IagQ4qXtdD/qPLProyAr+hmYVAa905fir+drC3AVayi+E/g/iXA5fTPwS8TH08WoinVPzagCfUSpI4mqo817Rh6pdOMS0VO6ymWoqvkuvMgoVCsnjlTQqiD3UENhPnlJHlmkNzQ4fARL+zU=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=nAl3zBgs+VKDm8ySUTdEtIXqd/A+LczhLzywRwsnDYU=;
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
 drivers/media/platform/renesas/vsp1/vsp1_lut.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/renesas/vsp1/vsp1_lut.c b/drivers/media/platform/renesas/vsp1/vsp1_lut.c
index 6433b5515ef9..67a54478ee7e 100644
--- a/drivers/media/platform/renesas/vsp1/vsp1_lut.c
+++ b/drivers/media/platform/renesas/vsp1/vsp1_lut.c
@@ -193,8 +193,10 @@ struct vsp1_lut *vsp1_lut_create(struct vsp1_device *vsp1)
 	 * both the queued and pending dl entries.
 	 */
 	lut->pool = vsp1_dl_body_pool_create(vsp1, 3, LUT_SIZE, 0);
-	if (!lut->pool)
+	if (!lut->pool) {
+		vsp1_entity_destroy(&lut->entity);
 		return ERR_PTR(-ENOMEM);
+	}
 
 	/* Initialize the control handler. */
 	v4l2_ctrl_handler_init(&lut->ctrls, 1);
