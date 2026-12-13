Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126905;
	b=ePjcNiZivHMxTNehcjX8TEDGCR5v4uu2YrLoSQRGJpCv3fhVqn7V3gCdyLBA7ZmQwEAN
	 AyOFAAv+6TrjzrkWL+6FtwGll//pYD2GQ4dEz7E/0pYSbBFNCTAHtGFEqNnn5x0/YSgQc
	 hJxyLJRT6Vy8dOMBuK46lvKiiAQV/55C3MOiHOD5unOXDeksQB45Lfb+jCW87b5plT8Gy
	 n4KNn/GuW21xE8GA6D15w+94Lveph+FPukkO2Mv9hkvmnxEEILyKhF2c8qCt0+tg2aJsp
	 eyOLKJeX5buLk9EajXGwkwbx+kyNwyFaqhdqeGJ21N+34AqjsR50YcPE24sTDllslFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=;
	b=CNEObJu9inojzJVTc4evTLs3wvliWVuCXDw2oEq0M8DmlBfSBVNcM6pSJQkqggiANozb
	 K9J5jRYxr3pE6Q5NCRDnMgJef5OPC+0iZbXtsenCsWwCqe4P1pnMWO/94e6t8JNWBNnVn
	 BeVEyeqSskxPvSNdgp38X1W3o11uVHVGd+J32+WTOqAty/H80hS0FHgvVBoLifU2mMwri
	 jUL/FSTU1LqDI/kgCbxbypxcOEWrL29HlUvzPG31szv6q4R1aawW8S/2SGdUIBTOaTNWY
	 7qj0jzeoFKTMiEDQ9DjnADHnmE5G1XCbhMygEvIR7lChBxxf+9b1rkIajEn39bBS+bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wxf4S5q2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AW7lPW/8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3650E606A339
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3650E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wxf4S5q2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AW7lPW/8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaHqG3693130
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:55:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=; b=Wxf4S5q2SJEN+BPI
	RFer1Y+VVLZ2D4PM+bzL64LoMZa/o8gEI2ZE5JYO2j5pFMjafWLe2dxlydL3VDUP
	axGqD92AFVgx/Aj4PGQFdHMLAvMGEl2kvp+hxXoiM2lpVQBjv4rRlG05ADYa9MLk
	z8/ZvGsBSW6ZFEgv1m0chkbzmTQ7P3mECgnpVOiQ8MUD/p1af2BwcxP2YGAzfnHc
	s+bOVVww0BO9c5491vK7Q1cvoAQ7oEPhn44FXD3HeL7sWkyHLra990E+579E34qE
	8PEBDOvIbbZSIKsJxvKhxDVreL9e0Od8LpFKHlH+Df/f4c1mIEgfgM3bCAs1XL6m
	clvamA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9v81-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:55:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f25154c37so2108421cf.1
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126903; x=1797731703; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=;
        b=AW7lPW/831jjozlWGzcS73WIOt/e+NFld4yG/CAyeaNdrbeRgwAdYrdtdg0GlKJByy
         K6w0TCwBTFwFUGo3aF6bwZgkLn2ASnmbfz7EZ1r3WHdv67xhsjGSwJdGP5qt08Q/VFHs
         Jzy3MKhlQ7JAG7iQ94sQOyM0leCl3AO+MqWSJsJBNmeqm7IUvuigXMz/uc44/6bmBhnf
         oN5FmMzGFIwEeRFmHgQBYcBXKN7Oi5zwgLgQEwYNmq4uY4cxMRjoWjA9kSzvgm5ulxfw
         IsXn4g+u6dz9utgmfXtStO8qUz9gsIM5iYwKljEiWSzX/HDh7WtwLKAVaM37xsLnBtPo
         vyEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126903; x=1797731703;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZImndfcOiTUp6jLVlJh+D3GiziVcKaSgCQhmNLPmtw=;
        b=EX9nggYGK6oqBcPjjUC2ILdJTeUAXkWOTdFeE/ABRg58F5WQds9bwnyq4IdMI514wT
         dC2yLJZM2p5PrmDUvaZxphPZWOed3LiNBwe4Z4Zf3/ITupe7uIL2BMnlEq8y/A/HbEQu
         dD6WgXnZy1UwtXCtY0SQKkod6mWJZJv07thHOSjYAOT+iWkgCIsEetTRfcsZHbiUa2zl
         2zaaNFzTgs44XDsyPTXug3DpeHfXhrZxnuYHo0GyvGJbxom7oxzlTPbSV+mMFAMHcPuv
         VH9QY0T7ww7gqkanhXc2lgMt9RnTzwhpWXPRDEHcs0bw9APrZlO6+NLPyqFf/l9yPAmw
         g4Qw==
