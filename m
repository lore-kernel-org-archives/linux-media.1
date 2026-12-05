Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512356;
	b=pSf7u+2a+mbXE5A8pPeUjpm88qMwu+79D1zNJdY+BXbvaCPCEuKyMea10tKyEnaSlgmp
	 tjPuG2bYlAYW8/hZVG2jZDUpYK+cEAR4+yEEPm08d6isnEOyodCV2dl5VZKOhFPrUAqok
	 PrgJ20DiPFYxQHUzN9u600VhqvEoVIOf96nt7xMGfrJ34tIiiv2RsrvNDHwqcyaISjpCn
	 O7JtlfSnd3HPIVhBfB+1cGGtqlBp2zNdRRsNQPoz8t+FONCWJ9xx7YJGsTk5fwgI6WmTA
	 Q++x50TjQ7yKFsX0EwXGDJmopi2Y44xsLoLzj9evZpCsOS85MuBkiz8ZMHgPZEATWPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GNTiXr/BLLfS2v6t6xtUTfhhE/IyUR21Nnmv9mO9dhY=;
	b=UqeLsSMUwzEPBJzoTUknayhzBFGrptcw+ocuXqn//FcQ7fINT2bvExboGyC0fogYC5vK
	 2dz9dq8FDXghVIlS/sbzxWNj9thtX7oK7ewlNlGm4dqmGX/q70YGWletfBa+1Ati1RMSR
	 EQujfDmf2CbfHnTe4llsozNDc7hOYbOQnYmBwciAsrhwzQ01yCgNup7Dltdnr64K18tTq
	 kU7TSxX9jLNY5rM5V0RjxJAjC4wQ5k5mBWv1KStYU88gQiJLjnqmCJTcAf0FMH2qBSBrv
	 6Ms9neTxyZynomL0NviHPfwFFlRT0Uj2LInvHtTVDgOMSzhPGIb6RL9RF5CnZ6p1KmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GyimD/Dd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uwz4j+sN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72D4606A334
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 23:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72D4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GyimD/Dd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uwz4j+sN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K5s562685353
	for <linux-media@vger.kernel.org>; Sat, 5 Dec 2026 23:12:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GNTiXr/BLLfS2v6t6xtUTfhhE/IyUR21Nnmv9mO9dhY=; b=GyimD/DdXhry99nq
	pNULFdRSfFkCbZpLXE2v8dTecN19mBni/41lF+y7uFPKHbLqs6o4EhKsLLsFdEyb
	WCjLkg4Xq25uHrj9YB+38VGxZBEUxkqzG5oloHGErnQbBadTxjuDOZFo/389XSOE
	ABSXUbaiyiPKIQxEC1FJVnM9gYAEG8DsDpjssDoTqgXv2GWIww5tBnmprz5nHvzx
	UWjAvUDu4hPliSoR2//kld6clrNtdKu6308u30VVq06FCIZPYkMQ9tD2uNlpgVQw
	h//8kHoMSrLvi2kmy2lkkMvEPzZpazmw2D03BXxjd1iOEe255wrlw9419oYL0MQj
	0+pm5Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk52anj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 23:12:34 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so422815685a.2
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 15:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796512354; x=1797117154; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNTiXr/BLLfS2v6t6xtUTfhhE/IyUR21Nnmv9mO9dhY=;
        b=Uwz4j+sNAaZbSGYkNbVd0kLLfWbfXciz3/RIUG4q5v+EsIFUf+MBqlGDB1Ucla1BrR
         G/C/ctH7fKqrj9T1+vlHfRvOIQvfZUd2x4ECQLOacFFBIbdUhqi5KFP9xSOCxvrHBE0M
         x241UEORZgOuTZdlafd344BxpdylHLl3E3T486jAhpEwlNw38ehT2UlB97aHPtciJV/D
         hdWI4eX0zaP5i62QpSdo7g/JOadSB+GJ9NrG4cUWfT+cDtnXHXr3qZG/AIiaGQvPCplt
         3mxLNSROxh9xbsixJbO1pBOWRU+hX4bNtrqsewZxWpS7T623pmebHnn6ooTRngFSjvCl
         wgiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512354; x=1797117154;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GNTiXr/BLLfS2v6t6xtUTfhhE/IyUR21Nnmv9mO9dhY=;
        b=I5QDo8mX6r2ABd2J9zRapdgZlM7muyGUxRxtNke+B8OdH+kV5NyeE6bc35KEwh7s1+
         mVTXR6gomtcJ7YcRtq6OgVnmswnuP7a6DMDUIziUBXq7GPPkow2qUtYFhVYE74q9qoZG
         W+RujghT5NHjGzBlxGRUiGudw3KUKrnMmIDCMqeXu/B5cKc77HZCQoKL9gKhoKXmvnxZ
         EeCB0CQ9NstBBEWz44vv3m7mjNIQCTZR7yBxm2JqEA3LWKh+cEw6PMTsEk3VmSlxEDhk
         cioldKQcfMriqjysQTv3sjJIHYM8YTf8qIzdChbpYIUjGqZgRPYkMF3SZ/EQ5lXUAE+o
         vWcA==
