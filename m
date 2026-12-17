Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533390;
	b=wDpNgnjO12v4wcXDESOwInhHMed7cstPCy0t+4KpvpZ+Ars+tlxUtDEsQnGQX2n/ZpXG
	 PJRG2Xlea+uLjhqG8tklZ9b3GaWCzXl5QitpbYKt7xoY1uiF7ZqeaNjpSJ0bfTye41rdB
	 ZqsQSn+VGoS5c9lB/nbkqQIfvXl6i6hsRMFnZkqtZtXk3Epyla3vDWnxgTGG7Ou2iIq+x
	 HkPQFaJeb8hfddldFqkBjdLYySUOsieiWhcp1hwhxp7wnrfdQQH2PsHRm3krpRGfMB6rX
	 mXwqiDgf8BcG3oY4jnuze7U5AxDCOhQs6IInWZ9IJXJPYMMc7F6pUVO00mpWySMMJ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533390;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bB6BI9RAI5dRwue+UTu89ShECAPmkGnH3zfPnhAiZIY=;
	b=ynQEmsDy+CUVm7R55TkB9PPrVA+xEWo9tnUb+sEP5d8II6MCqnu2Q5pRzfJB9ZQ59Ed+
	 k6AzK9gsrygdWtQ6i5+zmurItrFDDNM7oD+gitVkioez0hf1to7ji5QIFp+fI790n8ZXf
	 X8oyoLTBhlyfL5DaUjbIWhsov0TohA2huxumh0ZayPLFlsngkwKokz3ppHddVRWd+R/IQ
	 DxnS4YKRAC4c/Ag5jAI0FvJjEqaI2DhpoiX3N3lh3IeC9SkoAURqBZXXKHJoqjafeL5aO
	 1Fa8EWCOM0DeqGGBo3MlppQUrsg+AHDGr7aFkjOgw01kB9mfIJxO8sIBz0eU1J6vwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouEP0QQE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvNuotkY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83806073427
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83806073427
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouEP0QQE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvNuotkY
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8VhJ4068195
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bB6BI9RAI5d
	Rwue+UTu89ShECAPmkGnH3zfPnhAiZIY=; b=ouEP0QQEUTOlOdZLpbELkVVSsyW
	CXbs9b3opKRyZcwRwQBAQINSeBzcXswP5YQGK4Mimg9oxPujN5tpMMZzAXeeS/JK
	mBBiWf8qGdC8ZV8yTy64b4vJVLkwGlLpwz0FZrGVP2wpqcKInlJfRFGIY28G2ZQm
	o1Q9RHO16t81Hqu9tP/kPOewoHGiciat7OiFxMbwBqQoPJroQ5UPM0HKqZ24Rq04
	orsDmqdJWi9M2ZBM2cRaNP/eTxeTOYMlOVq9c9QLYTdTh7COyGKCDUjP5KXkoZGw
	uAGnWGy0cjSny5vKETRM2r9EhRoKRfPlVSQi6nw1eLE7K4rhTPHFnNfOWcg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yju4s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:49:49 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f540ba08b3so9825085ad.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533388; x=1798138188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bB6BI9RAI5dRwue+UTu89ShECAPmkGnH3zfPnhAiZIY=;
        b=EvNuotkYZmp8HCmdtXn4+RGq0zqruLXI3O2ec/U5YqUpm95FJgPyPdJ543RyJB3YWa
         9+phxOSEQDyJDtgvOXFxQ8k2I2DcOulpEXk+8kcSGxWlvi+IEKK+4sk1UwWmpOG7zPM4
         S1/0l3EmXxYzrH0KrA9WDh1DYHT8Z11UYVTUUqvbGJzKNoZmjExiE3qoX2YV2iBts3KQ
         y+p0FqWWBVTJ5Ef8VXnWsG76c3V/SmNQBkkstE8Z0V0MQFREnjQhAymQomk15xsX2eIh
         +ki03OM+qjcsY5Wpr0scid6/m/WKAredvm5ApGQfaMP/PtxlJVXZAGHUfozBr7VwiJhz
         oTkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533388; x=1798138188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bB6BI9RAI5dRwue+UTu89ShECAPmkGnH3zfPnhAiZIY=;
        b=DK4Hw+UUNt7fC1FR+iBjGl22Zafasq/nroHfVhJ/2tCZUFxRUDmOM0+KdoY6NYLgzp
         RiGibTl0uevQ/+GPKNgV1ZHbh1Tp/IOYK+XfmvEf83CXTsuPpEsdDEnbX49M7z4dObVZ
         1mHM91wP5zWHNG5rN2SI0x3zk01w1ilrVU5URLE7S9oCvas7z+M3qsExWf25VMvbAozs
         sT70GAHnFpaTyhlVepvJq7Er+MjeF+tQBjhgT+Bhj46ku1QN2z0QIWj0za6qnsh6DVjx
         ow7njNb+maDQnZtlMsfN3bJYgnhYwEzDB4KzLXCv1HhzT7WDb+g9ZW/VhQOpm0m/STna
         3EJQ==
