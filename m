Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350406;
	b=H4jE/UgrSJKjhgjXJyD5Ed1noaXdFglahhN2kNHunXIoV0pSSYJbZdrAc0QtDgk3OWKc
	 rVKqtLlOvPXO8pcAulWo5z5PpruntzpkZnIfAfgHooQh9Mxp9hzW4YJSR8tez6naQaX2I
	 yOfzEJOP+996dnA6dna+Pg4VOlgPoHwHaeOkW8tImGQFwD1VJsdOtxGW0i5oY6dn/YaIg
	 erBTCpHrm7WJm26Vy49Glpnn3Zl9y3YOn0Hqej5XT/69/W/fC54B4/aN3Y1isHU6vcKk3
	 eyXIlRz0cjPXksF2YnwWX6umaYthbBIc9OIAPInT8LYgiM5H5nJkT58Eko3hkyLiWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350406;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=pyJb0AkZvS+7+PGagfsGocwBfONiU6rGC4dKpAtQiuo=;
	b=kB8W4YcBEZtUiSZvGh9ivEPeV7SGPUTzYVWXH2RBA3cmGoYD6AzQCOBN5WOXM84P92XY
	 t9JI+ImQ6GT6ySEpPyaPgc9EIUjfSnnQzi5qaEQgT+XnrkDcPicI5Fpl/jUIh8gcmBSj6
	 8O4gppj+KPDsxxBS97cMlOpf1Ub5VA49mdkXak1i/pBLBdUnCs7KP/6GHW8cDcm+BQlcm
	 TZ5Plt4XAlnbGLsmX45iftAc2trG4FHSQC4/qyPcno4dosYTX0lDGLCujVocJo0SGJvkf
	 bI0uAXZbcc9w+ULGvQflTgf7WcpyfP/AnOapjRUpZZLAMyX+MByaifIP+6MA5TQp+Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=eex1Ta2e;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C28A606A327;
	Tue, 15 Dec 2026 16:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C28A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=eex1Ta2e
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076ef6d;
	Tue, 15 Dec 2026 23:59:55 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Minghsiu Tsai <minghsiu.tsai@mediatek.com>,
	Houlong Wei <houlong.wei@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] media: mediatek: vpu: validate IPI id and length in vpu_ipi_handler()
Date: Tue, 15 Dec 2026 23:59:55 +0800
Message-ID: <20261215155955.95845-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa27a6e8d8603a1kunmb34798781f28f3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0xJVkNJT0IYGEodHUJCT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=eex1Ta2eJYbg/FlKXhk6jzIjd22QkI+eQYHHgmAU98ZLWpqoX0lhHL7BJ/diixOajzYC3mo72Gt/2bpvRM17pa0ri+6rTLGGGQrMoP5povtjn4vYJb5of+23sN1dOeSPbR+AxMeCGZUAA+rtpu7HLqj7fdBlCjVDdD3ApI14GIo=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=pyJb0AkZvS+7+PGagfsGocwBfONiU6rGC4dKpAtQiuo=;
	h=date:mime-version:subject:message-id:from;

In vpu_ipi_handler(), rcv_obj->id is read from VPU DTCM into a signed
s32 variable and checked only against the upper bound (id < IPI_VPU_MAX).
If the VPU firmware writes a value with bit 31 set (negative as s32),
the check passes and ipi_desc[id].handler is indexed out of bounds
before the start of the array, causing an out-of-bounds read and
potentially an indirect function call through out-of-bounds memory.

Additionally, readl(&rcv_obj->len) is passed directly to the registered
IPI handler without verifying that it fits within the local
SHARE_BUF_SIZE buffer.

Use u32 for id and reject messages whose length exceeds sizeof(data).

Fixes: 3003a180ef6b ("[media] VPU: mediatek: support Mediatek VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/media/platform/mediatek/vpu/mtk_vpu.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/mediatek/vpu/mtk_vpu.c b/drivers/media/platform/mediatek/vpu/mtk_vpu.c
index 5db903c28..447236b30 100644
--- a/drivers/media/platform/mediatek/vpu/mtk_vpu.c
+++ b/drivers/media/platform/mediatek/vpu/mtk_vpu.c
@@ -745,18 +745,23 @@ static void vpu_ipi_handler(struct mtk_vpu *vpu)
 	struct share_obj __iomem *rcv_obj = vpu->recv_buf;
 	struct vpu_ipi_desc *ipi_desc = vpu->ipi_desc;
 	unsigned char data[SHARE_BUF_SIZE];
-	s32 id = readl(&rcv_obj->id);
+	u32 id = readl(&rcv_obj->id);
+	u32 len = readl(&rcv_obj->len);
+
+	if (len > sizeof(data)) {
+		dev_err(vpu->dev, "ipi message too long: %u\n", len);
+		return;
+	}
 
 	memcpy_fromio(data, rcv_obj->share_buf, sizeof(data));
 	if (id < IPI_VPU_MAX && ipi_desc[id].handler) {
-		ipi_desc[id].handler(data, readl(&rcv_obj->len),
-				     ipi_desc[id].priv);
+		ipi_desc[id].handler(data, len, ipi_desc[id].priv);
 		if (id > IPI_VPU_INIT) {
 			vpu->ipi_id_ack[id] = true;
 			wake_up(&vpu->ack_wq);
 		}
 	} else {
-		dev_err(vpu->dev, "No such ipi id = %d\n", id);
+		dev_err(vpu->dev, "No such ipi id = %u\n", id);
 	}
 }
 
-- 
2.34.1

