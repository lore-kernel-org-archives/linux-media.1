Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126862;
	b=kC88dwK2KUjzQMauKKXuCLxTyy3JgE60hPhbVnWUAOXHeH6+63DmVih599R+Lrcj49wU
	 2X3BTbJ94LMBOQxmRsgI2mke3Cf+nCiOqlOiV1eNbe32j6wispMVnjXdqFm6jNYPAEoKW
	 7OQruAwjow2w/T3jdpOuRmvFVAEKQjsgPn37s2rhUpGnzqf5d/lGhcDGIAb+vVt8oEAun
	 uqCbGxHVlQsfWAiMVX+4nDhVKOCVntmM+loaILyWtcg6akenhFzITI+tyrQZBB3F6haxu
	 HgOdz+T2tFVI/W/HUTJN+W2TWK6O94xp6UbW4Ef4aFBi31er2rh6l3snbF3DLPcfV/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t90Rww4epxNEDmpvO+wbBJh/71DgzZLGFUKpEXa1rYc=;
	b=Z7EK8U7OwS2WDfemJMCZ0MNQwbraIvkbti47B0prGQkYUKH5e4Ggq65eK211cvfSedD6
	 LGexaKk2iMIL0M2M1FdxgVTvDLbn21GaRcODNGo2dECq9l7ui0wXfrlbBdtZBaIaXmElg
	 m506l77ncOzgYzYsUrvzCjWoNo9Y6onFPezfp9N7F7UNinK0fxLarOKxET7aPIp+NEPmq
	 xzFyQW0IX6VerK6hwgaLzzqNoeRzQ9/8OKVckUIZHM3Rn3cRCXSZ1cJfvp540q8Rlcc55
	 Q5c7mJBRx8CXjrQ1gu05KAHL6ebFUTk94EBKb67Am09sUPkICgH8bLhRfX+/O+1/1Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lgX/uJL8";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tj5jmeQY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF5F606A335
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF5F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgX/uJL8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tj5jmeQY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbDGM072902
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t90Rww4epxNEDmpvO+wbBJh/71DgzZLGFUKpEXa1rYc=; b=lgX/uJL8WM11SHCB
	ZmmJIi/qluFnRCEtn32Hh0h19GFN1cdD6zv2kUTBKzBCszUB6EiLzwHtfhpVuhV6
	dD4sgaeOPNPX8M0B2Ztj5aS88hkHzUad390E63MM2DaqUje9pop0LJ0eiJ4TtF2J
	KyHqCn7T3F4uVCYO9oTIysnY96u1r7Rs2Mw/ATePw026Tz7DRoj6DNS9Mv1h2Yyc
	XMbR0gNXUf098Nvu+Aq5Tg5etceIW+KUtBKw6BSmGG4/yO8/pxXg8hBhaFyCr0dM
	HO5edMYAkqUBdqhQ+J6TiMcGzakmFvKanNAg3qJibyJZR/TQ4Qc6M2EAd+o7kwQ1
	R02xLQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkstm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:20 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5383d650f2dso51426461cf.0
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126860; x=1797731660; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t90Rww4epxNEDmpvO+wbBJh/71DgzZLGFUKpEXa1rYc=;
        b=Tj5jmeQY9ibBQ+8+chRF1gKaOMPT0HvsDCVkFInqqdGnVMshjtpIg8OatXuYRywSXa
         WgsTZghnIBPXgjbhc/SJTRwb+g4OtuhW+qBYyn1fWgUaSiZ4hlhdDBlF1iZTMdyn3lCp
         qaRtWLmQaIkhe19HLoM7aYbYwbi74D18VuMW1P1pMiNvrU4XqEOie2eZk+mqM6xho48v
         APHRpLuziVqBme/uYOYUezGoEf91JBPfglyP+13wzUXJyg1mdEVqlvFRHBCOVVw/vpxl
         2M6o9NNqLXuRbXGuAYwGIh2qttmrQD4ls51GD/NiXyLGyPzAj4HgcEjt4v9gca1PXa6x
         Md9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126860; x=1797731660;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t90Rww4epxNEDmpvO+wbBJh/71DgzZLGFUKpEXa1rYc=;
        b=UnylFp7J8pmbTVv7AfxeI1mFUBZKHxdKYkWi3s9QgQ52wtJPsHCgNUGqn6Ud7GJ7xJ
         fyfaBN2h64JkSbhsBAPsCI0tH028ukom5ps3IkbWP3Nrui2gISAt4hLfgqBWfef8hgIe
         SIUWy2INb5Sk/dtgT8qnUJm2uSN6xPaxwzEdroFaA7xhmNFLzj56FdLxtcl13dCZIRlG
         Rl2AhpJhqHKJ8cG2D7jpGF49+GdEzv5q4juTKXpi82z4kVCflbjbvdFBTNllXl56qVEU
         IaVoiQbbZCz/HLHkboDRpEOThZbvPU2JsXOtYxANY4QqViSydo4LJF9c42tTN1+QTwSL
         WMWA==
X-Gm-Message-State: APuU4Z8Fuh1e2sSEni2KLCeQDbj2OQIHPyc1ZBUWDoDTiclLtaCZFxam
	smD2fkLHaMh2sc9EOvOdGbmK8WgPMEWdUoCymZAbdmoY3SG6zKWPlVDYAb9pMlTSzP+VayyRM69
	bkraTRVx3MBPD0Nr1ue8jp8Wvf3CT9YmdZo//jlI3Z8CZkx7fVqK8j7hao5EpkP6Z9Q==
