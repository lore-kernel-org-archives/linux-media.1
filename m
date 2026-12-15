Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329258;
	b=YIZCJn/OTH+HrnmYXQwW44NYRIV0dlD8oEGjuqgivMPdXu5cXmDU1tQZP7KluYMEGzyP
	 zRir1TmwbkEzl7Jymr2NSnmGTrUnF9W7g+kR6fCJXs+1sJK7ETwUZw+Ntf85rRR+sdJmZ
	 jajUmZa83zpWzAOOgXfdni3VIr7jqJ7dkw8Q2u3TQFErD7/mPUP7FCrJo5N8S6/5DHGBE
	 Vso+r17iCnHXCXkT1NrT2/VTL/oHnB5EzfQQBLwf0C9sMGlQhIcxtiH0FYtLN8C73U6An
	 +8shYef1lWAwBCRSkGKcxsWhKi5TTKvlsf4tTxUspeBnwRp+hBEH52243dATF9mA5yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4xmIhRpQ3ry//8BNPAlm9UzJQk779gp0PxIIFCYLt6M=;
	b=PKXlIYe6Da5hg7ZrHm4OxZGAjoxjb9Ebh7pnqMxeuoSviY/QD2xlcKRPaAW8kYmsPakh
	 3RgTYavfU/JTk3C3XFyqZsN55DL8TMMRPRXPDKlviHUJgtpr+8VOgauWyNU71NqDUOxYz
	 kUvYijFKtCVXxB38fK2ixGZAKbzmyY9AcF7SUyph3TPATOln0KQR3qi2CDy8l793WKcpM
	 UFcblvBCrcDI1XYrE5TgjisXDsptkLcEgHOOfAvJMnfrM9TaGmZTwv3dLXwkvO82xgzIt
	 8m+S9IApLk9yN3j1eKDrNXQDsk0bP1geav4PRXApNrwFMnWkwcReqmBsyIP98+3kH7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=djnohWTR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WyY8UMZu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6EE606A31F
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=djnohWTR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WyY8UMZu
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8n1EL2170125
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4xmIhRpQ3ry//8BNPAlm9UzJQk779gp0PxIIFCYLt6M=; b=djnohWTRqvLdWccm
	Fv+PIhjoZ43ZDcb2JnZ67TXmelBpQqmSvnuOvjjU6B1+rxDUXQXz+Y4wm7qtUbHj
	HDwmGQQWo4V0lenCtm/Y+2IoEMuVD2pDqvNHElV0LfaSrCQbLA5rDz2JoPscSHne
	3zr/oJEZjdi8JxJpEa7IZyfwtOPCVa6tI41r1Q3Gf/kaMwOe6Jf0GsoloQ9BcugZ
	kt/r8mK6GQs8s6hDmecr11lAcvhCMXUnUmsokhf/p8b6yPn4a7kGnCszouMielJI
	4ft/fZ7AaBz7qUU4kliEXpXR6THLCgGmCb7lfzmFMlSjL5MuD8AlokB+Km4t2YaS
	huF8PA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9qtf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:36 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd972129so10175196d6.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329256; x=1797934056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xmIhRpQ3ry//8BNPAlm9UzJQk779gp0PxIIFCYLt6M=;
        b=WyY8UMZuHAAOhcxU5fT/GYW4TkptDXX+EM+QFfNTZuN+MK5xti6KOE725WYBis3Uoh
         VuO4IC9wmm5sj9D4AWJn6G90v7tr9dckwSanHIgOmsw5pX5qLH11+fSv0MwJ+ph7MWKt
         Q9uygTus6fb3iu3BESYEEYFOKE+JfWDTvjFAUmxFIqSzN897VrLV4CggenSyhZnai5SS
         tBSMCTOBkKYEXKAu5YM21wTZdeVKX67IV7BYfm/7ieEdNd7OV8t+g0QrTVJElwXFnvjh
         pXj7teQXtNAZbJxU+Otkt48Inop0aRXdsCAWtWiqedSmiYNTBIGoVxiiMVzkhDiodn5J
         frlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329256; x=1797934056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xmIhRpQ3ry//8BNPAlm9UzJQk779gp0PxIIFCYLt6M=;
        b=2cSnIi68N7z8wFmatM4AYLKS6mmEHWct3iCfPDU9qCgTYlFBAjrj0CPWHv9PgIHdnf
         7TF0PMeu0WhWa/LsQ4ol5Sla9fpXyrfpMAdg7/ViBU7XA3c8atgRKljWG9uUNP1Lwfln
         azKL8MRCYUUAtYP++ReAfQTcDqXqLexC6HKelEw6+wFnVu2dJfzHfn277syF/ZGfk5mH
         VasRdwisb0wQMKTiWqpvz/xP2RBWP7JXwpTCV1hSQ3c3PySwh6AT+tkAIjZwXZzBO4MC
         o23mF7Y3Yo5U+TLbVNDSasE62a10skpAmPWG890GC/Sj+w3VTgLZ0Wdfxiyak4EBlOK3
         I6TA==
