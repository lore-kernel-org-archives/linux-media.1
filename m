Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408720;
	b=elLlNS3wTUoDg/DrQBI+RPdxecpenzsI8hH8jPesvzjijjIpCo9saJqbdwPTk1l/m0dm
	 qWsmBHMC9SKuXkZMKtWa53PLb4owzt/dPZOly8qMYn+8v6+FrXxTIzSAiKwQNn0nbN3NG
	 o+PwwsKzTdFKIjssfEcJL+b+2JkkdmTX2+Rytc8N1a3Dx9sj1ENo/dyvXe8ce6uf2oM6M
	 +4DZG4aLaD1iFoCZHuM0eIvj/fJFOLyY8c4bXUsWKaBUpRAac7QP1X+jgy1ZFHLDfJbSH
	 UQV+5mbDwyUETJZJvkW45vtpcA4C7dDNF9KYP8oqMfsTlBAOXFkaPD5nA0zx51kGNgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408720;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h314ZedjOWBZ7GSMksihtHlrZE8SJnoDH3+Icsyb1Hg=;
	b=PUxunoMN6GjRR6OIFNgCa9Y1yuEjJmwh4wAsDkM0KRFlxTnJ6AtQAjkxxY3PCaTs42AW
	 ycZ5LA8VNobHCQvK/XgjBvyQ6ulFEGB1utRRunx/d8o/iYkn4VbDQWJgTj/+WOEuC/2aO
	 9Ya7dkO8QF9jiH21Otgl6jMQ/Icz6XKdT/1SJteubgvtMY/0xmFmr3Oy/kESNb+h/uCS3
	 0heyumn4NAz0sen7hiZ0xKAKrfjD2IRXAA2r4/M3d4pZRktFJPllrO6EktgiASQYL4iUC
	 a3i4VSyvL6hLgaZZP9YLoB3zr+Y/gW0GldTNwiIIqVXjAUIKbU506Ztg6ezqQNZmTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WHDzPTKH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHpbGtX0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27207606A689
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 18:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27207606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WHDzPTKH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHpbGtX0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6dHt2734039
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 18:25:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h314ZedjOWBZ7GSMksihtHlrZE8SJnoDH3+Icsyb1Hg=; b=WHDzPTKH3gboOxt0
	KBVelPQ6IJLSbLYzt5+a4ZNwxqK5dOeVb+TadeC9ySJ2gzJ2nvmPjGCFwn3AQDct
	kKRtRjScnhCTMAUKTmify1YD/rLWCzNIwEOmYrtqGJ4Oi6ImzvM6d6+ArQr9TzDD
	u6vhR9JZU4YsHMMbEM0oqibSuFHT9Y2naLbw5q+wSC97awwSM4Yd8nXyakpEWNoL
	tgR3DhzTP/LqYjB3DSReWgtEEMz8BDrku94a0eLEFMB7aK3ZvEEikwVhd2w5Roe0
	ZyEr7nalkEmj5Aji9Qy8YUD0tkYpNRyUQROiECCMWW/tlJlk59n8O0bS6pP8EXJR
	63jCjg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q2eet-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 18:25:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f26dd2165so317746585a.3
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 10:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408718; x=1797013518; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h314ZedjOWBZ7GSMksihtHlrZE8SJnoDH3+Icsyb1Hg=;
        b=CHpbGtX0ZEKstQ/biNcIjSA8OcVE1UjgYiUssAlGtpm56+MR8BwVZhynu7cg1AgaRF
         TPdJWhFU5E4k2jfITC1Hg8ZzMSMb3rp7SSI2UsVmkpsco1ZYjXbbhmdH0dzk1yWwbZci
         hzveVzWDkcMZN6pqcivMmGJ89YzuhHNg9DejH+XReWLM8yJS7sY/JDhuRM6QOZLVWVoM
         jaPWSGeL67/UEDBWmCxEr6tPfnzkasS0oBihvkDeOEkgrO2LsK/I9+msyNpiWPrfGJ4N
         nlAiJRbXj7YuqKxhFcxxsroFIHtuzFgSSVmxKSmJWt2K4J9FtfuKM8ADflSvIn3kob69
         E6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408718; x=1797013518;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h314ZedjOWBZ7GSMksihtHlrZE8SJnoDH3+Icsyb1Hg=;
        b=qYxJJpmOM1RQIERNGX2/x68o4eddFBTQ2b0btXmD+jEkrtMsRt0dZLhuS4NNdKwH1u
         Gh4njK3QNoHhCy5i8CK8Nq90DRGIjDoynKUwWiK0MHGkO6Wl7n+aWLHcm0Bue+bwoTX/
         +f+5VBjNtnR5zGtwexis0dO6VVKqpZixgoVCQwkxmkBmT3SV1Bx3g8c+Gjj7+/PZ9mSz
         8Q+yocCnzrQc2G46rZDtaTmFelV3QPhAzmzLjmItDdzIK2qMziyaBdo+U8Dss9Y6SuGV
         1OPxBl+3V958RMM9YvUB8cmbUXaEckTvNB+yvMqHVpSJDZDoWKwtr8GTeyj5Qo5Jg56Z
         D9Ag==
