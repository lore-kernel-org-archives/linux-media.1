Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126865;
	b=DnaYKaCFgIplzK6cSp7Ts9s+yffZ//qx6zv5SR59C8DPkyRChxod9a7Rq/JGRZkL3Zly
	 bxDvuetTWG64gAiyjZyedtuQY77JcwvUqpsDHcTF34aaTSRNYhBqN5DM1XLM4t+QZZvWR
	 LeR81f/G4qgpLvOuqSMrnvDg+KXyq/iEwxglGbVFfHJHNyfi1etR/WOql8gEKBkdMcEDw
	 kUVUE+SSNA6GZ5QEEbnwaHi0mPUqusRNzQxTGyJhSMOOFto/WcKLgte/tCvN4Jhhr6JN0
	 4mH//a8lQstwL+t+X2WVHvZckqPrt5W4kKLZAiOQteoANELVtWS5A/BcKO5dPN03gaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
	b=axCtfSYsO/FUmoP0UjBmahle21uv6vD47lFZDPlHQQahUN2vmpa0SPOqBBTmoTQlv1nX
	 INvoWvSMte6bSTHQ0Sd4LVIex4jBVY+GDEC58OCjBFWszdsaCfqmXw8pQdFEY68ytzR9T
	 oxtx6eDOEJiskfhkQP5LdvE/dCXZpAEaNDjacBI3xNp/u1/8H/gIVd6cTblJMgLIWpgOU
	 OWER8HPfayOHr3XLvYZrL/XYYMawYo6Qd43zymAhIPqvcyn8yaww2QF0fJJuhbt3Q+2pG
	 fS+qnpJqk5jwFMmzbPD/G14/nMqpCQbCDIN/RXfrVZZmtM03OYHbI0/eLX/pJEDQKBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Slcccjbo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K5Bev+ee;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E387B606A689
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E387B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Slcccjbo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K5Bev+ee
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCNltnt445501
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=; b=SlcccjbooaRmS89+
	SidoAO0fRcSgyVC4sWVV9jhNMKw/j0UEaUhIvR0/3UDFFkcZBMHODAWqAW6ySzJq
	vdz2dJqaWf+iKqlOwt6e+QpP8ueS43dGR2v6Jvuy6rYlkKjCKd8QsrXxpFsJRSNr
	dKb+FF/y4s57qcwZhRebcVfGeZChQacnGtywEPYrbTFeSJEyS1hHi3MnzXnZowCb
	AvOAPaxUBFaI73HE9W9J70Un8VeGGVObeWorIB7UvIsB2QP2T6FP3sl6UYhispUi
	zAVuWgckD0t+N18EioDGb09COwWXIqhGYLmTWULgRKDyFZI29lOS6lXokQgtZyO3
	5JcBpw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9svr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:23 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d32f54d21so41096111cf.2
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126863; x=1797731663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
        b=K5Bev+eeH72+1whugpA2zFoqIBsljUdY09ymvc4t/gKVd/gbbgia6XlgDX8ojH7fqn
         o3Spx0t4eZhHW89pdIVrRmvcFk/WnJUcyAR955TKvRLdED4Zn2ulcMolM6PDuJ5EYQnC
         jk5uhQMVeYEQ0swQBbnycvt51JaI3yeYI0lc2fWMz49Kp5POCUlXa9bmqunPWRIvpwbg
         +JEr43JcRAbSE8FCfi6gV7UhXTmsPHgK5SKOxXkYFWjYW4qOtsLADTODbWY8YQA/njYP
         GRnMHaEb10uPEFgBg7weouxxH8JNKkcP2KqHFu3cFjjUn8yVZyIEkMgDfw4NiSxKFLDn
         MCXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126863; x=1797731663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
        b=VGv5+KIEtLwXWEvJG3msgSLuvLiFMKsfrMF4LGzDXrHqx9VXj4dFWQYjIL1AXZqDi2
         e3x693SvHWSr6fut10Nq0pUioGTSpbnZTCm8TkpPHyeZ+z37lfUrNdRoIPzSVwWREkkh
         78y8UC6rkySCtbT70ihsqV1jMiGbZNKVauLP0z6tmAtsk0+DE1ykK5cBUna30heitWwX
         9LXlE3wehPIsgY3nffHNPMLK1EFoUg6eL0lfUHaF3EKYe0PGPQpEx5vEJqzaYFfxe0LW
         Kjsdt+AIhKAGxPYhnxZHmpHW3yXfNKibYU6j5wrOLPio2ACFsbj0kGtGzZvLj0DaH4VU
         +sBA==
