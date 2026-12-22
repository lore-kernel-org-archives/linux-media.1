Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942990;
	b=GtzwXCa6qtzlCw7OqK0SroABHnXEyej5FXTG1vOqdYoH3LUAJ/DO/GfyX3nGWvLKnJk/
	 UbHtknbW3jqgbPnsvOril/ucOaAJppH+/L0uyLNjCi6jMnzfCA3tv0qEzshIIrnuqcsu1
	 PFWDdMU1F9FXBK/g26Bih3F+Yn+h51l/PT4v3AY08m5K5zLz0Kfq7gbMmpx/7Pa7iMVtk
	 qaBn20I97SIvfTbkvEhKKuMc8En11rCl8S8eqVNF8l9DGfovBZDrhvTXb4Kjidh2skKTN
	 jK+Zy1+DXiw6UqWBRDQadK0hZBTA67lpl31Wj8+BnhoLNuCYuTBVAwlKV0CBZtrOMOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942990;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nOzBwjS0kIarVaXJVH9buADWub0ErKNl5bQhqxrgZ0o=;
	b=okuhhl4aGBlmddq5UPQY4LbJQU9wkBq1Plgwe7+AEHZVsqB95bg3dKQ8lvpcYJVWOIex
	 sk5D6DmRTUeUfuos5keC69cRmIEPQVTgH8h5sxwh0ZAutA35coMKLch3pV2UiArY5HBIx
	 U1MatMCMx0WJZBHe4DXEaiJBksRxYzV0aCEZxdjND5gJzJ76joGFBfIjT0XSN1FAic/Hu
	 NzIf81+sajI9YS8624W6NIIfnyCke9PuMFDUz3oNYlMYDOg1pqLMYYPu1vy1lOztY9dFs
	 VhAPUV6qnZghqyEGvYP2LdwsZHOnWx6xFTU4MKa6Q9KstUZb+rqqsVOS9wAFeSkvn9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z05L6pAp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvGbv+B1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58B6606A33B
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58B6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z05L6pAp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvGbv+B1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCaSxe2487116
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nOzBwjS0kIarVaXJVH9buADWub0ErKNl5bQhqxrgZ0o=; b=Z05L6pApOXXp6OAP
	pYeDXIyB0HtUtWOuxRfuTwQkb4L4g/g+PLWwniEf3W7i8DVXQU+/diFROStindAO
	1SMKCnalX3b+6Wy1oA/FPfjAkk116hN/hwpHr8IPpmImJifDdwxVZHtKfVFJz/Ip
	w3SbzktdfLPbAeVZ+hDYmdQOAwmnzPxuUaFqt+ho7YC4dJNquLb0gvHPj7AxuZNB
	Qbv3qtU/jUb8Mk8DRZY+JANWtqniFhGEKtwQuXmNLzvhSVYY7QvDNZZG8P/KScw8
	YLHH4mV9xneGUZVHKM7Boul200TkJhPqN2cDqbk1JINBrDNgIjj8U7P5RLgiTD0S
	NAUD+Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvatry5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:28 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso108161485a.3
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 04:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942988; x=1798547788; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOzBwjS0kIarVaXJVH9buADWub0ErKNl5bQhqxrgZ0o=;
        b=gvGbv+B1m7nx2f/UMAuMS4sY42sLJdULr+G45j/a05AyXscLHdyKVjlxfeasVsefa0
         +A88T5sXErhwmTaMvFIk2j6a9rdZqOuB285lGE2tw8XiKESv9kXVD+F6NMSREq4duxmU
         niOQh3EWh7quorn1Df/g2yYb5bhqE2ZuN9ddm5ZAMQp3U2jjI1BSlXiBBk8Y6JRYp182
         rfV5q3iFX0ILnCrpKarvMaGHNmBZRFBHzV8ZPzfhxmw5Furt3kb+aSgcWDeJFWKFrsP8
         +rMDt1MbQN02HPTOZFuZFCHJ5iyikGXM3/ILXmySp9ienm8ukFUBIRVnoZP8Rsym7BKe
         ww2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942988; x=1798547788;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOzBwjS0kIarVaXJVH9buADWub0ErKNl5bQhqxrgZ0o=;
        b=ei3Kl0udXc0U7oufvplMve00XceerNBNE6c0odx1RdPYy7SYEBtZrx5xmmIQb5ndAr
         xaCWgkuLGsHEkhWn8Qzp5byFVpapAiLsUz+0AlfSvWlc2iRkZe8kRULxkLV50ZzX0JvE
         K6CJuetsnFSPxeD4d9bRNDKIkCg88x6AU+5WPBdgqU1cQ1VTkYzgsREBbuHCdNnc6m+P
         gfQQv5j1w17pGxckE976ytvPoyH5hBzAEk1Cc/A1DqAo+xJ+rdjFeEgR8OHRBfvj81wu
         /0oC171SvC4hby/riLvVIuU2wS1JNrGv3Zg4AP4eJp/Ug4wVGW+1vPpOvQwYnYYiuCES
         Jb3w==