X-Gm-Message-State: APuU4Z9XDunmcsSEKIXd6UttYhIdIpMFr4lr0XGvgVuURWfhpzUzb4r2
	9Z4xUhMb2+/lr/RI4jNenI3Tiq/qpp2cdwzgYJjaDk5vy34LQ1A9Pq3RQhQD6aEyP2JH10yTiYC
	4fnYiTE81Z6EdOuxXkZYt4soCE0ByNegPbR/KKH05fOQ0mtG3MgKn9B0gVjOECVdCRw==
X-Gm-Gg: AZFdTZdvb1c3NRFvOVOoxcRsWuKcQzdqQHJLzuVgw/6t+2aQzQVRfe/Z0ivzUK0qGaj
	gT6xJzxIkHPqbIiscgTiQbj8xCTsxeT0DV8UjN/1Z0BCRGlpID4FJS0urVeD2lBWGVRQjsxULLe
	HgID4J+Y/nGjmex9pnSA4FS+cgyK801eRL3NqhLcUGiK3pf/AwPw2oRie+FeEZs5359OIwIbExD
	7gX2eJXY9Xc1wu8CTdC1IVUq0k47CB3ECi8SnUMeIePgESavT6ahZ/rClVaHwZbvM6RO2/0VVJW
	q4DnhpX8UEYSntLrw6bJYUAwkJg8LeH2cfST6mEQplgqg6rhGlJy5BBNbCqonnAl7269T91hUmb
	3wHr/k4L3P4f+u3yc/cl1VzBFf7mlxCmH+TY/20BmBFdDRUb44LZz+Aqb8oeCeIHzpi34+henli
	pksd95iJP2p8JDYXi6OzHINBLwxBjoRlRYz72mPOBgGrnFOo0mEPIrMghGRv3sJA==
X-Received: by 2002:ac8:5d48:0:b0:55f:2513:fa33 with SMTP id d75a77b69052e-55f2513fc8emr7604211cf.42.1797126903387;
        Sat, 12 Dec 2026 17:55:03 -0800 (PST)
X-Received: by 2002:ac8:5d48:0:b0:55f:2513:fa33 with SMTP id d75a77b69052e-55f2513fc8emr7603941cf.42.1797126902855;
        Sat, 12 Dec 2026 17:55:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:55:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:08 +0200
