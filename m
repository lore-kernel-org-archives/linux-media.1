Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370843;
	b=Llr/Jkievd9c+obS0ld2wkk5/uEW+JZYsPLhEXpRFvckyrtfRsY6gmFpis6ESE+yRsz6
	 wQ0ksNknSe1jm6PRhNas14JjS5Bcv+n+/1CO/ViTSGmEmTdYgwJww4gBNi36N2Nult5uD
	 A8HQmN11Ia9dLicggBsp1MRtd8RZZD4d7HKbxGTv2ij8dGpwVNgj523hLtyokj4/mdoen
	 DbxMnQSZoCQzkZk/hY/BcJPyDzw7QFkkPt60vC2d32wGGYoFrct1mmXC9M7fCMdPOWEjE
	 EWan/HnWxFP8FLsqprF2D4aCyhA1+3BoCzXc/rwcUXO0+fe9p6nEf2+J/DDhU+Buh7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
	b=DzvGn8fVUaTyNSs4UPlhXi+HteYU6RXRXnsVL6hzCgQpRi0WeVYzOgXwERV5hvcrKc0T
	 FpWorejZfkqut9Ca6/12oZpammE2mwxAid/3YrIq9NapT2pd8HsH0LZUc/YYbomFPiNNF
	 BbUZ3y2aRXuCLepuQ14HmswuG4ybd3IgMH2hUNDkWTcdYZtLzU8yzQvrWObQC/9hk1iiC
	 rduflwbWbbboIV7Rv8QFkscMXipH3JowZNXvD1yksSCju7tsgIFH/qQN6HVf8ZdsVfAkm
	 Sqyr+uBbQQzCLlLsowDSixWUiR2rPlrzyrqMUs0r8FkqDtlSm3Hi2IIqiCG0R/u5v6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwxXB2df;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hy7tNo2M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD2A60A2612
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 07:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCD2A60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwxXB2df;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hy7tNo2M
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GINI232933
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 07:54:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Nqk1AK56p7W
	yvSp3guswzCwGFAIGdiseRsn0GuJ3gng=; b=PwxXB2dfeYFPSLWHZ3pTBe+myD8
	E71khtht6BJh8cIOeHZE7Lah5DfrOrtkX9caetxS307zMB54cp/+Rd3AxcryLPEb
	Usqz2V/Ncx7/R0B98/4qHonebiifwyEjLF/NsXW62mirLyiUdnjW5Vz0TPxp+OMC
	0Ep7YCWDdDHAa0nZ2YkjeLM7bi7pKTA6CXKR/PdGziYLzn7DdS1jsWr/It2QJ+v9
	gr3s/+TiWjOm6agO72VgwAqzLqPOX8IBvhbM0fM/WHPxNNqhJ/ndpFp7NQJGHnQj
	bIqgDkiX5pnTbm7gWh56GvtW/g/EXcnBku7sNYuX/+62fLnWb8UJX8vkMIA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0e6e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 07:54:02 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so465347241.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 23:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370841; x=1796975641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
        b=Hy7tNo2MWCike+2PIASvu/y+5jMMgxlj3tA2y3pUoA+SWNK5WbRFNtwN6CHEOSdfgl
         7y1A0kSE6ThjlmHVKk5UrjxIXVGeTwLcWjn0YHCnRpQPQ96R0ZyLXkVfsWEkEbZaNazy
         1j/mVDu3bnsJkFnMFbIhAg/UMSGCJwHN8j7lMQh590zn+FZRDpntTAomK45oPwxV4vBx
         XdJ/lt2IjQ9e6tBRGMNHJGnIs4JuJ6dqE1rXi7VP92mkj5gmvfvoMA6gbhSfIj470Xzc
         ErVD8uFNvwptLQqs/n/tHTLB5dJwn6/vdXR954L15gh2w4D7Nih7+jamhTZrbypJEHO1
         bsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370841; x=1796975641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
        b=i7rLvvgywdUUgzFsWeci0PcSDk0n5EmKxY4iBWLEVFGmiVF1JcSoRWwS8DXey9kshQ
         bI3a1dgraOlLTdf1ZuPbNaxv2Pm++dLGSn7QguK+8QuLbZXK+Rh2cHCci4WQAGaywiUI
         Z8xdXv+3Mf0Opon/HIILbgM/Aos2t9LLcyvSSRnrljRgw52WT/7aZfsKmJiUduIGdnw+
         9J3fBiC3OjHeNwIIvAirHj5Xhdrg9dCR7wVEg+lMl2mAqHro33zWa76qquulyOi1IVaI
         ZemG648l4Ltv+WrAI9sm+DaA7RD6NmoiO/CAifGxuVPW2PB9/+F1OhHJ8RuN5CEY2l+s
         f7eg==
