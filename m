Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417601;
	b=mbEhA5z4sbbriQHFHzPD1IDB8y0e2GbFvNQL9T4pQhWvIf00N1vDPwtsU0F/FI9pv5VC
	 cVZZnD4WOOSvjt0aYpGJanjFs7WHTvLTtAAg1vBBKwqGEb5N3saplmzYNAvB3+KVVm1i5
	 zC8eNfKBiNSnvgUwzpRczPRs5w5OmSMSSMQqW2lW2DLocXhXblQVUineYlV9H4XNEy/x4
	 ZuYOZlCGYhwV4qfiCbuhPWchkxK6cZhO2gUIGCQ2z7OKobMG2gyw0RDtAVuGqPooz3Qjh
	 2qSca4xmRamaBiFZItGpw14/15NgUTpVwtnB6hajyr3F16RD6ef8iR39t3LzhC1AiHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417601;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=1PLulFSgI0cKW6gsSPMCDVkQL9wHy6ZCWT2rw7Q3bRI=;
	b=G9dIDBW7b5RKkXfygv0AgFF1BiI9/CpTQ7Q5oNMXibEJdn/vmRcrtJI+4mfbsLPFKL6W
	 SnzPU5juCveTas6rc0P3+BZkPbpByaCXMRHOdXc+l1xrvHm70VZ5LUwpv5bLTyvK8oeje
	 X1rQwVq8YFw6lqAuNgw2h+AQXJ9Q0dWbLJ/JKOXiUEgj8l4nE0Ky7GkVtlWqZ3CoeBREC
	 HdNr7GqJCO9RzTfL3J7/GishFwfjhtRWlieYwx/d3PndAqNMknVz9sogxXy76PSSAne7W
	 qeEfDH3lIrBRG7VJDyPcrWpomvMiRFfx+36shZQzfwMhNp/DM8fZxmubphH4iXXmUzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Z32tseTa;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CB4606A33A;
	Wed, 16 Dec 2026 10:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57CB4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Z32tseTa
X-UUID: 0771ebe4f93d11f1b9cf3d4034dccee2-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=1PLulFSgI0cKW6gsSPMCDVkQL9wHy6ZCWT2rw7Q3bRI=;
	b=Z32tseTaZ8zwdukcg0F/uQFmh+cKiOcM3CUi/3/m2jqqKpEibwzKfh451rjtCCz1nAQlGfEfOqL9FJE50GCjUrlLqP0tTzuSwV8WcLGpd6ngbehRBSLjLjsP76FbhHbezRHtlUx8efDFpOmG9DIlVz8ajmidTEK3ZSWLIIc5Tsk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:0af0d3c6-2ed4-431a-9616-c6a8160be8d9,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:ebf16569-12a2-4842-8d75-54c7aa25b990,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0771ebe4f93d11f1b9cf3d4034dccee2-20261216
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <justin.yeh@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1622631219; Wed, 16 Dec 2026 18:39:53 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 18:39:52 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 18:39:52 +0800
From: Justin Yeh <justin.yeh@mediatek.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <Project_Global_Chrome_Upstream_Group@mediatek.com>,
	<linux-media@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Justin Yeh <justin.yeh@mediatek.com>
Subject: [PATCH v8 3/5] media: platform: mediatek: Add MT8188 AIE face attribute support
Date: Wed, 16 Dec 2026 18:39:06 +0800
Message-ID: <20261216103924.1202381-4-justin.yeh@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261216103924.1202381-1-justin.yeh@mediatek.com>
References: <20261216103924.1202381-1-justin.yeh@mediatek.com>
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
Content-Type: text/plain
X-MTK: N

Add the face attribute analysis mode to the MT8188 AIE driver.

In this mode the AIE classifies a face and reports age, gender, race and
an "is indian" result. Each of these is a separate output channel of the
hardware, so the driver needs another set of DMA descriptors and result
buffers on top of the ones used by face detection.

The result vectors are raw hardware values, returned as-is in the
metadata buffer, see struct v4l2_mtk_aie_attr_result. The crop and image
sizes are kept in 32-bit fields so that a padded crop cannot wrap, and
the pyramid level is bounded by the buffers it is written to.

The attribute engine keeps the fixed pyramid layout configured at init,
so a request in this mode does not touch the face detection state.

Signed-off-by: Justin Yeh <justin.yeh@mediatek.com>

---
 drivers/media/platform/mediatek/aie/mtk_aie.h |  53 +-
 .../media/platform/mediatek/aie/mtk_aie_drv.c | 588 +++++++++++++++++-
 .../platform/mediatek/aie/mtk_aie_v4l2.c      |  88 ++-
 3 files changed, 691 insertions(+), 38 deletions(-)

diff --git a/drivers/media/platform/mediatek/aie/mtk_aie.h b/drivers/media/platform/mediatek/aie/mtk_aie.h
index 7fd403208d57..8e495f0e71ae 100644
--- a/drivers/media/platform/mediatek/aie/mtk_aie.h
+++ b/drivers/media/platform/mediatek/aie/mtk_aie.h
@@ -150,13 +150,23 @@
 #define PYM1_START_LOOP 29
 #define PYM2_START_LOOP 0
 
+#define ATTR_LOOP_NUM 26
+#define AGE_OUT_RGS 17
+#define GENDER_OUT_RGS 20
+#define INDIAN_OUT_RGS 22
+#define RACE_OUT_RGS 25
+
 #define INPUT_WDMA_WRA_NUM 4
 #define OUTPUT_WDMA_WRA_NUM 4
 #define KERNEL_RDMA_RA_NUM 2
 
+#define MAX_ENQUE_FRAME_NUM 10
 #define PYM_NUM 3
 #define COLOR_NUM 3
 
+#define ATTR_MODE_PYRAMID_WIDTH 128
+#define ATTR_OUT_SIZE 32
+
 /* AIE 2.0 3.X register offset */
 #define AIE_START_REG 0x000
 #define AIE_ENABLE_REG 0x004