Subject: [PATCH v3 15/15] media: iris: decode interlaced H.264 on AR50LT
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
Message-Id: <20261213-iris-vp8-v3-15-5ad9bb1e08a8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3380;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Py+5b4+CPqtQi/Mymi3WhuPcWoHmh+vzfRfC7XMOR24=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq8RlHkTDRM43mLepFnKd3L+zITmfpQg9W+R
 jpHxpPXM36JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36vAAKCRCLPIo+Aiko
 1Zw+B/4/jwSPZAve7q2Pjh1pEktCxUuhrqZHd/Yu/8ORzVOO2hJdExXE7HhdvzFd5PykbXgUWXW
 P4zyaMvXlcEwxJ/Fw6eZ3S4NLRUJ5nA7b53CXLxT0t0Im++s29+wLbXz2SV97P+x9yWlCJQrrBn
 e7daFeRqnAtpW0JoZAyDfogakLtV7hYigzA2rrS+CiXT6u0pYhyoU5bkEtzxPjcHDHnHlGcr1Xz
 gqdIaeEiVLOH8vCa+Fz8r2ftRBm04C/doEFGh1anFgBN4hpvjY1tpVxnrkasau2pfm+2pEmaq4K
 AjkTSpuG1g4oT9gR5gkRePuPae+AiZpuO8SfHAkaQa9r3gqZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1dfaf8 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=u7bP3Xkq4ooM85MRzpEA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX93Df3p+zFVXE
 TXph2uNK+Hyyx6A+CE/EdNAuee/K3dDg2Qde1vB/aY+ErMk0e+9FsUE6YVrkORD4zV4LREGJj3P
 WFxPSle0865Y4v+uZTfn+KaMp3BfFNLHE3Ouogckzkis5ucDRKmOUj0/iLimTuV2HGrEq8KR7/S
 /xJgsoNINiSW79g+lDhRJd/3n19QLvr1qGxUHYVKpLzSPcLdiE8B4DEhUxwhldzWa51b7nhJzwY
 7mkc06JozLHTx4h6lnMx7Tnfv+8Wg0XT6sBv+pupQDFkGzOvh4cSfCsGmOkftJXJGzudzFOA8RY
 YnV5acw+rzGoi/yqHx+QzAq9wbktRozgdCGaIc0W/h/anWG7XEz/65Epp9hyZLKGU32hsic7iVo
 XUidivIsIYpRt72gko3Pg4sQpIhiQk/Zx+HjBFNl9xbxytGTrI5Fz4pRl38nHF9Ehv0Sw1TzA31
 2ik/UqkP5kcsTGEZexw==
X-Proofpoint-ORIG-GUID: 465cNOVdVKP_c5pbqWL8F9NutiisGV9H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX3FqmOWMOFEvj
 Hy1eUAKw8W4XkiowHYctveXNj8sLZwwSPOeOqolDNvHO6GFuVYf6ye42HMhx4l92g7/nrwdHV8f
 Panv7KI1dChTFdINu9LmD8ZdCiSwR2M=
X-Proofpoint-GUID: 465cNOVdVKP_c5pbqWL8F9NutiisGV9H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

The Gen1 decoder refuses every interlaced H.264 stream at the sequence
change, because MBAFF and PAFF streams crash the firmware on SM8250 and
SC7280. The AR50LT firmware doesn't have that problem: with the check
lifted, RB1 and RB2 decode all 48 interlaced vectors of the JVT-AVC_V1
and JVT-FR-EXT suites bit-exactly through FFmpeg, field, MBAFF and PAFF
alike, without a single firmware error, and venus already decodes them
on the same SoC. GStreamer decodes all of them but the three labelled
Extended, which it refuses at negotiation.

Let the platform say whether its firmware decodes interlaced H.264 and
only refuse such streams where it doesn't. The firmware reports a stream
as possibly interlaced without telling field pictures from MBAFF or
PAFF, so SM8250 and SC7280 keep refusing all of them.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c          | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 +++-
 drivers/media/platform/qcom/iris/iris_platform_common.h   | 3 +++
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 8073e98e2a8d..78b84e2a6eb9 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -1076,6 +1076,7 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
 
 	.query_buffer_requirements = true,
+	.h264_interlaced = true,
 
 	.inst_fw_caps_dec = iris_inst_fw_cap_gen1_ar50lt_dec,
 	.inst_fw_caps_dec_size = ARRAY_SIZE(iris_inst_fw_cap_gen1_ar50lt_dec),
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index f7b49f22ded1..3bbfa34b8b8f 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -295,7 +295,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
 
 	if (event.bit_depth ||
-	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
+	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2 &&
+	     !(inst->codec == V4L2_PIX_FMT_H264 &&
+	       core->iris_firmware_data->h264_interlaced))) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index a949feb6202f..5449cac25fb9 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -277,6 +277,9 @@ struct iris_firmware_data {
 	/* Query buffer sizes from the firmware (pre-Iris HFI Gen1 platforms). */
 	bool query_buffer_requirements;
 
+	/* The firmware decodes interlaced H.264, including MBAFF and PAFF. */
+	bool h264_interlaced;
+
 	const struct platform_inst_fw_cap *inst_fw_caps_dec;
 	u32 inst_fw_caps_dec_size;
 	const struct platform_inst_fw_cap *inst_fw_caps_enc;

-- 
2.47.3