X-Forwarded-Encrypted: i=1; AL+hErEnESNLttYcb7/8ttFqGgSdXjGo0cqDOLt6LMzvF2l64v70V2drPvZuwq0EJjjLI4lsVvC0PvEbLXToQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfD4NSQRM6Z4bODHnz+C8bKbPGmzIt+SkpUZKteQdfLlq9AXzu
	/f1Sc1SFfKAw8Wjoyf3webJhnsqdpHAggPGCobrMQB+InqMFC44cM5OQOzBOWsUUcpK5FbjIj3O
	IW37FbExLhEI1K7LLUDtaK3d7Lkqe7Tv+pwnHrdj0vuEAHFOKf8i4YBTkAycYzKbKqA==
X-Gm-Gg: AZFdTZcmBjxwtcMmx+LQsuzkwK2v6Ze/82X8g4DIYH/bpfovvIUn9ry9adjelmluyF3
	2HwrtmOWGfupPyBfGYhU4RkMblft+lMfSKG89oGgm7ESM8Pdskr9m3/jNHmoHUuX5BbGYgK1f+m
	0ICzN3UJsAC0iXwaIKjLw5M/T/1PKHdyUMsBlRA2xXBKJUFRYHdHNsdYQZtcAMUyW3RwgDLBbOj
	CziHbleB5UMRmTHVDbPtOtdHZsEY8Ib2QcsjS5Cdvh/RKdGBfrmORIxCFHGGICXaoITDFqgdtcZ
	nSjzV/TFicXYIGFomF0wV29w1y22DroOtKX3I7tux4meVBIUjVVx9hmObiYRe2gXjESPQubAN5c
	57Y2c1kcjk3RRISD432vgcHDj6HfcKUq0kGUTIlDMeOXmY6dK5hRB0zjxuRNgAvl7C2mYnJDxco
	VRklCFYrpCEYxu3RylcyjBF50OX+ZO4htTb9Jk4pv6vLS9JMZ35n9mwQZVed7dfwktf2lpR3Kx
X-Received: by 2002:a05:620a:1721:b0:94a:2be2:3d44 with SMTP id af79cd13be357-9562b83dc8fmr318052585a.35.1797942987661;
        Tue, 22 Dec 2026 04:36:27 -0800 (PST)
X-Received: by 2002:a05:620a:1721:b0:94a:2be2:3d44 with SMTP id af79cd13be357-9562b83dc8fmr318047785a.35.1797942987171;
        Tue, 22 Dec 2026 04:36:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c58b62a600sm1410100e87.13.2026.12.22.04.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:36:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:36:17 +0200