X-Forwarded-Encrypted: i=1; AL+hErEZe/k7rHnD9FBok0BnsFNnjJBqcJlGaqBsY2oVnGWxl2VHgDf4x9qhA3wNHInb/vj8xII58Cq6kOEZTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQnnL6b91u7by3WR796RSypFxsTie/FgSvkXjqVQ3m0peO2AxQ
	10OnxJ3VgioCCXvXMnxI0eDeQne78bzbTwMWDkS6Pzq6GZ9xHC2ZkhNt95hORWbF2ePsBrqBm96
	EvqwsyCYpM38fVOVTePiWztpO41eBtRsYCIv2CmWHbFrgRj1+SGV45oz1bUfOMdacVg==
X-Gm-Gg: AZFdTZfypII35hT62rkaRJbkpjaQe9yoMajI7hcJdaBERJYknzt/8PWhm3SRMeZdDdV
	pA5yCkuo/3ghlpHS6OJb9ku5EUyDINQf7Tt/MSCmX+yu0H4BO0blmU/X1DXpHw+EYNGGVg02L7n
	5S3wxoIsXl8tNh6YYJEzGBGdYOB+xBezOUZT5IXVqdm7fao8GU410LUj6rEnkCbrQPLMV+zsfKa
	RAMgxL2gl6inT3Vq4fxR29NgiGvmN7z1Q1O8fmSPyHREKWmklI6awJutCaWgWe/LfawI9ZzLVyK
	1sM67h8tVFQBqB9GGyDWz1WvR4MIbx71IIZm3wYIxUZ7qVsI9CI/BQAXMCN4MmLLu06D/gMv85O
	+knNHphHjgbNBVRawOFjnjqDegV8ZMcYVuxg6IiGESV0ntdUXMGg4VO9amUHSdciP6VHwbR+ikn
	OnpQxeUjpcV2VN
X-Received: by 2002:a17:903:2a8e:b0:2e9:787c:8e68 with SMTP id d9443c01a7336-2f54871f14cmr24253535ad.0.1797533388423;
        Thu, 17 Dec 2026 10:49:48 -0800 (PST)
X-Received: by 2002:a17:903:2a8e:b0:2e9:787c:8e68 with SMTP id d9443c01a7336-2f54871f14cmr24253245ad.0.1797533387895;
        Thu, 17 Dec 2026 10:49:47 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:47 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 27/36] media: qcom: av1e: Add crop and frame rate setting
Date: Fri, 18 Dec 2026 00:16:15 +0530
Message-ID: <20261217184700.2460913-28-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b242ecd cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=quTAxaJA8hW8urJSp8AA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXzK1VeEExVTa5
 KTpFyWbTuXoMlu8iK0gyCHEf8d3DZsPeahIfGRaCVVnBF7Dv1bnsXFxEmZjsbAMS1EzB7ua47Rm
 6tBx5vlVZ/NriLfJRXJvbpsB8Fm7eDg=