X-Forwarded-Encrypted: i=1; AL+hErHRhuuUvsl9rvbhAUjB97eQzI9lntOOa80RdGcqonBzs1PZUFfk9LIhd7eX1bowuSvGiqKvzQLm41LEPA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9rm6Qwtf7EJMJb5a6b4eoE5ePh2zggDfmThuivlis6lMrN++8w
	XJthuh4KmfXgZOENpebqH6buHKUZPOUmLD0QeinWyepttRRFb4G4QwJbdP/CxNFqB3im4INAKKL
	ffsjsVkwx7JLfK/d8IovkRuymVEp1UBte2onZRWjo4z/MTlQsmfG3TRhOjUyz2UdvSg==
X-Gm-Gg: AZFdTZf/yOlDtmkoxu3NrFX0Z1Ch6LVu/5dM9k+j70vu0flu19Unjq2f3sitA1vYNE3
	7KwtzP1+J2gKuW/c7T254iIqEOryOBeDODE/AwrnMdDRcTR70bayiJuJaVlu9tIE10Zd3eem1+3
	GQAhd+YLCITMUHSmDNKt5YP1DvOfCq45wWwalP0Eyw03dgjIf30REeAZkT+fcA6lyadJW+zQqh2
	OLfMCZQjr+5zRw+gYd6Twk2DyPLvi2HtYFTN5hxmh/zvN56tKikFRXEK9M6oGNs/WaMo5ymMn3p
	oi8XymF4oK15CwjJZiALfWa2W+RFAlCljyWkyWC/wQhY8oRDIxLDMp315aAJ6FOSPx6AOI6Zi9X
	njbEz/mYTzPBX7O2XUFR5KB7AR+kwTpp8b+QxloB/k71iZfSra+w3qhmAE+4hzd0b2GafS5GY
X-Received: by 2002:a05:6102:1481:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7daec8184cfmr838514137.26.1796370841026;
        Thu, 03 Dec 2026 23:54:01 -0800 (PST)
X-Received: by 2002:a05:6102:1481:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7daec8184cfmr838494137.26.1796370840556;
        Thu, 03 Dec 2026 23:54:00 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:59 -0800 (PST)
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
Subject: [PATCH v2 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:37 +0200
Message-Id: <20261204075339.4077387-9-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX3jkw2AwOalL1
 70iYAUjq7udWMbJ38ucy/GrE4MtU/8aK1agOG4KWBvfVVMVEq8B9REXjkkdsIL4Gq//jVAiSDBK
 Qu7MuzY2vNKNmF8OEPKAksDv6q5djDc=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b12719a cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Hf3ziJuzjxKbxx8xgMMA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: qVDZYQHvs3_U3CJ9b3ztOqRFi89-w4bi
X-Proofpoint-GUID: qVDZYQHvs3_U3CJ9b3ztOqRFi89-w4bi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX8n+TkfOQ9KNf
 PNH0DZmuK6Q5cZl8a9aKpCyly552wUOMoAOJD3Kr4az/DYAVVsNcfHdqoKdpO8wc/aAO54don62
 Zx2fkpkp+rrTA2l/sEy7OQSuMCREojxtmXGs+DyWql+xewjv6c88U911A/cYDuSAOIuubzqvsNA
 P0ApYn6nCLgf2zWH8NJhnlgA+RQU5b513TE3HvUmNuAkjZLh46eKMxjD2sl4IwAOopP6Kc68uuA
 cvqR/J0JZkW2zBJDJ9SPiLGGlt5tb4D0N89AByYWsfQM9KGV3+nZ1aU5W474/gcJ3UdndAKts9X
 h5YNjI0ERwgmUc6AzhzTecP1g7mim66scKWA9p+nct75UZmLsxX3wOjm1hq5n2Nlpx5uLu/fZ7H
 yauauntsOrasUudfNHs/upyuz44vt4Zv14+eLkxSbWRccPf0XEaOs7JpBjtcPSWe7+wjW7SmIeu
 kKgomPThhPKj59Ljutg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..a8ed6d9847b1 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,56 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		cam_icc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-cam-icc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "camnoc_axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			cam_icc_opp_table: opp-table {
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
2.34.1