Subject: [PATCH 2/3] media: venus: refuse to add capture buffers while
 streaming in static mode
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
Message-Id: <20261222-venus-venc-v1-2-4ead6eabb812@oss.qualcomm.com>
References: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
In-Reply-To: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Mansur Alisha Shaik <mansur@codeaurora.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4426;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ep48iK3Btum5zysJMOAeyDjHCIceM9cUcVJXdEIUdLM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKm7FPBY58ncHhmr+5ocvqmKBOpuJzkTncvQAU
 kpZN+9Cbb+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaypuxQAKCRCLPIo+Aiko
 1QC+B/94NT4/Qkzd+R8iJKu56oWxsnWBCDQBYX5WqEajWOlcijp7ypn+D/hRbQtjyvJoR6wmrAq
 qx4MiehTjH9gv0LY9l+UHph7F4qiLC5I6uT3SOor+v9k9OdfweDOqQLC+2FkwC2BEN117WfjVwV
 61lwIEnvhkCFfvHlAfRtQHXqnWEb87Ve/AtqfZkvzvyq6E9aSk+2ExdSz2bmgsj88ZE6jWL5f8y
 wOgwnq0+5UWmVaE/EcksKAf2ZPDNhTXL7vtXCO5zWrojGDd1N33G+DIjn+U7OMCDhwUpbrHrmWs
 uC18L1pj4gWzSOCnOUyGI8l9RBUZVwz5fg8CXPgsTe6M9TgH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a6ecc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Pbw5E1LhROWhgdE-BB4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfXwRbipMWtogfj
 Afzk7r+418O71cT9S4Mw6yv3VJ33O3ugF9w0c3ITdk5VNVgpMcKCR0kTvZ+hurmRR9/1qMEWlmG
 qq294X4a37le+zTdNHcNEASSDX76O4av7dSOhq/XXNZw804NVLZOek5HN83MjMN0Tif3l6O0/HM
 1CqbdBokl5mOw0eQXEqlDf6TBh6GWkvPDT5Fps0pLjmaUt8xdm8LYAT0E4HU6CCwROzMetu7Sa/
 udZRdABIV8jQVy0KpY5/hlokR5dH871LK7vP21kaL/Be0a9DzMfg3tt93IWECZRBuVqzl5S+JwP
 bH7BCaRBjgIo6MzbeC/jvyKg8p2468pZ3YnC+0e9/i7JhqF2nJfvUdIk3M3fy9iNYn7QGOUEQHy
 2JPGxgim2LPt347o+Af9WOVfF6TgbAEgzzLNephauTWXIsj65TtraQqEiKgu/jeDNuGlbi23O8E
 MgXaeSNkH2fvmSUAccg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX2qyHK2HSiR1S
 Z88+REz9AUuMcakPVdtfzTo37F6R1aWPN7/oQ6r+LeAUmU5LNAMYw3bjaoerNMZglpoTZspVrUM
 z9b3ERVHYXv8fGCU5QRvAN4l2Qc2kaE=
X-Proofpoint-GUID: bFG9IeXva9swJXl0oQE1L6DHOJxPu2Ik
X-Proofpoint-ORIG-GUID: bFG9IeXva9swJXl0oQE1L6DHOJxPu2Ik
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220034

Encoding with GStreamer on HFI 1xx and 3xx (MSM8916, MSM8996, SDM660)
crashes the firmware a few frames into the stream with
"Err_Fatal ... vbuffer.c" and the session is lost. GStreamer grows its
capture pool with VIDIOC_CREATE_BUFS once streaming has started. Without
dynamic buffer mode the capture buffers are registered with the firmware
only when the session starts, so the new buffer is queued to the
firmware without ever being registered. Registering it late does not
help: the firmware rejects HFI_CMD_SESSION_SET_BUFFERS in this state
with HFI_ERR_SESSION_INCORRECT_STATE_OPERATION.

Return -EBUSY for VIDIOC_CREATE_BUFS on a streaming capture queue unless
the session uses dynamic buffer mode. Userspace then keeps using the
buffers it already has, GStreamer included.