X-Proofpoint-ORIG-GUID: SWGDyb-wYYdxe3WAh9SPH2Il30iwD6T_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX8lhsuoZrNxBv
 We/Nvbkd8npwk8v/uvZuOSYq3okNZyY3MF+CJfGtAvxyDlwzbAgGD5VPXN5ugu+XRighjBVNON2
 xIywDn4jl17niiaI48bqJRoB2+6cggNfQ4+p7LYKL65+inOQtzk5EzS4yXGr3FNswk9pmJZFnQF
 GXjJfCaROYrjcY5hmVB9daftUfGTkBTu9FDwnTWZai1t83eIsWzYA9XYNcIo3vIo9W1t5ZcFzBH
 dBbJFbWEaMBgbEp/kcGlKo9bVORqhNTdhTV3QB5GqauHcK040iZDAL8a9/o6zWdU9nwgMzPh03r
 x2khaGq7LlRtuIgyP6FULCIwF2V/E8G2gRSbzLJGyTpwgywxOWKQIe4vvIVf25qPvSjxKlUtnXT
 tJSU2PrIo6gNKYoBX3Op1auDbYZ5tR36be450QxAsClGeOYPvnIwj1aGfDrHchgXOt6Du1pQfsE
 tAW0sjuwlC1o3uND0gw==
X-Proofpoint-GUID: SWGDyb-wYYdxe3WAh9SPH2Il30iwD6T_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Support VIDIOC_G/S_SELECTION on the OUTPUT queue for the crop rectangle,
which is what gets encoded inside the source frame, and VIDIOC_G/S_PARM
for the frame rate. Both are sent to the firmware when the session is
configured on STREAMON. A frame rate set while streaming goes to the
firmware with the next frame as HFI_PROP_FRAME_RATE. S_PARM reports
back the rate the firmware gets, from 1 fps up to the firmware limit.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_vidc.c | 124 +++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index 551cd35a989f..c52ed5774292 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -1466,6 +1466,126 @@ static int av1e_s_fmt_vid_cap(struct file *filp, void *fh, struct v4l2_format *f
 	return ret;
 }
 
