Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844487;
	b=K6fGXAv8RsT86os9JES5Q9KK5XZcN27HN0eyBPPTfUzd67Bpsf+/fPI9cC6Z0+QLp45g
	 kaARrSDb8fgvHr/K2CAsNmhcMl07luhQKwP/FKJtIeOiv4PMa9aWL7H3KYM2tnh6K7k1Q
	 /4baz6u5Lg18c/C0N/XsIkXPnXxN7VG9F2bDfAfpsfV8rAvkvakIa2oD/bCfLBPkXZpTj
	 mcCyEAQNdV9Co58bOdd0SzTGOfJRThXyCJQhn0zyiFN6F8DZnXoXTT83PufH1uELao+bm
	 9lmr1B2qkCpTCbReCUJNnTEu98eTuVYwMUMKAJwI3UTo208Csvz4irWnes5dRciUiDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844487;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=6gTX4ZOifSLekW8QCHWBaBW1Ra2rVetQRqmwg8TpG04=;
	b=yEWWX+YcV+Z8o9sRgJGT3s+hyndzuJct9D+EwTLhzknuE1C02HQaUOif6SiZVRIHqb9/
	 9aFOOwmxWOYflgKk2b5PRdZapC6M0g7BaUYczWhdYqkiIWI4UZn4TU1VjH/DxDrvqoGJi
	 UQfnDM8Jfd/11f5g65ncDAnfXWFVpokYxvqx6wGh3NBQXUhjlT9mmOBoZEoat5KucYKLp
	 60a945oudRWzZn72kyta+NGm+p4r1lQFiLuD1WRcjmQVfybSm+V2FVZmpvd6mrTwJMLC8
	 Dlmy/wvaBenVQTDvSJEkAAQxWVhqKSAhMuEm6m2YppH+qIOOczs2JVZiuZT2Husj4Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b="FsN/qS+1";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A9D606A334;
	Wed,  9 Dec 2026 19:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A9D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=FsN/qS+1
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b71a7;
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
Subject: [PATCH 1/2] media: mediatek: vcodec: decoder: avoid dereferencing invalid vpu in IPI handler
Date: Thu, 10 Dec 2026 03:28:01 +0800
Message-ID: <20261209192802.65789-2-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa25c46f23e03a1kunm065d1e185aa5a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkxOVkwZSE5IGkpNQhhIS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=FsN/qS+19ChNokzDvkXsUd5bTht22wrEBMT7SShmra55/xlAQeKfK5DnGuYGDtrgUUNzsK4DQAQmxH+eM/11sAFVLcVidmjXks4YK2U0fzxWjWyXD509+S0ntGKpacK0QR7Futk4xcaqCGyz0Wonwf8mgNrdn7LlibQRcoctEcg=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=6gTX4ZOifSLekW8QCHWBaBW1Ra2rVetQRqmwg8TpG04=;
	h=date:mime-version:subject:message-id:from;

vpu_dec_ipi_handler() validates the firmware-supplied ap_inst_addr pointer
against dec_dev->ctx_list using vpu_dec_check_ap_inst(), but combines that
check with the msg_id range check. When vpu_dec_check_ap_inst() fails, the
error branch still dereferences the untrusted vpu pointer via
mtk_v4l2_vdec_err(vpu->ctx, ...), writes vpu->failure = -EINVAL, and jumps
to error: to write vpu->signaled = 1.

A malicious or corrupted SCP/VPU firmware returning an invalid
ap_inst_addr therefore causes an immediate arbitrary-address dereference
and kernel panic in interrupt/IPI context.

Check the incoming IPI message length before reading msg->ap_inst_addr,
and return immediately via mtk_v4l2_err(dec_dev->plat_dev, ...) without
dereferencing vpu whenever vpu_dec_check_ap_inst() fails.

Fixes: 655b86e52eac ("media: mediatek: vcodec: Fix possible invalid memory access for decoder")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 .../mediatek/vcodec/decoder/vdec_vpu_if.c       | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
index b35759a..3b1ad55 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
@@ -106,14 +106,25 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 	const struct vdec_vpu_ipi_ack *msg = data;
 	struct vdec_vpu_inst *vpu;
 
+	if (!priv || !data || len < sizeof(*msg)) {
+		pr_err(MTK_DBG_V4L2_STR "invalid decoder IPI message (len=%u)", len);
+		return;
+	}
+
 	dec_dev = (struct mtk_vcodec_dec_dev *)priv;
 	vpu = (struct vdec_vpu_inst *)(unsigned long)msg->ap_inst_addr;
-	if (!priv || !vpu) {
-		pr_err(MTK_DBG_V4L2_STR "ap_inst_addr is NULL, did the SCP hang or crash?");
+	if (!vpu) {
+		mtk_v4l2_err(dec_dev->plat_dev,
+			     "ap_inst_addr is NULL, did the SCP hang or crash?");
+		return;
+	}
+
+	if (!vpu_dec_check_ap_inst(dec_dev, vpu)) {
+		mtk_v4l2_err(dec_dev->plat_dev, "invalid ap_inst_addr %p", vpu);
 		return;
 	}
 
-	if (!vpu_dec_check_ap_inst(dec_dev, vpu) || msg->msg_id < VPU_IPIMSG_DEC_INIT_ACK ||
+	if (msg->msg_id < VPU_IPIMSG_DEC_INIT_ACK ||
 	    msg->msg_id > VPU_IPIMSG_DEC_GET_PARAM_ACK) {
 		mtk_v4l2_vdec_err(vpu->ctx, "vdec msg id not correctly => 0x%x", msg->msg_id);
 		vpu->failure = -EINVAL;
-- 
2.34.1

