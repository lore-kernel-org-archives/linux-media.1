Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126904;
	b=QH7P92I0dlMvXK6ZwTF7SNhhbVx8kY8QkMI3foPbqEjDkFML0lZgPwUvVwvh+Q7pX+Y0
	 Pc5qNf205azzuY8xExPjky6MVzFDb0UO9zBH+fHOxRUI2xY5SJWo7eFnpksczhRIUdRTj
	 ZIFieOMgfsL0BbON8+VZUrSBf/bcG6jjOfTqn1PykuQP2bA4g5JPVlucMW0rRiUdgr42q
	 U7b7OA01Rnfbl5fct/ef6weOBGXvrdAgrjFqO1v7F7n+hyin3Q8iucvZVgh+UsYJCzvqI
	 w5UqPDpSJpm1bx4uWd3HLD0QNQSE86ew9cLX4cwT6Dd+fCZzuuaPxvr4kKR+lJ88kCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yyCUP0U4iAcYKYiKnTadEUlAG70hpjkNnHv/tYt7VYk=;
	b=l7kfGyBFuewkhIEvBz2C4bYsfokgYvN7qmLicf94pmJisAvLEmxsCFxZScjZ2AI+Zu9g
	 +G2qUeprph5O4OEviKosfpiwrJJmeLuWq1cLNO+x99zfSrWdNbg2iDC2udLQjewPm1b8L
	 MIbZeaVuytsjryeD/RZfv7kzej8j9TIE8acEjTTAfA6Tf1ahxCngteBN2FXlWvT56W4Fb
	 aOt8E8BcxZqyOQB9rxj75xpAR9svU2CjbEvebuRI5xQ/N2Ji2WrjxmD4NL83vs/2t3FrI
	 BWsMii/5t8JyMeSMKGv293TRpYM0Q0Ur73qdle0OqwYacujWmQ/ZyZEtS1waSmH3aeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9Ng4unK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gVlsujf/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE79606A33B
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE79606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9Ng4unK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVlsujf/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaRlc3860070
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:55:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yyCUP0U4iAcYKYiKnTadEUlAG70hpjkNnHv/tYt7VYk=; b=J9Ng4unKaTACqi0u
	rtdwJMXcY8lTHLXBVZrl8LnzOdOmKOmK2QSWYk6PMbVSWncCmhZn7SxLbKu/pgTm
	xwQXlKK6Kt5Qt400u2MWanK/jtdDT5L22rj4ajp2rGNZjpVZP2eX5nWssUtfXndd
	FA0B9SAqphCTFMQJ+y5PHUuMxc0uQV8pqlwldtSeuk+ZZP5dBFDIHGHsa3RNcAxr
	6FFRf2EMnitS3fVtq+Vb0q4y/gXUNmx20smWvL6k2VJrwm6E8Hmege/qk+fH3PXu
	pW6iTSSPb5kpXjnxUCPxpuS6QkR/1ePhnwYRP/5Ta36ZAfgjSqyE2RNPPnaMvpI3
	SNqh6A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9sy0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:55:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so249906385a.1
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126902; x=1797731702; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yyCUP0U4iAcYKYiKnTadEUlAG70hpjkNnHv/tYt7VYk=;
        b=gVlsujf/dnOy36eFfAwKq6gjDgFYGy6P/K463MFtG9QQ4am3Inc5aKDVHxfmYNDIv1
         eSYEclqP+xCE091fzu2bBG5TrdLFRJJfZ2BI0HKk8GTLfbX1HnhJd+zu+IUCqBQXAlrT
         4GulbP915X5tnPbL0mUk6F/cZLjD7jiCaMvfBxw+g5SgGE8mMnZFgPUbpTZ/yCRvz8uu
         Ziqd5EjA6LJzrJJyWoT79zOz6BZHqMRvNl8E28Ug//L5dD1CRNWXXAwt1RMMHKCH+wZl
         fxqGwDa520c6g0ax7m9V+BUCDcl3CW/wbZiXnegZq/CZoqEiVqH3k0Xma9M7ZakfyNeT
         AtyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126902; x=1797731702;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yyCUP0U4iAcYKYiKnTadEUlAG70hpjkNnHv/tYt7VYk=;
        b=CZZTWFiVdXlRP5MCjjV2OVu7cWNBJZTlSFMDsHeoLZ6soZ9KEpR2MDr9oRI32izBE5
         7gjk/xS5VONBzwPydNsu7QEU3rGpwxkJXNKUrRo1FSks6Z1YX29iUbQ5DT/YabasC+yM
         /l/GY9V8kQYK4T+Fm9eaRLqnQ63xOFtAxxIK4PzALT2H3h4t0pLs7Zs6K5E8KFxhJZZl
         4yRcS3y16gKbYWsAplxETa8IkE2e1kiy9n3noSZjuuDWh0CLlpVKh/u9VDI8AOXzjGSO
         Mstb5ZhyS2N+WMyV/BxGThI7IdrRTU4MPHIi7aFGvlfPQKbk/uNODT94oqExYIwRxlB3
         B1mQ==
