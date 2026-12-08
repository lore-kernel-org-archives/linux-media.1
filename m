Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755400;
	b=ZWc+MBdL5h27g6FCOxbXe/MAx80wjwsqnK2w6cM2Nua5b3Iqf0VlyebaeK6W/II2wkSS
	 0gWonc9pp6uF2GWUw/rg5pZKwe7JSYH9U9JFQgs+kWF2HqiFVCjnS9b1AI7Z/SZfOiigJ
	 bySIBmODp5FqqKK4gB3/LM9BaiTjXj7Dor2lWvB4Zj9DfeP3F14rQx3N/OqHxyV9e8Q6X
	 FjPYvl/mIZqsIVGcXTaO9FYF2mM74xDvMhqBKrk6bnNpu0Ud6Zp6dsGfYymGH/VJ3pcvX
	 Xt8yCvzpftjwWs9UsYC5smq7x1q4wQxwSkEryYm/yZBfvjgMnftdaBH6RdaSRpm//Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
	b=fLYzf6fYLszaL/ZDAeJUn90/koQLAWjC08schl9WSCiXeWl4CCZI5fsKqSke+4le+pWh
	 cTpI/WMrM83scEh6fqyiJWOakTZxwp6A8B9/jqGfTBhsqIU3KCCCu1costnbgQHJNydp0
	 SrRXzckwXKl8DE7FhK3EOV9Fmr5WBx9R7hWY8iyUEtkUwWWtDEAB5skFpcYTbtelSoTzm
	 zMASfArYbyqls/tXJ3IVPnW3nqeX9YpPnly6XotJuFpY5/qnDok3x7dq4nucm8LnHdJEy
	 KfJGdTwb8kyxggwAe0pjvf83hk6zMCXVJvu5WxdN/+UfDXdfbyjBjAWVkpPBQV6l0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffn58TcM;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FE360A2600
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 18:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FE360A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffn58TcM
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so118049f8f.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 10:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755399; x=1797360199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
        b=ffn58TcMRMnsiYX4iLW1UV7vLxk5ekmI/KQ2gmg7q0+W9zI6+vVzPNx5GeXmbU4ZUV
         SxsMsvyqXui0Zwqim8LYT5o6lzfh3pf3fjg9JPTsCoi5OO5KQ+Ao/QgKWIr8ayXWCEdn
         PVNqnY/UkHiJGwYhMmVRWYVy4EDDsO4DOu4cUqbnNdNZI22MAbyrsrfS6CbZxT/FJh+h
         TB/YM/MfPnneC5jaIaIW65GkuCkGIJpG6llS7wqUhv7qCCRSVjQZnDNK3poUSsPcqG7V
         1BOMKIODobhau+pV9flSnkmB6szvhh/TMnVM5No4re4/FVAnj/RMLTApBz5i36jcdU6f
         sjQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755399; x=1797360199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xFivo8bV2xK5TT9fg/jKnjCiLFguzq0lminCG0Dbm9w=;
        b=2yEPCHdNOECX3NQxVb76grRxCfv5IEV3UezUD6PfyIYP5ESzcI3hK83+xxzjxs/0mD
         DBYf+DURTN3n+Su4xT8/Ht/DejxZgEN042XsdvprVW/20PklOI8YfO5AKIMwDcUE7Mxq
         gFxtWNFi5DCswuM1+Bz/4FdLnG1Gg92o904pCuq/WlvA4SqbFBKDLQICdZL3LD//1FuI
         G2NIhYrI0HRmOP5MJ7FJQYOVUQcIII9LpSU16hYbBZ7KrvT7ixHKerlePmUKdu0QRp+F
         EiKLi2xvFK9J5tHcPlvHBrb9/c8f3/D6hNSfmmyHbbiREi8OnU22TmFoaCaZoDWWokX7
         Y1Ng==
X-Forwarded-Encrypted: i=1; AL+hErFUBs2STmHmIOJ1YOIE1Hz/cazuFXhG31TdXi54E+3vpzafk5QIbKUvejGBFOOqgJu37MHnfxsdUqbiwg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/LAeNlvQD/t1z7z/Gi8y9bxrC3ernaLYqacY9NG77Xu3UnPNuu
	nXf0QW2XsNtReRBwrAC49OuAd3vKIpmpzOBARvpSAvg0HpUBcRLRjYf0
