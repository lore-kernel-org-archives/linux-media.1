Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533436;
	b=YGjGul6ahyb52gZQXNJ+F+firKiUkljdKprJTmerOC6ZuId0pdi0F1Zf/sMfF98rWZef
	 bFUiEPl6rEkE5oc7Dm0VBPRZmp0vdEh3X+gBJvT0gKKB+GsyUWq8/QZf9L/9b+hKSu8yL
	 O+gYis8ykMyBIdYUh5MEb6YYnOp0f0GmFqspDSMuvqYmzceZ0K1bN5jWiuWfouoqOFKJo
	 VCeGq8fW8106GX6GhfVL3ktB5Y1zsOGADiUvNon1AtkIWYpdVlkDUrlZVK1IS00l0pKSU
	 YxoIccLK7ubcHu7/dyt0LH/G+WIt6/XCL9ELXiz2gLBnkRbROVBMOCht/8N5QeLEBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
	b=f2nf+wwNE+2XWMEXD5vJCID2PcUjXUbeh1lrSZM4G5Sl+c4v8pw3/g0Y3p002hofhOfg
	 zMf88O9q6D2xBVoYokj6glgV4xg7NkVT11FmnZHgyymBlLUGF5fRlYbTzFm6G7iYDxi5L
	 tHhxggygfRdwzdYXFKaGhIRcfK1OxFFdKmYxaodCUaioERXWmwXGnsljJ7AMd0jzBtxgv
	 9XO+peaMK5UQYebwXxXJQo9rpZEcqZXePVaGJr12AD0T/RISzZ8TrtWbVU2dqrGfN4acr
	 wZdT5Mt5LQuSpbPpxv3Mui4H0aYigrMGHteavFalxbHoI3kYJM+SvCORdubM0N5WO/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HcgkGKtW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg99nWFL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7575D606C973
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7575D606C973
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HcgkGKtW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg99nWFL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8hdd3156165
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=XZQ/pFlOoz4
	1H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=; b=HcgkGKtWNdasPH9eaVnZAEvvkjI
	aI50B1DJvkVFcRU6E/D193mQaNfvUmneFWJzRdaKeBbr0iZUHpWlcnx0ek+ViPSy
	FCYmmK8V7nmG01eGWijgCG/+WELcAYfwLhAx1y1hPtvfAK2zXbzOxk7OAGDN7oEM
	qyVX2HzWbAYTVkCzDtMqLvV3ksW8R8vIGiUVKNDSsw0DGUeTB+I3HgxIjT2FpYCE
	ksnUWAqI2NEpY8gXhwVJpplPMT4SdeBXYNiKBA3lttC9u8bI1MmgtwQdwFtRHV+S
	/ZHCG5kBrGlHZWw9cXzc0a72vZs46NwWYc6pPmVg9lgP8J0dteoyxImS05Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cm83c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:35 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f52b177bb7so14524475ad.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533435; x=1798138235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
        b=hg99nWFLX5gBq17kJt4YeWYwcMg792IFb+r2cGCNh7vNVosyfJoBNlKunFP5Z3mEAu
         nuT3hyfJQ/XbL6Rk+fvxXeVTK+DVW3hQ3UNWhLJlHmRpI/2t+nQ5S82TyYL22yZI2lcQ
         GcDj7bcP+UMGkcKZUaiM5V4g+9PKJfOVVDGnlKeudt/wIqaCIUrFXoA2mGug5MM5pRqa
         xjwXS47ZpojqvyuMXYfCL5VY6Ad986WG1Dh12lW6o7IlMKM93oYvCEGB6JzL3TGpJ52E
         vP7LDC7xvzTscACVJX4ltkzOgOFNt0/5i10/0P+pq9wuYbiWVc+OcMtPHLB36NBdyX31
         yeQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533435; x=1798138235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
        b=n5BaLfS4KyH7qEMO2/qbN1Leqkk/UtqIUgAAYRDeWMxhug7KWo0QU/JKpLxbG4nrvG
         j5GUfNOWMrSNvXRfRe86BwezbHu7UCzHibmqFqKJjh8lpgPlDJaRsRxILpUT+oyD3YzQ
         i8VmGjKHkY1zr3SQRb6hlO2N+JzS5Thk5i63igNPHyY5a2jP5uScVDbGfTmkxsRTQIHr
         vsrf5cSMU/UInVSLHsqDt7SciIcBUKfZvvcbKlzai6+JHfxcvPN8vsYBMeEc7xHo5ZIP
         jAWNOiG7e+xW/IdHxbdkvfAZB3k6evXhBXWLWXfHxNp+iNxJOIMebXH4KY6HOzTzo4Xg
         lHqg==
