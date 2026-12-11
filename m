Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975346;
	b=MUUanpbQpgAnyue1pQh4X7ZQrwZNbHANk2q38VyAuwNVeaWyoYAZtYTpUekGPHnNqsQ3
	 XKT3CsazhZOZ3No/fN3HJLzAcJoSui03Ommr1aJSiqo851/gz0FLhXJAeZxhgM1xk3Zby
	 hcepZiGEG3EfETiumKA9VtQ2q1E8cLtfU3J06Mcp0Kwwg+zDjGrTJGYV3OW5JSFeIKDYo
	 cMNDmTG73dNWUsCK6wliPwtq0uQ9H2rGek8j+f01cBIkK7SkfPOlO/bJS9dknn2BYios0
	 2deC0n/Z1T/LgUqhb80m3X0TdhBYcZJC/+lqraRyCE8vZbQZyL6ZU8af9cy7CC/JlpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975346;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=2IEvNreHBJ0UZlHoKGZRdhlbjGKbMrmu3078jUxCZu4=;
	b=RsSyM02nk9zNXGD+4Wmwma9cevCQnk9KNydBB83NMfKxn3g/iKMsvfFbmGoZfTDPOIq0
	 Nx0iOI7kLzSTF5RyXupxlHmF0TQrQV8YnZdE1WSoeg+S+Chxs+qhDnAzGN9mlGqNEJjFu
	 F4n8pD3NGVtErC3WhRATgmJYwrR+JurhjD5Eyk0N9pMXeI3UlXKZoU++08RlKP9SkZqkR
	 6oSL7pOmDCV5vpK0wSxViJXaIpTq2+mdHJZK1Fa+CWIykroTNxIfDoGvpREfTbzIlz37Z
	 wCSKz9XJecJDsCtpMGOH7MQyhCVsC66dUYFhzqdJUkWHVEPkkUfdud47d7dejnCZjpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE5C606A31A;
	Fri, 11 Dec 2026 07:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1796975322tdf0e28ab
X-QQ-Originating-IP: lQxTGMj9G9SFzy36cFllS6lEcJeeKKCcuyQ207Xa3sI=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 15:48:40 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8154038298807663224
EX-QQ-RecipientCnt: 17
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 15:48:24 +0800
Subject: [PATCH v3 2/5] media: iris: allow larger capture buffer pools on
 HFI gen2
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-iris-va-fixes-v3-2-41b1b1b554d4@radxa.com>
References: <20261211-iris-va-fixes-v3-0-41b1b1b554d4@radxa.com>
In-Reply-To: <20261211-iris-va-fixes-v3-0-41b1b1b554d4@radxa.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 dragon@radxa.com, Chris Obbard <chris.obbard@oss.qualcomm.com>, 
 Deepak Sikri <sikrid@qti.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Loic Minier <loic.minier@oss.qualcomm.com>, 
 Jason Pettit <jason.pettit@oss.qualcomm.com>, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3973; i=sophon@radxa.com;
 h=from:subject:message-id; bh=SPjEULthLGNF0p3rx1+fM2UKWNv7z1kmo9kH5CHGm0g=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnSqy6+8Kv25Fi5+w4DS5K507w1h5rtA6cZnJkkd2xf0
 UVFZymtjlIWBjEuBlkxRRaFeIa57JW5156KlerBzGFlAhnCwMUpABMRr2X4Z3xlX46B5hHF6/PF
 G6ZMup3IcKrsh9GGMOe4xN7e2TURpxkZHjkv4M6c9vKkvcC9+787SievqOvzibDPmJc778whm//
 POAE=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NlxVGCthfHmZ+Z327TnMjiHz2X/z1hEtjfSgDiICeliAldWLK+0WhEuz
	NZleH42IcJ7QhsT2n8p8WL745MwQYqpN2GZ2tOGuYO87w4N6mTH5ral4ksN2AmfuVUfoDke
	yjbW0AKGUQDI6yiSCeXbsPubu7XbRoRik6VKr53v32PdWsuNzpMO6gqLB50snoAvj77sVtc
	zcSw4YijDb1E3DWAKpiRLWk3tyZpuOXav0Ni/G3bciJBosZ7qRD9RKEWqcJEhNwMcRSTYx/
	OM1UtATTTFKYR+ylwpzuVjMVCCHhBv2QbaSLXOK1yvWC6gSp8adu8nkxlhxdIvOsrY/qEEv
	Dj/kHg+2I1JYh4wKwsawb2brNdKn4kuKhJYPRQU4V3G6s1kG/uFQgjyxFmLq2Tt+TJqbUpl
	9cpVG6OYRYKQFHxr4icgpAPY9jw+va8iX44cMmmAlVrSK67YaDfV192QFzGL/cCsTgZ3rAs
	HOsdKukxnzEfzmkez168z5edQzYzWov9hDPaw5rykwuqu0TezSAf5gKz9MBLe1Xn1jNYg+l
	lJbbayzExGsgZ+dhpZnJ6zf1NGS3JZvHLWmZScrjBEArS4RCCWseMOVBdB/POvXqjfQy9Fj
	WbOS21e8a9FMAxQSXAkPehqrCFBK377Oy8wbvQt/Z8vDRxxUw+pdd8KzBo8vu1tb9K3NL4+
	QcNCFgy0UY2yeDh2ghbG9leUZyKuDyBzHwuvApJahOdDaYOvCaUn3K3jhJ6FVOt4V9WbgmT
	JphkFbLayiQ7Q4OvYF7x8Wf/PmIbwfrYKKnumCsMwawXdamN+A4klpirA5frB1ePrD3PzxA
	l/I8ez5RnelzkEa7PFOH2Xqih3u3nyH9o0fvGNMuFW5sdTVYzY7Ai+eOChNFT4HD5KcteL7
	W1/IH1SBxzVJb1noo6hjz57Tv8hCnTByI8mi45vhce3qEz+HJ+vRM5GxlBtQnrQT98YebHb
	bIztQnNh77GbRWjLLUnWq1Zl1ULFGrz2AWv8KOXO2sMpCLwvTcr9CmujYi8xuMrRohsyKn2
	uRHx1cgteOxru0G2fPbeQ1H5Ys2AABuUnp0E94gtqga5LLghDdrVT8OHnbxXk=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

