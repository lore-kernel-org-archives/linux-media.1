Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908766;
	b=2aouoBkbV24p31tLjAJjdz3cbCbvhRu2PUzzpG/2DqYK5rHo2joc2TNU4v/yEkHtSc5e
	 YMzdKPnR70swwPM0o2lDhG4AZL5vSiUl/joeQ+W09OyT18AoaO72+eNdLTpvoTy0IOjlz
	 mp+c++tRMFIsNN4/Jzv6XlUX9HsVQqN5DBqh4M/S1/4sSyMrJelbFVuCDaBsRe/VTtZaT
	 /3d7BoCiO7d71miMIMCJ6TCadvqEPFSy6VbUl0WoxMh5CdXcKKOvtXYth4HvlhK7p6KUf
	 jq3lWBhaIhPLPbD4dA+s6Jr8U0+m/gMEvrE1qI2jsMTgCXKa78iIsdnQUsuozgZBzxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=;
	b=E7UvGrEUKJmOCiUb+zJED5bvREx6HWf0QKadqslXAy0e0mqVU3hSJNECzLwd/2SDa4iu
	 UQ03jqCz7fSAK5PfpIyv22XFbFLXqrUjhmUaeJ5Xgeyj6fL6q3pWctm7aEE/EfEW77tPj
	 6R6M0Cl+gwECcT3Y8bn2b+MEW/lqfzwvHfFINWUDvEQFVoRq8TGBtep/Yy109HNU1DZtm
	 MQw02vLSnEXepujjf65KRsGiteJBkcQsUh93xQvr5/LeIK4TlNZ+gE++Hzp9h49TCFRPT
	 7ng90u9d+baYeib320x3VAETDwZw7WMdilP+vqvQEKLrIJDFceeQ6JG7nn3AGFtvQkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JnAzy0Tu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GOw2mmY/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEB6606A6A6
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BEB6606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JnAzy0Tu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOw2mmY/
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k38N3065860
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:06:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=; b=JnAzy0TuP21dOjbK
	GS8QYbgP2hdTyD3167Ozd9x5dCSamacPaqfA10XqaK4nG16NLI/pB0K9jqKBFbM3
	tktXhwFrTLjT3Baca4jF7ARm9CyfIM/5KqXFhV8jEjXcRiFTBncD17lIGQRbv28V
	XqWgfLgk0V34Jx0XahJbgjcUcYgdxVxPplnfD77GvBd9Vaq36xAIrvOl+RIPVN3S
	MDbUl47hNhIHulRP5nP3c7//tRGpw5Rfh43z4j6R7IsigATZ5lGIX/ftNmejQxCe
	0Nqh9EpgBkVOc4rV1gnOK7FCT7hmWX5a3FqKxWfgMGHh1QTW/WL0JIRnkzrok/2q
	0pAfBA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pje5e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:06:05 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9547fb7cacbso67938085a.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 19:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908764; x=1798513564; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=;
        b=GOw2mmY/Wu5TgCUGMD7e851pbCS5amWjNUc+BFd+iSZj5iFEmkwFSs3o7NVxKwh4JK
         i/AOB1X6rheJFlYFmn5qoBsE8CtqSfF+06z2qnPPMjb7TqUsilwqnlKJoo0cx87lNejU
         0+j4bKj5G2z67pptyk6IwnD0i6H8YNkg613BlK5hTAAqTmWtaXZserfwTz7PLHw9taOj
         bR/mxAKDb7RryqvpHMs5PRMxTygR5hDnedPcDn3NXs55mejFInzprSR9+XkvqwI4GMdl
         gBebgfDOWJx7uvStx5DqM2VfQFHAybcDlHGLB2ryUOecE4SFwViTPzZdDH1SuCXNzIko
         Qcbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908764; x=1798513564;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=;
        b=V1+XnZcG8129xoma9fqECtQ1wZ5ZMnTLrIUEkqDjnDOeu87r0cdDBn+hz0RXsoF0HG
         KviOW1txx6lJXU2eU3beo8kHldzGpaTA8VL4msWzf3GEIYF3jcqZVTfaAZIQelbS2Msf
         7uRUsVrk/CPdzfIc7UKTsBQZmwJADG3SMI7Z0bS6G537MJHhZ7TlWXmTJ0m+AJTzwesd
         bCYbvBMkstA8LX71FmRCqcvglL5XIKz1EhH3mRCTxzLqCmRxfmXeDhmcRXzZOSX10cGr
         uRGMaqZ/6uR6GwYql7sHDACq1ClvC0wyZ/TVRFf1c7x2frpM+8N8dVEeztW2/OWZX0Hz
         9TpQ==
