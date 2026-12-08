Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755408;
	b=tk0JzEJvm+BjKVdbzRLzC1o4L206NJKTMpc9W4nty8Kn3Lh1BzH8QGCvGEC/lO+GeGLj
	 i1IuujUZbXdl1z+binYf3YZAo+6RvOkaK85Ox3vM24QsINq2yKtslDNNvV2K85Odw8vOH
	 8ir97QiYplZYyvakqRYR/p5h3qLuBsb7U9GQ4IjdCPcoI/QVBifRAQWfV5fN3PGfVJnQb
	 psx8wFi8Vx5uogegNKu/8S3vXlYcdgGBkuQddNrZtcsusE66Xw3xhsy0SwMiQ94CVv2AN
	 FHypsiAhBeIruMB4ZpHPdEb2P/Je4mSqNWsxYMe4ChEI1Wvlwz03bfjc7L+FhG6HLTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
	b=MyQT+NeuKe5bEf1AgbvydXmVqeLEs2mS/BvqSx0HSd0qrFjw2e8GYaS7YH4ghOs9SLAk
	 kpzoPLh5u0Gih/6tkbG22qdJRMOhp/Kk/Yfna2OdE2Uy/qJGLAJojlqk+viDZVsjQDPPj
	 3tSPROrwg6aZjKktKuSQF8Li3ZLuyBYvU207qREzLV+bA4SaLRoE8n4Mf2rTfCK8t5qMO
	 qscNNK7V5tXCauyczhEB/Ts5hORt897qHwuFBMO0Wf0dxHz4X7jDUhOBcmdeGYmYliKCk
	 BM+JBnNszWBJI9IfjtzX5ttaaepX03zix3LMV+7+kISZdy0QGRbSDW5ir7EVcsBXmyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVG+a8qb;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F61960A2623
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 18:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F61960A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVG+a8qb
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so303415e9.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 10:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755406; x=1797360206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
        b=SVG+a8qbaWXxQVGw0uHy8Uvud/6y3goKkarPFxWshIyHXONO3bNmjO+msnrlWNEPpf
         vxtQfczSYT6Pxv77cqWPF9C8s0JBEF0Kr2u2MUkhiI+mWXfD1LLtC1F9P1vQ7jUXu+wq
         d3ubGkCEOO1B5maAS+FHQtTTQW4WT+P60hKfKKdZoadgJiBb8RYGkRdGw22du3TA6Rrz
         D/gSDB/CmAJp0cTHluEHvWv6dYm/wi24MvVwhD41cy2jefN+jHtZfLxIX0DCEF7Pc4dz
         yc+m9u8x8JG7WjC383L8Y3eUX+Wkyvtqx1OyGNj9muSeqpzwXAPLdxqSpwrkjT9EbMM8
         PLZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755406; x=1797360206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSo0c2qbG8JS7Yon53gmgfvmk7azsavSl672srHsIr0=;
        b=HDE8Id2dYJcfvO/RtfzlbAOvLpHTl5gxftBy5OtOlWHqSp36BMKKB6VJo+vAhg+Fzw
         AMGiHmUCiiwlaiew0Boiv56wB8r1pEHVpe4O/I6/j+QcfS2I7sxfCGHlvnYlobpoHAqY
         skW6Uv/kCIjIWDLu9XZNn121Hr5c6P85jqHCoa/QoWjbdWyXOfsYd/laRJnwkxgbU0Lg
         WJ+BLGCGNcf1524ERUl1KpTDaXIUcysnKEBYnbydgENC25LUQz7cdTLJJJQ56xEzb8eD
         xKS8PwFt3uh8YrZqGCvwe5gSk8xwJTSJb5noX8CcS+9hfmUv1oVMCGzXPtzizNOovCah
         SeaQ==
X-Forwarded-Encrypted: i=1; AL+hErGIoybygba5Z/rQoCbq9NerIFyjtXFm5JbiWBZQwyzxp1+7TsNbbzkGmH2ifJWULJRU/iWJqg48IcAnBg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+6K3abFzbZ1ZgDdXOCL9DlVIEczUbE7sARhh+Md6Ez4rIGy9iM
	Foap0bKe5XiOKfHv8B7BUHwioV70Tty4EeuV+ALHvq9iW0JPBVqpkKNL
X-Gm-Gg: AZFdTZc1N2bsNejBSUzS6TXsPvgiMP1Z0kLv5hnpiWHjjIbHTZ6q2pdPmLvNeEnwlb9
	JHu5NKqaHIivXJ8uQasWBvNUhsumHKvWrPUh0K8oM9eBVwvP69YaPvnuArZqeoEycknobPNpj1V
	9RevYCINp5v8trdTAF9AYdyfciFkg8oF+fS2Q10+4cZXTc4puRtERj8ob/shexl/wIdT31RrKFB
	kXVSYSwqFc6o53Punqa+SLUI0kVoUQZSQXHHdxPDFLwr7mgpT0L64oBA55LGt9bpRcQsa7V7d5T
	vWni7FiYTImE6pj2P90CF+BG3/0Bh8PBCjQldrKmQ7jGCEj19ULxQPYbx+aBT/7L2qVLX9oxT9x
	X/GPidaBD+Z63n8uwZPK1HSxEg+sQ+JhLdnLWryTjYMebMBof3v3daLy6O1suLFNbwKIDeJ6ly8
	9ajARyMzEB+rt+CW17WIpEfttMOI/A6m3BBhsror05K1KVIDaqaqFYXHfuyhYw9YblgX/r7f6R+
	oLOceXwXsS1oEXV39G9fUjST+6xDy8iRuoa8x6jucKTJNqF2cMTROYUN9cj6nDyGt0/gYqjHgLf
	FF3iCziaOb2KWTmW2ka+4rAtPoTC4ZtyLW8W1t+7a4TlX6tRU9rIQJwiGw1CSzd69r4chUoLm9J
	vQgpaotEhgqHOqREXf42O4itAnXKw5ocE+CZS1ag+NEM=