X-Gm-Gg: AZFdTZfsGIa6jERA843qJVIrtR51i1HX+bj7qMxZCMHv7aWuIdRycYYRbP3aktphfe4
	w3UHLvP5GI2JHvHlSxqrFb6MHMMuTs6sCFg1cC68TNsUgI2dRsHrlQux9QtQQpKvjwtxfVAAvRH
	jGiU0X7XBbU0dMNsjtaVm2xTEvIl7NlK+z32vAr4ADvDb1YrpN8lFKJG9zzTxJJfcBm6rOvCKfM
	fYJGtQm3NjTbZTNm7rJKfY1Z4h1yimeTYShF/r553Qm2usQb3rNGbVnV6WpGUETiBgCtcsGI5L7
	s91nk5MDIuc0VfsbMfKae35v+zNjsTmfe9w2pR8CnrigndLiEZGjhfd6ALWY6H+gDl3TpLCoxm2
	Tkn4dws1PWB8OErHHK/xW4osbsDXvxBiLfjhp84vGO9HVC42jSJ/ALyKul75FJvs2I8bFJ50Yd4
	Zk3awUMh2RFvM38KH/j/mPiHrkiqCfohxS241g9zKUF8jE6MxYXQzvVShVPsdACBJTB6ffVq0Xt
	la6KLRnxTh8f1jYJr4J8cbXP+KtIks95dJdZG7GXey9XoZ/NluVQS1ur+897d6DXs/faLMJLf7B
	21dU5dHQZwqsh4ybeZhZ3H3V2k2/067+6lTllbOitJvIz29XxI3K+WL8v5oKFuRwxwgGdOYAYT4
	MGId2GVLqZdK62ZdqUmCtjAKn0K6rQR+ktdLokdg96Wc=
X-Received: by 2002:a05:600c:4fd4:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bc0ed3a664mr5054235e9.11.1796755398740;
        Tue, 08 Dec 2026 10:43:18 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:18 -0800 (PST)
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
Subject: [PATCH 5/7] media: iris: complete a source change when CAPTURE is restarted without LAST
Date: Tue,  8 Dec 2026 18:42:51 +0000
Message-ID: <20261208184253.3579777-6-ramonjesusmiranda@gmail.com>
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

The decoder interface allows the client to resume after a source change
either with V4L2_DEC_CMD_START or with VIDIOC_STREAMOFF/VIDIOC_STREAMON on
the CAPTURE queue. iris_process_streamon_output() only completes the
sequence when the firmware has already sent PSC_LAST (DRC and DRC_LAST
both set). If CAPTURE is restarted before that, DRC is left set, the
input port is not resumed, and iris_inst_sub_state_change_drc() rejects
the next source change with -EINVAL, so its event is never queued.

This is not only a race: on X1E80100 (Surface Pro 11) the firmware does
not send PSC_LAST at all for the source change that follows a seek in
VP9 or AV1 streams (traced with kprobes on
iris_hfi_gen2_handle_output_buffer: H.264 returns an empty CAPTURE buffer
with HFI_BUF_FW_FLAG_PSC_LAST right after the source change, VP9 returns
nothing while 16-19 CAPTURE buffers are queued to the firmware), so a
client can only resume by restarting CAPTURE.

Treat a pending source change as active on STREAMON(CAPTURE) whether or
not the LAST flag arrived.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Cc: stable@vger.kernel.org # 6.18
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_common.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
index 2ff15edeac28..62842c3ac220 100644
--- a/drivers/media/platform/qcom/iris/iris_common.c
+++ b/drivers/media/platform/qcom/iris/iris_common.c
@@ -102,8 +102,18 @@ int iris_process_streamon_output(struct iris_inst *inst)
 	drain_active = inst->sub_state & IRIS_INST_SUB_DRAIN &&
 		inst->sub_state & IRIS_INST_SUB_DRAIN_LAST;
 
+	/*
+	 * A source change may also be completed by restarting the CAPTURE
+	 * queue without waiting for the buffer marked LAST (dev-decoder.rst,
+	 * Dynamic Resolution Change). The firmware does not always send
+	 * PSC_LAST (VP9 and AV1 after a seek do not), so do not require
+	 * DRC_LAST while OUTPUT is streaming: otherwise DRC stays set and the
+	 * next source change event is dropped. With OUTPUT stopped, the
+	 * sequence is aborted when OUTPUT is restarted.
+	 */
 	drc_active = inst->sub_state & IRIS_INST_SUB_DRC &&
-		inst->sub_state & IRIS_INST_SUB_DRC_LAST;
+		(inst->sub_state & IRIS_INST_SUB_DRC_LAST ||
+		 inst->state == IRIS_INST_INPUT_STREAMING);
 
 	if (drc_active)
 		clear_sub_state = IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST;
-- 
2.43.0