X-Gm-Message-State: APuU4Z+20bEjTdEx3oZtgFZND9pqJeyc0QXrVB9cuoJx8/JvvG6r55YX
	Fa3BpEcfXSgXNdS0Sr1gNhc70JPGfDyKalT0clxMBBCzoaw4gyZWICnsXwmyLp+ylP6x2ORmkv3
	71M2yib14eWzU534Uu0pqyeMjHj66q/h/2o9nntc0oJwW/D34fjj7i4nl9p9f7PMRgg==
X-Gm-Gg: AZFdTZdrUGPSXbaofU0l9kW3FMgtRfukrI4s0iSq8pBTea92SdPnTQzShCZvMJmE7J3
	uPOD/YiKo67CxZdeL6N1blVtgVxdAr5hlKp0lbCZkZtsOBTO+VDPZ5n+WxNYIEiBZPyLZl/ogOO
	bdepL+H4je/tdm/V+HTci9kETejctL7B4Ukzm8kc1S2Z/La9hUABl7Gt7uWNXIOL3jB5YbbMmR1
	w2GNHt8jkphGeMUXiM0Y3mvtCoic9Vq256/59wwvMLzmedMe94DX1pQsbP+E6qE98/7PK06hQsx
	VePfTwtzD/srshSJENyYOtqhVyMPFCCPUjNnk0ElTUVqHG2Iukfv6j9JO0CvE290jwjuHxgWW/B
	FLFizY2s/gLiGIu21ZQqtm4kIJjKw4o5s0DKBCiF/GRXcLES/K/PASzev8ONoIK7kLcgwErIzi+
	2M66cppC7N7PdOl5cSx6rRFurfhg5kN4Wi0JpN+khZv9l7m9dS96toVpervX+Aaw==
X-Received: by 2002:a05:620a:440b:b0:93f:3482:e326 with SMTP id af79cd13be357-94b00269825mr457366785a.42.1797126901591;
        Sat, 12 Dec 2026 17:55:01 -0800 (PST)
X-Received: by 2002:a05:620a:440b:b0:93f:3482:e326 with SMTP id af79cd13be357-94b00269825mr457363385a.42.1797126901002;
        Sat, 12 Dec 2026 17:55:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:07 +0200