X-Gm-Message-State: AB4q+uF332i6eH6f43yrAgQWpmCl8o1je3F7GoyKkqD7ikzJKbwGU7Mk
	fSuksAcxOmQEcTBC7jVowexdPpd1SSLIvFSvkHbVE5QFImcjX1KOgp//51LF56skn7A1NlLRa8M
	RF67i6lmt3vAdC5LKhEIeEnVG4lDmqUJpAeno3WsfzMw9RKju9+Qyf7MhrY2DBV40cQ==
X-Gm-Gg: AZFdTZeZt2FPEamED5am07KYL5tLL0UdmvOg8/DeZvb2LP40WCmGXI5y8So70RYqJ0i
	qg3sfj9iXfsEzllxDI1xo+M+v+J0vWmnEw4DYwYKifgGA6JY3POnVeIhCix9qGELTAH0Gk6Lx2Q
	fn7uBAVKM5qG++A2Rsvv3La1ix1ulHqqf8x/qGF+VAEQ42fipX3Ob1IGVL26iKnVP1BQDU4LrGp
	zMLask48puUKdTnJCaBxoSBQPIqngImuR4yyKctJN4Wgr5bKacAlJtWVs0DyAHQwmgmlq4egWlr
	Qk1dgmzmBmfiGIrR3ZztOBNaN1CXOMylQ/06jTWEeM+YsR2hjIbRZVw3KdaKY2FjZoPjrYkEpuc
	hYyhIiFUVuJ9F6UNAj/gbNRUO2p+xpbvwi0NWyZFtXj9nIPzcAFmcLvuY/C2YHHLTVfzxDtwo4Z
	44gP6hCOLATRgttxSr62Y5bUkDQfTz1BncZZTRf2PeF1QzuiRpXrZfQnQ=
X-Received: by 2002:a05:6214:3a8a:b0:921:2840:9ff5 with SMTP id 6a1803df08f44-92423b3fcf0mr25973446d6.9.1797329255419;
        Tue, 15 Dec 2026 02:07:35 -0800 (PST)
X-Received: by 2002:a05:6214:3a8a:b0:921:2840:9ff5 with SMTP id 6a1803df08f44-92423b3fcf0mr25973136d6.9.1797329254762;
        Tue, 15 Dec 2026 02:07:34 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d6111sm7282006d6.7.2026.12.15.02.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:34 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:06:53 +0800
Subject: [PATCH v2 5/5] arm64: dts: qcom: nord: Add CAMSS node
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
Message-Id: <20261215-nord-v2-5-eba48ff9413d@oss.qualcomm.com>
References: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
In-Reply-To: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329219; l=7548;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=2LQyXVXgz5pavB4K2OlPHV2Eqis9lA6v7LSoBlbb8bE=;
 b=Fv9dzFRTg2Q6/HjCyV1MhczAJYW6Jeb2nsHpHou2VcxsYzK6igEftexfeMgUliglqnhAct6dP
 nv2PqJaCl0eD9dSH+4MBth2e1m/4i32yA75vzowEaVWwh+ZHBNoc3kb
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXyQK/r1Q0IfkW
 e2zJ7Ku5QMrJ/anYTAz6wpxxlmCfTvvQq5uz/vEucV7uUbwLQDebHxN4557DYB2RNnpxe2GLqqB
 ClhKwaPjk7M1xTGhRWvpqmTGUyBNsBs=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b211168 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=kkLlAChnYlIXSh4V868A:9 a=Ko_uHqB6ZBNgDQer:21
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: XrSCe6PBShlXhUq-HETuOUoNwR-SAeE4
X-Proofpoint-GUID: XrSCe6PBShlXhUq-HETuOUoNwR-SAeE4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX7Q7w3SrBPJGd
 XgCWwLokDtJNj7g0K0eflo8jW+0j1hzJSKGS7cTHUUM/lCBckjSjMMyfBzYN3yE+A4CXMusSaWk
 70tYYqDWjlky4lB7TZo0UORnV1icTE44ovbPoI11s6svpO3EQrWWO77twDENa5Aq/tTtAshTudE
 Aql++eEgr2w5+mUgRri38TA18HUsL6WxnYXZviWfZjcCWoKXTlKVxSm7EPAYKvdaZRcr4ZLvsvs
 l8QxAc7JMKNLrXSuqfE4KY9AND1wAED1gXAvWLW5yldmktjxdNha0aHt+uiyQheNFktzbo8OyvK
 PMCYlKJUFncj46KNZ3r/zGQ3Kg2rQIJRbADU8blllQsyfhz4WDPoLuD0t+zo5n0vMMagrPuwoJ1
 dlHZUGA6aEAoeTUGT9F7htLs1lZKkAwQt39NxACZYgFjosuiliMg7ONPei4SvEM73AXaqMtR7iy
 onxQgYT1q2Ysj4j47Hg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040

