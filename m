Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593237;
	b=rNDV+kp1cxPkN9gPPJUDLiFfILRKrfJ/SMhDRxEYV0ehUONG9F/ogueyABYnajO5AQwn
	 cEychdeyK7V0SmQTkogE4CsfRnxtpBjTLETOKeKDKDhALpIX/v0FqA9ySxE+f3/etq9P7
	 aCRXTGksWzcjUG7720IwZ59U9CjRCTir4d7jUOM+juVRMe0lXJ/V3dwtRGY7gOXoEzDlt
	 h0uovUl1uiDjVmFBEJQEDvm5UNFmmdn6MFo+S9uGBpWSSfv3f7n4ZBX69/pH1Pqi6to+r
	 5LA+XrZEKHLAtVOhiWjjoAbMp9Mom/F5mq4yYQLdoFCz5ayMS+LNWPGpYyoqGjDhrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t/zW4V6HTSg5IV2ueNpFjKp6OCKNukFXOde5WHfpGC4=;
	b=A9q+BtU9U4olaka0BOMw5q1TmNQxqCx7atDKcuuKhsu9nWb5DDfuBfzVY9g4zuNgSYi8
	 bqsTWTtv7e+/JUYr/JOMItL5OTI+nSnkamL//EUaKCjVQ1Be6fFuafunJEwwJK98FIkkN
	 6KYVNIo4QTtVGHcvG6XnIj0vb+kDmpYCeoUn7C7cAWU0b/L7jzcA1OAhIGNc3qtWI15/V
	 sKf44yOxP6qVmLXm/R7xpzSeLjZV0DgKxKkNXul4UyPMOc1KsYSsup1W1yRUBEZq3eeFy
	 zDqICaJzLFwKHHgUrS+fewoqJoHVoIoH0qntSq/eZYsLniBTrGs7qfdYLtW5U6JaEZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="JYlI5/E5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ7vcwZO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EBB60A2631
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8EBB60A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JYlI5/E5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJ7vcwZO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8nO2015400
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t/zW4V6HTSg5IV2ueNpFjKp6OCKNukFXOde5WHfpGC4=; b=JYlI5/E5KcH28KYc
	Ah3ohEAS8vG66U9qv/0wm+SAIA02ls2pSLhrZcBNG7IVCXHUYQ4KkfOY5XDsy8cz
	1ZziNnIQ7DxHBr5PNk2ZV2kmT1BETkOg6CjdJ9c+i8ZixFhfg/19T/pAGWnc7Nb5
	/ASnCFnMEjOBRXQICH5+nw9luDHQXgNiUH1oEzRZ/oh1lUDppheTEf/arrKWUOYo
	O/XW40nnzuKBX6+idBux6UHqeeD4mW3E7bMmL7CrhJa9hC7HTBrgV+kWToymDjSH
	l2hRd0doQufype7/dvFhCUcoGeOUILT0vtsVpJrm4M26JLRqx6rXYd+AYe02nf3F
	SWr5kQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abdbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f1f2fafeaso283760085a.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593235; x=1798198035; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/zW4V6HTSg5IV2ueNpFjKp6OCKNukFXOde5WHfpGC4=;
        b=QJ7vcwZOpv6EJ2EiR4/6LrRZIgPOH7WoipBW4X0cl6oNAVzW2G91yGOQNC7rZVgHWx
         g2eHgQL8hqU+Oq4E0SBwV63ijlNazSEqxkMLlCI3M3Yi2WbC9f2xU92eq0SY3frINQG1
         tux12X0YxdnWHZnNiJIa2YcVFS8QSOrCMs+ALNhCQdriCvQdtPmaSxgIpcIuAOr5sdOQ
         8RPuHmU46C7AQVJZAU8Q7FuwN9LFd/UzgV81C2t3lEgW5R/DFbYoQk2iMLOOxf16hBNU
         jGRofpAYn4PIgccRMGsXgpVEcOErSd+WWOE4saHKRSeCHPtzfi/cH9WvirdU9UzdQ6kh
         UdtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593235; x=1798198035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t/zW4V6HTSg5IV2ueNpFjKp6OCKNukFXOde5WHfpGC4=;
        b=ah2FNBPQ8ScFSuVIC58kVpNufKd9GGb6z6FdJpqpmsQQ+Qep3qq8uP5te7mEMyugl4
         ps/LGOmE2sPmB4WvrHA1FshJrpAVtJzetTWPLVIlPISOiVgIsqd1nNh05ZxgBkSjodSV
         VEKzyeoSgzFVHJRM/VI0Uj7uUDbO9/kCzpOhhDt9RGbyDB6TvpQXzQlflclK4dBKvs/P
         hwQlkufGsS0Cnf6Wl/zNkIvZ4qdi5/WpiC1X8cFEwIYuYGxpM2Q/glKszXYUd9P2P1KJ
         x03ZTlwYL6AziWHGU5XAH3jKPnSV7aLakPevwdv5Z1KwPkav0NlAMRYW8JbVB/XPyUZM
         1N+Q==