Fixes: 7472c1c69138 ("[media] media: venus: vdec: add video decoder files")
Fixes: aaaa93eda64b ("[media] media: venus: venc: add video encoder files")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/helpers.c | 15 +++++++++++++++
 drivers/media/platform/qcom/venus/helpers.h |  2 ++
 drivers/media/platform/qcom/venus/vdec.c    |  2 +-
 drivers/media/platform/qcom/venus/venc.c    |  2 +-
 4 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index 7a2023883b74..40bb8bd02871 100644
--- a/drivers/media/platform/qcom/venus/helpers.c
+++ b/drivers/media/platform/qcom/venus/helpers.c
@@ -548,6 +548,21 @@ static bool is_dynamic_bufmode(struct venus_inst *inst)
 	return caps->cap_bufs_mode_dynamic;
 }
 
+int venus_helper_create_bufs(struct file *file, void *fh,
+			     struct v4l2_create_buffers *create)
+{
+	struct venus_inst *inst = to_inst(file);
+	struct vb2_queue *vq;
+
+	vq = v4l2_m2m_get_vq(inst->m2m_ctx, create->format.type);
+	if (create->count && V4L2_TYPE_IS_CAPTURE(create->format.type) &&
+	    vb2_is_streaming(vq) && !is_dynamic_bufmode(inst))
+		return -EBUSY;
+
+	return v4l2_m2m_ioctl_create_bufs(file, fh, create);
+}
+EXPORT_SYMBOL_GPL(venus_helper_create_bufs);
+
 int venus_helper_unregister_bufs(struct venus_inst *inst)
 {
 	struct venus_buffer *buf, *n;
diff --git a/drivers/media/platform/qcom/venus/helpers.h b/drivers/media/platform/qcom/venus/helpers.h
index 80d623db106c..41475f625af6 100644
--- a/drivers/media/platform/qcom/venus/helpers.h
+++ b/drivers/media/platform/qcom/venus/helpers.h
@@ -21,6 +21,8 @@ void venus_helper_change_dpb_owner(struct venus_inst *inst,
 				   unsigned int buf_type, u32 idx);
 void venus_helper_buffers_done(struct venus_inst *inst, unsigned int type,
 			       enum vb2_buffer_state state);
+int venus_helper_create_bufs(struct file *file, void *fh,
+			     struct v4l2_create_buffers *create);
 int venus_helper_vb2_buf_init(struct vb2_buffer *vb);
 int venus_helper_vb2_buf_prepare(struct vb2_buffer *vb);
 void venus_helper_vb2_buf_queue(struct vb2_buffer *vb);
diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index d2f4767fe976..7a59722bcfc2 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -649,7 +649,7 @@ static const struct v4l2_ioctl_ops vdec_ioctl_ops = {
 	.vidioc_g_selection = vdec_g_selection,
 	.vidioc_reqbufs = v4l2_m2m_ioctl_reqbufs,
 	.vidioc_querybuf = v4l2_m2m_ioctl_querybuf,
-	.vidioc_create_bufs = v4l2_m2m_ioctl_create_bufs,
+	.vidioc_create_bufs = venus_helper_create_bufs,
 	.vidioc_prepare_buf = v4l2_m2m_ioctl_prepare_buf,
 	.vidioc_qbuf = v4l2_m2m_ioctl_qbuf,
 	.vidioc_expbuf = v4l2_m2m_ioctl_expbuf,
diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
index 5830b8c5a813..f5d49c052986 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -578,7 +578,7 @@ static const struct v4l2_ioctl_ops venc_ioctl_ops = {
 	.vidioc_s_selection = venc_s_selection,
 	.vidioc_reqbufs = v4l2_m2m_ioctl_reqbufs,
 	.vidioc_querybuf = v4l2_m2m_ioctl_querybuf,
-	.vidioc_create_bufs = v4l2_m2m_ioctl_create_bufs,
+	.vidioc_create_bufs = venus_helper_create_bufs,
 	.vidioc_prepare_buf = v4l2_m2m_ioctl_prepare_buf,
 	.vidioc_qbuf = v4l2_m2m_ioctl_qbuf,
 	.vidioc_expbuf = v4l2_m2m_ioctl_expbuf,

-- 
2.47.3