X-Gm-Message-State: AB4q+uEmDXddVgKPBSOBMWbAP/C85PgPTuDgH9OeJQwOFWsK9/qZK5Wr
	PVyFZwU+B2nHC57UnH1TzVI0Bazd9ErsEWM0CqAKKbPnXfdqrHiuZ9fjOqtONDEu+fcJmYt+JjT
	ubnI11OVR5nuswm1y88YvDa3u7iAYtbwqhqqN/6hGUGLsNgLF9NNrd7mjvmu76b0ggw==
X-Gm-Gg: AZFdTZfU4G1HgblaUdW9VGiMT+EXTupXoj+YRYmMaxuPfknUURksVPg0noX4nYtGgak
	dQ4/PX3a9Q5vyiL80IB/EangOweYKMIQt5pxxxmBgyyNaS+CPthTx6sf99sf7uedPK+BmRHdGkE
	mbf1Poq1gSlvFFGaBgoFF+i3pHQB7qk42+4IW9PfjmFWNzbdVKZyFHX7tYQokYUgrRCdQcB+Yap
	JDgZgoQ+fUt4OTFcQblgwXe0QJoY9t8mey4zsEoTWx77mYyrQxoJwKIF3sBMc+oOhumPiV+zgQZ
	tdhaDW9ZUE6rpqIcW95aY3qiptJzObddmBEflc+Wuw0cM4jimw+2ZW8BDafeySe1HhwFxIQQmQt
	XHhteLUmSsCpLXr9cMfaa2LBqCYSgMi5l2pV84g4JP+qoIrDP9hFU6uuFgLGU1mimIbekAGXR1q
	AUdlxEmnh9vyMTCCghXVo2RXbqinRlcAW8q49J+bq+xz6yWxK8+PzNcS9H3yNGJvPKgVg0a/8r
X-Received: by 2002:a05:620a:4556:b0:955:5da4:5ecf with SMTP id af79cd13be357-9562a6c6051mr102733085a.26.1797908764284;
        Mon, 21 Dec 2026 19:06:04 -0800 (PST)
X-Received: by 2002:a05:620a:4556:b0:955:5da4:5ecf with SMTP id af79cd13be357-9562a6c6051mr102728385a.26.1797908763720;
        Mon, 21 Dec 2026 19:06:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:06:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:38 +0200
Subject: [PATCH v2 6/7] media: venus: report the frame size of the codec
 being enumerated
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
Message-Id: <20261222-venus-8996-v2-6-08c60b614b83@oss.qualcomm.com>
References: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
In-Reply-To: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9245;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lK4hQraArrrmOH3UwGI2mVLw6Pz1Jmrz/yXNzw7r9AE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKekFiibgGzSII52VqWSB0KjTmA3bYrEy8zZoE
 JHbKWIHiCuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaynpBQAKCRCLPIo+Aiko
 1baOB/9BiwvN3av2NNLXN2nTBWRb7xG7tpDOpV0up0HATctBGLdfWIRmgtNcU0guBqBXkKmakGU
 aZOvIQN6KRTLLlRRq/ymDanM6beORYsU/5B9Y7Vn08tCx4SMtKZ1ur+WVUlSEziAjovsJcDDweD
 cfCP+GjxYEvNusozwLL/eK2K5k7Qc6n4OgsC3iULHJr2nTsgMyMFshMSZVn/BlTMvYIt21QteMY
 i2BoAwJTVWJwKUXsQY+aQLtI40PhvFit34YNcPiXRosRo1Up03oueI8ATgw8Ui8M4SpV+rmCt/2
 juY6WvwUTBOY5mSxBy+S7GfFoNJwBN42dBvRYdlG9wJOIXlR
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b29e91d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=0qfY_6jyO9bWhK6D_-EA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX8wbl9wzl9CIN
 A7FvkE2hMQoNiYzk8Gm7iCcm72OvmKGwra8iPyBT2AXDGdYlQF9/t2lKxXsExPN1A/P0BMaryYF
 bgcMD9okMF8biofTW0Sbzu/dgBqnZuE=
