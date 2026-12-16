Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462959;
	b=TdeGUl0NjoCl3D86n5+bGm1YX+hLQzYt/V1hs4HV2EUhES8Nv+FJw4unY6jlxPA+lqH2
	 YeImygEs6AmW18dXn3ANqWOcUEw0QWQmPmIwghQmV5OxM3+IvHZuOT+f93QQg0c+FSbT1
	 86U99wKsF0hTaU3X9IFuXL+8xPQa7D+v/TbZCHW5doPPJZVoeH7ocNfENgutgtBCppSXZ
	 X5sThk52cna+LhCkcYFTEoZ9Z7a0xVKC9xGd9LvgY8f3zhbxZz/W97d41kHbglGqpj4mG
	 aj1cFrIkw8ITVkAje+7JbnZOTjX7PVfuSSd8/6K77Xs74bsEnBr2NAQ6+byBNLWc1oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
	b=werJdpt4GLn2ozznfyFr1fZGNH1ZrVFuy4nR43OH+JzKFGSUwxBKSakg+XOl74r02G1m
	 VCmfdqdxM4zTRQYd5VV2hdSMrhkxvzzk9UhTuNlkclNOlPWVImJF15J0aHfrxF4s+8Jce
	 JcieWZF/VxXmxbxwY4bXg6wuQcEpmvpa+1ZDB4fwz2DGtdFPtFmyRib524FnI+bN0utRa
	 isjHqMTIeTMbuUcEUpJNUmha4polaInu/JGcnjOfQDd41T5hAfEltD/3GX8fOLMeC57AR
	 8+YiCmUJXzfh3A7OgZ54mnkq0hIgnZQbd/maIH7gY1dHjMfSr3sh9hlDGvCoQ3mWMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ESgxzdn6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUxr3pH+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B7D60A5BDA
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B7D60A5BDA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ESgxzdn6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUxr3pH+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6YUd1242306
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=; b=ESgxzdn6ebRWaasp
	iZDbNJxzLIl439KxhfYgZXFW2UXU23d8Ktt9XEhOUC9HWaycZ+cMeKGeoCYpd6z+
	Xl3lXViNRd2CcZppNe1u4qaEUrkocBea35wtR/GHF09PCue6lkEP9kxV+0acW3RL
	qR8L0Xmt1vtORX+SpX8QNRztrii9D950zG8twTfBOzE0E+jGLVBCGIUF8/81mK4W
	fQRK18uNZGqfjA4iY9VCQYkULCu1V28Fl0zybuY5ImiItSsdID4Zxl0rIvMssEHX
	fqRh4zvYwyDL6vRaiBXRnOVOuHv6WxshBlzSlc1c/5LyY+V9GncvcyE3Yb9j40lY
	DzOwHg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsty3r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so19462485a.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462957; x=1798067757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=XUxr3pH+anyF/mmBGf92XIyT3qQPkzTKCqKudMnsVTb56zIbT3SYqIhwj2x9KHV4hA
         zsknONXiUxIevCTyogyLce2fCKOIwjOwid521OagEh34rEYmgilovYIbJX5dntM+1ZUF
         Q7oeOtRoZWaeTEZtRLSI3t6MaHLKwS26zrYBhfgYIbCDVfPOitDeW//MaZGPSY5JK4lV
         8OiZLvetzZDHLjhpGO8Z5ByZEzwOmP8S6SD3S/IaVW9thM+nKoI0a656NVvnIOQQPXm6
         E3PV68nibyad4Kuke/Cx2dq634wsNtwOkk3p30JTKoU+lu3YtyOoh4vG0+kn4QL5BzHP
         g4RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462957; x=1798067757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=EwbVsct/wZujkYrRJhtzHCbMcGxKv1HOJzRdkdoVbqFD+9cisfuEJkkRzkvF95YQRO
         Y/BjBvhNwN/ZyJRBA/xb1SJgD2DyOUoeqVOtb0Gar1iwUeDdDXJXnDCBDLQgrTmizUE5
         OGYseBVNluY0fxUnNfyIoL9HtmyuKTSXpNQUuwaZHLGGjpTXKSnWrsNS97yYliQLdB0o
         TeCPZ2xCn6Vy78VJ0fwzdnO4zc/Cmx+mV2h5oBqWrAyX0vkNFypXG+M09PMtXvH1TGFO
         rN+ayISFlK02Ct5OCi68NEz5WtuLjY6r0yn73K6wFPigsxIPePKVaKjmVHAjoShsb+vK
         GU+A==
X-Gm-Message-State: AB4q+uExDFtfVVzkahuuCYZiSwU5RacZ903E4H7dyZsBEFvVLF4FRny0
	7YVXjr13NwtNzfVjeu6yzgqwfNFPvVRYxsnEyPHB/RLHx41OSv4u6/1Joj/a5TwM5mAQzS/vbTR
	JpGMa1jSSIn1nkYKZtOUXvdtVdzlafTMXvb77HhwV8tx67vIKi6JMzYutZjw3l7fETw==