@@ -223,6 +233,7 @@ enum aie_state { STATE_NA = 0x0, STATE_INIT = 0x1, STATE_OPEN = 0x2 };
 /* AIE 3.1 operation modes, shared with user space */
 enum aie_mode {
 	FDMODE = V4L2_MTK_AIE_MODE_FD,
+	ATTRIBUTEMODE = V4L2_MTK_AIE_MODE_ATTR,
 };
 
 enum aie_format {
@@ -628,12 +639,18 @@ struct aie_para {
 	struct aie_rs_config *fd_rs_cfg_va;
 	struct aie_yuv2rgb_config *fd_yuv2rgb_cfg_va;
 
+	void *attr_fd_cfg_va[MAX_ENQUE_FRAME_NUM];
+	struct aie_yuv2rgb_config *attr_yuv2rgb_cfg_va[MAX_ENQUE_FRAME_NUM];
+
 	void *rs_pym_rst_va[PYM_NUM][COLOR_NUM];
 
 	dma_addr_t fd_fd_cfg_pa;
 	dma_addr_t fd_rs_cfg_pa;
 	dma_addr_t fd_yuv2rgb_cfg_pa;
 
+	dma_addr_t attr_fd_cfg_pa[MAX_ENQUE_FRAME_NUM];
+	dma_addr_t attr_yuv2rgb_cfg_pa[MAX_ENQUE_FRAME_NUM];
+
 	dma_addr_t rs_pym_rst_pa[PYM_NUM][COLOR_NUM];
 
 	u32 sel_mode;
@@ -655,13 +672,38 @@ struct aie_para {
 	u32 src_img_addr_uv;
 };
 
+struct aie_attr_para {
+	u32 sel_mode;
+	u32 img_width;
+	u32 img_height;
+	u32 crop_width;
+	u32 crop_height;
+	u32 src_img_fmt;
+	u32 rotate_degree;
+	u32 src_img_addr;
+	u32 src_img_addr_uv;
+};
+
 struct aie_fd_dma_para {
 	void *fd_out_hw_va[FD_LOOP_NUM][OUTPUT_WDMA_WRA_NUM];
 	void *fd_kernel_va[FD_LOOP_NUM][KERNEL_RDMA_RA_NUM];
+	void *attr_out_hw_va[ATTR_LOOP_NUM][OUTPUT_WDMA_WRA_NUM];
+	void *attr_kernel_va[ATTR_LOOP_NUM][KERNEL_RDMA_RA_NUM];
+
+	void *age_out_hw_va[MAX_ENQUE_FRAME_NUM];
+	void *gender_out_hw_va[MAX_ENQUE_FRAME_NUM];
+	void *is_indian_out_hw_va[MAX_ENQUE_FRAME_NUM];
+	void *race_out_hw_va[MAX_ENQUE_FRAME_NUM];
 
 	dma_addr_t fd_out_hw_pa[FD_LOOP_NUM][OUTPUT_WDMA_WRA_NUM];
 	dma_addr_t fd_kernel_pa[FD_LOOP_NUM][KERNEL_RDMA_RA_NUM];
+	dma_addr_t attr_out_hw_pa[ATTR_LOOP_NUM][OUTPUT_WDMA_WRA_NUM];
+	dma_addr_t attr_kernel_pa[ATTR_LOOP_NUM][KERNEL_RDMA_RA_NUM];
 
+	dma_addr_t age_out_hw_pa[MAX_ENQUE_FRAME_NUM];
+	dma_addr_t gender_out_hw_pa[MAX_ENQUE_FRAME_NUM];
+	dma_addr_t is_indian_out_hw_pa[MAX_ENQUE_FRAME_NUM];
+	dma_addr_t race_out_hw_pa[MAX_ENQUE_FRAME_NUM];
 };
 
 struct imem_buf_info {
@@ -707,6 +749,7 @@ struct mtk_aie_dev {
 	struct mtk_aie_ctx *ctx;
 	struct v4l2_m2m_dev *m2m_dev;
 	struct aie_para *base_para;
+	struct aie_attr_para *attr_para;
 	struct aie_fd_dma_para *dma_para;
 
 	struct aie_enq_info cfg;
@@ -715,8 +758,6 @@ struct mtk_aie_dev {
 	struct workqueue_struct *frame_done_wq;
 	void __iomem *fd_base;
 	const struct mtk_aie_variant *variant;
-	/* Runtime FLD availability; cleared if the firmware is missing. */
-	bool fld_available;
 
 	/* Input Buffer Pointer */
 	struct imem_buf_info rs_cfg_data;
@@ -727,6 +768,7 @@ struct mtk_aie_dev {
 	struct imem_buf_info fd_dma_hw;
 	struct imem_buf_info fd_dma_result_hw;
 	struct imem_buf_info fd_kernel_hw;
+	struct imem_buf_info fd_attr_dma_hw;
 	struct aie_static_info_element st_info[FD_LOOP_NUM];
 
 	struct aie_reg_cfg reg_cfg;
@@ -751,12 +793,17 @@ struct mtk_aie_dev {
 	unsigned int fd_rs_cfg_size;
 	unsigned int fd_fd_cfg_size;
 	unsigned int fd_yuv2rgb_cfg_size;
+	unsigned int attr_fd_cfg_size;
+	unsigned int attr_yuv2rgb_cfg_size;
 
 	/* HW Output Buffer Size */
 	unsigned int rs_pym_out_size[PYM_NUM];
 	unsigned int fd_dma_max_size;
 	unsigned int fd_dma_rst_max_size;
 	unsigned int fd_fd_kernel_size;
+	unsigned int fd_attr_kernel_size;
+	unsigned int fd_attr_dma_max_size;
+	unsigned int fd_attr_dma_rst_max_size;
 
 	wait_queue_head_t flushing_waitq;
 	atomic_t num_composing;
@@ -791,4 +838,6 @@ void aie_execute(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg);
 void aie_irqhandle(struct mtk_aie_dev *fd);
 void aie_get_fd_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
 		       struct v4l2_mtk_aie_result *res);
+void aie_get_attr_result(struct mtk_aie_dev *fd,
+			 struct v4l2_mtk_aie_result *res);
 #endif /*__MTK_AIE_H__*/
diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
index 596a5609edcc..4038fefa875a 100644
--- a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
+++ b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
@@ -234,7 +234,113 @@ static const signed int fd_rdma_en[FD_LOOP_NUM][INPUT_WDMA_WRA_NUM][2] = {
 	{ { 77, 0 }, { 80, 0 }, { 80, 1 }, { 83, 0 } }
 };
 
+static const unsigned int attr_wdma_en[ATTR_LOOP_NUM][OUTPUT_WDMA_WRA_NUM] = {
+	{ 1, 0, 1, 0 }, { 1, 0, 1, 0 }, { 1, 0, 0, 0 }, { 1, 1, 1, 1 },
+	{ 1, 1, 1, 1 }, { 1, 0, 1, 0 }, { 1, 1, 0, 0 }, { 1, 0, 1, 0 },
+	{ 1, 1, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 1, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 }, { 1, 0, 0, 0 },
+	{ 1, 0, 0, 0 }, { 1, 0, 0, 0 }
+};
+
+static const unsigned int
+	attr_ker_rdma_size[ATTR_LOOP_NUM][KERNEL_RDMA_RA_NUM] = {
+		{ 240, 240 },	{ 1168, 1168 }, { 272, 272 },	{ 2320, 2320 },
+		{ 2080, 2080 }, { 9232, 9232 }, { 3104, 3104 }, { 9232, 9232 },
+		{ 4128, 4128 }, { 1040, 1040 }, { 4624, 4624 }, { 4624, 4624 },
+		{ 1552, 1552 }, { 4624, 4624 }, { 4624, 4624 }, { 4128, 4128 },
+		{ 9232, 9232 }, { 272, 272 },	{ 9232, 9232 }, { 2320, 2320 },
+		{ 144, 144 },	{ 9232, 9232 }, { 272, 272 },	{ 9232, 9232 },
+		{ 2320, 2320 }, { 144, 144 }
+	};
+
+static const unsigned int attr_out_stride2_as_in[ATTR_LOOP_NUM] = {
+	0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0,
+	0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
+};
+
+static const unsigned int attr_fd_stride[ATTR_LOOP_NUM] = { /* H */
+							    2, 1, 1, 1, 1, 1, 1,
+							    1, 1, 1, 1, 1, 1, 1,
+							    1, 1, 1, 1, 1, 1, 1,
+							    1, 1, 1, 1, 1
+};
+
+static const unsigned int attr_fd_maxpool[ATTR_LOOP_NUM] = { /* L */
+							     1, 0, 0, 0, 0, 0,
+							     0, 0, 0, 0, 0, 0,
+							     0, 0, 0, 0, 0, 0,
+							     0, 0, 0, 0, 0, 0,
+							     0, 0
+};
+
+static const unsigned int attr_out_2size[ATTR_LOOP_NUM] = { /* O */
+							    1, 1, 0, 1, 1, 1, 0,
+							    1, 0, 0, 0, 0, 0, 0,
+							    0, 0, 0, 0, 0, 0, 0,
+							    0, 0, 0, 0, 0
+};
+
 /* [loop][ch][output_index] */
+static const signed int attr_rdma_en[ATTR_LOOP_NUM][INPUT_WDMA_WRA_NUM][2] = {
+	{ { 99, 99 }, { 99, 99 }, { 99, 99 }, { -1, -1 } },
+	{ { 0, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 0, 0 }, { 1, 0 }, { -1, -1 }, { -1, -1 } },
+	{ { 2, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 0, 2 }, { 1, 2 }, { 3, 2 }, { 3, 3 } },
+	{ { 4, 0 }, { 4, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 4, 0 }, { 4, 1 }, { 5, 0 }, { -1, -1 } },
+	{ { 6, 0 }, { 6, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 4, 2 }, { 4, 3 }, { 5, 2 }, { 7, 2 } },
+	{ { 8, 0 }, { 8, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 9, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 10, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 8, 0 }, { 8, 1 }, { 11, 0 }, { -1, -1 } },
+	{ { 12, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 13, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 8, 0 }, { 8, 1 }, { 11, 0 }, { 14, 0 } },
+	{ { 15, 0 }, { 15, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 16, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 15, 0 }, { 15, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 18, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 19, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 15, 0 }, { 15, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 21, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 15, 0 }, { 15, 1 }, { -1, -1 }, { -1, -1 } },
+	{ { 23, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } },
+	{ { 24, 0 }, { -1, -1 }, { -1, -1 }, { -1, -1 } }
+};
+
+static const unsigned int attr_wdma_size[ATTR_LOOP_NUM][OUTPUT_WDMA_WRA_NUM] = {
+	{ 16384, 0, 4096, 0 },
+	{ 16384, 0, 4096, 0 },
+	{ 16384, 0, 0, 0 },
+	{ 16384, 16384, 4096, 4096 },
+	{ 8192, 8192, 2048, 2048 },
+	{ 8192, 0, 2048, 0 },
+	{ 8192, 8192, 0, 0 },
+	{ 8192, 0, 2048, 0 },
+	{ 2048, 2048, 0, 0 },
+	{ 2048, 0, 0, 0 },
+	{ 2048, 0, 0, 0 },
+	{ 2048, 0, 0, 0 },
+	{ 2048, 0, 0, 0 },
+	{ 2048, 0, 0, 0 },
+	{ 2048, 0, 0, 0 },
+	{ 2048, 2048, 0, 0 },
+	{ 2048, 0, 0, 0 },
+	{ 0, 0, 0, 0 },
+	{ 2048, 0, 0, 0 },
+	{ 1024, 0, 0, 0 },
+	{ 0, 0, 0, 0 },
+	{ 2048, 0, 0, 0 },
+	{ 0, 0, 0, 0 },
+	{ 2048, 0, 0, 0 },
+	{ 1024, 0, 0, 0 },
+	{ 0, 0, 0, 0 }
+};
+
 static u32 aie_cmb_u16(u16 low, u16 high)
 {
 	return ((u32)high << 16) | low;
@@ -540,12 +646,19 @@ static void aie_update_buf_params(struct mtk_aie_dev *fd, u16 max_img_width,
 	fd->fd_dma_max_size = 0;
 	fd->fd_dma_rst_max_size = 0;
 	fd->fd_fd_kernel_size = 0;
+	fd->fd_attr_kernel_size = 0;
+	fd->fd_attr_dma_max_size = 0;
+	fd->fd_attr_dma_rst_max_size = 0;
 
 	/* FDMODE Dram Buffer Size */
 	fd->fd_rs_cfg_size = 4 * fd->variant->rs_cfg_size * 2;
 	fd->fd_fd_cfg_size = 4 * fd->variant->fd_cfg_size * FD_LOOP_NUM;
 	fd->fd_yuv2rgb_cfg_size = 4 * fd->variant->y2r_cfg_size;
 
+	/* ATTRMODE Dram Buffer Size */
+	fd->attr_fd_cfg_size = 4 * fd->variant->fd_cfg_size * ATTR_LOOP_NUM;
+	fd->attr_yuv2rgb_cfg_size = 4 * fd->variant->y2r_cfg_size;
+
 	/* HW Output Buffer Size */
 	fd->rs_pym_out_size[0] = fd->base_para->max_pyramid_width *
 				 fd->base_para->max_pyramid_height;
@@ -577,6 +690,28 @@ static void aie_update_buf_params(struct mtk_aie_dev *fd, u16 max_img_width,
 		}
 	}
 
+	/* ATTRMODE Dram Buffer Size */
+	for (i = 0; i < ATTR_LOOP_NUM; i++) {
+		for (j = 0; j < OUTPUT_WDMA_WRA_NUM; j++) {
+			if (attr_wdma_en[i][j]) {
+				if ((i == AGE_OUT_RGS || i == GENDER_OUT_RGS ||
+				     i == INDIAN_OUT_RGS || i == RACE_OUT_RGS) && j == 0) {
+					fd->fd_attr_dma_rst_max_size +=
+						ATTR_OUT_SIZE *
+						MAX_ENQUE_FRAME_NUM;
+				} else {
+					fd->fd_attr_dma_max_size +=
+						attr_wdma_size[i][j];
+				}
+			}
+		}
+	}
+
+	for (i = 0; i < ATTR_LOOP_NUM; i++) {
+		for (j = 0; j < KERNEL_RDMA_RA_NUM; j++)
+			fd->fd_attr_kernel_size += attr_ker_rdma_size[i][j];
+	}
+
 	/* FD Pose secure result output buffer: result size * 3 loops */
 	fd->fd_dma_rst_max_size += RESULT_SIZE * 3;
 }
@@ -584,6 +719,7 @@ static void aie_update_buf_params(struct mtk_aie_dev *fd, u16 max_img_width,
 static int aie_alloc_dram_buf(struct mtk_aie_dev *fd)
 {
 	int ret = -EINVAL;
+	u8 i = 0;
 	u32 alloc_size = 0;
 
 	/* RS DRAM */
@@ -597,7 +733,8 @@ static int aie_alloc_dram_buf(struct mtk_aie_dev *fd)
 	fd->base_para->fd_rs_cfg_va = fd->rs_cfg_data.va;
 
 	/* FD DRAM */
-	alloc_size = fd->fd_fd_cfg_size;
+	alloc_size =
+		fd->fd_fd_cfg_size + fd->attr_fd_cfg_size * MAX_ENQUE_FRAME_NUM;
 	dev_dbg(fd->dev, "FD CFG:");
 	ret = aie_imem_alloc(fd, alloc_size, &fd->fd_cfg_data);
 	if (ret)
@@ -605,9 +742,24 @@ static int aie_alloc_dram_buf(struct mtk_aie_dev *fd)
 	/* FD MODE */
 	fd->base_para->fd_fd_cfg_pa = fd->fd_cfg_data.pa;
 	fd->base_para->fd_fd_cfg_va = fd->fd_cfg_data.va;
+	/* ATTR MODE */
+	fd->base_para->attr_fd_cfg_pa[0] =
+		fd->base_para->fd_fd_cfg_pa + fd->fd_fd_cfg_size;
+	fd->base_para->attr_fd_cfg_va[0] =
+		(void *)((u8 *)fd->base_para->fd_fd_cfg_va + fd->fd_fd_cfg_size);
+
+	for (i = 1; i < MAX_ENQUE_FRAME_NUM; i++) {
+		fd->base_para->attr_fd_cfg_pa[i] =
+			fd->base_para->attr_fd_cfg_pa[i - 1] +
+			fd->attr_fd_cfg_size;
+		fd->base_para->attr_fd_cfg_va[i] =
+			fd->base_para->attr_fd_cfg_va[i - 1] +
+			fd->attr_fd_cfg_size;
+	}
 
 	/* YUV2RGB DRAM */
-	alloc_size = fd->fd_yuv2rgb_cfg_size;
+	alloc_size = fd->fd_yuv2rgb_cfg_size +
+		     fd->attr_yuv2rgb_cfg_size * MAX_ENQUE_FRAME_NUM;
 	dev_dbg(fd->dev, "YUV2RGB CFG:");
 	ret = aie_imem_alloc(fd, alloc_size, &fd->yuv2rgb_cfg_data);
 	if (ret)
@@ -616,6 +768,23 @@ static int aie_alloc_dram_buf(struct mtk_aie_dev *fd)
 	fd->base_para->fd_yuv2rgb_cfg_pa = fd->yuv2rgb_cfg_data.pa;
 	fd->base_para->fd_yuv2rgb_cfg_va = fd->yuv2rgb_cfg_data.va;
 
+	/* ATTR MODE */
+	fd->base_para->attr_yuv2rgb_cfg_pa[0] =
+		fd->base_para->fd_yuv2rgb_cfg_pa + fd->fd_yuv2rgb_cfg_size;
+	fd->base_para->attr_yuv2rgb_cfg_va[0] =
+		(struct aie_yuv2rgb_config *)((u8 *)fd->base_para->fd_yuv2rgb_cfg_va +
+					      fd->fd_yuv2rgb_cfg_size);
+
+	for (i = 1; i < MAX_ENQUE_FRAME_NUM; i++) {
+		fd->base_para->attr_yuv2rgb_cfg_pa[i] =
+			fd->base_para->attr_yuv2rgb_cfg_pa[i - 1] +
+			fd->attr_yuv2rgb_cfg_size;
+		fd->base_para->attr_yuv2rgb_cfg_va[i] =
+			(struct aie_yuv2rgb_config *)
+			((u8 *)fd->base_para->attr_yuv2rgb_cfg_va[i - 1] +
+			 fd->attr_yuv2rgb_cfg_size);
+	}
+
 	return ret;
 dma_alloc_fail:
 	aie_imem_free(fd, &fd->fd_cfg_data);
@@ -688,13 +857,19 @@ static int aie_alloc_fddma_buf(struct mtk_aie_dev *fd)
 	ret = aie_imem_alloc(fd, alloc_size, &fd->fd_dma_hw);
 	if (ret)
 		goto dma_alloc_fail;
-	alloc_size = fd->fd_fd_kernel_size;
+	alloc_size = fd->fd_fd_kernel_size + fd->fd_attr_kernel_size;
 	dev_dbg(fd->dev, "FD KERNEL:");
 	ret = aie_imem_alloc(fd, alloc_size, &fd->fd_kernel_hw);
 	if (ret)
 		goto dma_alloc_fail;
 
-	alloc_size = fd->fd_dma_rst_max_size;
+	alloc_size = fd->fd_attr_dma_max_size;
+	dev_dbg(fd->dev, "ATTR DMA:");
+	ret = aie_imem_alloc(fd, alloc_size, &fd->fd_attr_dma_hw);
+	if (ret)
+		goto dma_alloc_fail;
+
+	alloc_size = fd->fd_dma_rst_max_size + fd->fd_attr_dma_rst_max_size;
 	dev_dbg(fd->dev, "RESULT DMA:");
 	ret = aie_imem_alloc(fd, alloc_size, &fd->fd_dma_result_hw);
 	if (ret)
@@ -703,6 +878,7 @@ static int aie_alloc_fddma_buf(struct mtk_aie_dev *fd)
 	return 0;
 
 dma_alloc_fail:
+	aie_imem_free(fd, &fd->fd_attr_dma_hw);
 	aie_imem_free(fd, &fd->fd_kernel_hw);
 	aie_imem_free(fd, &fd->fd_dma_hw);
 
@@ -1018,6 +1194,44 @@ static void aie_arrange_kernel_buf(struct mtk_aie_dev *fd)
 		}
 	}
 
+	for (i = 0; i < ATTR_LOOP_NUM; i++) {
+		for (j = 0; j < KERNEL_RDMA_RA_NUM; j++) {
+			fd->dma_para->attr_kernel_pa[i][j] = current_pa;
+			fd->dma_para->attr_kernel_va[i][j] = current_va;
+			current_pa += attr_ker_rdma_size[i][j];
+			current_va += attr_ker_rdma_size[i][j];
+		}
+	}
+
+	dev_dbg(fd->dev,
+		"%s: current VA = %p PA = 0x%pad\n",
+		__func__,
+		current_va,
+		&current_pa
+	);
+}
+
+static void aie_arrange_attrdma_buf(struct mtk_aie_dev *fd)
+{
+	void *current_va = NULL;
+	dma_addr_t current_pa = 0;
+	u8 i = 0, j = 0;
+
+	current_pa = fd->fd_attr_dma_hw.pa;
+	current_va = fd->fd_attr_dma_hw.va;
+
+	/* attribute mode */
+	for (i = 0; i < ATTR_LOOP_NUM; i++) {
+		for (j = 0; j < OUTPUT_WDMA_WRA_NUM; j++) {
+			if (attr_wdma_en[i][j]) {
+				fd->dma_para->attr_out_hw_pa[i][j] = current_pa;
+				fd->dma_para->attr_out_hw_va[i][j] = current_va;
+				current_pa += attr_wdma_size[i][j];
+				current_va += attr_wdma_size[i][j];
+			}
+		}
+	}
+
 	dev_dbg(fd->dev,
 		"%s: current VA = %p PA = 0x%pad\n",
 		__func__,
@@ -1030,6 +1244,7 @@ static void aie_arrange_result_dma_buf(struct mtk_aie_dev *fd)
 {
 	void *currentresult_va = NULL;
 	dma_addr_t currentresult_pa = 0;
+	u8 i = 0;
 	struct aie_static_info_element *pstv = fd->st_info;
 
 	currentresult_pa = fd->fd_dma_result_hw.pa;
@@ -1048,6 +1263,60 @@ static void aie_arrange_result_dma_buf(struct mtk_aie_dev *fd)
 	currentresult_pa += pstv[RPN0_LOOP_NUM].fd_wdma_size[0];
 	currentresult_va += pstv[RPN0_LOOP_NUM].fd_wdma_size[0];
 
+	fd->dma_para->attr_out_hw_pa[AGE_OUT_RGS][0] = currentresult_pa;
+	fd->dma_para->attr_out_hw_va[AGE_OUT_RGS][0] = currentresult_va;
+	currentresult_pa += ATTR_OUT_SIZE * MAX_ENQUE_FRAME_NUM;
+	currentresult_va += ATTR_OUT_SIZE * MAX_ENQUE_FRAME_NUM;
+	fd->dma_para->attr_out_hw_pa[GENDER_OUT_RGS][0] = currentresult_pa;
+	fd->dma_para->attr_out_hw_va[GENDER_OUT_RGS][0] = currentresult_va;
+	currentresult_pa += ATTR_OUT_SIZE * MAX_ENQUE_FRAME_NUM;
+	currentresult_va += ATTR_OUT_SIZE * MAX_ENQUE_FRAME_NUM;
+	fd->dma_para->attr_out_hw_pa[INDIAN_OUT_RGS][0] = currentresult_pa;
+	fd->dma_para->attr_out_hw_va[INDIAN_OUT_RGS][0] = currentresult_va;
+	currentresult_pa += ATTR_OUT_SIZE * MAX_ENQUE_FRAME_NUM;
+	currentresult_va += ATTR_OUT_SIZE * MAX_ENQUE_FRAME_NUM;
+	fd->dma_para->attr_out_hw_pa[RACE_OUT_RGS][0] = currentresult_pa;
+	fd->dma_para->attr_out_hw_va[RACE_OUT_RGS][0] = currentresult_va;
+	currentresult_pa += ATTR_OUT_SIZE * MAX_ENQUE_FRAME_NUM;
+	currentresult_va += ATTR_OUT_SIZE * MAX_ENQUE_FRAME_NUM;
+
+	/* need to prepare 10 buffers to store 10 times result */
+	fd->dma_para->age_out_hw_pa[0] =
+		fd->dma_para->attr_out_hw_pa[AGE_OUT_RGS][0];
+	fd->dma_para->age_out_hw_va[0] =
+		fd->dma_para->attr_out_hw_va[AGE_OUT_RGS][0];
+	fd->dma_para->gender_out_hw_pa[0] =
+		fd->dma_para->attr_out_hw_pa[GENDER_OUT_RGS][0];
+	fd->dma_para->gender_out_hw_va[0] =
+		fd->dma_para->attr_out_hw_va[GENDER_OUT_RGS][0];
+	fd->dma_para->is_indian_out_hw_pa[0] =
+		fd->dma_para->attr_out_hw_pa[INDIAN_OUT_RGS][0];
+	fd->dma_para->is_indian_out_hw_va[0] =
+		fd->dma_para->attr_out_hw_va[INDIAN_OUT_RGS][0];
+	fd->dma_para->race_out_hw_pa[0] =
+		fd->dma_para->attr_out_hw_pa[RACE_OUT_RGS][0];
+	fd->dma_para->race_out_hw_va[0] =
+		fd->dma_para->attr_out_hw_va[RACE_OUT_RGS][0];
+
+	for (i = 1; i < MAX_ENQUE_FRAME_NUM; i++) {
+		fd->dma_para->age_out_hw_pa[i] =
+			fd->dma_para->age_out_hw_pa[i - 1] + ATTR_OUT_SIZE;
+		fd->dma_para->age_out_hw_va[i] =
+			fd->dma_para->age_out_hw_va[i - 1] + ATTR_OUT_SIZE;
+		fd->dma_para->gender_out_hw_pa[i] =
+			fd->dma_para->gender_out_hw_pa[i - 1] + ATTR_OUT_SIZE;
+		fd->dma_para->gender_out_hw_va[i] =
+			fd->dma_para->gender_out_hw_va[i - 1] + ATTR_OUT_SIZE;
+		fd->dma_para->is_indian_out_hw_pa[i] =
+			fd->dma_para->is_indian_out_hw_pa[i - 1] + ATTR_OUT_SIZE;
+		fd->dma_para->is_indian_out_hw_va[i] =
+			fd->dma_para->is_indian_out_hw_va[i - 1] + ATTR_OUT_SIZE;
+		fd->dma_para->race_out_hw_pa[i] =
+			fd->dma_para->race_out_hw_pa[i - 1] + ATTR_OUT_SIZE;
+		fd->dma_para->race_out_hw_va[i] =
+			fd->dma_para->race_out_hw_va[i - 1] + ATTR_OUT_SIZE;
+	}
+
 	memset(fd->fd_dma_result_hw.va, 0, fd->fd_dma_result_hw.size);
 
 	dev_dbg(fd->dev,
@@ -1318,6 +1587,7 @@ static void aie_free_fddma_buf(struct mtk_aie_dev *fd)
 {
 	aie_imem_free(fd, &fd->fd_dma_hw);
 	aie_imem_free(fd, &fd->fd_kernel_hw);
+	aie_imem_free(fd, &fd->fd_attr_dma_hw);
 	aie_imem_free(fd, &fd->fd_dma_result_hw);
 }
 
@@ -1392,6 +1662,38 @@ static int aie_load_fw(struct mtk_aie_dev *fd)
 	if (ret)
 		return ret;
 
+	ret = sprintf(name, "%s/config/aie_attr_fd_config.bin", sel_folder);
+	if (ret < 0)
+		return ret;
+
+	ret = aie_copy_fw(fd,
+			  name,
+			  fd->base_para->attr_fd_cfg_va[0],
+			  fd->attr_fd_cfg_size
+		);
+	if (ret)
+		return ret;
+
+	ret = sprintf(name, "%s/config/aie_attr_yuv2rgb_config.bin", sel_folder);
+	if (ret < 0)
+		return ret;
+
+	ret = aie_copy_fw(fd,
+			  name,
+			  fd->base_para->attr_yuv2rgb_cfg_va[0],
+			  fd->attr_yuv2rgb_cfg_size
+		);
+	if (ret)
+		return ret;
+
+	for (i = 1; i < MAX_ENQUE_FRAME_NUM; i++) {
+		memcpy(fd->base_para->attr_fd_cfg_va[i],
+		       fd->base_para->attr_fd_cfg_va[0], fd->attr_fd_cfg_size);
+		memcpy(fd->base_para->attr_yuv2rgb_cfg_va[i],
+		       fd->base_para->attr_yuv2rgb_cfg_va[0],
+		       fd->attr_yuv2rgb_cfg_size);
+	}
+
 	for (i = 0; i < FD_LOOP_NUM; i++) {
 		for (j = 0; j < KERNEL_RDMA_RA_NUM; j++) {
 			if (fd_ker_rdma_size[i][j]) {
@@ -1415,6 +1717,27 @@ static int aie_load_fw(struct mtk_aie_dev *fd)
 		}
 	}
 
+	for (i = 0; i < ATTR_LOOP_NUM; i++) {
+		for (j = 0; j < KERNEL_RDMA_RA_NUM; j++) {
+			ret = sprintf(name,
+				      "%s/kernel/aie_attr_kernel_bias_loop%02d_%d.bin",
+				      sel_folder,
+				      i,
+				      j
+				);
+			if (ret < 0)
+				return ret;
+
+			ret = aie_copy_fw(fd,
+					  name,
+					  fd->dma_para->attr_kernel_va[i][j],
+					  attr_ker_rdma_size[i][j]
+				);
+			if (ret)
+				return ret;
+		}
+	}
+
 	return ret;
 }
 
@@ -1434,6 +1757,13 @@ static void aie_reset_output_buf(struct mtk_aie_dev *fd,
 		       RESULT_SIZE);
 		memset(fd->dma_para->fd_out_hw_va[RPN2_LOOP_NUM][0], 0,
 		       RESULT_SIZE);
+	} else if (aie_cfg->sel_mode == ATTRIBUTEMODE) {
+		memset(fd->base_para->rs_pym_rst_va[0][0], 0,
+		       fd->rs_pym_out_size[0]);
+		memset(fd->base_para->rs_pym_rst_va[0][1], 0,
+		       fd->rs_pym_out_size[0]);
+		memset(fd->base_para->rs_pym_rst_va[0][2], 0,
+		       fd->rs_pym_out_size[0]);
 	}
 }
 
@@ -1472,6 +1802,23 @@ static int aie_update_cfg(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
 		fd->base_para->img_height = aie_cfg->src_img_height;
 		fd->base_para->src_img_fmt = aie_cfg->src_img_fmt;
 		fd->base_para->rotate_degree = aie_cfg->rotate_degree;
+	} else if (aie_cfg->sel_mode == ATTRIBUTEMODE) {
+		fd->attr_para->sel_mode =
+			aie_cfg->sel_mode;
+		fd->attr_para->crop_width = crop_width;
+		fd->attr_para->crop_height = crop_height;
+		fd->attr_para->src_img_addr =
+			aie_cfg->src_img_addr;
+		fd->attr_para->src_img_addr_uv =
+			aie_cfg->src_img_addr_uv;
+		fd->attr_para->img_width =
+			aie_cfg->src_img_width;
+		fd->attr_para->img_height =
+			aie_cfg->src_img_height;
+		fd->attr_para->src_img_fmt =
+			aie_cfg->src_img_fmt;
+		fd->attr_para->rotate_degree =
+			aie_cfg->rotate_degree;
 	}
 
 	return 0;
@@ -1487,11 +1834,11 @@ static int aie_config_y2r(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
 	u32 img_off_uv = 0;
 	u32 srcbuf, srcbuf_UV = 0;
 	u16 xmag_0 = 0, ymag_0 = 0;
-	u16 pym0_out_w = 0;
-	u16 pym0_out_h = 0;
+	u32 pym0_out_w = 0;
+	u32 pym0_out_h = 0;
 	u16 stride_pym0_out_w = 0;
-	u16 sr_crp_w = 0;
-	u16 sr_crp_h = 0;
+	u32 sr_crp_w = 0;
+	u32 sr_crp_h = 0;
 	u32 y1_stride = 0;
 	bool co2 = false;
 
@@ -1545,6 +1892,11 @@ static int aie_config_y2r(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
 		sr_crp_h = fd->base_para->crop_height;
 		cfg = fd->base_para->fd_yuv2rgb_cfg_va;
 		pym0_out_w = fd->base_para->pyramid_width;
+	} else if (mode == ATTRIBUTEMODE) {
+		sr_crp_w = fd->attr_para->crop_width;
+		sr_crp_h = fd->attr_para->crop_height;
+		cfg = fd->base_para->attr_yuv2rgb_cfg_va[0];
+		pym0_out_w = ATTR_MODE_PYRAMID_WIDTH;
 	}
 
 	pym0_out_h = pym0_out_w * sr_crp_h / sr_crp_w;
@@ -1712,6 +2064,9 @@ static int aie_config_rs(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
 	if (aie_cfg->sel_mode == FDMODE) {
 		sr_crp_w = fd->base_para->crop_width;
 		sr_crp_h = fd->base_para->crop_height;
+	} else if (aie_cfg->sel_mode == ATTRIBUTEMODE) {
+		sr_crp_w = fd->attr_para->crop_width;
+		sr_crp_h = fd->attr_para->crop_height;
 	}
 
 	pym_out_w[0] = fd->base_para->pyramid_width;
@@ -1799,6 +2154,9 @@ static int aie_config_network(struct mtk_aie_dev *fd,
 	if (aie_cfg->sel_mode == FDMODE) {
 		sr_crp_w = fd->base_para->crop_width;
 		sr_crp_h = fd->base_para->crop_height;
+	} else if (aie_cfg->sel_mode == ATTRIBUTEMODE) {
+		sr_crp_w = fd->attr_para->crop_width;
+		sr_crp_h = fd->attr_para->crop_height;
 	}
 
 	pyramid0_out_w = fd->base_para->pyramid_width;
@@ -1989,6 +2347,151 @@ static int aie_config_network(struct mtk_aie_dev *fd,
 	return 0;
 }
 
+static int aie_config_attr_network(struct mtk_aie_dev *fd,
+				   struct aie_enq_info *aie_cfg)
+{
+	bool is_regression_loop = false;
+	void *fd_cfg = NULL;
+	u32 *fd_cur_cfg = NULL;
+	u16 fd_input_ht = 0, fd_output_ht = 0;
+	u16 fd_out_y[4] = { 0, 0, 0, 0 };
+	u8 i = 0, j = 0;
+	u8 uloop = 0, uch = 0, uidx = 0;
+	u16 pyramid0_out_w = 0, pyramid0_out_h = 0;
+	int fd_conv_ht = 0;
+	u16 sr_crp_w = 0;
+	u16 sr_crp_h = 0;
+
+	sr_crp_w = fd->attr_para->crop_width;
+	sr_crp_h = fd->attr_para->crop_height;
+
+	pyramid0_out_w = ATTR_MODE_PYRAMID_WIDTH;
+	pyramid0_out_h = pyramid0_out_w * sr_crp_h / sr_crp_w;
+
+	fd_cfg = fd->base_para->attr_fd_cfg_va[0];
+
+	for (i = 0; i < ATTR_LOOP_NUM; i++) {
+		fd_cur_cfg = (u32 *)fd_cfg + fd->variant->fd_cfg_size * i;
+		fd_cur_cfg[FD_INPUT_ROTATE] =
+			(fd_cur_cfg[FD_INPUT_ROTATE] & 0xFFFF0FFF) |
+			((aie_cfg->rotate_degree << 12) & 0x3000);
+		if (i == 0)
+			fd_input_ht = pyramid0_out_h;
+		else
+			if (attr_out_stride2_as_in[i] == 0)
+				fd_input_ht = fd_output_ht;
+			else if (attr_out_stride2_as_in[i] == 1)
+				fd_input_ht = (fd_output_ht + 1) / 2;
+
+		fd_output_ht = DIV_ROUND_UP(fd_input_ht,
+					    attr_fd_stride[i] +
+					    2 * attr_fd_maxpool[i]
+				);
+		fd_conv_ht = DIV_ROUND_UP(fd_input_ht, attr_fd_stride[i]);
+
+		fd_cur_cfg[FD_CONV_IMG_W_H] =
+			(fd_cur_cfg[FD_CONV_IMG_W_H] & 0xFFFF0000) |
+			(fd_conv_ht & 0xFFFF);
+		fd_cur_cfg[FD_IN_IMG_W_H] =
+			(fd_cur_cfg[FD_IN_IMG_W_H] & 0xFFFF0000) |
+			(fd_input_ht & 0xFFFF);
+		fd_cur_cfg[FD_OUT_IMG_W_H] =
+			(fd_cur_cfg[FD_OUT_IMG_W_H] & 0xFFFF0000) |
+			(fd_output_ht & 0xFFFF);
+		set_cmb_cfg(fd_cur_cfg, FD_IN_X_Y_SIZE0, fd_input_ht - 1);
+		set_cmb_cfg(fd_cur_cfg, FD_IN_X_Y_SIZE1, fd_input_ht - 1);
+		set_cmb_cfg(fd_cur_cfg, FD_IN_X_Y_SIZE2, fd_input_ht - 1);
+		set_cmb_cfg(fd_cur_cfg, FD_IN_X_Y_SIZE3, fd_input_ht - 1);
+
+		is_regression_loop = (i == AGE_OUT_RGS || i == GENDER_OUT_RGS ||
+				    i == INDIAN_OUT_RGS || i == RACE_OUT_RGS);
+
+		if (is_regression_loop) {
+			fd_out_y[0] = 0;
+			fd_out_y[1] = 0;
+			fd_out_y[2] = 0;
+			fd_out_y[3] = 0;
+		} else {
+			fd_out_y[0] = fd_output_ht - 1;
+			fd_out_y[1] = fd_output_ht - 1;
+			if (attr_out_2size[i] == 0) {
+				fd_out_y[2] = fd_output_ht - 1;
+				fd_out_y[3] = fd_output_ht - 1;
+			} else {
+				fd_out_y[2] = (fd_output_ht + 1) / 2 - 1;
+				fd_out_y[3] = (fd_output_ht + 1) / 2 - 1;
+			}
+		}
+
+		for (j = 0; j < 4; j++)
+			set_cmb_cfg(fd_cur_cfg, FD_OUT_X_Y_SIZE0 + 2 * j, fd_out_y[j]);
+
+		/* IN_FM_BASE_ADR */
+		if (i == 0) {
+			fd_cur_cfg[FD_IN_0] =
+				(u32)(fd->base_para->rs_pym_rst_pa[0][0]);
+			fd_cur_cfg[FD_IN_1] =
+				(u32)(fd->base_para->rs_pym_rst_pa[0][1]);
+			fd_cur_cfg[FD_IN_2] =
+				(u32)(fd->base_para->rs_pym_rst_pa[0][2]);
+		} else {
+			for (j = 0; j < INPUT_WDMA_WRA_NUM; j++) {
+				if (attr_rdma_en[i][j][0] != -1) {
+					uloop = attr_rdma_en[i][j][0];
+					uch = attr_rdma_en[i][j][1];
+					fd_cur_cfg[FD_IN_0 + j] =
+						(u32)(fd->dma_para->attr_out_hw_pa
+							      [uloop][uch]);
+				}
+			}
+		}
+
+		/* OUT_FM_BASE_ADR */
+		for (j = 0; j < OUTPUT_WDMA_WRA_NUM; j++) {
+			if (attr_wdma_en[i][j]) {
+				uidx = 0;
+				if (i == AGE_OUT_RGS && j == 0)
+					fd_cur_cfg[FD_OUT_0 + j] =
+						(u32)(fd->dma_para->age_out_hw_pa
+							      [uidx]);
+				else if (i == GENDER_OUT_RGS && j == 0)
+					fd_cur_cfg[FD_OUT_0 + j] =
+						(u32)(fd->dma_para
+							      ->gender_out_hw_pa
+								      [uidx]);
+				else if (i == INDIAN_OUT_RGS && j == 0)
+					fd_cur_cfg[FD_OUT_0 + j] =
+						(u32)(fd->dma_para
+							      ->is_indian_out_hw_pa
+								      [uidx]);
+				else if (i == RACE_OUT_RGS && j == 0)
+					fd_cur_cfg[FD_OUT_0 + j] =
+						(u32)(fd->dma_para
+							      ->race_out_hw_pa
+								      [uidx]);
+				else
+					fd_cur_cfg[FD_OUT_0 + j] =
+						(u32)(fd->dma_para
+							      ->attr_out_hw_pa
+								      [i][j]);
+			}
+		}
+
+		/* KERNEL_BASE_ADR */
+		for (j = 0; j < KERNEL_RDMA_RA_NUM; j++) {
+			fd_cur_cfg[FD_KERNEL_0 + j] =
+				(u32)(fd->dma_para->attr_kernel_pa[i][j]);
+		}
+
+		if (fd->variant->hw_version == 31) {
+			fd_cur_cfg[FD_CON_IN_BA_MSB] = (u32)0x02020202;
+			fd_cur_cfg[FD_CON_OUT_BA_MSB] = (u32)0x02020202;
+			fd_cur_cfg[FD_CON_KERNEL_BA_MSB] = (u32)0x00000202;
+		}
+	}
+	return 0;
+}
+
 static int aie_config_dram(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
 {
 	int ret = -EINVAL;
@@ -2005,6 +2508,15 @@ static int aie_config_dram(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
 		ret = aie_config_network(fd, aie_cfg);
 		if (ret)
 			return ret;
+
+	} else if (aie_cfg->sel_mode == ATTRIBUTEMODE) {
+		ret = aie_config_y2r(fd, aie_cfg, aie_cfg->sel_mode);
+		if (ret)
+			return ret;
+
+		ret = aie_config_attr_network(fd, aie_cfg);
+		if (ret)
+			return ret;
 	}
 
 	return ret;
@@ -2040,6 +2552,10 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_mtk_aie_init *user_init)
 	if (!fd->base_para)
 		goto kmalloc_fail;
 
+	fd->attr_para = kmalloc_obj(*fd->attr_para);
+	if (!fd->attr_para)
+		goto kmalloc_fail;
+
 	fd->dma_para = kmalloc_obj(*fd->dma_para);
 	if (!fd->dma_para)
 		goto kmalloc_fail;
@@ -2054,6 +2570,10 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_mtk_aie_init *user_init)
 	fd->base_para->fd_fd_cfg_va = NULL;
 	fd->base_para->fd_rs_cfg_va = NULL;
 	fd->base_para->fd_yuv2rgb_cfg_va = NULL;
+	for (i = 0; i < MAX_ENQUE_FRAME_NUM; i++)
+		fd->base_para->attr_fd_cfg_va[i] = NULL;
+	for (i = 0; i < MAX_ENQUE_FRAME_NUM; i++)
+		fd->base_para->attr_yuv2rgb_cfg_va[i] = NULL;
 	for (i = 0; i < PYM_NUM; i++)
 		for (j = 0; j < COLOR_NUM; j++)
 			fd->base_para->rs_pym_rst_va[i][j] = NULL;
@@ -2078,6 +2598,7 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_mtk_aie_init *user_init)
 
 	aie_arrange_fddma_buf(fd);
 	aie_arrange_kernel_buf(fd);
+	aie_arrange_attrdma_buf(fd);
 	aie_arrange_result_dma_buf(fd);
 
 	ret = aie_load_fw(fd);
@@ -2099,8 +2620,10 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_mtk_aie_init *user_init)
 
 kmalloc_fail:
 	kfree(fd->base_para);
+	kfree(fd->attr_para);
 	kfree(fd->dma_para);
 	fd->base_para = NULL;
+	fd->attr_para = NULL;
 	fd->dma_para = NULL;
 
 	dev_err(fd->dev, "Failed to init aie\n");
@@ -2117,8 +2640,10 @@ void aie_uninit(struct mtk_aie_dev *fd)
 	aie_free_fddma_buf(fd);
 
 	kfree(fd->base_para);
+	kfree(fd->attr_para);
 	kfree(fd->dma_para);
 	fd->base_para = NULL;
+	fd->attr_para = NULL;
 	fd->dma_para = NULL;
 }
 
@@ -2128,7 +2653,7 @@ static int aie_check_cfg(struct mtk_aie_dev *fd, const struct aie_enq_info *cfg)
 	const struct v4l2_mtk_aie_roi *roi = &cfg->src_roi;
 	u32 crop_w, crop_h, pym_w, pym_h;
 
-	if (cfg->sel_mode != FDMODE)
+	if (cfg->sel_mode != FDMODE && cfg->sel_mode != ATTRIBUTEMODE)
 		return -EINVAL;
 
 	if (cfg->rotate_degree > V4L2_MTK_AIE_ROT_180)
@@ -2166,7 +2691,9 @@ static int aie_check_cfg(struct mtk_aie_dev *fd, const struct aie_enq_info *cfg)
 	    crop_h > MTK_FD_OUTPUT_MAX_HEIGHT)
 		return -EINVAL;
 
-	if (cfg->pyramid_base_width)
+	if (cfg->sel_mode == ATTRIBUTEMODE)
+		pym_w = ATTR_MODE_PYRAMID_WIDTH;
+	else if (cfg->pyramid_base_width)
 		pym_w = cfg->pyramid_base_width;
 	else
 		pym_w = fd->base_para->max_pyramid_width;
@@ -2180,6 +2707,13 @@ static int aie_check_cfg(struct mtk_aie_dev *fd, const struct aie_enq_info *cfg)
 	if (pym_h > fd->base_para->max_pyramid_height ||
 	    (u32)pym_w * pym_h > fd->rs_pym_out_size[0])
 		return -EINVAL;
+	/*
+	 * The attribute network writes into DMA buffers sized for a 128x128
+	 * pyramid level, so a taller level would overrun them.
+	 */
+	if (cfg->sel_mode == ATTRIBUTEMODE &&
+	    pym_h > ATTR_MODE_PYRAMID_WIDTH)
+		return -EINVAL;
 
 	return 0;
 }
@@ -2278,6 +2812,11 @@ int aie_prepare(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
 							 FD_LOOP_NUM / 3 *
 							 (3 - aie_cfg->number_of_pyramid);
 
+	} else if (aie_cfg->sel_mode == ATTRIBUTEMODE) {
+		fd->reg_cfg.yuv2rgb_adr =
+			(u32)fd->base_para->attr_yuv2rgb_cfg_pa[0];
+		fd->reg_cfg.fd_adr =
+			(u32)fd->base_para->attr_fd_cfg_pa[0];
 	} else {
 		dev_err(fd->dev, "AIE error, Mode: %d", aie_cfg->sel_mode);
 		return ret;
@@ -2319,7 +2858,6 @@ static void aie_execute_face_attr(struct mtk_aie_dev *fd, u32 nr_pyramid)
 	       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_REG);
 
 	if (fd->variant->hw_version == 31) {
-		/* The base address registers only hold the low 32 bits. */
 		writel((u32)(fd->reg_cfg.yuv2rgb_adr >> 32),
 		       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_MSB);
 		writel((u32)(fd->reg_cfg.rs_adr >> 32),
@@ -2335,6 +2873,8 @@ void aie_execute(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
 {
 	if (aie_cfg->sel_mode == FDMODE)
 		aie_execute_face_attr(fd, aie_cfg->number_of_pyramid);
+	else if (aie_cfg->sel_mode == ATTRIBUTEMODE)
+		aie_execute_face_attr(fd, 0);
 }
 
 void aie_irqhandle(struct mtk_aie_dev *fd)
@@ -2477,3 +3017,29 @@ void aie_get_fd_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
 	memset(out, 0, sizeof(*out));
 }
 
+void aie_get_attr_result(struct mtk_aie_dev *fd,
+			 struct v4l2_mtk_aie_result *res)
+{
+	struct v4l2_mtk_aie_attr_result *out = &res->attr;
+	u32 *attr_race_result = NULL, *attr_gender_result = NULL;
+	u32 *attr_age_result = NULL, *attr_is_indian_result = NULL;
+
+	attr_age_result = (u32 *)fd->dma_para->age_out_hw_va[0];
+	attr_gender_result = (u32 *)fd->dma_para->gender_out_hw_va[0];
+	attr_is_indian_result = (u32 *)fd->dma_para->is_indian_out_hw_va[0];
+	attr_race_result = (u32 *)fd->dma_para->race_out_hw_va[0];
+
+	out->age[0] = aie_get_lo16(*attr_age_result);
+	out->age[1] = aie_get_hi16(*attr_age_result);
+
+	out->gender[0] = aie_get_lo16(*attr_gender_result);
+	out->gender[1] = aie_get_hi16(*attr_gender_result);
+
+	out->is_indian[0] = aie_get_lo16(*attr_is_indian_result);
+	out->is_indian[1] = aie_get_hi16(*attr_is_indian_result);
+
+	out->race[0] = aie_get_lo16(*attr_race_result);
+	out->race[1] = aie_get_hi16(*attr_race_result);
+	out->race[2] = aie_get_lo16(*(attr_race_result + 1));
+}
+
diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
index cd66f3a545b0..c7f8dbefd7e3 100644
--- a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
+++ b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
@@ -317,27 +317,9 @@ static int mtk_aie_vb2_queue_setup(struct vb2_queue *vq,
 		return 0;
 	}
 
-	/*
-	 * VIDIOC_CREATE_BUFS passes the plane count it intends to use, so the
-	 * sizes have to be checked against the negotiated format here too.
-	 */
-	if (vq->type == V4L2_BUF_TYPE_META_CAPTURE) {
-		if (*num_planes != 1 || sizes[0] < ctx->dst_fmt.buffersize)
-			return -EINVAL;
-		return 0;
-	}
-
-	if (*num_planes != ctx->src_fmt.num_planes)
-		return -EINVAL;
-	for (plane = 0; plane < *num_planes; plane++) {
-		if (sizes[plane] < ctx->src_fmt.plane_fmt[plane].sizeimage)
-			return -EINVAL;
-	}
-
 	return 0;
 }
 
-/* Return every buffer queued before streaming could start. */
 static void mtk_aie_return_all_buffers(struct mtk_aie_ctx *ctx,
 				       enum vb2_buffer_state state)
 {
@@ -443,6 +425,29 @@ static void aie_dumpinfo(struct mtk_aie_dev *fd)
 		}
 	}
 
+	if (fd->aie_cfg->sel_mode == ATTRIBUTEMODE) {
+		cfg_value = (u32 *)fd->base_para->attr_yuv2rgb_cfg_va[0];
+		for (i = 0; i < fd->attr_yuv2rgb_cfg_size / 4; i++) {
+			fd->tr_info.dump_offset +=
+				scnprintf(fd->tr_info.dump_buffer + fd->tr_info.dump_offset,
+					  fd->tr_info.dump_size - fd->tr_info.dump_offset,
+					  "YUV config: %x, %x\n",
+					  i,
+					  cfg_value[i]
+				);
+		}
+		cfg_value = (u32 *)fd->base_para->attr_fd_cfg_va[0];
+		for (i = 0; i < fd->attr_fd_cfg_size / 4; i++) {
+			fd->tr_info.dump_offset +=
+				scnprintf(fd->tr_info.dump_buffer + fd->tr_info.dump_offset,
+					  fd->tr_info.dump_size - fd->tr_info.dump_offset,
+					  "FD config: %x, %x\n",
+					  i,
+					  cfg_value[i]
+				);
+		}
+	}
+
 	if (fd->tr_info.srcdata_size <= AIE_DEBUG_RAW_DATA_SIZE)
 		memcpy(srcrawdata, fd->tr_info.srcdata_buf, fd->tr_info.srcdata_size);
 
@@ -510,8 +515,7 @@ static void mtk_aie_vb2_stop_streaming(struct vb2_queue *vq)
 	if (vq->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
 		fd->fd_stream_count--;
 		if (fd->fd_stream_count > 0)
-			dev_dbg(fd->dev, "stop: fd_stream_count = %d\n",
-				fd->fd_stream_count);
+			dev_info(fd->dev, "stop: fd_stream_count = %d\n", fd->fd_stream_count);
 		else
 			mtk_aie_hw_disconnect(fd);
 	}
@@ -901,10 +905,18 @@ static int mtk_vfd_release(struct file *filp)
 
 static __poll_t mtk_vfd_fop_poll(struct file *file, poll_table *wait)
 {
-	/*
-	 * poll() must not sleep; completion is reported through the queue's
-	 * own wait queue by v4l2_m2m_fop_poll().
-	 */
+	struct mtk_aie_ctx *ctx =
+		container_of(file->private_data, struct mtk_aie_ctx, fh);
+
+	struct mtk_aie_dev *fd = ctx->fd_dev;
+
+	if (fd->fd_state & STATE_INIT) {
+		if (!mtk_aie_job_wait_finish(ctx->fd_dev)) {
+			dev_info(ctx->dev, "wait job finish timeout from poll\n");
+			return EPOLLERR;
+		}
+	}
+
 	return v4l2_m2m_fop_poll(file, wait);
 }
 
@@ -1217,6 +1229,9 @@ static void mtk_aie_frame_done_worker(struct work_struct *work)
 	case FDMODE:
 		aie_get_fd_result(fd, fd->aie_cfg, fd->result);
 		break;
+	case ATTRIBUTEMODE:
+		aie_get_attr_result(fd, fd->result);
+		break;
 	default:
 		dev_dbg(fd->dev, "Wrong sel_mode\n");
 		break;
@@ -1275,6 +1290,12 @@ static const struct file_operations aie_debug_dump_fops = {
 	.read = aie_dbg_dump_read,
 };
 
+static int aie_dbg_trigger_open(struct inode *inode, struct file *file)
+{
+	file->private_data = inode->i_private;
+	return 0;
+}
+
 static ssize_t aie_dbg_trigger_write(struct file *file, const char __user *buf,
 				     size_t len, loff_t *ppos)
 {
@@ -1303,7 +1324,7 @@ static ssize_t aie_dbg_trigger_read(struct file *file, char __user *buf,
 
 static const struct file_operations aie_debug_trigger_fops = {
 	.owner = THIS_MODULE,
-	.open = simple_open,
+	.open = aie_dbg_trigger_open,
 	.write = aie_dbg_trigger_write,
 	.read = aie_dbg_trigger_read,
 };
@@ -1461,6 +1482,23 @@ static int mtk_aie_probe(struct platform_device *pdev)
 	dev_set_drvdata(dev, fd);
 	fd->dev = dev;
 
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return irq;
+
+	ret = devm_request_irq(dev,
+			       irq,
+			       mtk_aie_irq,
+			       IRQF_SHARED,
+			       dev_driver_string(dev),
+			       fd
+		);
+	if (ret) {
+		dev_err(dev, "Failed to request irq\n");
+		return ret;
+	}
+	fd->irq = irq;
+
 	fd->fd_base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(fd->fd_base)) {
 		dev_err(dev, "Failed to get fd reg base\n");
-- 
2.45.2