X-Proofpoint-GUID: 1dJ9Oj6OIvcprJyYO8LhRv7HMIhbHcv0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX8H8Rmf4BFFqs
 +UybJuCgzfpLIZ2Pduacpd7TkBSv8pwXWsQDPzBH3HLzvGv3m2iY+ABaNFxxfcURAdf1tkoF+Cc
 /uxptrsZb+l+HtAeA4njtNVfluWSb9iHeJvtYFkg/pCi3VvKbaNsVyusZtNyGCfgDm513vO2MGi
 xr9UBq4xn62UbQX0LAMZXQ5xZBGTCwc566WYBWFvYnBEk4RZKYPKBGaGgLz2gTOouTSM0GSob7e
 2kaPPmAgWyr1H3Kgzw6s/lnIqwy3W62iolfbL48tufJfifj+PX0ThhjjKZym5CMVktspQH/38LI
 ii619nbffvLYQdnU50bv0GNhEkV0d8v5Wy66bbT8AG3wcU9kV4E+PIa2I0IsfruelVFH5e823kV
 X9WxZag+9UpO12+lBM+w8yTRsgdFicAfCfUbmT3jC5fi9vksEWZtseoAB30sPujTQnCL5CkYFH2
 fX8s8xKWiHYwjpq3pKg==
X-Proofpoint-ORIG-GUID: 1dJ9Oj6OIvcprJyYO8LhRv7HMIhbHcv0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220009

VIDIOC_ENUM_FRAMESIZES takes the pixel format to describe from
userspace, but both vdec and venc answer it out of frame_width_min() and
friends, which resolve the capabilities through inst->hfi_codec, the
codec the instance is currently set to. Enumerating any format other
than that one therefore returns the limits of an unrelated codec: on a
freshly opened decoder, which starts out as H.264, asking about MPEG-2
reports the H.264 limits rather than the MPEG-2 ones the firmware
describes.

Resolve the capabilities through the format being enumerated instead,
falling back to the codec in use for the raw formats, which have no
codec of their own. Both drivers now share one helper, and
venus_helper_check_codec() uses the pixel format to codec mapping that
hfi.c already has instead of carrying a copy of it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/helpers.c    | 64 ++++++++++++--------------
 drivers/media/platform/qcom/venus/helpers.h    |  2 +
 drivers/media/platform/qcom/venus/hfi.c        |  4 +-
 drivers/media/platform/qcom/venus/hfi.h        |  1 +
 drivers/media/platform/qcom/venus/hfi_parser.h | 12 +++--
 drivers/media/platform/qcom/venus/vdec.c       |  7 +--
 drivers/media/platform/qcom/venus/venc.c       |  7 +--
 7 files changed, 45 insertions(+), 52 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index f09abdac68a8..7a2023883b74 100644
--- a/drivers/media/platform/qcom/venus/helpers.c
+++ b/drivers/media/platform/qcom/venus/helpers.c
@@ -42,43 +42,10 @@ bool venus_helper_check_codec(struct venus_inst *inst, u32 v4l2_pixfmt)
 {
 	struct venus_core *core = inst->core;
 	u32 session_type = inst->session_type;
-	u32 codec;
+	u32 codec = hfi_to_codec_type(v4l2_pixfmt);
 
-	switch (v4l2_pixfmt) {
-	case V4L2_PIX_FMT_H264:
-		codec = HFI_VIDEO_CODEC_H264;
-		break;
-	case V4L2_PIX_FMT_H263:
-		codec = HFI_VIDEO_CODEC_H263;
-		break;
-	case V4L2_PIX_FMT_MPEG1:
-		codec = HFI_VIDEO_CODEC_MPEG1;
-		break;
-	case V4L2_PIX_FMT_MPEG2:
-		codec = HFI_VIDEO_CODEC_MPEG2;
-		break;
-	case V4L2_PIX_FMT_MPEG4:
-		codec = HFI_VIDEO_CODEC_MPEG4;
-		break;
-	case V4L2_PIX_FMT_VC1_ANNEX_G:
-	case V4L2_PIX_FMT_VC1_ANNEX_L:
-		codec = HFI_VIDEO_CODEC_VC1;
-		break;
-	case V4L2_PIX_FMT_VP8:
-		codec = HFI_VIDEO_CODEC_VP8;
-		break;
-	case V4L2_PIX_FMT_VP9:
-		codec = HFI_VIDEO_CODEC_VP9;
-		break;
-	case V4L2_PIX_FMT_XVID:
-		codec = HFI_VIDEO_CODEC_DIVX;
-		break;
-	case V4L2_PIX_FMT_HEVC:
-		codec = HFI_VIDEO_CODEC_HEVC;
-		break;
-	default:
+	if (!codec)
 		return false;
-	}
 
 	if (session_type == VIDC_SESSION_TYPE_ENC && core->enc_codecs & codec)
 		return true;
@@ -90,6 +57,33 @@ bool venus_helper_check_codec(struct venus_inst *inst, u32 v4l2_pixfmt)
 }
 EXPORT_SYMBOL_GPL(venus_helper_check_codec);
 
