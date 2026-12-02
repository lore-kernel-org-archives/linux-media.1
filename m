Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205660;
	b=GAihvikkW0emJ9VOIQMyNnbJ4er0HKrx7vbYrdKW7TQjE1oVsDqgJbt3oFAbVtRRnkbn
	 OlMFNO5W/F4gkupWvDeWUEhOsNEM73GNEgVIKiRCwaD8e9HdCDLtQ64hEqE31hKZezTW/
	 2YyGZXPJv2D9qXSMYeIK7MXrfnlwzcF33z124oCZJfb7g5JRXxULEvedkCmilo9p4PfPJ
	 8NrgeaMHDfdO+27J2GefP8hbHRpMDq4oLeikA7wx2OHbc9Cajme2YsRobmB4AwMZy6qOl
	 N6bVG3UTbbGH+zF5jfYPc02kV4V2Ny0Q0jFuAUmc06KrV2faEvt3m0Vj8eGE3cMX+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205660;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
	b=eMnoSgybRIc6yU/XyAby1yKY8bJ4MYSOI1N3z+tbHaKJsFbCIVYfDX0X+t8hin83yTbh
	 42Y7WypTiRXPhWd6qsP9rddBlfek/DErfjmrJb8IY5IYGtUaC0j7LsocSTzgTw684weVd
	 sOEloLQYFIMgbF1y/ozsM/w/Hrw1iu8pxn1E3OOXaMD2XrlYmpjc6aIRiKHY2AAtJ2JBq
	 NQU5meM9V3pFirompy/bQsgfHQkR3gyDdc41n5nvsseItgT4I8H50lqyBd1pWvflomfrU
	 xcgPEVJp1zu63IZCJ/6W+691zFRfwTyLc9pWwF1KhhijQQKeTlviqfY2BzNMfOGpDnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AhTD+9FD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fXVQaR52;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C35606A329
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C35606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AhTD+9FD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fXVQaR52
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBH43684826
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=; b=AhTD+9FD7SjNvFln
	tsZ6jR3dokCloYNCqb1wy4OKdTfEL2Ptsc4poaBsGv4Fz4iM8b+oANZ2jP88/2wJ
	6IAuPPRCQBpV6idAZqOR2/XOcWTCuwfhvQmmCUTRvkJChcrAkjJb5uVipw6EpVw7
	GmwzLh4ikR2Np4HKSyhq3gH+PqHB4g/xReEmMIKyIIq69bPP71X2bCbG6g5pzU7U
	T0CpmYPBRO5sTfjjvKkBfV0WjnjOQNukP+51X004XyCW7B8YoTN4nlwLmTvTf2f0
	8JNdj6EerH59Ac0cLxt3o+qLiAihaYKl6tHLNUWpN2bmsfTBYbJnf+hD+CHDVXV9
	P57qAQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b09c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:00:59 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-544019b1831so233439331cf.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205658; x=1796810458; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=fXVQaR52FnXqh/jGfQX3jLO1iE01soBx/XuyJtasDZpC8SdWfzruku800gjOpRrgLG
         mKEjdOuAW8UFwrcUGLnjXjN9uuIzJD2hMgd4zyfN36Q69hVXOddA4BQRlf9NdD8WqwVS
         adSn4jjf1lcW1LsO6jttL+/MmsaXGVBoHuy0Cxyg4N3pozgmuPuSIKp1RjeEgfT6URMi
         FeovzHe8kH6jwgtksGfaiyXftOU84dz0VQYKMMWVU6RLzJ0iJ6FjWV/PtUhEyuwL/vUA
         eBj5yel9LElhIyWHpX2aqDY/iOC1/jtZC9Wngj7dHClEBzyhHHn7VB9aoDxhs4Oj5Eyf
         q7ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205658; x=1796810458;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=J5FZIUS9ryUXKgWNknYsrVTsICLVu4o9lrXSHKp78WNHJeo3rtf7IYpbaYCDVHrpMk
         frVURqTPu/yFPpeH/ravyWWv7oDoIfrdBreUKR1TOD/Ffj/viFyGZUeN/i+/HpopVTQL
         MdsPDhnKQckRQLVtJJNdqfVXmUhH46Wg/4UhM9tNzXjPW3tvtdWqgB+0cX7n04m8wbEU
         i784ll5ot7qL1cNJvwjIooej/S6KzogEQcAOjP8Rkowg7XPWdmh4IzY3ff9U6Yz/MGIv
         WNNhtMDDAk6LHIORLUCOFVRWwu/FnOs4ijAZGNhBuc5FJ/RCHf7mIaKfv1W3WNjBlsbf
         qz7w==
