Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533432;
	b=13H6iOnhu4G9jOvKCQanPngK9R6zSufQlrH4TZkheLbLkvZd0DVjWWIocFBxQboUX/O3
	 IzzZ6o6J4jWR675eLShgZqzliDOd49S1kAmr0JgWDLQb3tOMxenRcjlropCGSsB5wVQYl
	 glrT8LunnYbnZAtpFDy6CTTQDS2ks/rx2b7DuHgB2s9JbzSopd/7A9d4nwoqEiP6L0ay2
	 pybBREk6udd7OD3hpV8Kulr6HZ6PqkiA0K8Tj3o1N7gLyVF+M9X3CQSgGiSoBCezQmzbS
	 c3ePEthvNH6u7CwcgrGOv3GEtdR67bFPsLtsir9OhfaEM4h2/jsUH0x5vwIt4T+howg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s8WBHW5rLAEAkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=;
	b=tRtJbvwA4bPTySo4qhe5LEN7YiU7CsCXzJMpYXkvVKtq+xCOw/pKqWhUc7rxMO53EfMU
	 Ye1OI580HXg0EfQyQvQeC5ZDClQFXDqpm93JxYk5KnAVciQ2LQTuBKPwjQjSN5AL1SrJe
	 ZHV/5nRXYmCls1TuwY9JfY2WIoEQLJoNCHQwOVoA0AhOSQ+gMntzkvIn5fqakR9GbbgO5
	 b2tlpLWgtiB9pLFjSOmK0sKx32MZ7W9hQ/X2nQPr7Z3KsdcnjmLMEb3TemfXbSarz5M3f
	 zdZNdTC3GHUfX7SzVDNul43/ySE9YVrGdlDw/slUz2S7tMjNmxBIb8JmMb31ydgbD+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIKVM+mc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nuy3WLjT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1DE606C9B0
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1DE606C9B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIKVM+mc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nuy3WLjT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8aBc1801410
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=s8WBHW5rLAE
	AkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=; b=AIKVM+mcIGxDI7f3DnLn4ifGVd6
	iuZEFM0uQ1ZguuBqxzJUwZKfAPRH/rIAporDe410qAhCQCzgTMbc/lhuAChyR5xV
	HrLhznXJ0fB/+8PH7jJ7Et8d7IuuYKg3anRqNRxwFWF/MRo9Ak3woF7jVefqJkDT
	YoEWZBdaJCxuILRsS/yyc0WM6b/5dovpEVeUpjzHFE5TsxuyuCy98gHFChimrpZL
	QiA5syqN8XUFjRAKSYOcBzHJcDiiNu12IpVOzE1OSOvftTNziNT4Vyb3Jx+taatD
	WES2HPmZ4CqU5lQDSGWd6Ba9OfgySFxwGTcfEsCPAL0CY1wFn1EIAU+g+qA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90rxq2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:30 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso10263855ad.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533430; x=1798138230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s8WBHW5rLAEAkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=;
        b=Nuy3WLjTknYspxMPiUaMPXiQ+DVZv/aIYreG7GZN/DJVWApcEyUzaoN2aWWCYp3zfV
         X7TDfDJf60Nhu5rj5nMgfoany+ILoHJgcp2xAL7UN7IvD6by86kiiGQnJMxqaV2jZH+X
         1ak9S3XE5FQhE/GArl0UXRB8HpV7X2rJBYGoOfIq8AGp1eHcrUXwCqCq10FUZbObBDui
         BwMwuQj990XeD2THjC7G5luLfWPoRIsay12pU23CwS6fNOQxK4Qbuhz818QpekTibHri
         oXxsbiYkgR6OFuBtzxohgrEGMbMoTX5vNCeJw9sHpfvJbFuH0lFA9wtLF1IkacE9/EUf
         BInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533430; x=1798138230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s8WBHW5rLAEAkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=;
        b=xOrTur74e90u3ggoGoJPPmHZD13JlLFQRpDWz8HWgFLSapF9lrH1YFf2jokJqzgT2n
         ijWCdL2Ah4AyXSQHNLMagYWXVSBrZ8eukWSiTg4f/vk31g2dZV748GSZnELNLPmUiNgK
         /d5iEQJqF/RYQ2AGy6dmH3bP+xlke5CGmnPVhMx4L/+rCZN3lNVAcWf7TOTminBjyasS
         gIuGFOQVLOqX2PrXoNac+iEet09soo5fhhZrSf02WqAFs/vLjBBP3P7hS0CumdqbwtM3
         VIYGyqZVUZB2SvFZnfOXu5pqBAPMCYbSZ28RmlL+rduDrgbZqBFsIZqZNqtbEz7OQVji
         ayqw==