X-Received: by 2002:a05:600c:674d:b0:4bc:4a5:e2de with SMTP id 5b1f17b1804b1-4bc0ecc4345mr4945185e9.1.1796755406058;
        Tue, 08 Dec 2026 10:43:26 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:25 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 7/7] media: iris: do not lose a CAPTURE buffer that carries a stale LAST flag
Date: Tue,  8 Dec 2026 18:42:53 +0000
Message-ID: <20261208184253.3579777-8-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

iris_hfi_gen2_handle_output_buffer() returns early when the firmware
marks a buffer with HFI_BUF_FW_FLAG_LAST or HFI_BUF_FW_FLAG_PSC_LAST and
the instance is not in the matching drain or source change state. That
happens when the sequence was aborted by restarting OUTPUT, or when a
second flag arrives. The buffer is then never marked as dequeued, and
userspace never gets it back.

Drop the flag that does not match the state and return the buffer
normally. A buffer left empty this way is flagged with
V4L2_BUF_FLAG_ERROR, like other empty buffers. Keep the flag when the
same LAST was already announced by a session info packet.

The session info packets HFI_INFO_HFI_FLAG_DRAIN_LAST and
HFI_INFO_HFI_FLAG_PSC_LAST have the same problem: a stale one makes
iris_hfi_gen2_handle_session_info() return -EINVAL, and the instance is
moved to IRIS_INST_ERROR. Log it and ignore it instead.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org # 6.17
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 .../qcom/iris/iris_hfi_gen2_response.c        | 39 ++++++++++++-------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 0c4ee6361e40..d37e942b5dcc 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -215,11 +215,15 @@ static int iris_hfi_gen2_handle_session_info(struct iris_inst *inst,
 		break;
 	case HFI_INFO_HFI_FLAG_DRAIN_LAST:
 		info = "drain last flag";
-		ret = iris_inst_sub_state_change_drain_last(inst);
+		/* stale after an aborted drain: not an error of the session */
+		if (iris_inst_sub_state_change_drain_last(inst))
+			info = "stale drain last flag (dropped)";
 		break;
 	case HFI_INFO_HFI_FLAG_PSC_LAST:
 		info = "drc last flag";
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		/* stale after an aborted source change: not an error */
+		if (iris_inst_sub_state_change_drc_last(inst))
+			info = "stale drc last flag (dropped)";
 		break;
 	default:
 		info = "unknown";
@@ -350,20 +354,29 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 {
 	struct v4l2_m2m_ctx *m2m_ctx = inst->m2m_ctx;
 	struct v4l2_m2m_buffer *m2m_buffer, *n;
+	u32 hfi_flags = hfi_buffer->flags;
 	struct iris_buffer *buf;
 	bool found = false;
-	int ret;
 
-	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST) {
-		ret = iris_inst_sub_state_change_drain_last(inst);
-		if (ret)
-			return ret;
+	/*
+	 * A LAST flag that no longer matches the state (the drain or source
+	 * change was aborted by restarting OUTPUT) is dropped, but the buffer
+	 * is still returned: bailing out here would leave it queued forever.
+	 * A flag for a LAST already announced by a session info packet is
+	 * kept.
+	 */
+	if (hfi_flags & HFI_BUF_FW_FLAG_LAST &&
+	    !(inst->sub_state & IRIS_INST_SUB_DRAIN_LAST) &&
+	    iris_inst_sub_state_change_drain_last(inst)) {
+		dev_dbg(inst->core->dev, "stale drain last flag dropped\n");
+		hfi_flags &= ~HFI_BUF_FW_FLAG_LAST;
 	}
 
-	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_PSC_LAST) {
-		ret = iris_inst_sub_state_change_drc_last(inst);
-		if (ret)
-			return ret;
+	if (hfi_flags & HFI_BUF_FW_FLAG_PSC_LAST &&
+	    !(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+	    iris_inst_sub_state_change_drc_last(inst)) {
+		dev_dbg(inst->core->dev, "stale drc last flag dropped\n");
+		hfi_flags &= ~HFI_BUF_FW_FLAG_PSC_LAST;
 	}
 
 	v4l2_m2m_for_each_dst_buf_safe(m2m_ctx, m2m_buffer, n) {
@@ -388,10 +401,10 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	buf->attr &= ~BUF_ATTR_QUEUED;
 	buf->attr |= BUF_ATTR_DEQUEUED;
 
-	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_buffer->flags);
+	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_flags);
 
 	if (!buf->data_size && inst->state == IRIS_INST_STREAMING &&
-	    !(hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST)) {
+	    !(hfi_flags & HFI_BUF_FW_FLAG_LAST)) {
 		buf->flags |= V4L2_BUF_FLAG_ERROR;
 	}
 
-- 
2.43.0