X-Gm-Message-State: AB4q+uGKgAbzTWJmKOdXWU+I9YnY6PrIgmrMOyloAFypwF0Q4Zyis7LV
	RAUlyKaq+IuVTQOpBG+XFNoM4fmphATGvUFohPFaltkL6F1WYxtY2k2SwhxZ11PDw95Pg4vcMG3
	7rxZZHOCPJngatbogu6+GkR4sdJiMMPC69vPDr4DE+viWfgWId/XuOEmpkD1SLvHQbg==
X-Gm-Gg: AZFdTZdW9QCbdJGwS9w+OzwmVznZ3exurR83hweTtDtlYVWdl86hmsIsLpPg4fUUv0n
	x8kCrXj8aXJy97t1LEbCXw49sN+hylGpboLY3sx+wJbu3CIAQVwtRkcG1S8fwB0/+iDWLSwCsiG
	WDOTcPqsI/BrCiLiT9ej108avNU/dTJE/MCbDGWhHfCJwNZnE/zfvybt5I6gMl5Ifvj6PSFjSGt
	rIXktfbqnwPOVfrHx4xVEO11x51gYC4F9ALRGgUowWJKeYNSh+RwWlQr8GkuU6Rg7CdQ5GNNZJf
	y1zxiv/aerTCyaSRRoEDre6wPJrMVeZ8j6OrqvWDGNc2gELPKR2JmfWDJrV0DIxfvlXqwSP6dKd
	PCP5X/IFD2hp2wZY+KXBesxyqLXoPTQn0lVUAuSMprDoeE1ZXr2jvNAIMSEqarxPKBXX+Q/BpSb
	4FR3QjDOmlAc/94dfQ0MUPpag386B54mUxIYkqhF6gtKeZoWJdi60w+hXSkyFAtxp4PckMKvCY
X-Received: by 2002:a05:620a:40c7:b0:94c:96de:9e54 with SMTP id af79cd13be357-9504d137047mr367873685a.21.1797593234990;
        Fri, 18 Dec 2026 03:27:14 -0800 (PST)
X-Received: by 2002:a05:620a:40c7:b0:94c:96de:9e54 with SMTP id af79cd13be357-9504d137047mr367869185a.21.1797593234314;
        Fri, 18 Dec 2026 03:27:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:48 +0200
Subject: [PATCH 07/11] media: iris: add SC7180 support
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
Message-Id: <20261218-iris-sc7180-v1-7-2600d5dd35b2@oss.qualcomm.com>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10811;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KGK9IP+5g8iR2wv/LDJjCZIN7vkId0XFX3AuOp85mJo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJRiBNXSLu3jJXwyP8lBNSdr5jJhmsI81aEJO+
 0fp4igJyM6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUYgQAKCRCLPIo+Aiko
 1bfYB/4iNzG4Y3USk8MEgm/XkN8/j4DjkBjb71ZixzwyRvZqQxuTBN7HTwoZfBDmZQH6StX0YRh
 yECKQ/o6IoKBj+V8otr/li9aDzOHDZz2YTF13nHCx7IS7YpbyDoFsF/gn3zSaMrW5lm4vsL0j3i
 GLZT4kK8VOfKuLMmlFab+20XnEK4NEOrHMR7LAqnLwUX08cu2H01RTrGX2PyzeyZ488lin9/DoJ
 HbKpiZtAO1MaiClW6cQ0DqhP+aN9xhQP7L01vsJKiOzhX8k3o7jAA0zwNAH3xVNM2TFo8nEWhwd
 9KP06dPV6ilYRAzGZqhQn3pJkmekYIWS70Z0dq7BVK2Q6Sr1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251893 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=oXMzh3RUaZBh-FnUk5oA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX+AhTs66lY92W
 uAakWgB45qqntA77XSXvMdpWaiYk96+jD604vUnr6wLIwPVbZ+r4RJYbl3p71iflkC9RUYIT0cZ
 oOLAN1MMVko7PjTss8/Pvbh2QHCmE3Q=