X-Gm-Message-State: APuU4Z/U1+Sur7Y9hiJ2LSmKgwXfYuzMoUyvoTE1yBXa5uRXcHByXtOQ
	luHmOO/nA5RAeOJeVNRM52yXjjkEXPFR0Efzhodp8hG/aVhpRkFR1rRTv2yisku3+SmTiQWwNlw
	GIAu7CVXbV4P+uo4ZdUWUwH9FHOMhuO5/2ocX5FRU+SFIuHl9mZLmNMTprOsHh7I69A==
X-Gm-Gg: AZFdTZeitVnMXxtNB8fF6DhkpEs6bbsJr/0ry1NiSbYUL4QY62K7M61zV/wT8y0x9nn
	WqcpLdLHGHIcAGMndHSPkX4ISmbKWmF1rTL1dFdLrwiW2igurLGVaoYxYERVjbYgHRsyfHUp4i1
	93rKGFc9NkcRdiRzt5cHLOmyZhABWqnxSABIuQVomgLsVI3QeYKMTHMrWSNF6IkfCJH6corvKhk
	skrxB/t3qpZcrnmFouMe7uURu1RkD4AP5MxDHquPQLwbKVDzRhJZI3xyVq/aPaximt9jLF3/re3
	1qmWW2t9DCQDDeqXjd51S9t2gOb+b39kZsBLGiI69gP7gWGGIv9Mp7shpSlHmjLDS0VSBCAY29i
	IbHP5Tyk6EL6a4/sAgTOBr9M5WF8OAuXxOlK36QwR2R9ELVX9bGGru3ulu2Hw3AXZKjyo6y4a3/
	cRUT0HDCpkmrLZW77XfnVLqIcRp4w4qU/5K8h80N8wIzxf+nlHG6n1IihfHEoUPw==
X-Received: by 2002:ac8:5f47:0:b0:545:bab0:e666 with SMTP id d75a77b69052e-55eab5ee0ecmr42410881cf.70.1797126863318;
        Sat, 12 Dec 2026 17:54:23 -0800 (PST)
X-Received: by 2002:ac8:5f47:0:b0:545:bab0:e666 with SMTP id d75a77b69052e-55eab5ee0ecmr42410661cf.70.1797126862857;
        Sat, 12 Dec 2026 17:54:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:53:57 +0200
Subject: [PATCH v3 04/15] media: iris: size QC08C buffers to fit
 field-coded pictures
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
Message-Id: <20261213-iris-vp8-v3-4-5ad9bb1e08a8@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3970;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EC0kaW6JE0iMzOclCl/BHr+BDyOyE8vGvXiUzZQGzYA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq1G7+wa6ti5Yre1G5khXNRm5CmfMEY4x3wB
 ht4hU6LTJ+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36tQAKCRCLPIo+Aiko
 1dunB/9RPBvMBCuSTMyYu8rYR7iSJ+oncpaKc9/XF65d6K2uxjr9LS/v0VMJBfD6on5w+YAMG8V
 qLEb2cy9zH700Bs+/pkXkK4WbFMeCsI1M+KK9bYG09+6SgcEk5hDLfNZoZlRtlX30AMkLnK/Fqr
 jnYwCABkXXw4JIOhk/xiLPjF0kwYYB6+vb60TrlbPlnDqSgRU3q2xRas/nfntTkejS5z6bOBcY8
 zeMeWICZbJeS31iWNlkmUcilfHUWqhb1HFKeAKu3FzYS9LfhK3AIq2wGvnJUrMWqwvdeJTBy9lY
 hMFbTJ7EWmVyDP7q9/jZGsM0uzZopGsMmdpR+am2wHishS6o
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX85tM/rdmIC5J
 nch3bc4gBo7/R7QB5E5z9Hu/OlhUDrHEZRghwAqv47+wk1cA6T2Od4E7nfFG6iJ9PULs9gd/8RI
 jQULrvtCZEzFDfOb6SupYahubbU+ys3rW+hdNTaU1upfsr2LP2ss7FJYmMCzR/57NnE9M3u/Vjj
 GQoGBUYco4trEnPOk7x88DrQznBS8Q8Z7FaXQnSMp7nxj0i9vL5cdyph1WhBAnbheZB39xopGKU
 9+y32PZ0t5AG3hK2u3C4hWRijMC7jVYbHJo3OlUr86u2DeeFBPPl3sypFjllNUPsDkZe4naSjM/
 YtT9HTz5/kRxz8BavPCNYi1GFWpxjKVamZmYcCS/N0TUIx0IkjfGVSQXsZxNWlJroea5Qslzun4
 hYVMR+pk1K6OBdGDe4NBucD5sNdxTPv0m8frEYNXRwvkjCquzsXRtOONpeOOeObw9+eDasfdCz5
 Tq7ISpmpiur2L9l9OQw==