X-Gm-Message-State: APuU4Z9dm57FycCPht5XM6v2+FifmmzQCSqE79lPNxdBCLV/XtrAx5WU
	4LbtRwX+uDWkis6PHM9utjeNw5MsEE0zxNp2RiNPhcnmqLB8BEziOn1HZifECGtmYo6SE16jHg+
	sXtnA1GenuyfChvHNN2qjYFI4c+4X2yIJxqhXx21Yxb6okdrLGCzxzw7vYdMFBpFahg==
X-Gm-Gg: AZFdTZclvGzY9z3iIfhj+CcWEj5Vkr8llod6Ow8gSpy7Es62COQiU/9ae490Q00vVVi
	6Z1tiNRMpp+/WdbRaX1WNh141jhkZBTNw0ntIs+8o12QX1res6S3FAaMvMkuikkwDH+7WeWVx6w
	3snXROykIjhh+o3usRzs6mNMsNlCl/qV2lkPJSwNtgW6svve8A4dIgdimJmr3fm1KL2GN6uLj8H
	jtQhNSebyyCl16LQW9ymUwSfdiD4HTGEvNUdWKatM8YNn40KwwSkNXlKsN4fgP81TK6W9LiojJ5
	ADk6N9W2yfbIkpcKoWNTGH2e5puUGZLHMjf2mb8YNxzHFTAgpmcL71WP1lLN0M2B55AehR/lYzm
	lnVPgZktQbceK6EcDP1AXkYg0CQC25FlsRwyyMn3JVWKntEpYdDaER2Z3AS65GFTLYF41AVpnj4
	/c3DWXcqh5eA6aqxDDknpwNA0a48Iqeid2uz8vxKghj1k8jM0csNYjG+LtluH8Mw==
X-Received: by 2002:a05:620a:2b9a:b0:945:d7a8:c5f4 with SMTP id af79cd13be357-94a82f21aa8mr938700285a.62.1796512353854;
        Sat, 05 Dec 2026 15:12:33 -0800 (PST)
X-Received: by 2002:a05:620a:2b9a:b0:945:d7a8:c5f4 with SMTP id af79cd13be357-94a82f21aa8mr938698685a.62.1796512353363;
        Sat, 05 Dec 2026 15:12:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm528447e87.77.2026.12.05.15.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 01:09:49 +0200
