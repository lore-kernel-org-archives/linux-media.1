Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954522;
	b=33gmIIUYeTbv6y4ZWpiEnRBrwXzCjrMTRBYY0ABDO88p1aLbYD/u8E5JgnPUDAQEK5Ns
	 IBDf8KKmKoML/iuwoPoc6l1Q3/iJaf8GOO9Krjkpv2xhi5uhQMBgQdnwUsVM7E3aRMzfH
	 fRp76lzvdgXW91EoKzoJDHnBN5kHGcFVQpdYw1xh2Q5xhv7mWwrgqvwxs//MCTQPgZTzs
	 JrsuEew7fx9uQCJ7frCSu5ckVBymswrkFQdg7FOKdk9S53rMFt3ogEa275vlMQmgrb4Ey
	 CrM48eUefRBz8IVxOfhQ6AR+939aoRMyP1b08IRUpJy5ogljHXx3cMsnbd3KT7ehccQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
	b=keAO79AA41AVDaWXFiM1ZwydrD6yr3Z+k4o84CPiGZd31CGUR4fhKHAHkKlMO4NB5XDc
	 JpLum1VEH475UgvNl+c4/la23DvL+ba3brmwEmVwe9UVcVY2Seny0EnqW4zSGzVf7o0YW
	 Pubv4Cr0TxLVBtGigoxXdWAOUam6YHbzDzTmJv8r1rsflfnb8KN5c377StwHnuLeCJ4AO
	 mOMG+l7ahat5Jp/3vxVpXfb2jNEy+dZQkDU9t7Uu+DR6IV087Jv+j/G76bdGLUaDhA2pH
	 Q3H15Cp3ba+8HQDyYc4clI7htSGVmdKwM8AsAMpBlMjKEoWoMFFoCBV7H1WZ6SPw7bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KqMuYxOv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOWo1ROv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E77606A69A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E77606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KqMuYxOv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOWo1ROv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELi4Z4014993
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=; b=KqMuYxOvW3gxvwYp
	4ZYWukSnTJzrBbTZT3qI+BdE40dSx/zPlCcO40yWJY33KUlXlQTNCkVQop2iAyTs
	HQmNNZiY5WGwH4ablrvUB9E+7Xf+SdvV6b50YGrJ5RYEQgsAYKEuG5WhqPBcYXvc
	NI+yE0W2BwVtOAIUSb2HFy06OXxKf0y1fBBNlzou8bWSpJW3+mcDtKpPdUIPqprN
	pAULd/BIrLWm9RpYggd7p00uJuofozYkNy7kpMZFo8MEHxJxcoI8SCkSMZhBO/zJ
	SJ9mVS2BSJ3GgrfqOCUBQtXzEXlvUL/bpyjX1Gw3ELgVy2c29NARQfgfgN51W7yt
	iz52HQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww14dr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953c4593a2dso164507285a.0
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 07:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954519; x=1798559319; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
        b=GOWo1ROvPfB/NrJ6x7uCQiC8ysrs1/KUy081CTyNnEMSVkaj/z2Pie+SaA6UmPIxzt
         nJW+wE33ioLtOaTZEN2ZIy8GN89HSiMiFGCQf2ls2c9bocPCFOaKQfBCQ2Zdd1GrGdss
         kUWTBiCjVpq/4t2Dxp33TGvwhv1cVTAeHbr6bCa/kvBEexs4YhqcMG21iU8WbKiF+wxP
         5+9fIW4m3ORlJy5Is6afhSyv8yx+8LH3pVVqQgZXbSvCxd2JKi1pHyOIjMnToJtZwYYr
         gRseLlM1rnEheVnzZb/jjI/bZEEgU7Bp6b7KIsuFqw/sPJmO4eyBWHRpUcIecFBU6GTg
         0cpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954519; x=1798559319;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
        b=NSb9gKfST8Izlaykz9kP/tKnL6IpH1bZbZS9oTF4wB5o4tvj+kIy6tqn9YPAcVQH9T
         7LDnUoR/HYzvmdDr1qLyEzSxRitrQoi97vEP4XyV94D3E+8zRQBFdtVrUqoQTu/iXozD
         s9thIp3gewiWl1BIqIkDCvzpLG5AGix//WL8UQuFx5IL49UcU+xnJVrlNwhxy1ejEbTX
         lqHFt8841J5W8AWnwzMTciFMobpAi40UNAuaAxpXaH+yUtolW9ccjha9oSxqy4zhDF31
         runI5RIjzagW3n+UVx//Ejf8htMSxoFk86ciIAlMZyyEUCl/oI9osV2VsE/O7qrpwOyX
         KslA==
X-Gm-Message-State: AB4q+uHdYZiIxdquTvoAkR8HEvZeA5A1Y2ggl2UC6Fl5/rURx/TbtBK2
	Pnz8nW0evU4cuRpA+6P1wmBHMQNoFy/GoAdFfkGz5qfvqBm4Lv5x+RQYXumle4rbs28uMCxyNB5
	37nfwPr1815JuHnKvLfYASZGIKcvA5YmvNzfw0UXAeJaECHH52LUAU5DpWPGuGFxr/A==