X-Proofpoint-ORIG-GUID: hln4w99Ocbyn1NZfSRzpmdkI_smWsBOV
X-Proofpoint-GUID: hln4w99Ocbyn1NZfSRzpmdkI_smWsBOV
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dfacf cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=_FsbzGpxyOgX6G1SCo4A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX2hiXCVwLx/oc
 rlkT40Rd4h7H4eRw0vuEbKxcCNBCj2Leqn6x6z6fkk0jIcvXKHo3NvhGrVSyS67cFM/QHWUwCFe
 AKJdWqdBnY6Pu9vg3SIBGM65xjvTlLQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Decoding interlaced content faults in the IOMMU: the firmware writes past
the end of a reconstruction (DPB) buffer. iris_yuv_buffer_size_qc08c()
lays a UBWC NV12 buffer out as one frame, but for field pictures the
hardware stores the two fields separately, each with its planes and
metadata aligned on its own, which takes more space at most sizes.

Size the buffer as the downstream driver does for both directions: up to
1920x1088, take the larger two-field layout, otherwise one frame.

Fixes: cfd71b14b0d6 ("media: iris: Add support for QC08C format for decoder")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 53 +++++++++++++++++---------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..b5588fd8997e 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -228,40 +228,55 @@ static u32 iris_yuv_buffer_size_p010(struct iris_inst *inst)
  *
  * Note: All the alignments are hardware requirements.
  */
-static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
+static u32 iris_yuv_planes_size_qc08c(u32 width, u32 height)
 {
 	u32 y_plane, uv_plane, y_stride, uv_stride;
 	u32 uv_meta_stride, uv_meta_plane;
 	u32 y_meta_stride, y_meta_plane;
-	struct v4l2_format *f = NULL;
+	u32 uv_height = DIV_ROUND_UP(height, 2);
 
-	if (inst->domain == DECODER)
-		f = inst->fmt_dst;
-	else
-		f = inst->fmt_src;
-
-	y_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width, META_STRIDE_ALIGNED >> 1),
+	y_meta_stride = ALIGN(DIV_ROUND_UP(width, META_STRIDE_ALIGNED >> 1),
 			      META_STRIDE_ALIGNED);
-	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height,
-							  META_SCANLINE_ALIGNED >> 1),
+	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(height, META_SCANLINE_ALIGNED >> 1),
 					     META_SCANLINE_ALIGNED);
 	y_meta_plane = ALIGN(y_meta_plane, PIXELS_4K);
 
-	y_stride = ALIGN(f->fmt.pix_mp.width, Y_STRIDE_ALIGN);
-	y_plane = ALIGN(y_stride * ALIGN(f->fmt.pix_mp.height, Y_SCANLINE_ALIGN), PIXELS_4K);
+	y_stride = ALIGN(width, Y_STRIDE_ALIGN);
+	y_plane = ALIGN(y_stride * ALIGN(height, Y_SCANLINE_ALIGN), PIXELS_4K);
 
-	uv_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width / 2, META_STRIDE_ALIGNED >> 2),
+	uv_meta_stride = ALIGN(DIV_ROUND_UP(width / 2, META_STRIDE_ALIGNED >> 2),
 			       META_STRIDE_ALIGNED);
-	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height / 2,
-							    META_SCANLINE_ALIGNED >> 1),
+	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(uv_height, META_SCANLINE_ALIGNED >> 1),
 					       META_SCANLINE_ALIGNED);
 	uv_meta_plane = ALIGN(uv_meta_plane, PIXELS_4K);
 
-	uv_stride = ALIGN(f->fmt.pix_mp.width, UV_STRIDE_ALIGN);
-	uv_plane = ALIGN(uv_stride * ALIGN(f->fmt.pix_mp.height / 2, UV_SCANLINE_ALIGN_QC08C),
-			 PIXELS_4K);
+	uv_stride = ALIGN(width, UV_STRIDE_ALIGN);
+	uv_plane = ALIGN(uv_stride * ALIGN(uv_height, UV_SCANLINE_ALIGN_QC08C), PIXELS_4K);
 
-	return ALIGN(y_meta_plane + y_plane + uv_meta_plane + uv_plane, PIXELS_4K);
+	return y_meta_plane + y_plane + uv_meta_plane + uv_plane;
+}
+
+static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
+{
+	struct v4l2_format *f;
+	u32 width, height;
+
+	if (inst->domain == DECODER)
+		f = inst->fmt_dst;
+	else
+		f = inst->fmt_src;
+
+	width = f->fmt.pix_mp.width;
+	height = f->fmt.pix_mp.height;
+
+	/*
+	 * Up to 1080p the buffer must also fit two separately aligned fields,
+	 * which is larger than one frame.
+	 */
+	if (width <= 1920 && height <= 1920 && width * height <= 1920 * 1088)
+		return 2 * iris_yuv_planes_size_qc08c(width, DIV_ROUND_UP(height, 2));
+
+	return iris_yuv_planes_size_qc08c(width, height);
 }
 
 /*

-- 
2.47.3