+static int av1e_g_selection(struct file *filp, void *fh, struct v4l2_selection *s)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+
+	if (s->type != V4L2_BUF_TYPE_VIDEO_OUTPUT)
+		return -EINVAL;
+
+	mutex_lock(&inst->lock);
+	switch (s->target) {
+	case V4L2_SEL_TGT_CROP:
+		s->r = inst->crop;
+		break;
+	case V4L2_SEL_TGT_CROP_DEFAULT:
+	case V4L2_SEL_TGT_CROP_BOUNDS:
+		s->r.left = 0;
+		s->r.top = 0;
+		s->r.width = inst->in_width;
+		s->r.height = inst->in_height;
+		break;
+	default:
+		mutex_unlock(&inst->lock);
+		return -EINVAL;
+	}
+	mutex_unlock(&inst->lock);
+
+	return 0;
+}
+
+static int av1e_s_selection(struct file *filp, void *fh, struct v4l2_selection *s)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+	u32 min_w, max_w, min_h, max_h;
+	int ret = 0;
+
+	if (s->type != V4L2_BUF_TYPE_VIDEO_OUTPUT || s->target != V4L2_SEL_TGT_CROP)
+		return -EINVAL;
+
+	av1e_dim_limits(inst->core, &min_w, &max_w, &min_h, &max_h);
+
+	mutex_lock(&inst->lock);
+	/* The crop sets the CAPTURE size, as S_FMT it waits for the CAPTURE buffers to go */
+	if (vb2_is_streaming(v4l2_m2m_get_src_vq(inst->fh.m2m_ctx)) ||
+	    vb2_is_busy(v4l2_m2m_get_dst_vq(inst->fh.m2m_ctx))) {
+		ret = -EBUSY;
+		goto unlock;
+	}
+
+	/* The FW encodes from the top left corner of the input */
+	s->r.left = 0;
+	s->r.top = 0;
+	/* Clamp first, ALIGN() of a huge size wraps. The input size is even */
+	s->r.width = ALIGN(clamp(s->r.width, min(min_w, inst->in_width), inst->in_width), 2);
+	s->r.height = ALIGN(clamp(s->r.height, min(min_h, inst->in_height), inst->in_height), 2);
+	inst->crop = s->r;
+	inst->fmt_dst.width = s->r.width;
+	inst->fmt_dst.height = s->r.height;
+unlock:
+	mutex_unlock(&inst->lock);
+
+	return ret;
+}
+
+static int av1e_g_parm(struct file *filp, void *fh, struct v4l2_streamparm *a)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+
+	if (a->type != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
+		return -EINVAL;
+
+	mutex_lock(&inst->lock);
+	a->parm.output.capability = V4L2_CAP_TIMEPERFRAME;
+	a->parm.output.timeperframe = inst->timeperframe;
+	mutex_unlock(&inst->lock);
+
+	return 0;
+}
+
+static int av1e_s_parm(struct file *filp, void *fh, struct v4l2_streamparm *a)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+	struct v4l2_fract *tpf = &a->parm.output.timeperframe;
+	u32 max_q16 = inst->core->caps.max_frame_rate;
+	unsigned long flags;
+	u32 q16;
+
+	if (a->type != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
+		return -EINVAL;
+
+	if (!tpf->numerator || !tpf->denominator) {
+		tpf->numerator = 1;
+		tpf->denominator = AV1E_DEF_FPS;
+	}
+
+	/* Report back the rate the FW gets, 1 fps up to the FW limit */
+	q16 = av1e_fps_q16(tpf);
+	if (q16 < 1 << 16) {
+		tpf->numerator = 1;
+		tpf->denominator = 1;
+		q16 = 1 << 16;
+	} else if (max_q16 && q16 > max_q16) {
+		tpf->numerator = 1 << 16;
+		tpf->denominator = max_q16;
+		q16 = max_q16;
+	}
+
+	mutex_lock(&inst->lock);
+	inst->timeperframe = *tpf;
+	a->parm.output.capability = V4L2_CAP_TIMEPERFRAME;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	if (inst->started) {
+		inst->dyn.frame_rate = q16;
+		inst->dyn.frame_rate_chng = true;
+	}
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+	mutex_unlock(&inst->lock);
+
+	return 0;
+}
+
 static int av1e_enum_framesizes(struct file *filp, void *fh, struct v4l2_frmsizeenum *fsize)
 {
 	struct av1e_inst *inst = av1e_file_to_inst(filp);
@@ -1666,6 +1786,10 @@ const struct v4l2_ioctl_ops av1e_v4l2_ioctl_ops_enc = {
 	.vidioc_try_fmt_vid_cap_mplane = av1e_try_fmt_vid_cap,
 	.vidioc_s_fmt_vid_out_mplane = av1e_s_fmt_vid_out,
 	.vidioc_s_fmt_vid_cap_mplane = av1e_s_fmt_vid_cap,
+	.vidioc_g_selection = av1e_g_selection,
+	.vidioc_s_selection = av1e_s_selection,
+	.vidioc_g_parm = av1e_g_parm,
+	.vidioc_s_parm = av1e_s_parm,
 	.vidioc_enum_framesizes = av1e_enum_framesizes,
 	.vidioc_reqbufs = v4l2_m2m_ioctl_reqbufs,
 	.vidioc_querybuf = v4l2_m2m_ioctl_querybuf,
-- 
2.43.0