X-Proofpoint-GUID: s9D44GxaXX20sB2TfmBJ5j-fRJFkO4wH
X-Proofpoint-ORIG-GUID: s9D44GxaXX20sB2TfmBJ5j-fRJFkO4wH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX92tBVO/ebaK8
 O5ot//L3UBZpu3EbhyKhoazY0pXml1fYV/N+7/JdJAgjO6w4kWAJ4g0rrM/wT6y3VINnzKUJu1s
 wACXYjOMJ2Em0EMo81CqMVfdaXzNr2S39Qomaov+jN29AAJ57wkgkDGn5QuCatCR3ULr4hqNcRI
 jUHWyHlueAyUMh64F6W0rqV3GWFjfDjXmPqva32eRzKpWdTTBS+R4NTB5JpxLS6coDqQlW5RRPm
 stCPESObcTtxw4MvWEx5EZ+gMcLwQ2tGz4/NCHAv+0O/PT678Umh2MJ8+WYByCGYICaFNHkns7J
 AHXe8gxNBzKLCXvsJpJFsLJTYAWJxlWH8nnUgL6mPcGrXiEVSN8TI719Fh01CySiCA2FdHO0A0b
 Jdt/orA425N0bhJqFBanOMiYf3YZ2GbAa5FDl9CCRIPVJi5/nJLQ/zzuqfAA99U2x/TS2tiyWUv
 +o/EyXEq+5FOhV4PlbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

Handle SC7180 (and QCS615, which uses it as a fallback) in the Iris driver.
The firmware (qcom/venus-5.4/venus.mbn) speaks HFI 4xx: like on AR50_LITE
the internal buffer sizes are queried from the firmware and the work route
is not configured, while the encoder has the same capabilities as on
SM8250. Stop the Venus driver from probing these devices if Iris is
enabled.

Unlike the later cores, the AR50 firmware raises a system error on VP9
decoding sessions if the uncompressed plane constraints are set. Venus
doesn't set them on these cores either, so leave them out of the AR50
decoder configuration.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/Makefile          |   1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   |  54 +++++++++++
 .../platform/qcom/iris/iris_platform_common.h      |   2 +
 .../platform/qcom/iris/iris_platform_vpu_ar50.c    | 104 +++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_probe.c      |   4 +
 drivers/media/platform/qcom/venus/core.c           |   4 +-
 6 files changed, 167 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/Makefile b/drivers/media/platform/qcom/iris/Makefile
index 2533fd461eb6..cb699d79bb1f 100644
--- a/drivers/media/platform/qcom/iris/Makefile
+++ b/drivers/media/platform/qcom/iris/Makefile
@@ -14,6 +14,7 @@ qcom-iris-objs += iris_buffer.o \
              iris_hfi_queue.o \
              iris_platform_vpu2.o \
              iris_platform_vpu3x.o \
+             iris_platform_vpu_ar50.o \
              iris_platform_vpu_ar50lt.o \
              iris_power.o \
              iris_probe.o \
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 857507ec7c6f..681d04131b37 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -850,3 +850,57 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 	.enc_ip_int_buf_tbl = sm8250_enc_ip_int_buf_tbl,
 	.enc_ip_int_buf_tbl_size = ARRAY_SIZE(sm8250_enc_ip_int_buf_tbl),
 };