X-Forwarded-Encrypted: i=1; AL+hErGMC9sF1e7hm2/K9WFCRTTKtsHSrwIEKtiUEhAnyh+xN65azSg3t2fLCHBjvPrDpebREiBzSJeYufaWDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvq2achXOzMQQwk15cQwhEbdM3TB1xIsc4HpIjSucRGXIHXDm9
	bWkI1qOults5GnZHsX5RNtWZhUWaUrvHYP3mE6xFkx8cKqbvmI+Q4xoGqjkOPVM8UKNpacnvJHi
	KzKWBW9yqZ5nlc6YWeGB7xxGJ5lub3XUq3/zjLpBiQ6pZLt/RSI6DSicqTkSfnq0PSA==
X-Gm-Gg: AZFdTZfUWjwUF5xJwPAOsQ/abL6w2necg56nO+L9AfdTMesEbZ2qNlPGgSbu0faBJU3
	WiR99W4oLht/HAs2xLhzhuR1tzEoPxF8hnu4XN4hAdLD96nRO1DZwP7ieaLoYioRh1grAoEe2W/
	r7zp7KEX3x8WPp9cscAp2QFx4PNOPPeQX9GvxC3pzDAUTzaWsijMHFBRNy1Hslj0ctM+8XPFa/w
	Bqqnd7hBufXi7gNUZQRjW3faee33xxE2vpuoppHd+5bWRC5xZedel8MjInFx4SqwxrgGaH8ZxtF
	2jd+RcLmkTIaj6s6MT2mvFURYuK8L56d1rZ8MFBhV4/SBlAk2YSN6N99NnMUZrVZoeM80aipjJm
	iVuk9QkyK+Gyn3Pm71a4xBoWddaHZ9SOsX3c3Qo/vVN5GyvBqZ9YYc5AtCnh665hpaGxKH+em4O
	R9fXE7ubDPofFD
X-Received: by 2002:a17:903:238d:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f548dc0a33mr17072075ad.71.1797533430124;
        Thu, 17 Dec 2026 10:50:30 -0800 (PST)
X-Received: by 2002:a17:903:238d:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f548dc0a33mr17071975ad.71.1797533429672;
        Thu, 17 Dec 2026 10:50:29 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:29 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 34/36] arm64: dts: qcom: glymur: Add AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:22 +0530
Message-ID: <20261217184700.2460913-35-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: wtoysO_zJQhziw5L05ZWurtHeEBns2u-
X-Proofpoint-GUID: wtoysO_zJQhziw5L05ZWurtHeEBns2u-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXynY4d8npDnrs
 OETXMnv4ijXCCYj8WksgE8ztWZi11262S0KxR0b1NChRM0IBaJ1VVyna3wQbAwO5y72E5KbQep8
 upq+ecSydxmae63bAVY3af83O9DNbWUHfllaPlXAPqDhbZAnHYqCdWOmjLDBj5dYofngFx+m/0L
 bXPYC2nyZKdBk1vLnFQjeXhPUFVybwtYw2PHG2Myd2V7e5MM464Nbi05Dakqvjo3Uw2PWerx4O2
 6rsgkETqgJVXdMfKIwqlU7155ijmqpKTWMCqJtmAiw7EnfAHXfafMAaFxTy6niSsxOjUPUqmNyb
 r/x73GDwOStsPrDJsJG3FQIfzu2r28W1/xU7gNhSbsa3/kCmd5UwYFqZgMsrP6XdHHYvbTl/Njy
 K0izpfiKvff//EnqAfBYILxsWKiOUWb7iSDgSt2VABTKFBBYoGYtIPuOOL2k5Q1A4fi4kVmlwGK
 gNAJnQlZOxFhIyzGM7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX3ZJ9SQzocK5s
 kKkSxfy0eMIDAgzEUWZVDG2mIJjxp71dBrtgz51yyB7a41SdRuQP1UsS15iywfhgcUv+QXpB+ow
 LNt5Uz0cauhkBJdZfZqytXE8c7rCp3g=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b242ef6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=LBiv2gRunz1BCRsQhoIA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Add the AV1E hardware AV1 encoder node with its clocks, resets, power