X-Gm-Gg: AZFdTZc5db5LaCnvQQwUgWkSWkva1auXZhtto0FOdlcLH/A8LuStvTZI/GJr+xPf+jZ
	+CR8zqV31UWh2BIoSqBE0FvEGIKWKzefyJSGQuNr+cS6pzCx0zO+uljV+ej1DtAaJFnYCyk8RGR
	y8VpwCoY6ufRZw76+ZSq8UW1oGeAYpU1Zv/IsFeWlEfqyAgng7hYZ5cKPDnkz3pyibgDQpRfpct
	ZW5Qrz9nz6a62ZeZ5Rq+lC47TnxoLaXInbLWfE0lDxiIxpQNnT9jOcl/inacyVN9gLreepe/MT/
	8k79hLxn1hmg8X3VpN1pDdvpQRTfK8fISKv2zm+lYN4cjjDSagetV1nsU0asllLt0sDOpgDwjiO
	SgHtDsPRotCOucIZIiFK6zWBEfZ8n1A9Gegy8CBPOgPoMk4WnVy7gXYVkn8m5V5SAUAJfETiPbS
	llgfZ+wZ+VwdT6LZEHrvQPd0Tmwg1UJUgo6F8NlGTv15Vuzy7OtbS6BnZGLm/vlm/xX3aIBnURr
	d5S76ZM4kHCGA==
X-Received: by 2002:a05:620a:a8c1:20b0:94a:b576:ee1e with SMTP id af79cd13be357-9562c6cc0bbmr287063685a.67.1797954518920;
        Tue, 22 Dec 2026 07:48:38 -0800 (PST)
X-Received: by 2002:a05:620a:a8c1:20b0:94a:b576:ee1e with SMTP id af79cd13be357-9562c6cc0bbmr287058885a.67.1797954518354;
        Tue, 22 Dec 2026 07:48:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:37 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:28 +0100
Subject: [PATCH v15 8/8] arm64: defconfig: Enable Qualcomm CAMSS OPE driver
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
Message-Id: <20261222-camss-isp-ope-v15-8-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a9bd7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=MWvNLhr-pL88feDBzY0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: FpRBMdKWfPkSlFnI0Hf3SD3wfFq2VvYB
X-Proofpoint-ORIG-GUID: FpRBMdKWfPkSlFnI0Hf3SD3wfFq2VvYB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX6tsCpVF66O3i
 SKjthFbMCmCrE3Bo78M7Zbv3/qeDU30GzCBm9tPgo8TQT0rVRxp8LYZz7TJPrdgdlIQd9q3fP9p
 F6MfXXcjyT/TZN377ljgnTHB8oBwk6o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX1P/Y9JHkzxeZ
 8xKNuwV/fNou90MRULr1U88ev0MqTiw1QJfcxq1HcYBqiy389bEDXDjT+BasjWEG3se7BYpnBxS
 tuYmG/PRqUKzky52hPV8AUilJiQNUee43UWri8QSJdEJWnGsM+siJGqIfmbvLEtbinvMSIb3Ab/
 W/u0pvD+Ec9lBVuKt0Hmn9qHM0eyuA/6QQ7DBGwa7UE37zu9J9euZigajVk39d4veIpfa+i6A60
 /CLOHL4XSE37K9s03nPKqN+qHjWDS7z/caVnbZoCdUKR23MjjhfAClhk3fXBt2HKQjdtb2pNw4G
 JZzl1dL388O3PW37Pl2F8B0gsS+/94n/ompLd/9lNp32k8/qh7KhmmUxapktsrWxTKMQ8ZkH8nA
 c4A+P86PAxFms2ajnAg/ECKt1KGQ/G0cvZHzB9g5cjWdMt6UxvOZ1lLLvXmck3kpEJRFxUzhwEg
 hdiXc8V1PlIfPncqGtw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Add CONFIG_VIDEO_QCOM_CAMSS_OPE=m to enable the Qualcomm Offline Processing
Engine (OPE) driver, an image processing block available on Qualcomm Agatti
and Shikra based platforms such as the Arduino UNO Q.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Link: https://github.com/jwrdegoede/libcamera/tree/master
Link: https://github.com/loicpoulain/camss-isp-m2m-test
Link: https://github.com/jwrdegoede/libcamera/commits/camss_pipeline_v2.1/
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..270895231544 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -948,6 +948,7 @@ CONFIG_VIDEO_IMX8_ISI=m
 CONFIG_VIDEO_IMX8_ISI_M2M=y
 CONFIG_VIDEO_IMX8_JPEG=m
 CONFIG_VIDEO_QCOM_CAMSS=m
+CONFIG_VIDEO_QCOM_CAMSS_OPE=m
 CONFIG_VIDEO_QCOM_IRIS=m
 CONFIG_VIDEO_QCOM_VENUS=m
 CONFIG_VIDEO_RCAR_CSI2=m

-- 
2.53.0