+
+static const u32 iris_hfi_gen1_ar50_vdec_input_config_param[] = {
+	HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE,
+	HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
+	HFI_PROPERTY_PARAM_BUFFER_COUNT_ACTUAL,
+	HFI_PROPERTY_PARAM_VDEC_MULTI_STREAM,
+	HFI_PROPERTY_PARAM_FRAME_SIZE,
+	HFI_PROPERTY_PARAM_BUFFER_SIZE_ACTUAL,
+	HFI_PROPERTY_PARAM_BUFFER_ALLOC_MODE,
+	HFI_PROPERTY_PARAM_VDEC_ENABLE_SUFFICIENT_SEQCHANGE_EVENT,
+};
+
+static const u32 iris_hfi_gen1_ar50_venc_input_config_param[] = {
+	HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE,
+	HFI_PROPERTY_CONFIG_FRAME_RATE,
+	HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_INFO,
+	HFI_PROPERTY_PARAM_FRAME_SIZE,
+	HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
+	HFI_PROPERTY_PARAM_BUFFER_COUNT_ACTUAL,
+	HFI_PROPERTY_PARAM_BUFFER_SIZE_ACTUAL,
+};
+
+static const u32 iris_hfi_gen1_ar50_dec_ip_int_buf_tbl[] = {
+	BUF_BIN,
+	BUF_SCRATCH_1,
+	BUF_SCRATCH_2,
+};
+
+const struct iris_firmware_data iris_hfi_gen1_ar50_data = {
+	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
+
+	.query_buffer_requirements = true,
+
+	.inst_fw_caps_dec = iris_inst_fw_cap_gen1_ar50lt_dec,
+	.inst_fw_caps_dec_size = ARRAY_SIZE(iris_inst_fw_cap_gen1_ar50lt_dec),
+	.inst_fw_caps_enc = inst_fw_cap_sm8250_enc,
+	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_sm8250_enc),
+
+	.dec_input_config_params_default =
+		iris_hfi_gen1_ar50_vdec_input_config_param,
+	.dec_input_config_params_default_size =
+		ARRAY_SIZE(iris_hfi_gen1_ar50_vdec_input_config_param),
+	.enc_input_config_params = iris_hfi_gen1_ar50_venc_input_config_param,
+	.enc_input_config_params_size =
+		ARRAY_SIZE(iris_hfi_gen1_ar50_venc_input_config_param),
+
+	.dec_ip_int_buf_tbl = iris_hfi_gen1_ar50_dec_ip_int_buf_tbl,
+	.dec_ip_int_buf_tbl_size = ARRAY_SIZE(iris_hfi_gen1_ar50_dec_ip_int_buf_tbl),
+	.dec_op_int_buf_tbl = sm8250_dec_op_int_buf_tbl,
+	.dec_op_int_buf_tbl_size = ARRAY_SIZE(sm8250_dec_op_int_buf_tbl),
+
+	.enc_ip_int_buf_tbl = sm8250_enc_ip_int_buf_tbl,
+	.enc_ip_int_buf_tbl_size = ARRAY_SIZE(sm8250_enc_ip_int_buf_tbl),
+};
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index cddab9a9c375..2c3f42db9ed3 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -55,6 +55,7 @@ enum pipe_type {
 };
 
 extern const struct iris_firmware_data iris_hfi_gen1_data;
+extern const struct iris_firmware_data iris_hfi_gen1_ar50_data;
 extern const struct iris_firmware_data iris_hfi_gen1_ar50lt_data;
 extern const struct iris_firmware_data iris_hfi_gen2_data;
 extern const struct iris_firmware_data iris_hfi_milos_data;
@@ -65,6 +66,7 @@ extern const struct platform_inst_slice_caps iris_ar50lt_slice_caps;
 extern const struct iris_platform_data milos_data;
 extern const struct iris_platform_data qcm2290_data;
 extern const struct iris_platform_data qcs8300_data;
+extern const struct iris_platform_data sc7180_data;
 extern const struct iris_platform_data sc7280_data;
 extern const struct iris_platform_data sm8250_data;
 extern const struct iris_platform_data sm8550_data;
diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50.c b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50.c
new file mode 100644
index 000000000000..58deb4a8b32e
--- /dev/null
+++ b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50.c
@@ -0,0 +1,104 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "iris_core.h"
+#include "iris_ctrls.h"
+#include "iris_hfi_gen1.h"
+#include "iris_hfi_gen1_defines.h"
+#include "iris_platform_common.h"
+#include "iris_vpu_buffer.h"
+#include "iris_vpu_common.h"
+
+#define WRAPPER_INTR_STATUS_A2HWD_BMSK	BIT(4)
+
+static const struct iris_firmware_desc iris_venus_5_4_desc = {
+	.firmware_data = &iris_hfi_gen1_ar50_data,
+	.get_vpu_buffer_size = iris_vpu_ar50lt_gen1_buf_size,
+	.fwname = "qcom/venus-5.4/venus.mbn",
+};
+
+static const u32 iris_fmts_ar50_dec[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
+	V4L2_PIX_FMT_VP9,
+};
+
+static const char * const iris_pmdomain_table_ar50[] = { "venus", "vcodec0" };
+
+static const struct platform_clk_data iris_clk_table_ar50[] = {
+	{IRIS_CTRL_CLK,   "core"         },
+	{IRIS_AHB_CLK,    "iface"        },
+	{IRIS_AXI_CLK,    "bus"          },
+	{IRIS_HW_CLK,     "vcodec0_core" },
+	{IRIS_HW_AHB_CLK, "vcodec0_bus"  },
+};
+
+static const char * const iris_opp_clk_table_ar50[] = {
+	"vcodec0_core",
+	NULL,
+};
+
+static const struct bw_info sc7180_bw_table_dec[] = {
+	{ ((4096 * 2160) / 256) * 30, 1386000 },
+	{ ((1920 * 1080) / 256) * 60,  865000 },
+	{ ((1920 * 1080) / 256) * 30,  530000 },
+};
+
+static const struct icc_info sc7180_icc_table[] = {
+	{ "cpu-cfg",    1000, 1000    },
+	{ "video-mem",  1000, 1875000 },
+};
+
+static const char * const sc7180_opp_pd_table[] = { "cx" };
+
+static const struct tz_cp_config sc7180_tz_cp_config[] = {
+	{
+		.cp_start = 0,
+		.cp_size = 0x70800000,
+		.cp_nonpixel_start = 0x01000000,
+		.cp_nonpixel_size = 0x24800000,
+	},
+};
+
+static struct platform_inst_caps sc7180_inst_caps = {
+	.min_frame_width = 96,
+	.max_frame_width = 4096,
+	.min_frame_height = 96,
+	.max_frame_height = 4096,
+	.max_mbpf = (4096 * 2304) / 256,
+	.mb_cycles_vsp = 10,
+	.mb_cycles_vpp = 200,
+	.max_frame_rate = 120,
+	.max_operating_rate = 120,
+};
+
+const struct iris_platform_data sc7180_data = {
+	.firmware_desc_gen1 = &iris_venus_5_4_desc,
+	.vpu_ops = &iris_vpu_ar50_ops,
+	.icc_tbl = sc7180_icc_table,
+	.icc_tbl_size = ARRAY_SIZE(sc7180_icc_table),
+	.bw_tbl_dec = sc7180_bw_table_dec,
+	.bw_tbl_dec_size = ARRAY_SIZE(sc7180_bw_table_dec),
+	.pmdomain_tbl = iris_pmdomain_table_ar50,
+	.pmdomain_tbl_size = ARRAY_SIZE(iris_pmdomain_table_ar50),
+	.opp_pd_tbl = sc7180_opp_pd_table,
+	.opp_pd_tbl_size = ARRAY_SIZE(sc7180_opp_pd_table),
+	.clk_tbl = iris_clk_table_ar50,
+	.clk_tbl_size = ARRAY_SIZE(iris_clk_table_ar50),
+	.opp_clk_tbl = iris_opp_clk_table_ar50,
+	/* Upper bound of DMA address range */
+	.dma_mask = 0xe0000000 - 1,
+	.inst_iris_fmts = iris_fmts_ar50_dec,
+	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_ar50_dec),
+	.inst_caps = &sc7180_inst_caps,
+	.tz_cp_config_data = sc7180_tz_cp_config,
+	.tz_cp_config_data_size = ARRAY_SIZE(sc7180_tz_cp_config),
+	.num_vpp_pipe = 1,
+	.wd_intr_mask = WRAPPER_INTR_STATUS_A2HWD_BMSK,
+	.icc_ib_multiplier = 1,
+	.max_session_count = 16,
+	.max_core_mbpf = ((4096 * 2176) / 256) * 2,
+	.max_core_mbps = ((4096 * 2176) / 256) * 30 + ((1920 * 1088) / 256) * 30,
+};
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 343e44c6b9c4..0ac61f7deca8 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -430,6 +430,10 @@ static const struct of_device_id iris_dt_match[] = {
 		.compatible = "qcom,qcs8300-iris",
 		.data = &qcs8300_data,
 	},
+	{
+		.compatible = "qcom,sc7180-venus",
+		.data = &sc7180_data,
+	},
 	{
 		.compatible = "qcom,sc7280-venus",
 		.data = &sc7280_data,
diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ffd77236e367..fac5d75d5801 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -1004,6 +1004,7 @@ static const struct venus_resources sdm845_res_v2 = {
 	.enc_nodename = "video-core1",
 };
 
+#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
 static const struct freq_tbl sc7180_freq_table[] = {
 	{  0, 500000000 },
 	{  0, 434000000 },
@@ -1055,7 +1056,6 @@ static const struct venus_resources sc7180_res = {
 	.enc_nodename = "video-encoder",
 };
 
-#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
 static const struct freq_tbl sm8250_freq_table[] = {
 	{ 0, 444000000 },
 	{ 0, 366000000 },
@@ -1237,8 +1237,8 @@ static const struct of_device_id venus_dt_match[] = {
 	{ .compatible = "qcom,msm8998-venus", .data = &msm8998_res, },
 #if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
 	{ .compatible = "qcom,qcm2290-venus", .data = &qcm2290_res, },
-#endif
 	{ .compatible = "qcom,sc7180-venus", .data = &sc7180_res, },
+#endif
 	{ .compatible = "qcom,sdm660-venus", .data = &sdm660_res, },
 	{ .compatible = "qcom,sdm845-venus", .data = &sdm845_res, },
 	{ .compatible = "qcom,sdm845-venus-v2", .data = &sdm845_res_v2, },

-- 
2.47.3

