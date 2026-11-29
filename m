Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969606;
	b=5fY3ZcAI0P1HsqL39rlladSGFTtn5L6b2tjXDeGsWiQ61o9FP4uiEO+CAwDRFdmakSMu
	 uB0W1xfW4/Yc8WTAXy2KHBzo8u97QuQE+L4qtRUlbFVbnYjxgNLfm9IcHuaViMGFxrK2e
	 6k4rSY6HdjQ+JAkp2xi1WCSgfB1VfnZwJjR8vPtZuoIWSLIiT3Pi/PMDrZAEKuspWGkOU
	 r0fSIewLYwBVzU7vlBpBJVBcWHeT1XHehy7ksHGFplRwHZz8YCqBTYgKC/pyyMHru32sl
	 FXxGUsbrIcuFOfU7hEtE2RRxwWAa19u1/JNeK9UOV7ZW55+c5CgtU/uQW7AuaGOjf2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969606;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+uYIus2Ak8Tn9Px2gZQpwWNBfA0qTRCZF83NHkc1yV0=;
	b=tdkgBwnohlF+Z+mP8GyWaDeWtw1mFznITA4hM6WKlgs2MrqpYDBr0iX//Pj4RkiwIjSI
	 +Y1Ra5K7pXg90cf2RpSIti9+UsJ7x/u/4gx7O+3NSqgB0M/z8mc+MMTA/efPYmY6AO3gX
	 LBsy12qgMGsj6+7BEiP39lL0taxBIH48TaC///JuoR4m4EwiTFtYqs3bDAa+cuJTQnE09
	 GUToNSwH0/PTzMVBFs0bde4oLjuHzrCsyaGBgm5vNt9dkqOF5lP4nbjrM2wEeDhNt3WiH
	 Y+aXkBENcFeZJ6JnlRdeKFcrM4EreAShRJaC50j7V/+CV72dQwYMs4ImK78uRHrz4fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=zzMgzKXv;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1964606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 16:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1964606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=zzMgzKXv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795969600; bh=+uYIus2Ak8Tn9Px2gZQpwWNBfA0qTRCZF83NHkc1yV0=;
	h=From:To:Cc:Subject:Date;
	b=zzMgzKXvAbyEmFnWcgxZq3UPF907CImZfI0t8+eeVrsu7vOYV7dzzFyFIGh4F5QiI
	 S/Xp31bh+/XuIR6c1uiTMkld91CGDAXcl3i7yJ+Y7ufXkeYXlfTt9EE6wl3bUv+Erh
	 eD9SslAttk9jau2gJkrzqUz6z0wu8k1MVwMutIX0=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 6A40349D; Mon, 30 Nov 2026 00:26:36 +0800