X-Forwarded-Encrypted: i=1; AL+hErEfHqZpbLwxYt8t3mcIXiCF3RPng9vWwROroRGs6evIKtYkFvDALZZPJVWUirf92Yim8jMnpqCZCRDxOA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/6iPlU2CRzxw7wfJjo4Cw21Ljv72AvVbqzRfLFY+mM2ocR661j
	LRbzws+9U0292uxSxMh7L7FomvXy+64IkWz2QVcoNCX262Ww915VSA12B6fhyZ4FRHcEEsV4Q5Y
	VsGStp+ER5F7lePV9Od0p3DxE5t7IxAQ82hmheVH6hC/plG8PWlQEqJt8ru5vnZdy1w==
X-Gm-Gg: AZFdTZdesFYSJ+cjwV9alN1ZKDPxb9c7pTbfn3Yn0863U+nFR9FZTMPWDJykMAm1+wI
	nx8xnVqq0JIAVVXj8E1sg9oaZg4qTsZlokZS3rV1Qd6m/ExBDgB+SyEn2uZBSyjdCnU6U+1Kj+C
	QOW/OKfCWxLKF5E/CTea6KliHZ8+I8RURY/VnDLkuYkio+Q8LS3q7SMS1sUSYPwDWxWZiHxtZ7z
	ozntVf7PU0CbQV8T/VnjE2EEMqMntpYH30H+UMSJE4KiDByY9nkFp1D6h17e6XNODSqLtAxlFH4
	9BwyUgQc0UC8RVJDmUrNupEctt7NFVkM993BpLFsNNfMKGUMiuZ0tQQFI1YQMks80FXunLNXmvV
	aFoknYH7+fD+cce+vhs8uKbZvW1Cz94h/h8hULkZhjBjMBRiEwAp9pPkqXqNwDMhvUCS22jEjvl
	LwCLYUfcqAVQBEdgZnCV+qYnBf+Tduk4aTU8cZXxvobA==
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698199981cf.76.1796205658282;
        Wed, 02 Dec 2026 02:00:58 -0800 (PST)
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698199231cf.76.1796205657636;
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:39 +0800
Subject: [PATCH v8 07/23] media: qcom: camss: Add PM clock definitions for
 SM8750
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-7-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1035;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=oA5Bz2G+ir7WnE5jUFAf06YCARFuUjSFArGC8yoDOeo=;
 b=P7JZbPpnoNmUv/pjAvfccpkop1EQYONzwMrRke8svz73JdcG6oGZjodsVRzVlHX/qA+LumCMt
 cG2m3ZKxaOIB6ZHpJupzxJ10qh3ZUhru/3HxSDsoXJPPTX/5lSosaCB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: c6T6zdWz_1oUxw74ErNPmNG9DslE8Q9x
X-Proofpoint-ORIG-GUID: c6T6zdWz_1oUxw74ErNPmNG9DslE8Q9x
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fec5b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=nHBY7SwiCRnozFZ71QIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX2wvMVzMuvlH6
 wG43pTfkx7Zb2J4EGMMjnmeUR6VG7pvDswmdCa2K1UzWEpuBlQmvd3VA84zwugwGRRKVCXG4BFR
 IbFbWlpMGTArwFZZS+s3vz0xi1VNc9UY1BFuABv0fpYO5xgJkRvcxSy1ed6L8Wmo9AFKyiguhXG
 QcF2UXDgxxWQ9/8tOgZAyY1PL0KgwyB7PaedPUlgWJHSEXdzs3CIVAh9H2vjouFgPThTK0MAGKG
 m0a+YILlKkOppJgwASqouBho+ktBw34SNKLHAYoXYoJSS20Z1rktGy9KktRIJWEK6lvuHhUGTR5
 7yqJrm0o7dNShC7ejAldkv5YCPGPkn1D70UXx1cBaweHhGBB2JvmsW9ECVVx/mT72D/6CiblPSj
 1p5TF01ZBfXCYM4EdEzLIa0VFZo2kssKNwZmWw00/1M8UqbfV87J8wcHKu7uvHvPsw0JsrI+32M
 mu3G6zboD0QSoTOUAXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXx/lwziXT3GLv
 mlG2BvS9YnR88jYOl1ILYmg+wtogClnV28X65pYXikXYAhphm9ni7cgYLIJPZBULAd7Iq0EproY
 PKeC7ywL9TXceq84pNMHuN5FgC2Y72c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Add cpas_fast_ahb, cpas_ahb and gcc_axi_hf to the PM clock list for
SM8750. The CAMSS core enables them through the shared PM clock helper
when the device is probed.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index b0a1ff5ec1f913a5af447855633e5dd46a39de9c..18a20a80e4261ed94ef0ca452e657dfbf50d3f5d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -6420,6 +6420,7 @@ static const struct camss_resources sm8650_resources = {
 static const struct camss_resources sm8750_resources = {
 	.version = CAMSS_8750,
 	.pd_name = "top",
+	.pm_clks = { "cpas_fast_ahb", "cpas_ahb", "gcc_axi_hf" },
 	.icc_res = icc_res_sm8750,
 	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
 	.csiphy_num = 6,

-- 
2.34.1