domains, interconnects, OPP table and the firmware stream. It is
disabled; boards enable it with their signed firmware.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 93 ++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index da7548e6f1c5..c84f1a5a8a77 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -3,6 +3,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <dt-bindings/clock/qcom,glymur-av1ecc.h>
 #include <dt-bindings/clock/qcom,glymur-camcc.h>
 #include <dt-bindings/clock/qcom,glymur-dispcc.h>
 #include <dt-bindings/clock/qcom,glymur-evacc.h>
@@ -8146,6 +8147,98 @@ apps_smmu: iommu@15000000 {
 			dma-coherent;
 		};
 
+		av1e: video-codec@15200000 {
+			compatible = "qcom,glymur-av1e";
+			reg = <0x0 0x15200000 0x0 0xc200>,
+			      <0x0 0x15240000 0x0 0x4000>,
+			      <0x0 0x15300000 0x0 0x100000>;
+			reg-names = "top-noc",
+				    "ubwc-rd",
+				    "ps";
+
+			clocks = <&gcc GCC_AV1E_AXI_CLK>,
+				 <&gcc GCC_QMIP_AV1E_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_AXI_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_XO_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_GDSC_NOC_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_CORE_AXI_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_APB_CLK>;
+			clock-names = "axi",
+				      "qmip-ahb",
+				      "iface",
+				      "core",
+				      "core-axi",
+				      "noc-xo",
+				      "gdsc-noc-ahb",
+				      "noc-core-axi",
+				      "noc-ahb",
+				      "core-apb";
+
+			interconnects = <&hsc_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+					 &config_noc SLAVE_AV1_ENC_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+					<&mmss_noc MASTER_AV1_ENC QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cpu-cfg",
+					     "video-mem";
+
+			interrupts = <GIC_SPI 739 IRQ_TYPE_LEVEL_HIGH>;
+
+			iommus = <&apps_smmu 0x1880 0x0>;
+
+			memory-region = <&av1_encoder_mem>;
+
+			operating-points-v2 = <&av1e_opp_table>;
+
+			power-domains = <&av1ecc AV1E_CC_CORE_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>,
+					<&rpmhpd RPMHPD_MXC>;
+			power-domain-names = "core",
+					     "mmcx",
+					     "mxc";
+
+			resets = <&av1ecc AV1E_CC_AV1E_CORE_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_AXI_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_GDSC_NOC_AHB_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_CORE_AXI_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_XO_CLK_ARES>;
+			reset-names = "core",
+				      "core-axi",
+				      "gdsc-noc-ahb",
+				      "noc-core-axi",
+				      "noc-xo";
+
+			status = "disabled";
+
+			av1e_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000 300000000 300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>,
+							<&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000 400000000 400000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>,
+							<&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-600000000 {
+					opp-hz = /bits/ 64 <600000000 600000000 600000000>;
+					required-opps = <&rpmhpd_opp_turbo>,
+							<&rpmhpd_opp_turbo>;
+				};
+			};
+
+			video-firmware {
+				iommus = <&apps_smmu 0x1882 0x0>;
+			};
+		};
+
 		av1ecc: clock-controller@15220000 {
 			compatible = "qcom,glymur-av1ecc";
 			reg = <0x0 0x15220000 0x0 0x14000>;
-- 
2.43.0