X-Forwarded-Encrypted: i=1; AL+hErHqjegHPHiZLVMuBTmOOhAuanpbX6RWJZG8GNomyH5geDJa3oKaYuxteLQmFhXTiACtUlAFfA/jluPWaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNCChHi5z1NnPx4RZmgFfTlFVnFWLfqD/OBtGg8VDnYkhj94hw
	hHph4Xt7/S7PSHyaW4ATMdQlBZLvTK++altdu5hhZfksTHbr0uiINGpkyXcrK7VwmEp5CW6fm0T
	ZL9gTmanlA6u4DI7Pt1Q/AyXgBLfJbfqlBrbveNXfJU+lLEz3cwdtatiOJFHavOiAFw==
X-Gm-Gg: AZFdTZf+NbXItIDMiI0f1PlF+S+Zlg7RverwVpU6h+kCDbIgqVk2/qBuT5XxujZztBj
	UqvRPeK4vR7/CkdU/2ObilyBnXafkvxTnn9Ut1pi2Mj6AvEKnPqQXCEXIOTQnjqFAG9yl6XnFJe
	qeegS28Hv3qHAAIeNz33pZ7LI3urYHTeCxcW7/ef4NGd9SrMGA3mH22fVk4YPphtqj6xohgSWRN
	zBQhW7SP7y6OD4rADSxB1PKE4sIOumLNrg1KtOR87KW8hFGe/OKlv8kbgWfzouvfiuPsMjQ0ED1
	4hQSwFkvuWDRfAyq+GvIqX00xv2WiKSLPNvkyjXncO+iqCgninKZ2lpR50kChYcg63XCy8AEKTD
	LNN5YKYRsowvK2bczTeUSd2fm5I8ppmCvtz2QBN4HLxrZDWvuZrcPMC93G5QMYhdEvQGfZHP8JP
	n8N/nHmBWj/MMa
X-Received: by 2002:a17:902:e80b:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f548b62363mr26953875ad.18.1797533435142;
        Thu, 17 Dec 2026 10:50:35 -0800 (PST)
X-Received: by 2002:a17:902:e80b:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f548b62363mr26953595ad.18.1797533434665;
        Thu, 17 Dec 2026 10:50:34 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:34 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:23 +0530
Message-ID: <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfX5owIaur1fAOF
 UZnokcS1HI8M8eizFWNMWIFmsxYYbap2tS9pqElf06dZvFdvK6YHWiMSN5fCowk21OIpjTRvece
 kji+2kE/hbSwzO0KYX/mzAAFDLWuEJo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfX17xZcJPouyIm
 bvtR17DiQJbczhjJbI2fae5XeCj/h20uFikz/INrQE0pA8eWFj7Gho9Kbay/1E51QbcS6hQVfyw
 mVZarlyP+/AnExBzjYfNOedi2XsZGwh5CcHX/ahuAONPQLlPjMBRa5pSwxBOwKzXrhUryyiXEGF
 ZbYffeLq7s4zw2IUQEA2ObYSSeh6mMjYqSTvfMWT7X8x3WSMFtfO7Vb/EeR10YFYO9NfmoJsOD5
 d+JxKMLsjB8Bhmbw+NjsgjPonWUblRHlL4s+hT0+OOyVPBjImda6G0Iv9fyZurY5KpCMIMk6+OS
 g9l59HBgJa9bjZd8CVijC+mtJR+QFpKyKEF8NmL/4uEGMp4nUwxdkqDiTT9Y0QPOT1RKbqCHcEA
 9ugyUi7MeqHu2Bloq6KTdAE3PPjQCn5WM+0TeWFzWeVj74zeyZWb9V2SpD1ENt+ukKLOGVSb9/q
 l6jwwv5ldXcxND1ih9Q==
X-Proofpoint-ORIG-GUID: Ex11U-kjM4XZyQN8DjgA55c9bgmLhCZU
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b242efb cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=XTR4Y7c5WuGyXsA2Id4A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: Ex11U-kjM4XZyQN8DjgA55c9bgmLhCZU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170075

Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..7f15774f05c8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
 	};
 };
 
+&av1e {
+	firmware-name = "qcom/vpu/qcav1e8480.mbn";
+
+	status = "okay";
+};
+
 &i2c9 {
 	clock-frequency = <400000>;
 
-- 
2.43.0

