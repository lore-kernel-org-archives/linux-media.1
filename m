Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035818;
	b=rm80TYYZ3nPGtONWP3Ls/zrq9qD3MYGcvGL74DFdmwBn/Y69L8PCJsnxCcstG2rz1JWj
	 hgQxUb9BWqeNAVyKquUhhqL3P1zBEhQ5sf/Xg3FYmXw5nH3H/aDWJqTaKXXXFlh7mgOks
	 G64mgjHRPMD5vSlo2776XHa3RlIvevIICNDeDfhRBIMtUn+hfR89KSnhPy9dfLJlIRMbA
	 +LB6jHLun1v1q9UGol2K6AKlPp5Fbdm1kGNMZ8heAjthKDe7MTFrCkqY1p9VEjgTvZowy
	 0YFm9GnfSqOPo7Kw180Jcn8b/R2s3TMVCr53E4YLoRGsguqR2D3tdEkeTC+87Ikd/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
	b=kDk3AEXsfcqPrrWmb90YogM8aIbJGtYP9RU+T1VtUOZ7B5a7jr1GBKAsaYGMCcG4gn5j
	 1Cx2XmHUEzld/RuP9kzbnWUszxQIoO/h1rS1mh1TmZdlBkeGXb3MyPsVAMFIgLZpvfkuo
	 ALVwoXbzPc7wkORO2Kpq3gDd6QkwTEXEzSX7/wuuj9xaO+qM9dWGbz1cdAq5dipc1mTDb
	 xYNKWGw3YaI35eyLw8yZ9DH2qNTaqdkHZDqiw+cPOx2GqIhazhU0sKqaKQqF66kN8NI8k
	 v/rH6Xt34G4L/dVELWWAYdi8KB6qXAFS8foBMDzoY3i11N75poYY6ZBvjhs/YOb8HbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKEPtWzg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0R0uHRE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB747606A6A6
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB747606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKEPtWzg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0R0uHRE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UvS72375820
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bI6ykgyTSlb
	UtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=; b=FKEPtWzgRLC5NHTFtdHKFzjiA/y
	mLBx3KOVjHaDi7GbwsCatM+f6dB1I9sae3PWOtbqUZG2TxM5kCnGjwToV5KIGkGg
	mBaKp6Yfkr0I8SWoq/bZrQSN5vxn+HzgpPKuZBKX2wC/tSE7dvmxwtxzLwQyt7Y1
	Zug/TmKrLz6iiinE7MabFlXeDW3mXQUSFEgPM62mefNhAxujHXoqCjNMElih5RbJ
	K4Ar8XwfD0WKF5wXhbQdVMvXTDVjMf5rXtmpSlWe5p5FsvKZqGq/Kp8q1B2NA6h4
	0iB8WVsIYYy+u8qdlOVvh1yE2LEK7xdGU0d0IoKGDb8/kzmw0s0goWMvDDQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rbyu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:16 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55bb7f70b06so163702361cf.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 02:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035816; x=1796640616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
        b=j0R0uHRE6XPziYLjtkHNUKKoz8SYOAQE8GtUmuOGBHWcJNFwmqoMDUx8TXyzgsgO3i
         tw3SMnrY6SUgPfqc8duAcP0wihV55QTcrFaEsy6nJGRdZPEupolU5c/ronI5z1H4S7+h
         UorLJjhJo4C4C1ggmWT4qvVrnp4riJ527OguUDGrPh0WXuvg2H9PVD3PaA1NQyYjP+zH
         n/b9uxNw6DMT7o+3B4rfjh6bmlm+O5LA5pukYF38BuxvN8HHiPC/e+iw+jevqVpvNhEc
         l10vAhfoO/TxVFgFMKJsvHSz811JKSFfY0eiHKqKdRAw1KCb10RtUtDus4Jr70J7FRee
         /4xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035816; x=1796640616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
        b=VGx6PkzikvoE9lsE1IpxH+knFln8uG908fgZ4iO/wyTi/iRhqadcp5iSHj0oSQPXLp
         yyA9/aMseK6ghf/W/za34tpxepVUvr3jmjHoi+KeYH0NgBTns61+YOaaQ3hNViKAeZVf
         yzR4c/Z6iMu4JX1J74YLUHwcV1M0NxRyrmNv161nceEyXF/6rjuRYI7ozQhBz4g11Vse
         Lsh73gsO87tbBxrwmFcTI2K/7nW6FzT6ydtCmwA33LXMo5yvnW0TqOnPttL9CegF6SAo
         h0jvM3D187s1kCiM6QekVkGDu1dVjk8xCufcwmgl5gW5/IGmmyyGueqMKquf2F7PwaZy
         OV1w==