Add the CAMSS node for the Nord SoC.

The camera subsystem contains:
- 3 x TPG
- 3 x CSID and 10 x CSID Lite
- 3 x VFE and 10 x VFE Lite

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi |  63 ++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 146 ++++++++++++++++++++++++++++
 2 files changed, 209 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde670a6aac2e5dc3af2127f9dfcff8..cc819564e7a29fc6be1a47cf1ddc9fc266aecc65 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -68,6 +68,69 @@ &bwmon_cluster2 {
 			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ACTIVE_ONLY>;
 };
 
+&camss {
+	clocks = <&camcc CAM_CC_CAMNOC_RT_AXI_CLK>,
+		 <&camcc CAM_CC_TOP_AHB_CLK>,
+		 <&camcc CAM_CC_TOP_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_TOP_IFE_0_CLK>,
+		 <&camcc CAM_CC_TOP_IFE_1_CLK>,
+		 <&camcc CAM_CC_TOP_IFE_2_CLK>,
+		 <&camcc CAM_CC_TOP_IFE_LITE_CLK>,
+		 <&camcc CAM_CC_CSID_CLK>,
+		 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
+		 <&nwgcc NW_GCC_CAMERA_HF_AXI_CLK>,
+		 <&camcc CAM_CC_TPG_CSIPHY_RX_CLK>,
+		 <&camcc CAM_CC_IFE_0_MAIN_CLK>,
+		 <&camcc CAM_CC_IFE_0_MAIN_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_1_MAIN_CLK>,
+		 <&camcc CAM_CC_IFE_1_MAIN_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_2_MAIN_CLK>,
+		 <&camcc CAM_CC_IFE_2_MAIN_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CSID_CLK>,
+		 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>;
+	clock-names = "camnoc_rt_axi",
+		      "cpas_ahb",
+		      "cpas_fast_ahb",
+		      "cpas_vfe0",
+		      "cpas_vfe1",
+		      "cpas_vfe2",
+		      "cpas_vfe_lite",
+		      "csid",
+		      "csiphy_rx",
+		      "gcc_axi_hf",
+		      "tpg_csiphy_rx",
+		      "vfe0",
+		      "vfe0_fast_ahb",
+		      "vfe1",
+		      "vfe1_fast_ahb",
+		      "vfe2",
+		      "vfe2_fast_ahb",
+		      "vfe_lite",
+		      "vfe_lite_ahb",
+		      "vfe_lite_cphy_rx",
+		      "vfe_lite_csid",
+		      "qdss_debug_xo";
+
+	interconnects = <&hscnoc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+			 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+			<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "ahb",
+			     "hf_mnoc";
+
+	power-domains = <&camcc CAM_CC_IFE_0_GDSC>,
+			<&camcc CAM_CC_IFE_1_GDSC>,
+			<&camcc CAM_CC_IFE_2_GDSC>,
+			<&camcc CAM_CC_TITAN_TOP_GDSC>;
+	power-domain-names = "ife0",
+			     "ife1",
+			     "ife2",
+			     "top";
+};
+
 &crypto {
 	interconnects = <&aggre1_noc_tile MASTER_CRYPTO_CORE0 QCOM_ICC_TAG_ALWAYS
 			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc49610a4525be5a9f3f367ef6ed1bffe..a96db90b2aedef2291088c50bf8d8ed381205b15 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2439,6 +2439,152 @@ pcie_smmu: iommu@9980000 {
 			#iommu-cells = <1>;
 		};
 
+		camss: isp@9b32000 {
+			compatible = "qcom,nord-camss";
+
+			reg = <0x0 0x09b32000 0x0 0x5800>,
+			      <0x0 0x09b38800 0x0 0x5800>,
+			      <0x0 0x09b3f000 0x0 0x5800>,
+			      <0x0 0x09c32000 0x0 0x2000>,
+			      <0x0 0x09c37000 0x0 0x2000>,
+			      <0x0 0x09c3c000 0x0 0x2000>,
+			      <0x0 0x09c41000 0x0 0x2000>,
+			      <0x0 0x09c46000 0x0 0x2000>,
+			      <0x0 0x09c4b000 0x0 0x2000>,
+			      <0x0 0x09c50000 0x0 0x2000>,
+			      <0x0 0x09c55000 0x0 0x2000>,
+			      <0x0 0x09c5a000 0x0 0x2000>,
+			      <0x0 0x09c5f000 0x0 0x2000>,
+			      <0x0 0x09a92000 0x0 0x400>,
+			      <0x0 0x09a93000 0x0 0x400>,
+			      <0x0 0x09a94000 0x0 0x400>,
+			      <0x0 0x09ab1000 0x0 0x1c000>,
+			      <0x0 0x09ad1000 0x0 0x1c000>,
+			      <0x0 0x09af1000 0x0 0x1c000>,
+			      <0x0 0x09c34000 0x0 0x2000>,
+			      <0x0 0x09c39000 0x0 0x2000>,
+			      <0x0 0x09c3e000 0x0 0x2000>,
+			      <0x0 0x09c43000 0x0 0x2000>,
+			      <0x0 0x09c48000 0x0 0x2000>,
+			      <0x0 0x09c4d000 0x0 0x2000>,
+			      <0x0 0x09c52000 0x0 0x2000>,
+			      <0x0 0x09c57000 0x0 0x2000>,
+			      <0x0 0x09c5c000 0x0 0x2000>,
+			      <0x0 0x09c61000 0x0 0x2000>;
+			reg-names = "csid0",
+				    "csid1",
+				    "csid2",
+				    "csid_lite0",
+				    "csid_lite1",
+				    "csid_lite2",
+				    "csid_lite3",
+				    "csid_lite4",
+				    "csid_lite5",
+				    "csid_lite6",
+				    "csid_lite7",
+				    "csid_lite8",
+				    "csid_lite9",
+				    "tpg0",
+				    "tpg1",
+				    "tpg2",
+				    "vfe0",
+				    "vfe1",
+				    "vfe2",
+				    "vfe_lite0",
+				    "vfe_lite1",
+				    "vfe_lite2",
+				    "vfe_lite3",
+				    "vfe_lite4",
+				    "vfe_lite5",
+				    "vfe_lite6",
+				    "vfe_lite7",
+				    "vfe_lite8",
+				    "vfe_lite9";
+
+			interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 19 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 17 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 15 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 13 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 11 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 9 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 7 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 5 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 22 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 21 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 20 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 18 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 16 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 14 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 12 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 10 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 8 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 6 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 795 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "csid0",
+					  "csid1",
+					  "csid2",
+					  "csid_lite0",
+					  "csid_lite1",
+					  "csid_lite2",
+					  "csid_lite3",
+					  "csid_lite4",
+					  "csid_lite5",
+					  "csid_lite6",
+					  "csid_lite7",
+					  "csid_lite8",
+					  "csid_lite9",
+					  "vfe0",
+					  "vfe1",
+					  "vfe2",
+					  "vfe_lite0",
+					  "vfe_lite1",
+					  "vfe_lite2",
+					  "vfe_lite3",
+					  "vfe_lite4",
+					  "vfe_lite5",
+					  "vfe_lite6",
+					  "vfe_lite7",
+					  "vfe_lite8",
+					  "vfe_lite9";
+
+			iommus = <&apps_smmu_2 0x1401 0x20>,
+				 <&apps_smmu_2 0x1460 0x00>;
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				camss_csiphy0_in_port: port@0 {
+					reg = <0>;
+				};
+
+				camss_csiphy1_in_port: port@1 {
+					reg = <1>;
+				};
+
+				camss_csiphy2_in_port: port@2 {
+					reg = <2>;
+				};
+
+				camss_csiphy3_in_port: port@3 {
+					reg = <3>;
+				};
+
+				camss_csiphy4_in_port: port@4 {
+					reg = <4>;
+				};
+			};
+		};
+
 		pdc: interrupt-controller@b220000 {
 			compatible = "qcom,nord-pdc",
 				     "qcom,pdc";

-- 
2.34.1