vb2 limits a queue to 32 buffers unless the driver sets
max_num_buffers. Clients with deep decode pipelines, such as VLC with
frame threading, can need more CAPTURE buffers than that.

HFI gen2 firmware takes the number of host buffers for each port
through HFI_PROP_BUFFER_HOST_MAX_COUNT. The encoder caps set it for
both ports, while the decoder caps only set it for the bitstream port.

Add OUTPUT_BUF_HOST_MAX_COUNT to the HFI gen2 decoder caps, and size
the CAPTURE queue from that capability when the platform provides it.
Platforms without it, such as HFI gen1, keep the vb2 default.

Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c | 30 ++++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vidc.c     |  8 +++++++
 2 files changed, 38 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 4d73e3be7a5e..3224b7624728 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -137,6 +137,16 @@ static const struct platform_inst_fw_cap inst_fw_cap_milos_dec[] = {
 		.flags = CAP_FLAG_INPUT_PORT,
 		.set = iris_set_u32,
 	},
+	{
+		.cap_id = OUTPUT_BUF_HOST_MAX_COUNT,
+		.min = DEFAULT_MAX_HOST_BUF_COUNT,
+		.max = DEFAULT_MAX_HOST_BURST_BUF_COUNT,
+		.step_or_mask = 1,
+		.value = DEFAULT_MAX_HOST_BUF_COUNT,
+		.hfi_id = HFI_PROP_BUFFER_HOST_MAX_COUNT,
+		.flags = CAP_FLAG_OUTPUT_PORT,
+		.set = iris_set_u32,
+	},
 	{
 		.cap_id = STAGE,
 		.min = STAGE_1,
@@ -1073,6 +1083,16 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8550_dec[] = {
 		.flags = CAP_FLAG_INPUT_PORT,
 		.set = iris_set_u32,
 	},
+	{
+		.cap_id = OUTPUT_BUF_HOST_MAX_COUNT,
+		.min = DEFAULT_MAX_HOST_BUF_COUNT,
+		.max = DEFAULT_MAX_HOST_BURST_BUF_COUNT,
+		.step_or_mask = 1,
+		.value = DEFAULT_MAX_HOST_BUF_COUNT,
+		.hfi_id = HFI_PROP_BUFFER_HOST_MAX_COUNT,
+		.flags = CAP_FLAG_OUTPUT_PORT,
+		.set = iris_set_u32,
+	},
 	{
 		.cap_id = STAGE,
 		.min = STAGE_1,
@@ -2202,6 +2222,16 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen2_ar50lt_dec[] = {
 		.flags = CAP_FLAG_INPUT_PORT,
 		.set = iris_set_u32,
 	},
+	{
+		.cap_id = OUTPUT_BUF_HOST_MAX_COUNT,
+		.min = DEFAULT_MAX_HOST_BUF_COUNT,
+		.max = DEFAULT_MAX_HOST_BURST_BUF_COUNT,
+		.step_or_mask = 1,
+		.value = DEFAULT_MAX_HOST_BUF_COUNT,
+		.hfi_id = HFI_PROP_BUFFER_HOST_MAX_COUNT,
+		.flags = CAP_FLAG_OUTPUT_PORT,
+		.set = iris_set_u32,
+	},
 	{
 		.cap_id = STAGE,
 		.min = STAGE_1,
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 05aab6e3005d..4a2cb965a824 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -116,8 +116,14 @@ static int
 iris_m2m_queue_init(void *priv, struct vb2_queue *src_vq, struct vb2_queue *dst_vq)
 {
 	struct iris_inst *inst = priv;
+	struct iris_core *core = inst->core;
+	const struct platform_inst_fw_cap *caps;
 	int ret;
 
+	/* inst->fw_caps is set up later, in iris_vdec/venc_inst_init(). */
+	caps = inst->domain == DECODER ? core->inst_fw_caps_dec :
+					 core->inst_fw_caps_enc;
+
 	src_vq->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
 	src_vq->io_modes = VB2_MMAP | VB2_DMABUF;
 	src_vq->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
@@ -140,6 +146,8 @@ iris_m2m_queue_init(void *priv, struct vb2_queue *src_vq, struct vb2_queue *dst_
 	dst_vq->drv_priv = inst;
 	dst_vq->buf_struct_size = sizeof(struct iris_buffer);
 	dst_vq->min_reqbufs_allocation = MIN_BUFFERS;
+	if (caps[OUTPUT_BUF_HOST_MAX_COUNT].cap_id)
+		dst_vq->max_num_buffers = caps[OUTPUT_BUF_HOST_MAX_COUNT].value;
 	dst_vq->dev = inst->core->dev;
 	dst_vq->lock = &inst->ctx_q_lock;
 

-- 
2.56.1