X-Gm-Gg: AZFdTZcwzM6AP7nZweFWCC8yTWGernW74GJnoIZyB+u5bftZGk0efEATA5/6Pwh4eh6
	dnaY2kLVU2vfVaLJNRMMfhKEjPkdxhuncmlnbdMc+S3xjgqmhj9Bhzw57hv1IW1wctJwyaL9DMX
	xzs1NeJStKhUIoz/ELrz7X8Mvyj5aQj+p6nRLn99NENP8BSOPvKrwQNSXEpAMl0Xl0TPXQk7re1
	CSkiFLIYqi9ZnAptDWn2/S5zP3HHfsm1Rh8p+/71L6VxI8VUY8GlWbTpuniK74JRreFuMUvWFyD
	uee+eogX5nhPn+DNAqrW6/6mUCnKABUTCBRIJOyI2KDbeexYvjFMcYA2h3YAdrU2oa+NaZJpSXM
	oNJpro5y09O/B0PqQefzwlaSKHY1eKeaxbu8ICVuwksu0LYAOvexGnZkhp85eU3jI4e++E8T1Ky
	rJKDC/I0LpRewi8fhEdfLeoG/SXB/73f32gfgdttAeOkubJvjNIBygMIScByz9XQ==
X-Received: by 2002:ac8:5d07:0:b0:55c:e3fe:1638 with SMTP id d75a77b69052e-55eab59c444mr45631691cf.38.1797126859992;
        Sat, 12 Dec 2026 17:54:19 -0800 (PST)
X-Received: by 2002:ac8:5d07:0:b0:55c:e3fe:1638 with SMTP id d75a77b69052e-55eab59c444mr45631461cf.38.1797126859579;
        Sat, 12 Dec 2026 17:54:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:53:56 +0200
Subject: [PATCH v3 03/15] media: iris: default the Gen1 encoder level to a
 usable value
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
Message-Id: <20261213-iris-vp8-v3-3-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2873;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RyvtxSXjAVCg6UjUr6yfljWbbHvldZ5ZaWjkfL7nPtY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq18g5YC9n809dLNwA8+CegwFnSitQOJ8HyK
 CCOp+ppLOOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36tQAKCRCLPIo+Aiko
 1bsZB/9HZE7NDFF+g7zxIqL+F7Kf1PxY6iDkurDyn69skmF+K2fDvBKUfEGEoeRp18YO5HgG+j7
 YxJeZiYhgcIg8ILNTf+OgsIN8srOn4ObtbbQ2GUyWiygXZo9E7MYsQ3/xgR+JJHweUfNjqCmTiN
 4FB+USeistXWQ+xDHWc15PJ7LBM/wZN6kmssEokbl2jYEc+p1+0b9R6iFslRRcHSGba9CmW/nIf
 oaO137e4epHB/SRgOHvdSiCbFMHQl4z6KqYUuWU3xqHhEHrXr4eMAvkY01xm0o+KDGK7queuL0v
 5MGo1Om2m1dsF3XqQoq3DJv8+MeT0dRH4mkiwU07ab9V5jJv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX3cCLaY6cd57R
 2WUndHPiYoulTIAgIb14zXTMtNyUdXNZ1cvouSMC/ZvfGFWKldnwycAAMQGGkafS4Hy6wVZH05I
 ePGzuR250IoHy/nxo/Xm37w3JFnDbZ4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX/zukR5I9V7/t
 Cbt3b5hEyx8cCtvcsH0V51LkonqofRRMlaB5Vm7wkWODFe01NvaaBtIohdQq966mryA6QPkGVcO
 5vkPP5EIAGNC5Uzim5z4HpI6jFOoAZN9jlm4O3gUYfOTvddWl6gpvjsTxjsrzSLO4syZ2T8j0AD
 XXsro0idCG4v7cX+cXxuOYLTkuKfWoDJ/FaPDSN/PnWCPH32gVPWVAGKqHORobUHrEeGs04JcRD
 riazz05u+MHm0jsIAeCd93w5+cTGj3tJ6vro/80juEZmQmAJCfGqos45ew7vpKRb9OIovO9Te4z
 Hfd5uYrvyw3QkDY+egGk0K6NRHzVqLxvEn6piadcjgu7XyssNzYIqGhXzgw1zR54k9ICaROcR6D
 ffqh2L5ZstPq3DGehNfumY0RzY3eGo5AGnfp6MVtL+Qr3+6Tsjk9pHjQjUX/twhHJTdKcZnp1EY
 KlEJ/5B3GX0NAobJL4A==
X-Proofpoint-GUID: LcVU4NJ6aCmrSk2K8uNuYF5oJoXLQ3Ir
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dfacc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=jFFAhm7mRXDX04LRVPcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: LcVU4NJ6aCmrSk2K8uNuYF5oJoXLQ3Ir
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

The Gen1 encoder H.264 and HEVC level controls default to level 1. Now
that the level is translated to its HFI value, unless userspace sets the
level, every Gen1 stream is encoded as level 1, which only allows tiny
frames (176x144 for H.264): a 1280x720 stream claims a level it exceeds
many times over, which strict decoders may refuse.

Default the level to the highest one the core is meant for, as the
Gen2 platforms do: 5.1 for SM8250-class cores, 4.2 (H.264) and 4.1
(HEVC) for AR50_LITE.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 1f87cef986ef..c377ae1f84db 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -89,7 +89,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_0) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_1),
-		.value = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
+		.value = V4L2_MPEG_VIDEO_H264_LEVEL_5_1,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,
@@ -111,7 +111,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2),
-		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
+		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_5_1,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,
@@ -512,7 +512,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_0) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_1) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2),
-		.value = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
+		.value = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,
@@ -528,7 +528,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1),
-		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
+		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,

-- 
2.47.3