Subject: [PATCH 3/5] media: iris: add NV21 encoder input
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
Message-Id: <20261206-b4-iris-gen1-10bit-v1-3-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5108;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=NaTlyvfVVlQTc6EduNAP1Sg0gUs+s1vS3Kkr1wT3Hsg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrFJpROPA1OdlR/3JDByB8c+8waDRjOYhgkPjV+
 50YpyhkA2yJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxSaUQAKCRCLPIo+Aiko
 1QesB/95lRKGLMxZRJ+GWM9O8j8/XZDGY0t42qiAJ8ndWiD1f1vTBa88qTbfxXzhcHKhu5mCKSS
 8JSdzN6R+SXO8l4UjDJSZaG+W/wS/ad//A/xIQuv9YMm0AyqYabLba31YQRcIGEkMt6QF8WeBIU
 P4xvCQ+YD49KLlzUzOdeh6aTY48edz7GQA6mY4KDSE4PmqUJZqpCihAeec8/Ehmw3sWHNdCIJTA
 VMjCQ4RKNlEyAWAw3S3d88JKmlXy0e7jweLXKzDaTDOdVQSTFzS1Z6Q6N+B76ZnCtWjpG9oHYa3
 MihUsbMponZC/qQjIDU/e/r+jDY8+eCPx6gBWbwk1i+7nsFI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX2SC8ecwLwYvA
 +fBha93VjWtBPPBEQlD0XlldNyEj+b6gc4AssEx4ZhPqbx93zhayjLQ54pGXAd++Qt1+n8skz0c
 67ozQMqKY1OG20ptXsdnEXbuS8ky0co=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b149a62 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Tg2w-9rwGG4DV8FNW6YA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: tNrW91QD7ptQ-b-E4MnMa9jFiYhN2Fwb
X-Proofpoint-ORIG-GUID: tNrW91QD7ptQ-b-E4MnMa9jFiYhN2Fwb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX68gXDGW4HbSG
 x/bypG4+610JHlbs2pfAK9Re0JHANwn31EDeTvvRwSQnG9peRDAwDr25TB2jkCxd9xt6mbhU0uw
 K04XRiCgKrcxq2gkYYjtjsGokAFXsfxORhzBdxNJj4/OhLxr9QfluDb/27AkLQvLQFL2uVaXioh
 on4CEjsnc6k7+0VzOwg0GU/hiEFhA49IyleoxyPKVU+qyRPK+f3WD2DGHGHePmnJuT9i8Jt4vn6
 X6thp13exNDjtX1Z4hqW+rOHu2NC/9Gg+bOZqsHTeR4NlmUw5QTzfUjTLwmPQ2GA75zZKRRVrjc
 7Wp42rV6AaLCDHuUMEGZnsiF63LIA1zRIoP3N0QVxDIXzuJVUVKJ1JChZEPxyJu1LuoAJlIdFWf
 74nkbB4Umw8GUxMv7p0kSNCnhL3WmmDvzK3tlJplXgtSbKM0XataKJ9ywOojJDEh4RwiChm50EZ
 wN6e/dH8Nk3895RxjDw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050092

The encoder firmware takes NV21 input on both HFI generations, but the
driver only offers NV12, so userspace with NV21 frames, as cameras often
produce them, has to convert every frame before encoding.

Offer NV21 as encoder input alongside NV12, with the same layout, and
pass the HFI NV21 colour format for it.