Subject: [PATCH v3 14/15] media: iris: report H.264, HEVC and VP9 decoder
 profiles and levels on Gen1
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
Message-Id: <20261213-iris-vp8-v3-14-5ad9bb1e08a8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12748;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=OUvYOTkD/nQfYmO3glybuK6DRyIGYxysJcdw8UNsP64=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq7ts6ddAA3b56KRYet2NZgFgV7XZDlok49e
 LDYfoCjXbGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36uwAKCRCLPIo+Aiko
 1TssB/4s578o1p+ha+9ZMFzrOmG0P3z5tzo86aCExCzYTYDRUKD+13j7m4q2LGvY5fH1cygrU5W
 JhBQ9fP0adjRLJcIqFYGelHzFx1+mGSSJU0epmdv68G/DEndGJM+UOEWe/d0ATiB9MJuo5T1J9t
 8T2m7NVGZTjNcGIyJ2xU+nPh9wxkqGtyq+LfPitD5ZxuEZQbNYlxB08HeMRWS9z/NLS2VROt7QI
 rkd9QdGtyMMYDMWlOpuYpV5qy0EuRpK+1UTW3ow12fhyHmED1ltgTOnmepW6KzYSRX9tLU8zg0k
 KUW3ctRqGBv1PPf+onhh6v+JafSuTiwuOxme9p+s14tAwP2x
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX6epvTZDaM4ho
 zLURyk93Q3iASDd0IgW5Ws9i88gU3yv+hXbmnqaJZLzfmIbI08kSjAXmkgaybyRHgIXtaPNR99u
 d3DS/amZMSNfmLzRAXKforuLy2OrEfr0KahGaWuadDm5wf4Yk5moNKzzA9eSHIFm9jZU6Qebm1D
 h6mA8jvJzN76G5JgmwIQpuOtb+7uhL/+mW9L7K+ZlUtTjxTDCxEMcppwLw2JPlfoYGnkm+/Df34
 CusmmE3o8j0vE59isSccec42Ca4R4C14xgc/yjkQa1bI61W3wDpPT6CSzOjOiHvuflIloDdDomQ
 AG3+nEE1bTXW6a5YKlG9zPfWwnKYJH9MCKcUjhRdFqMiT+PPtF/ZIwkqfzsVzcUGuwpuoXefoZy
 W8ewPqTbh9Ul/Ova/Xm4BMVymrMWm3d1GLXv1YESWClNY+uadmC/hdPWLPBfXU0lDXhEV/gII4J
 fo35kVxCIUNqEXtD72g==
X-Proofpoint-ORIG-GUID: gFN58ZDVIzZXfXjxnq8bc4MstQqVHPWU
X-Proofpoint-GUID: gFN58ZDVIzZXfXjxnq8bc4MstQqVHPWU
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dfaf6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Dt3vHSGx9MRu7e9PCdsA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX8/kdqiW6C836
 lota1S0m1fL5vHjmcr866Kb6v6HwffPtjQY+gRtSL4C66ezRw0bpQhUqenkYaVmw/zBKRudtcZW
 vYWuUadQpXMB9tTNqXX/vHvKnD9msEk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

On Gen1 firmware the decoder has no profile or level controls for
H.264, HEVC and VP9, the same hardware running Gen2 firmware has them.
Clients that pick a decoder by the profiles it lists have nothing to go
by: GStreamer builds the v4l2h265dec caps from the profile menu, without
it a 4:4:4 or 12-bit HEVC stream negotiates and goes to the firmware,
which can't decode it, instead of to a software decoder.

Add read-only profile and level menus to the Gen1 decoder with the
values the Gen2 firmware tables use for the same hardware, and fill
them from the profile and level the firmware reports at the sequence
change, as is done for VP8 and MPEG-2. HEVC Main 10 and VP9 profile 2
are left out until the Gen1 decoder handles 10-bit streams.

GStreamer then also refuses streams that the hardware decodes but whose
profile isn't listed: 4:2:0 8-bit HEVC labelled with the Main Intra RExt
profile, which has no V4L2 value, and H.264 labelled Extended, which
can't be listed because the hardware doesn't decode SP slices. On AR50LT
it also refuses streams that signal a level above the one listed, even
when their size is well within it: 14 of the 147 JCT-VC-HEVC_V1 vectors,
Main profile streams of up to 1920x1088 labelled with levels 5 to 6.2.
Those vectors now fail at negotiation instead of being decoded.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 174 +++++++++++++++++++++
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |   6 +
 .../platform/qcom/iris/iris_hfi_gen1_response.c    |  59 +++++++
 3 files changed, 239 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 5e38f13e72a8..8073e98e2a8d 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -61,6 +61,101 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_dec[] = {
 		.value = V4L2_MPEG_VIDEO_MPEG2_LEVEL_MAIN,
 		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
 	},