X-Gm-Message-State: APuU4Z8m4dqNtLwlSDpL8nkCgfjg88/ZbVSHo7s1d/eHmKCvBQyrEWat
	+AE8lGSugTqPX6Nm2kT5Vz0WQbbS/GaHnb04o1ssg00XiP1nR2twf7iUuL7nf6lQzzwuqLLtOHU
	67QkL0dwaRlQosOEvLRD10Nnvb01fvuWon+icSWeruZWaHyZD3KbJYpyj3upJ8iPe+A==
X-Gm-Gg: AZFdTZev+YtOrnRvN+b4OkQ9BvVFMdrZfnhVJmvYPtx0my5BwglIOMFpQKnEjGTYEf/
	P8hFrc3/kJvmsACiPZPBgAKP7fL+dSMqENjrWZNCYm17J7d5FoKD8PPIwe6s3L8vAO7LncWFXIL
	LEL2+j3YqqQpm275Wmp6KjtdwXJTq6+qVnfk27pb4yA5NxQfue/aepgo5nUWDeexI7yozji21jK
	6NyPKWpKEBFyLRjbfDqXjXi7DRxwKo8V8hyOlwfVySrH+kaia/zON3Ik/Z5v/SlGxxdHFKSkuJO
	8yXIAb7pt1ySvDVm3axYfIy71Ctkq9E2WqhA8JD6+TPfAtjT9DVQwdhH6IM2gIeDyvXJfhY0VEP
	Hh8BzNBjUnCDXpm4NlojDBVsERAB3vy6skEoeC0XRStKb5o1Y2teHLpsriazKi9Y/2Hd0GTL3mx
	TGhwoovPFJ6oeDPtBPpzY7qD3PJBqPE9DO/NoH4QKGvIEuef5iByD6Yatsj4Bclw==
X-Received: by 2002:a05:620a:6491:b0:93e:dc30:6acc with SMTP id af79cd13be357-94a826b7011mr422921785a.11.1796408718160;
        Fri, 04 Dec 2026 10:25:18 -0800 (PST)
X-Received: by 2002:a05:620a:6491:b0:93e:dc30:6acc with SMTP id af79cd13be357-94a826b7011mr422915985a.11.1796408717428;
        Fri, 04 Dec 2026 10:25:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:49 +0200