X-QQ-mid: xmsmtpt1795969596tg6n7u3qu
Message-ID: <tencent_465AEB48C8BCD7021A13B8CC4C580DB67407@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JulTtTtPYCD57Y0Ar7at4ycsEeLYYsyoHjJ5ZFzSG6ZB3ukGaYdY
	 DKsxQOcPpdJtkvduCf+V9fgmDhf5MJSzDB/A7aYtJ6PvOuXpRWdhT9J4EST0bhgwMvNmQpdHbj1A
	 j9XKBECXWuzmLSDLA0IHgnZwK80nYnfozAVtD6hmdDKhAxBwe0gBLilxE3K0WqzUH3ESKCKkqzyl
	 J3RGsdMqI3GVktYWFUgc3vgxRQG49TMGHG8iQElZxBovKCb0PxIdjPi9RRmvXJZ4OuKqTi01Tm7m
	 fHFY3W8Ch0+hgFM0ycbiD1WLZyQtLazZqYQ//+VBYuYNSLrFYIw0BtJbkuomQj8c7jo8aasy3gTr
	 hDk5Wt/gXtBGzBJ9/GT9JDoHy/kPJs6ELflhN/4NoVXaqWZAsLH9VutAobNcQEeNzuR3f135Ugc5
	 Mv4bZaELJy0rhcQ25kTSyfpLbh4Eug4GXqiWb6vUNxQAMZFxmxKekQ5zyriGp4R8Imci2LC4pCb+
	 phKPOLvnCR/8YoqMvk8qpUTFrAt3JJ1xSO2jZG65bW3EhBujUhem3gXJ077e4J3WYp1xQScF+t15
	 1qTGikBoIsGq2beO368me70qan2haL1Yc9dWoOn0luXpVO8EODAwLLBZqZlDC5gpAagFh3RBorO+
	 xGDvLjcci30X9/hnWXGH5MrvvdwVRAlrXuV3GQch3KiyAPLFcoDkwTLMClvdhJNVRXUH+uCf+t1o
	 mFcVRaZlAHBS49DFOa+PHlOFrxci1kVMUfVq2TVzNlPpIKbw26zoVHGlnGvOaAr0LTRxhcMUB5vr
	 2uOZ2N1HJv72TMwEKRTkiIBi2qIv/MBJeuMTbYPeb1jRtTbAgcfZys1lF21rO6OJ8/ngy5curZAR
	 DKXN8EnCi1Yl1oqICzXu0SIno1apS0El3m2YEeBnveJzRYt5KlwczxqZ+6igG7lSdlh3PCkSgQap
	 vpCBo4dbKLDm8j6aicaSzRkj++xiS4QHLmOBIYVW1r26AeTbfj7GT+IdGLhkLSz+ax9z5PpKqGfa
	 aLZlk4PyeI+3Q5QugqYBBISm3rPGPeDvWvopbhmQ==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Lin Huiyi <xinghui79@qq.com>
To: benjamin.mugnier@foss.st.com
Cc: sylvain.petinot@foss.st.com,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] media: i2c: vgxy61: Validate lane numbers to avoid OOB stack writes
Date: Mon, 30 Nov 2026 00:26:30 +0800
X-OQ-MSGID: <20261129162630.720481-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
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

vgxy61_tx_from_ep() uses the clock-lanes and data-lanes values from
the endpoint as indices into the 5-element log2phy[] and phy2log[]
stack arrays without validating them. The v4l2 fwnode parsing code
sanitizes duplicated lanes but passes out-of-range values through,
and the clock-lanes property is not constrained by the DT binding,
so clock-lanes = <5> or larger, or out-of-range data-lanes values,
result in out-of-bounds stack writes in vgxy61_tx_from_ep(), called
from vgxy61_probe().

Validate the lane numbers before using them as indices, and bail out
on invalid values, mirroring the existing lane count check.

Fixes: 153e4ad44d60 ("media: i2c: Add driver for ST VGXY61 camera sensor")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/media/i2c/vgxy61.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/i2c/vgxy61.c b/drivers/media/i2c/vgxy61.c
index c1eefc0827..56f7563daa 100644
--- a/drivers/media/i2c/vgxy61.c
+++ b/drivers/media/i2c/vgxy61.c
@@ -1458,10 +1458,26 @@ static int vgxy61_tx_from_ep(struct vgxy61_dev *sensor,
 		goto error_ep;
 	}
 
+	/*
+	 * The endpoint properties are not sanitized by the v4l2 fwnode
+	 * parsing code, validate the lane numbers before using them as
+	 * indices to keep the stack arrays accesses in bounds.
+	 */
+	if (ep.bus.mipi_csi2.clock_lane >= VGXY61_NB_POLARITIES) {
+		dev_err(&client->dev, "invalid clock lane %u\n",
+			ep.bus.mipi_csi2.clock_lane);
+		goto error_ep;
+	}
+
 	/* Build log2phy, phy2log and polarities from ep info */
 	log2phy[0] = ep.bus.mipi_csi2.clock_lane;
 	phy2log[log2phy[0]] = 0;
 	for (l = 1; l < l_nb + 1; l++) {
+		if (ep.bus.mipi_csi2.data_lanes[l - 1] >= VGXY61_NB_POLARITIES) {
+			dev_err(&client->dev, "invalid data lane %u\n",
+				ep.bus.mipi_csi2.data_lanes[l - 1]);
+			goto error_ep;
+		}
 		log2phy[l] = ep.bus.mipi_csi2.data_lanes[l - 1];
 		phy2log[log2phy[l]] = l;
 	}
-- 
2.56.1

