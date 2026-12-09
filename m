Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844492;
	b=f0S8epF5YSPLsX/qIdeZxegxmnVrJ1JQEy/MhBJ1o33mfQnGLWtAZ/dYzmOMzKN0cjhm
	 ej6hPmGyk3j1vsOprMhbbaC8V0DlkkvN/fwawCC8Dwqhbns6kkiZRGPN3wpPeHHINH4YZ
	 aOoOiADdnHKdkGPIExRhKdtce0+qkpoSwpfgcoiyF7EcUDkfJ+W2n/DFNOTdUDxMUjICi
	 4JaKQUWPgyE+NfuHbG5LQ/CpDrt27wijkzpxlNYCierDj02mU9L2Fyjc9baDoFsTzSyxO
	 312KNLspuoEnv8MmEXAIn8C8ss35Ydk7AOljCkDoiZ/DOyMB9CTSbtGy/K6VWNxolNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844492;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=AshteumwE9knXyeWvvbJVtUpuhbMwex7jHnVGch3IF0=;
	b=dlsrX03GpcsRZNYVzNUKSgaIVEqsbdmVC7zXxVpALIRCS6P8QQoAfF6uuFNJjTCuFhmw
	 0XRZjeqY+pHGc185/St24yuE+k5EKGFusGoiCUtCEGL0SSUqjBKWk+D5wGTW2F1UoygTM
	 aK5/v1X8p3RYhJvLvuRQcd6tPH7u47QxJnOxnciMwdmSRUi4Q4akCZ4mLZvF+I5I7oA2m
	 6LUDlMLA44BrfAedB2CwXq6h+TfM221X/XN9Qs+agSId7xoTQ0TYG+Hk/huBMGgpolx3A
	 4REytm7evDQcUPCGvClnWprd9Hisr+E+uyN/dbbzGmk5c5WeKW+9neDtChanx3aRD4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=XBsnqolv;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F4860A262F;
	Wed,  9 Dec 2026 19:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F4860A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=XBsnqolv
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b649b;
	Thu, 10 Dec 2026 03:28:03 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 2/2] media: mediatek: vcodec: encoder: avoid dereferencing invalid vpu in IPI handler
Date: Thu, 10 Dec 2026 03:28:02 +0800
Message-ID: <20261209192802.65789-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
References: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa25c46f4c203a1kunm065d1e185aa5f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTU9PVkNMGU4ZHR4fTkJMGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=XBsnqolvWkTMg4Ml0jt6NIs5ZiaWTwvFl77qRQMkBVHFfl70pvCp1FcnkXeQEecK6Bneph1bM8XdE2A3vcNRfSN2+xoou6AWO2kRfbdLa0gba9pGtMVZ+7Ca7U+2PQEWHDMXrFM5bog9uDljvMFL4xQ/BVHFvnUsoP2WEhi+JG8=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=AshteumwE9knXyeWvvbJVtUpuhbMwex7jHnVGch3IF0=;
	h=date:mime-version:subject:message-id:from;

vpu_enc_ipi_handler() dereferences vpu->ctx in mtk_venc_debug() before
calling vpu_enc_check_ap_inst(enc_dev, vpu), and when
vpu_enc_check_ap_inst() fails its combined error branch still dereferences
vpu->ctx, writes vpu->failure = -EINVAL, and jumps to error: to write
vpu->signaled = 1.

A malicious or corrupted SCP/VPU firmware returning an invalid venc_inst
therefore triggers an arbitrary-address dereference and kernel panic in
IPI context.

Validate the IPI message length up front, check vpu_enc_check_ap_inst()
before any dereference of vpu, and return immediately via
mtk_v4l2_err(enc_dev->plat_dev, ...) when the lookup fails.

Fixes: 1972e32431ed ("media: mediatek: vcodec: Fix possible invalid memory access for encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 .../mediatek/vcodec/encoder/venc_vpu_if.c       | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c b/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c
index 0c825aa..20641a3 100644
--- a/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c
+++ b/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c
@@ -66,15 +66,26 @@ static void vpu_enc_ipi_handler(void *data, unsigned int len, void *priv)
 	const struct venc_vpu_ipi_msg_common *msg = data;
 	struct venc_vpu_inst *vpu;
 
+	if (!priv || !data || len < sizeof(*msg)) {
+		pr_err(MTK_DBG_V4L2_STR "invalid encoder IPI message (len=%u)", len);
+		return;
+	}
+
 	enc_dev = (struct mtk_vcodec_enc_dev *)priv;
 	vpu = (struct venc_vpu_inst *)(unsigned long)msg->venc_inst;
-	if (!priv || !vpu) {
-		pr_err(MTK_DBG_V4L2_STR "venc_inst is NULL, did the SCP hang or crash?");
+	if (!vpu) {
+		mtk_v4l2_err(enc_dev->plat_dev,
+			     "venc_inst is NULL, did the SCP hang or crash?");
+		return;
+	}
+
+	if (!vpu_enc_check_ap_inst(enc_dev, vpu)) {
+		mtk_v4l2_err(enc_dev->plat_dev, "invalid venc_inst %p", vpu);
 		return;
 	}
 
 	mtk_venc_debug(vpu->ctx, "msg_id %x inst %p status %d", msg->msg_id, vpu, msg->status);
-	if (!vpu_enc_check_ap_inst(enc_dev, vpu) || msg->msg_id < VPU_IPIMSG_ENC_INIT_DONE ||
+	if (msg->msg_id < VPU_IPIMSG_ENC_INIT_DONE ||
 	    msg->msg_id > VPU_IPIMSG_ENC_DEINIT_DONE) {
 		mtk_v4l2_venc_err(vpu->ctx, "venc msg id not correctly => 0x%x", msg->msg_id);
 		vpu->failure = -EINVAL;
-- 
2.34.1