+	{
+		.cap_id = PROFILE_H264,
+		.min = V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE,
+		.max = V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE) |
+				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE) |
+				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_MAIN) |
+				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_HIGH) |
+				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH),
+		.value = V4L2_MPEG_VIDEO_H264_PROFILE_HIGH,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
+	{
+		.cap_id = PROFILE_HEVC,
+		.min = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN,
+		.max = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE),
+		.value = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
+	{
+		.cap_id = PROFILE_VP9,
+		.min = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
+		.max = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP9_PROFILE_0),
+		.value = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
+	{
+		.cap_id = LEVEL_H264,
+		.min = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
+		.max = V4L2_MPEG_VIDEO_H264_LEVEL_6_2,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_0) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1B) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_1) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_2) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_3) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_0) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_1) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_2) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_0) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_1) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_2) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_0) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_1) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_0) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_1) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_2) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_6_0) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_6_1) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_6_2),
+		.value = V4L2_MPEG_VIDEO_H264_LEVEL_6_1,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
+	{
+		.cap_id = LEVEL_HEVC,
+		.min = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
+		.max = V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_1) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2_1) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_5) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_5_1) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_5_2) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2),
+		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
+	{
+		.cap_id = LEVEL_VP9,
+		.min = V4L2_MPEG_VIDEO_VP9_LEVEL_1_0,
+		.max = V4L2_MPEG_VIDEO_VP9_LEVEL_6_0,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_1_0) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_1_1) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_2_0) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_2_1) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_3_0) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_3_1) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_4_0) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_4_1) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_5_0) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_5_1) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_5_2) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_6_0),
+		.value = V4L2_MPEG_VIDEO_VP9_LEVEL_6_0,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
 };
 
 static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
@@ -531,6 +626,85 @@ static const struct platform_inst_fw_cap iris_inst_fw_cap_gen1_ar50lt_dec[] = {
 		.hfi_id = HFI_PROPERTY_PARAM_WORK_MODE,
 		.set = iris_set_stage,
 	},
+	{
+		.cap_id = PROFILE_H264,
+		.min = V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE,
+		.max = V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE) |
+				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE) |
+				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_MAIN) |
+				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_HIGH) |
+				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH),
+		.value = V4L2_MPEG_VIDEO_H264_PROFILE_HIGH,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
+	{
+		.cap_id = PROFILE_HEVC,
+		.min = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN,
+		.max = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE),
+		.value = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
+	{
+		.cap_id = PROFILE_VP9,
+		.min = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
+		.max = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP9_PROFILE_0),
+		.value = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
+	{
+		.cap_id = LEVEL_H264,
+		.min = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
+		.max = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_0) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1B) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_1) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_2) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_3) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_0) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_1) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_2) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_0) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_1) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_2) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_0) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_1) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2),
+		.value = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
+	{
+		.cap_id = LEVEL_HEVC,
+		.min = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
+		.max = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_1) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2_1) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1),
+		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
+	{
+		.cap_id = LEVEL_VP9,
+		.min = V4L2_MPEG_VIDEO_VP9_LEVEL_1_0,
+		.max = V4L2_MPEG_VIDEO_VP9_LEVEL_4_1,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_1_0) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_1_1) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_2_0) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_2_1) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_3_0) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_3_1) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_4_0) |
+				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_4_1),
+		.value = V4L2_MPEG_VIDEO_VP9_LEVEL_4_1,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
 };
 
 static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index d7cdebcebef7..7626492a80b6 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -63,6 +63,12 @@
 #define HFI_HEVC_LEVEL_61				0x00000800
 #define HFI_HEVC_LEVEL_62				0x00001000
 