X-Forwarded-Encrypted: i=1; AL+hErGZzSOyVW3s9Osn6wf2kXpYM8FQ0mL/vlQMP0Y/9oRPEq2GXKT/z5purFMIMZ0j459nQh2o3X+KcoXPbQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ckAenBFgUpDARuFDL073Mtu+5HhjrxYb3h6e0vc8GDBa8nqYz
	GrwPeB7apuX5F4GVa744rlaquO3fJ8ifM1d6LHJ6UDjA3HNcPOeIsjxP0k/1o9t4qjNBI2ng0gU
	VmG/gHtx7BXuIvcgUMXWHFGyLO0z3dd/T6UoUqiCJO/MsjQy1S1c87Y5UCZ5qJXdcag==
X-Gm-Gg: AZFdTZex2gHnukrpauu7/dUxxqUuJFx/9rGgiKC5/xUsw6q2/Ly79Erw7UwJ02RfIZL
	qPzaRTQZ/LqYnXnsSavino6n2YmS/4aknKL6/3p5H9/7v+N53Lgdjo+ZAxphxJbdELIBF+zzckq
	5J6PTHNxAgOkgVx03ME/h7XiZEPSCQTwg+B1PF8gcrMmLDVK/0ZbosPGtU68nUZXpiy2tWZaZ2i
	NwTrbavBtjkT+Tto61YUCYibrgj23dPGwnr+6EBAWm3U9mM8g9/Mb63SmvIcZDR7ek9GP/b7Svu
	O0UDhtWeqRzv001jIpPDGWDFpfrbwXOs0G2PF/5HUJREgFzqPS6co5m1GymBgCUXouOqe5lwdEh
	r4aV8DE1FXrhd80Sk1i6hClxL/BLifH5P4P5wjU/GL+v9+PdftbbAOBhbtmnLkrrry9gCBTWGxw
	==
X-Received: by 2002:a05:622a:420b:b0:536:6c22:e340 with SMTP id d75a77b69052e-55d6fcfd016mr618860081cf.23.1796035816219;
        Mon, 30 Nov 2026 02:50:16 -0800 (PST)
X-Received: by 2002:a05:622a:420b:b0:536:6c22:e340 with SMTP id d75a77b69052e-55d6fcfd016mr618859801cf.23.1796035815821;
        Mon, 30 Nov 2026 02:50:15 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:15 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:53 +0200
Message-Id: <20261130104955.1288089-9-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: UC7br6QRX3YdXmqzgQdbFVDrPKWInR_l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX70o4n9+T04Qe
 3p9iLH8HHMFb4+BeSHNKry2rEztI6hknx1T5oUDLLTB1yhfjxyPqVWOL1gIV9Eir9FPy0CCqhYA
 za+/W0eljI26J4FF6kJu6J1ZHmWADaY=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d54e8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ZJnJxNgLRSob-3d0ZNgA:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX0tVzux7YfxPT
 ur7JFzCNxn3jFCS754N8iFvojGXVAmun6dSlaqUV3nZ9q97v9BeuGQyiDNZR4PLwS0mzh510/T/
 dDCwfRwGNtJEy0mlyvR/vo55QiM38jTpb6+aBdc8yYyUhyiaVqdaGfx7/iGBzujvu4ZUIRhiJZI
 3BjvyW96YShLSc5MH9GFsrQQk+dtFwM6Zx2t8oVFCuCC4ciY9Uf37HmLsz+n8BDU3IfLGGh8gYP
 SeCt32woyovfJOvLTUjnjK9ysQQls/TbaIRW1T7fJpsA2L2ATK2KqyNjEqTsBOyoU4km4Ja63GC
 veV7dtMNz1Ls0WALu0CBwNp8jBcrjCfc7nsdXyH7vcrGpJZkml/7Vlu0i5+efV98lfHa07ZQyQt
 7xg7rSfJhF7fZrbAzuRJulDIkvL8zpcg6ank+0I/sXwtlz/h/QT0/Q/moTYTXsyQXGkld23wrT4
 S7yOIBfyRpANdtLxhyw==
X-Proofpoint-ORIG-GUID: UC7br6QRX3YdXmqzgQdbFVDrPKWInR_l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..798aaa39eb33 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,55 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		camnoc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-cam-icc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "camnoc_axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 0 &config_noc SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI_CH0 0>,
+					<&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI_CH0 0>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+			};
+		};
+
 		cci0: cci@ac4f000 {
 			compatible = "qcom,sm8250-cci", "qcom,msm8996-cci";
 			#address-cells = <1>;
-- 
2.25.1