The decoder is left alone: asked for NV21 output, the firmware of both
generations still writes NV12.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  5 +--
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  1 +
 .../platform/qcom/iris/iris_hfi_gen2_command.c     | 38 ++++++++++++----------
 drivers/media/platform/qcom/iris/iris_venc.c       |  2 ++
 4 files changed, 26 insertions(+), 20 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 7a3c6fd0fdc5..2448fc453061 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -957,6 +957,8 @@ static int iris_hfi_gen1_decide_core(struct iris_inst *inst, u32 plane)
 static u32 iris_hfi_gen1_color_format(u32 pixelformat)
 {
 	switch (pixelformat) {
+	case V4L2_PIX_FMT_NV21:
+		return HFI_COLOR_FORMAT_NV21;
 	case V4L2_PIX_FMT_QC08C:
 		return HFI_COLOR_FORMAT_NV12_UBWC;
 	case V4L2_PIX_FMT_P010:
@@ -1000,8 +1002,7 @@ static int iris_hfi_gen1_set_raw_format(struct iris_inst *inst, u32 plane)
 	} else {
 		pixelformat = inst->fmt_src->fmt.pix_mp.pixelformat;
 		fmt.buffer_type = HFI_BUFFER_INPUT;
-		fmt.format = pixelformat == V4L2_PIX_FMT_NV12 ?
-			HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
+		fmt.format = iris_hfi_gen1_color_format(pixelformat);
 		ret = hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 	}
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index 982300cf9c33..0d2a1fb79a8d 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -163,6 +163,7 @@
 #define HFI_PROPERTY_PARAM_VDEC_COLOUR_SPACE		0x100300a
 #define HFI_CORE_ID_1					1
 #define HFI_COLOR_FORMAT_NV12				0x02
+#define HFI_COLOR_FORMAT_NV21				0x03
 #define HFI_COLOR_FORMAT_P010				0x4003
 #define HFI_COLOR_FORMAT_NV12_UBWC			0x8002
 #define HFI_COLOR_FORMAT_YUV420_TP10_UBWC		0xc002
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 388a36ff2b07..3ba9e1d77ab6 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -478,26 +478,27 @@ static int iris_hfi_gen2_set_colorformat(struct iris_inst *inst, u32 plane)
 	u32 port = iris_hfi_gen2_get_port(inst, plane);
 	u32 hfi_colorformat, pixelformat;
 
-	if (inst->domain == DECODER) {
+	if (inst->domain == DECODER)
 		pixelformat = inst->fmt_dst->fmt.pix_mp.pixelformat;
-		switch (pixelformat) {
-		case V4L2_PIX_FMT_NV12:
-			hfi_colorformat = HFI_COLOR_FMT_NV12;
-			break;
-		case V4L2_PIX_FMT_QC08C:
-			hfi_colorformat = HFI_COLOR_FMT_NV12_UBWC;
-			break;
-		case V4L2_PIX_FMT_P010:
-			hfi_colorformat = HFI_COLOR_FMT_P010;
-			break;
-		case V4L2_PIX_FMT_QC10C:
-			hfi_colorformat = HFI_COLOR_FMT_TP10_UBWC;
-			break;
-		}
-	} else {
+	else
 		pixelformat = inst->fmt_src->fmt.pix_mp.pixelformat;
-		hfi_colorformat = pixelformat == V4L2_PIX_FMT_NV12 ?
-			HFI_COLOR_FMT_NV12 : HFI_COLOR_FMT_NV12_UBWC;
+
+	switch (pixelformat) {
+	case V4L2_PIX_FMT_NV21:
+		hfi_colorformat = HFI_COLOR_FMT_NV21;
+		break;
+	case V4L2_PIX_FMT_QC08C:
+		hfi_colorformat = HFI_COLOR_FMT_NV12_UBWC;
+		break;
+	case V4L2_PIX_FMT_P010:
+		hfi_colorformat = HFI_COLOR_FMT_P010;
+		break;
+	case V4L2_PIX_FMT_QC10C:
+		hfi_colorformat = HFI_COLOR_FMT_TP10_UBWC;
+		break;
+	default:
+		hfi_colorformat = HFI_COLOR_FMT_NV12;
+		break;
 	}
 
 	return iris_hfi_gen2_session_set_property(inst,
@@ -529,6 +530,7 @@ static int iris_hfi_gen2_set_linear_stride_scanline(struct iris_inst *inst, u32
 	scanline_uv = scanline_y / 2;
 
 	if (pixelformat != V4L2_PIX_FMT_NV12 &&
+	    pixelformat != V4L2_PIX_FMT_NV21 &&
 	    pixelformat != V4L2_PIX_FMT_P010)
 		return 0;
 
diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 91749e580d5b..91e70da4d7b6 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -82,11 +82,13 @@ int iris_venc_inst_init(struct iris_inst *inst)
 
 static const u32 iris_venc_formats_out[] = {
 	V4L2_PIX_FMT_NV12,
+	V4L2_PIX_FMT_NV21,
 	V4L2_PIX_FMT_QC08C,
 };
 
 static const u32 iris_venc_formats_noubwc_out[] = {
 	V4L2_PIX_FMT_NV12,
+	V4L2_PIX_FMT_NV21,
 };
 
 static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)

-- 
2.47.3