+/*
+ * Report the frame size of the codec being enumerated, which is not
+ * necessarily the one the instance is currently set to.  A raw format maps to
+ * no codec of its own and is described by the coded format in use.
+ */
+void venus_helper_get_frame_sizes(struct venus_inst *inst, u32 v4l2_pixfmt,
+				  struct v4l2_frmsize_stepwise *fsize)
+{
+	struct venus_core *core = inst->core;
+	u32 dom = inst->session_type;
+	u32 codec = hfi_to_codec_type(v4l2_pixfmt) ?: inst->hfi_codec;
+
+	fsize->min_width = get_codec_cap(core, codec, dom,
+					 HFI_CAPABILITY_FRAME_WIDTH, WHICH_CAP_MIN);
+	fsize->max_width = get_codec_cap(core, codec, dom,
+					 HFI_CAPABILITY_FRAME_WIDTH, WHICH_CAP_MAX);
+	fsize->step_width = get_codec_cap(core, codec, dom,
+					  HFI_CAPABILITY_FRAME_WIDTH, WHICH_CAP_STEP);
+	fsize->min_height = get_codec_cap(core, codec, dom,
+					  HFI_CAPABILITY_FRAME_HEIGHT, WHICH_CAP_MIN);
+	fsize->max_height = get_codec_cap(core, codec, dom,
+					  HFI_CAPABILITY_FRAME_HEIGHT, WHICH_CAP_MAX);
+	fsize->step_height = get_codec_cap(core, codec, dom,
+					   HFI_CAPABILITY_FRAME_HEIGHT, WHICH_CAP_STEP);
+}
+EXPORT_SYMBOL_GPL(venus_helper_get_frame_sizes);
+
 static void free_dpb_buf(struct venus_inst *inst, struct intbuf *buf)
 {
 	ida_free(&inst->dpb_ids, buf->dpb_out_tag);
diff --git a/drivers/media/platform/qcom/venus/helpers.h b/drivers/media/platform/qcom/venus/helpers.h
index 358e4f39c9c0..80d623db106c 100644
--- a/drivers/media/platform/qcom/venus/helpers.h
+++ b/drivers/media/platform/qcom/venus/helpers.h
@@ -12,6 +12,8 @@ struct venus_inst;
 struct venus_core;
 
 bool venus_helper_check_codec(struct venus_inst *inst, u32 v4l2_pixfmt);
+void venus_helper_get_frame_sizes(struct venus_inst *inst, u32 v4l2_pixfmt,
+				  struct v4l2_frmsize_stepwise *fsize);
 struct vb2_v4l2_buffer *venus_helper_find_buf(struct venus_inst *inst,
 					      unsigned int type, u32 idx);
 void venus_helper_change_dpb_owner(struct venus_inst *inst,
diff --git a/drivers/media/platform/qcom/venus/hfi.c b/drivers/media/platform/qcom/venus/hfi.c
index 675e6fd1e9fa..76640545688a 100644
--- a/drivers/media/platform/qcom/venus/hfi.c
+++ b/drivers/media/platform/qcom/venus/hfi.c
@@ -17,7 +17,7 @@
 
 #define TIMEOUT		msecs_to_jiffies(1000)
 
-static u32 to_codec_type(u32 pixfmt)
+u32 hfi_to_codec_type(u32 pixfmt)
 {
 	switch (pixfmt) {
 	case V4L2_PIX_FMT_H264:
@@ -209,7 +209,7 @@ int hfi_session_init(struct venus_inst *inst, u32 pixfmt)
 	if (inst->state != INST_UNINIT)
 		return -EALREADY;
 
-	inst->hfi_codec = to_codec_type(pixfmt);
+	inst->hfi_codec = hfi_to_codec_type(pixfmt);
 	reinit_completion(&inst->done);
 
 	ret = ops->session_init(inst, inst->session_type, inst->hfi_codec);
diff --git a/drivers/media/platform/qcom/venus/hfi.h b/drivers/media/platform/qcom/venus/hfi.h
index 0338841d5992..e1228c6af5f2 100644
--- a/drivers/media/platform/qcom/venus/hfi.h
+++ b/drivers/media/platform/qcom/venus/hfi.h
@@ -146,6 +146,7 @@ int hfi_create(struct venus_core *core, const struct hfi_core_ops *ops);
 void hfi_destroy(struct venus_core *core);
 void hfi_reinit(struct venus_core *core);
 
+u32 hfi_to_codec_type(u32 pixfmt);
 int hfi_core_init(struct venus_core *core);
 int hfi_core_deinit(struct venus_core *core, bool blocking);
 int hfi_core_suspend(struct venus_core *core);
diff --git a/drivers/media/platform/qcom/venus/hfi_parser.h b/drivers/media/platform/qcom/venus/hfi_parser.h
index 5751d0140700..bcd11e7a9c1c 100644
--- a/drivers/media/platform/qcom/venus/hfi_parser.h
+++ b/drivers/media/platform/qcom/venus/hfi_parser.h
@@ -12,14 +12,14 @@ u32 hfi_parser(struct venus_core *core, struct venus_inst *inst,
 #define WHICH_CAP_MAX	1
 #define WHICH_CAP_STEP	2
 
-static inline u32 get_cap(struct venus_inst *inst, u32 type, u32 which)
+static inline u32 get_codec_cap(struct venus_core *core, u32 codec, u32 domain,
+				u32 type, u32 which)
 {
-	struct venus_core *core = inst->core;
 	struct hfi_capability *cap = NULL;
 	struct hfi_plat_caps *caps;
 	unsigned int i;
 
-	caps = venus_caps_by_codec(core, inst->hfi_codec, inst->session_type);
+	caps = venus_caps_by_codec(core, codec, domain);
 	if (!caps)
 		return 0;
 
@@ -47,6 +47,12 @@ static inline u32 get_cap(struct venus_inst *inst, u32 type, u32 which)
 	return 0;
 }
 
+static inline u32 get_cap(struct venus_inst *inst, u32 type, u32 which)
+{
+	return get_codec_cap(inst->core, inst->hfi_codec, inst->session_type,
+			     type, which);
+}
+
 static inline u32 cap_min(struct venus_inst *inst, u32 type)
 {
 	return get_cap(inst, type, WHICH_CAP_MIN);
diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index 5116eecc8573..d2f4767fe976 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -536,12 +536,7 @@ static int vdec_enum_framesizes(struct file *file, void *fh,
 
 	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
 
-	fsize->stepwise.min_width = frame_width_min(inst);
-	fsize->stepwise.max_width = frame_width_max(inst);
-	fsize->stepwise.step_width = frame_width_step(inst);
-	fsize->stepwise.min_height = frame_height_min(inst);
-	fsize->stepwise.max_height = frame_height_max(inst);
-	fsize->stepwise.step_height = frame_height_step(inst);
+	venus_helper_get_frame_sizes(inst, fsize->pixel_format, &fsize->stepwise);
 
 	return 0;
 }
diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
index 3c7c24dd7159..5830b8c5a813 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -456,12 +456,7 @@ static int venc_enum_framesizes(struct file *file, void *fh,
 	if (fsize->index)
 		return -EINVAL;
 
-	fsize->stepwise.min_width = frame_width_min(inst);
-	fsize->stepwise.max_width = frame_width_max(inst);
-	fsize->stepwise.step_width = frame_width_step(inst);
-	fsize->stepwise.min_height = frame_height_min(inst);
-	fsize->stepwise.max_height = frame_height_max(inst);
-	fsize->stepwise.step_height = frame_height_step(inst);
+	venus_helper_get_frame_sizes(inst, fsize->pixel_format, &fsize->stepwise);
 
 	return 0;
 }

-- 
2.47.3