Subject: [PATCH v2 08/13] media: iris: add VP8 decode support on Gen1
 firmware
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
Message-Id: <20261204-iris-vp8-v2-8-462f9b48d246@oss.qualcomm.com>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13226;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UpHuMaYmo5ANvYvvyO0SvVcGraPkaHt9VjSU5tIKCbQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrEwV2nKAnD17RuQuQy2j3b/gotG53BsZphTEyU
 zjFprZr812JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxMFdgAKCRCLPIo+Aiko
 1cncCAC0GYHF8DftDrigRzLYZJPg4jLNxNjwR+JlprZDuFmSyWtWHSGr8G2VaoQlfO2PqzWHkPH
 PZ/mZIfnKPIsUV2sH4DoCTMQnT9sZzyGFW7Ruc6LfpK2hOPJ1ImxSySD3uleKf5IXrCH+jY9xjQ
 c3kEmVwkyaQwCfPzGwct/bHulYdHjiZXemEREJu8IVbzESaqGwDML4PYYbtwAdZ3mK9uIA+NSYF
 f22V2Evxr57phqGz5ol9maOYtnkOx81rd2Ylpg/rDF20NgAP45wsPM6400UbbX4eWJEO9WcwNPv
 g+wDzFKkOd3cxdIPVmKSbA/G37f8TZS1LXIOdz3/vqJxMDvd
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX8hkjfXG9Su9G
 QKbm7rwOhH/xrED2ElAlnjco2K54QMaPqMqoafSAIRlMVyd0K8MRxbazAhJkzbghnGB3pOxPwGK
 YQVFmqSuUqvDM168zXTxSLVgYdVOZ/tFO35zgODezfgG0Uq2sOIVrOHZMjh7ffx3bOOPFGQ44sf
 s+xSG5Pza9cGJXOQLiNZCKG0m2f+1nAmZz08nVK0gWfde+23kgWscpwChp5jyw8nEXdG7eKQ7ap
 /73yOYLy+7Dqky+GD9scrxkN3vXxyt89KtwaJ/oByfyWvN8751FfEjvIXP28n9VRtbNXu8FcZcH
 k6Pa8pFQKABtnci2FTjVJxLiN7fWeZvKm8GCNUAygOIzv4n1d27auxeLbPyY7HLmK5/U+sfA0Kf
 Gg1cWTNWhbqmE9f9yrZn8tKouSbpz3hP12+uJbozsbTZD3p3nqOC7o2fyutcrX8aYPqUa+D6eSk
 zeg/X1LrIFChFLZ+ZQg==
X-Proofpoint-ORIG-GUID: 6WxeWrHzNGazd346kokEIs5ro3pHxLBg
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b13058f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Ex2nDQDjGBhtS52QN80A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX2C8hm3x5fxUo
 7BanGdWja2YkjV0WZOfIu7Bf6aEhpPKrQsNGN3zx+2Fqm+amWY9NgrC9sinceW6qpzZ0aOvsobG
 N9gLm7LumNOer7lSKxja+OX5iNJz0ac=
X-Proofpoint-GUID: 6WxeWrHzNGazd346kokEIs5ro3pHxLBg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040073

The Gen1 firmware supports decoding VP8, but the iris driver never
advertised or wired up the codec.

Add the VP8 HFI codec code, map V4L2_PIX_FMT_VP8 to it in the Gen1
session open path, and compute the VP8 internal buffer sizes (bin,
collocated motion vector, line and probability-table persist buffers,
which reuse the shared VPX helpers). Advertise the codec through the
Gen1 decode format list.

Register the VP8 profile menu control read-only and fill it in from the
profile the firmware reports with the sequence change.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      |  7 +++
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 22 ++++++-
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  3 +
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  6 ++
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 36 ++++++++++++
 .../platform/qcom/iris/iris_platform_common.h      |  1 +
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 67 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  3 +
 8 files changed, 143 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index f1903e028ea8..dd1ecf1d90ca 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -29,6 +29,8 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
 		return PROFILE_HEVC;
 	case V4L2_CID_MPEG_VIDEO_VP9_PROFILE:
 		return PROFILE_VP9;
+	case V4L2_CID_MPEG_VIDEO_VP8_PROFILE:
+		return PROFILE_VP8;
 	case V4L2_CID_MPEG_VIDEO_H264_LEVEL:
 		return LEVEL_H264;
 	case V4L2_CID_MPEG_VIDEO_HEVC_LEVEL:
@@ -180,6 +182,8 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
 		return V4L2_CID_MPEG_VIDEO_HEVC_PROFILE;
 	case PROFILE_VP9:
 		return V4L2_CID_MPEG_VIDEO_VP9_PROFILE;
+	case PROFILE_VP8:
+		return V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
 	case LEVEL_H264:
 		return V4L2_CID_MPEG_VIDEO_H264_LEVEL;
 	case LEVEL_HEVC:
@@ -582,6 +586,9 @@ int iris_set_profile(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_
 	if (inst->codec == V4L2_PIX_FMT_H264) {
 		hfi_id = inst->fw_caps[PROFILE_H264].hfi_id;
 		hfi_value = inst->fw_caps[PROFILE_H264].value;
+	} else if (inst->codec == V4L2_PIX_FMT_VP8) {
+		hfi_id = inst->fw_caps[PROFILE_VP8].hfi_id;
+		hfi_value = inst->fw_caps[PROFILE_VP8].value;
 	} else {
 		hfi_id = inst->fw_caps[PROFILE_HEVC].hfi_id;
 		hfi_value = inst->fw_caps[PROFILE_HEVC].value;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 4b38af68625e..178de720246b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -30,6 +30,17 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_dec[] = {
 		.hfi_id = HFI_PROPERTY_PARAM_WORK_MODE,
 		.set = iris_set_stage,
 	},
+	{
+		.cap_id = PROFILE_VP8,
+		.min = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
+		.max = V4L2_MPEG_VIDEO_VP8_PROFILE_3,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_0) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_1) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_2) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_3),
+		.value = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
 };
 
 static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
@@ -425,6 +436,13 @@ static const u32 iris_hfi_gen1_dec_fmts[] = {
 	V4L2_PIX_FMT_H264,
 	V4L2_PIX_FMT_HEVC,
 	V4L2_PIX_FMT_VP9,
+	V4L2_PIX_FMT_VP8,
+};
+
+static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
+	V4L2_PIX_FMT_VP9,
 };
 
 const struct iris_firmware_data iris_hfi_gen1_data = {
@@ -842,8 +860,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 	.inst_fw_caps_enc = inst_fw_cap_gen1_ar50lt_enc,
 	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen1_ar50lt_enc),
 
-	.dec_fmts = iris_hfi_gen1_dec_fmts,
-	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
+	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
+	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
 
 	.dec_input_config_params_default =
 		sm8250_vdec_input_config_param_default,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index ba0be31efa00..1f210a9a9a99 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -105,6 +105,9 @@ static int iris_hfi_gen1_session_open(struct iris_inst *inst)
 	case V4L2_PIX_FMT_HEVC:
 		codec = HFI_VIDEO_CODEC_HEVC;
 		break;
+	case V4L2_PIX_FMT_VP8:
+		codec = HFI_VIDEO_CODEC_VP8;
+		break;
 	case V4L2_PIX_FMT_VP9:
 		codec = HFI_VIDEO_CODEC_VP9;
 		break;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index 699f22cc7255..07d128fe96ee 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -14,6 +14,7 @@
 #define HFI_SESSION_TYPE_DEC				2
 
 #define HFI_VIDEO_CODEC_H264				0x00000002
+#define HFI_VIDEO_CODEC_VP8				0x00001000
 #define HFI_VIDEO_CODEC_HEVC				0x00002000
 #define HFI_VIDEO_CODEC_VP9				0x00004000
 
@@ -61,6 +62,11 @@
 #define HFI_HEVC_LEVEL_61				0x00000800
 #define HFI_HEVC_LEVEL_62				0x00001000
 
+#define HFI_VPX_LEVEL_VERSION_0				0x00000001
+#define HFI_VPX_LEVEL_VERSION_1				0x00000002
+#define HFI_VPX_LEVEL_VERSION_2				0x00000004
+#define HFI_VPX_LEVEL_VERSION_3				0x00000008
+
 #define HFI_ERR_NONE					0x0
 
 #define HFI_CMD_SYS_INIT				0x10001
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index a1167ce524ff..88d625589eab 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -12,6 +12,41 @@
 #include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
 