X-Gm-Gg: AZFdTZe1V4+0d/NYIttWZKD0oNY4V5ZZYmwKa8FHEluoHGf4GveLBLi3XykMG+98DZl
	0rvLJ31x7q/p/LhsdBqVYx3bWKocP+sPdx+fcAMIGyKmXVcrvSpTEUd77t6MicAug7by0IGD4mx
	knfLpAMd/fFxwNa+v1CmV+OVd0bIgJ06J5VbaQKVCjWN6jQxM0dy3HLPgOfn5I7Y8V5Ytq0xGCj
	ssbGYcUAnCuM3um0redSzL2B4l+NTIEYC61EWQd/WtLw3Z1KaocMDHWhqE8R83jasfHaikUvGBk
	a0qWtu70XHXN0WrUKJ+2XsNDGyxxnQqL09u18PyT1kWELq7pguyCr88ILrBMOj+NOfOov9HB9vK
	wLjOR/GjYK93gsIX9t4fxOF7FUTg7FTO9CKBLUFUy5ORecCLmilnaovSWqS93SEC1q6q6ddmFKZ
	6MVDthrW1dewsEDFH8o4chV1KvI7LBdIlGmPfhGLzvnmXJU264NDSxmsqWzm88gR8n/NPe3by8
X-Received: by 2002:a05:620a:540a:20b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94d80139e1dmr487925185a.31.1797462956740;
        Wed, 16 Dec 2026 15:15:56 -0800 (PST)
X-Received: by 2002:a05:620a:540a:20b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94d80139e1dmr487919185a.31.1797462956141;
        Wed, 16 Dec 2026 15:15:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:55 +0200
Subject: [PATCH 24/27] media: iris: don't reprogram codec power collapse on
 resume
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
Message-Id: <20261217-iris-gen1-fixes-v1-24-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1648;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3WDhpjh+Im0GSDkpL3yxeSkYiFwdH9sCWbXIsvFpv0w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxt0sZGlPu9paEJqrXe+nw6ahM6YIOhoVFpVj
 2iJoX84xGKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbdAAKCRCLPIo+Aiko
 1WFWCACAuOwfJZYwF4NtsKmzJykLnrEmY24OM3IChhK36mLclJG3ECpH/yWm/8fJA+gA70x+E+g
 o7X36K1IZdvAeWPDiFJ2vXOznwU9JZF5LBYvLCb9WEMJeKgx1LnLJelokwJwW1zYocXfWQCa8WY
 wP/ugr4bD4ccTtGn7cipLQqMdFeEBKoP3KpdsdbNPYAGGYYtwNq1wvvDcY84ukbx809NSXquDbN
 Ym8cwYSsWmJq1HR8Czig3Mczug8HJyNWpmyVot7J8TzphcWSTw4xl52LSN2y/5NgtL0bkAVHiUd
 MnuISvO8lcxpPcLxl+eP/Dih++7FVCEHjI/rmY6UgT8oml5n
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231bae cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=oj3awCtuIBH5lvURozoA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: EaIrA3BeFkMD7ClKnjIvfHC5vi80VJwx
X-Proofpoint-ORIG-GUID: EaIrA3BeFkMD7ClKnjIvfHC5vi80VJwx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXyJkvd2po9p/C
 bdeb2KbUlbAYMGofMLj9QPmbOyue87lezl/82VDDijaWdBEd04+1jE8YZk09rWq7G/XxrUkk1dy
 U+Awm+wjR4fvXf58sGLtN4zjN533sQEZyDsaHE1IGC3DX6PFhmzYYOrsSKwil3rCajXA0pdlYE7
 bztIXBf5Vj4waaGaYIaxr3JNerVswBiD4sjQnNj95ii9eNnBPXLZzTe48MIbwOSezdjKVzovvfW
 XzgdwjHMOU+b0Vgp+X+depKazl1Syk9vyUfa0uzphP4KxaSe4cGzGT0oQW0wF8NpgBwK7AK3knz
 sCd9RakS30fM2c+47hB8YDII5S2KNhqi8zl35XK5SW8pskq/HzabJQ3QrGfPOAH3hwNeq9NfePJ
 w4kC9GzXL0QyIbTY4YtGPMJ3mwSibWVJrCkDgIGRbBWhwjYDN+VLL4YOxosTD17dvbf2FoduKVv
 40zY78kqppSvxqMSLLQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX6CZaa27G6tFb
 vtOczHLkxvsOduxY3t+0AQo54iPL4DDunqX/EB3zdRhRmNFVvyRt9cgWrt41NFiBn1hX3si59j1
 fJpd0r6IiZxRknupursohROVvvNMD3I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Each resume sends HFI_PROPERTY_SYS_CODEC_POWER_PLANE_CTRL again, right
after the firmware boots back from power collapse, possibly with a
session still open. The property is already set at core init and
survives power collapse; neither the venus driver nor the downstream
driver sends it again on resume.

On QCM2290 the Gen1 firmware occasionally stops reading the command
queue during long decoding runs, and reprogramming the property on
resume is one of the differences from venus, which doesn't show the
stall on the same firmware. Stop doing it.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index 7ae38a2d1b94..0ae3d28c9a2a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -147,7 +147,6 @@ int iris_hfi_pm_suspend(struct iris_core *core)
 int iris_hfi_pm_resume(struct iris_core *core)
 {
 	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
-	const struct iris_hfi_sys_ops *ops = core->hfi_sys_ops;
 	int ret;
 
 	ret = iris_vpu_power_on(core);
@@ -169,10 +168,6 @@ int iris_hfi_pm_resume(struct iris_core *core)
 	if (vpu_ops->disable_arp)
 		vpu_ops->disable_arp(core);
 
-	ret = ops->sys_interframe_powercollapse(core);
-	if (ret)
-		goto err_suspend_hw;
-
 	return 0;
 
 err_suspend_hw:

-- 
2.47.3