+#define HFI_VP9_PROFILE_P0				0x00000001
+#define HFI_VP9_PROFILE_P2_10B				0x00000004
+
+#define HFI_VP9_LEVEL_6					0x00000400
+#define HFI_VP9_LEVEL_61				0x00000800
+
 #define HFI_VPX_LEVEL_VERSION_0				0x00000001
 #define HFI_VPX_LEVEL_VERSION_1				0x00000002
 #define HFI_VPX_LEVEL_VERSION_2				0x00000004
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 4d4bd5fa92d0..f7b49f22ded1 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/log2.h>
 #include <media/v4l2-mem2mem.h>
 
 #include "iris_hfi_gen1.h"
@@ -20,6 +21,64 @@ static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
 	struct v4l2_ctrl *ctrl;
 
 	switch (inst->codec) {
+	case V4L2_PIX_FMT_H264:
+		profile_id = V4L2_CID_MPEG_VIDEO_H264_PROFILE;
+		switch (hfi_profile) {
+		case HFI_H264_PROFILE_BASELINE:
+			profile = V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE;
+			break;
+		case HFI_H264_PROFILE_CONSTRAINED_BASE:
+			profile = V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE;
+			break;
+		case HFI_H264_PROFILE_MAIN:
+			profile = V4L2_MPEG_VIDEO_H264_PROFILE_MAIN;
+			break;
+		case HFI_H264_PROFILE_HIGH:
+			profile = V4L2_MPEG_VIDEO_H264_PROFILE_HIGH;
+			break;
+		case HFI_H264_PROFILE_CONSTRAINED_HIGH:
+			profile = V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH;
+			break;
+		}
+		level_id = V4L2_CID_MPEG_VIDEO_H264_LEVEL;
+		if (is_power_of_2(hfi_level) && hfi_level <= HFI_H264_LEVEL_52)
+			level = __ffs(hfi_level);
+		break;
+	case V4L2_PIX_FMT_HEVC:
+		profile_id = V4L2_CID_MPEG_VIDEO_HEVC_PROFILE;
+		switch (hfi_profile) {
+		case HFI_HEVC_PROFILE_MAIN:
+			profile = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN;
+			break;
+		case HFI_HEVC_PROFILE_MAIN10:
+			profile = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_10;
+			break;
+		case HFI_HEVC_PROFILE_MAIN_STILL_PIC:
+			profile = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE;
+			break;
+		}
+		level_id = V4L2_CID_MPEG_VIDEO_HEVC_LEVEL;
+		if (is_power_of_2(hfi_level) && hfi_level <= HFI_HEVC_LEVEL_62)
+			level = __ffs(hfi_level);
+		break;
+	case V4L2_PIX_FMT_VP9:
+		profile_id = V4L2_CID_MPEG_VIDEO_VP9_PROFILE;
+		switch (hfi_profile) {
+		case HFI_VP9_PROFILE_P0:
+			profile = V4L2_MPEG_VIDEO_VP9_PROFILE_0;
+			break;
+		case HFI_VP9_PROFILE_P2_10B:
+			profile = V4L2_MPEG_VIDEO_VP9_PROFILE_2;
+			break;
+		}
+		level_id = V4L2_CID_MPEG_VIDEO_VP9_LEVEL;
+		if (is_power_of_2(hfi_level) && hfi_level <= HFI_VP9_LEVEL_61) {
+			level = __ffs(hfi_level);
+			/* HFI has no level 5.2 */
+			if (hfi_level >= HFI_VP9_LEVEL_6)
+				level++;
+		}
+		break;
 	case V4L2_PIX_FMT_VP8:
 		/* the firmware reports the VP8 version as the level */
 		profile_id = V4L2_CID_MPEG_VIDEO_VP8_PROFILE;

-- 
2.47.3