+static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
+					       u32 hfi_profile, u32 hfi_level)
+{
+	struct v4l2_ctrl *ctrl;
+	u32 profile_id = 0;
+	int profile = -1;
+
+	switch (inst->codec) {
+	case V4L2_PIX_FMT_VP8:
+		/* the firmware reports the VP8 version as the level */
+		profile_id = V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
+		switch (hfi_level) {
+		case HFI_VPX_LEVEL_VERSION_0:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_0;
+			break;
+		case HFI_VPX_LEVEL_VERSION_1:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_1;
+			break;
+		case HFI_VPX_LEVEL_VERSION_2:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_2;
+			break;
+		case HFI_VPX_LEVEL_VERSION_3:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_3;
+			break;
+		}
+		break;
+	default:
+		return;
+	}
+
+	ctrl = v4l2_ctrl_find(&inst->ctrl_handler, profile_id);
+	if (ctrl && profile >= 0)
+		v4l2_ctrl_s_ctrl(ctrl, profile);
+}
+
 static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 					      struct hfi_msg_event_notify_pkt *pkt)
 {
@@ -161,6 +196,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	if (ctrl)
 		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
 
+	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
 
 	if (event.bit_depth || !event.pic_struct) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 47bca539d50d..13f94af2a9d9 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -131,6 +131,7 @@ enum platform_inst_fw_cap_type {
 	PROFILE_H264 = 1,
 	PROFILE_HEVC,
 	PROFILE_VP9,
+	PROFILE_VP8,
 	LEVEL_H264,
 	LEVEL_HEVC,
 	LEVEL_VP9,
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index a8170e5fa9e6..8d5692c82afb 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -293,6 +293,11 @@ static u32 hfi_buffer_persist_vp9d(void)
 		HDR10_HIST_EXTRADATA_SIZE;
 }
 
+static u32 hfi_buffer_persist_vp8d(void)
+{
+	return ALIGN(VP8_NUM_PROBABILITY_TABLE_BUF * VP8_PROB_TABLE_SIZE, DMA_ALIGNMENT);
+}
+
 static u32 hfi_buffer_persist_vp9d_ar50lt(void)
 {
 	return ALIGN(VP9_NUM_PROBABILITY_TABLE_BUF * VP9_PROB_TABLE_SIZE, DMA_ALIGNMENT) +
@@ -715,6 +720,60 @@ u32 hfi_buffer_line_vp9d(u32 frame_width, u32 frame_height, u32 _yuv_bufcount_mi
 	return _lb_size + vpss_lb_size + 4096;
 }
 
+static inline
+u32 size_vp8d_lb_fe_top_data(u32 frame_width, u32 frame_height)
+{
+	return (ALIGN(frame_width, 16) + 8) * 10 * 2;
+}
+
+static inline
+u32 size_vp8d_lb_pe_top_data(u32 frame_width, u32 frame_height)
+{
+	return (ALIGN(frame_width, 16) >> 4) * 64;
+}
+
+static inline
+u32 size_vp8d_lb_vsp_top(u32 frame_width, u32 frame_height)
+{
+	return ((ALIGN(frame_width, 16) >> 4) * 64 / 2) + 256;
+}
+
+static inline
+u32 hfi_iris_vp8d_lb_size(u32 frame_width, u32 frame_height, u32 num_vpp_pipes)
+{
+	return ALIGN(size_vpxd_lb_fe_left_ctrl(frame_width, frame_height), DMA_ALIGNMENT) *
+		num_vpp_pipes +
+		ALIGN(size_vpxd_lb_se_left_ctrl(frame_width, frame_height), DMA_ALIGNMENT) *
+		num_vpp_pipes +
+		ALIGN(size_vp8d_lb_vsp_top(frame_width, frame_height), DMA_ALIGNMENT) +
+		ALIGN(size_vpxd_lb_fe_top_ctrl(frame_width, frame_height), DMA_ALIGNMENT) +
+		2 * ALIGN(size_vpxd_lb_recon_dma_metadata_wr(frame_width, frame_height),
+			  DMA_ALIGNMENT) +
+		ALIGN(size_vpxd_lb_se_top_ctrl(frame_width, frame_height), DMA_ALIGNMENT) +
+		ALIGN(size_vp8d_lb_pe_top_data(frame_width, frame_height), DMA_ALIGNMENT) +
+		ALIGN(size_vp8d_lb_fe_top_data(frame_width, frame_height), DMA_ALIGNMENT);
+}
+
+static inline
+u32 hfi_buffer_line_vp8d(u32 frame_width, u32 frame_height, bool is_opb, u32 num_vpp_pipes)
+{
+	u32 vpss_lb_size = 0;
+	u32 _lb_size;
+
+	_lb_size = hfi_iris_vp8d_lb_size(frame_width, frame_height, num_vpp_pipes);
+
+	if (is_opb)
+		vpss_lb_size = size_vpss_lb(frame_width, frame_height);
+
+	return _lb_size + vpss_lb_size;
+}
+
+static inline
+u32 hfi_iris_vp8d_comv_size(u32 frame_width, u32 frame_height)
+{
+	return DIV_ROUND_UP(frame_width, 16) * DIV_ROUND_UP(frame_height, 16) * 8 * 2;
+}
+
 static u32 hfi_buffer_line_h264d(u32 frame_width, u32 frame_height,
 				 bool is_opb, u32 num_vpp_pipes)
 {
@@ -943,6 +1002,8 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
 		return hfi_buffer_bin_h265d(width, height, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_VP9)
 		return hfi_buffer_bin_vp9d(width, height, num_vpp_pipes);
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_buffer_bin_vp9d(width, height, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_AV1)
 		return hfi_buffer_bin_av1d(width, height, num_vpp_pipes);
 
@@ -976,6 +1037,8 @@ static u32 iris_vpu_dec_comv_size(struct iris_inst *inst)
 		return hfi_buffer_comv_h264d(width, height, num_comv);
 	else if (inst->codec == V4L2_PIX_FMT_HEVC)
 		return hfi_buffer_comv_h265d(width, height, num_comv);
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_iris_vp8d_comv_size(width, height);
 
 	return 0;
 }
@@ -1014,6 +1077,8 @@ static u32 iris_vpu_dec_persist_size(struct iris_inst *inst)
 		return hfi_buffer_persist_h265d(0);
 	else if (inst->codec == V4L2_PIX_FMT_VP9)
 		return hfi_buffer_persist_vp9d();
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_buffer_persist_vp8d();
 	else if (inst->codec == V4L2_PIX_FMT_AV1) {
 		caps = inst->core->iris_platform_data->inst_caps;
 		if (inst->fw_caps[DRAP].value)
@@ -1094,6 +1159,8 @@ static u32 iris_vpu_dec_line_size(struct iris_inst *inst)
 	else if (inst->codec == V4L2_PIX_FMT_VP9)
 		return hfi_buffer_line_vp9d(width, height, out_min_count, is_opb,
 			num_vpp_pipes);
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_buffer_line_vp8d(width, height, is_opb, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_AV1)
 		return hfi_buffer_line_av1d(width, height, is_opb, num_vpp_pipes);
 
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
index 2085e316a6bd..684b459c0cad 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
@@ -66,6 +66,9 @@ struct iris_inst;
 #define MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE_AR50LT (32 / 8)
 #define VP9_UDC_HEADER_BUF_SIZE	(3 * 128)
 
+#define VP8_NUM_PROBABILITY_TABLE_BUF (5 + 1)
+#define VP8_PROB_TABLE_SIZE (3840)
+
 #define SIZE_SEI_USERDATA			4096
 #define SIZE_DOLBY_RPU_METADATA (41 * 1024)
 #define H264_CABAC_HDR_RATIO_HD_TOT	1

-- 
2.47.3

