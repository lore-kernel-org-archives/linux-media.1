Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035823;
	b=av63bL5dIYkVJOsxunBGNmRMoVMJ2NsRM4yaLRrQ7ixEylvrj4C10y4kNCnb8Ogdy7FA
	 zuZuixTOVlpH5gjuw7zMrfkyNDQnQu2/so67HrdSl2cUfyFBjAi/Kf/0zpcEVdHgioqKB
	 R+scuR7Ezuh8Ydfz2CO+IcTiNFCZcU9vwMZAZbGgTCJOc7lhIrVxT9+NU8F/7qKprcnmz
	 4nYy6PjACOuBzECG4osCF8znqGghI5/6/UKpxRLZ0D4ftyYnpMk9zEgBsZxuyBGdyZgjl
	 hllWXDU78lTuEDMFZ+TztWpeatIHNKKoT59HE1TNB+7cmxxdsXEkIskI8iSt9jk87GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
	b=Ckj4D6/5RsQ8pB7YG3en/8SchoWqEnnBVP0HNyZ28wh2N6GlD+13HJrm6CEhwu0SHCP4
	 DUGQ0qQoS0MWkQr1v7vYqCpIYpUdPn65PFzkJDl04FNuh2WZcxRM7FxlYCN6ND0clvIMl
	 HvEmbbjScjHTi3DW4GXZz+2mo6LwViDavzLgU2gEEjfWI3WQQ6mwR8W5f7kHzZfcllXR4
	 hw9G3OFJCtE04qzDB3kOGUMPk3H8bl8qRsT9/CTmFGU31Cd41WD3THnMY8G2eDDrQGi+n
	 KPoIm5IoqVeCAGXEHqLQ7U/hThBOtT5rgrB4ghTo51eId2OueLjLfsMBIjXIDI2OowA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV7yXnfX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbwUQ73T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE612606A329
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE612606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV7yXnfX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbwUQ73T
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UtEH2612647
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=WV1LIWnVkjb
	BLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=; b=IV7yXnfXjZOvbWc87REDN+zJs+2
	FyWPoUUpPQNftBcyla+HUE7HTDiFyS+BbUNuJgrDp3/pJ01lfbo7arM5n6SE6+zK
	kbxJoftaZ9jiHi1zND0bhWsrBDFXquFWi9FPjuRMjp/ZW948iAixdwQvfPCw1Y8r
	T5tixnP8UgftaDREbOI1Q4LxmmLg3eSsiX0G+yFzxf7fBH0ZQMSKJeEdDJxlbGG6
	jBNWfl9y7Vd6ivtRuUM1GCFOejC4+eKcMDsmwF+oowF69sw7pMMk3dxEFP/w+BZD
	s5vTPBDl2iDb8y666pE4xV39vbDwvQBOxQZYoZ6XNhCsuTzGwhMOKybzyVQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus9pf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so970753285a.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 02:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035821; x=1796640621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
        b=YbwUQ73TPvB3Wqm5Qjiuk1Bk+Ny9D6+4R/eeT7x/uUMtdI0D9y75X0Sj6QVXYd6xms
         f585+P50P0Se2EhJcnrAmf2RhLTs/sceEim6Nk5+rxIGUWAJJm71VhPQALwdGx42NwrZ
         ZdCszCLGTMtNNt7ChsE2qs6KJB0xTG+FTYMpQwnCg5I3tpvk9DMTCcPHFJo4bFmlwDZ/
         BO0hYhIZfVE5xavJJHgKLmXowzTqHrrf6a2zekDHqQ93YePrfmdtZ6mjzmmaAIBwSuEm
         X+AqRiuGuo2yJCjOW6dTwTbP+DB+nH7IqNLrev25V5nWiY4m5U2MwQtdpZceYuaWpx95
         UQyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035821; x=1796640621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
        b=D8Seghq+LWlwDYV6Ggnr1HIE3gPtbjYWpbEsFjTjs28SjM2G+29MjT5AySZYE511F1
         RnTzibz5YuRQjEDp83ZpjQklGBCV26UK3jcMRK7vzFIthSREtGVGy31ky+fRp20TrDmG
         wLxHLsqdBqH1sV2mRknxw1iPwq990ITxT+ekuCw+kTgN5H+ZysoLHLv+F7f3iE6GOicZ
         8DqglMmfm5X+gZzPUKyTY2yX1/FTXg1HEc6mJ4uonfP5k4uFda+q4VgY7TqhwDrad2HB
         Wo72TR49vsPN2RVGzkHhEQHfPJkSsBf8lSz8rC/nu9Vur0BiUecO1KyB+wbWm6e7eqgU
         VVCQ==
X-Forwarded-Encrypted: i=1; AL+hErExzElsQQAznZRL0ZbdcUCYiGT+/ppbfkwN0nDtnUpO5mCE3VxQEuhWPzgwrlH9fBBEX+jmPr7miXBeNQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+wz6IguFmcz497a8h+TS4kuoVK0s/azFy3bMnYNq6fuHqu33LE
	QYYJxwfme1EPIGwhqGy82XqEhkKUrtkm0eHqhBtmyIV+DFLYj8aXvkhKOojLAp+3JNslUJkNU5T
	Tq7nPykc6iN1Itij6D1WdUgz04UBxpjn6xwU/lRFQaWzMlsoqNfFi5qguOoAhNZPJ/A==
X-Gm-Gg: AZFdTZcmF8XAdT7Z167eCO7ZQe/ihnJUULAI625ekQu02wlCvh/kPKYn82AIv/pdC/Y
	up9FJCNmnjH+OvmafAOc1+AMv5GAuchLgBehc2xUpVemPCVW4YsWT56V2NC8DRmdg8uGwMsgTm4
	Vn9xBktqmGx48x9NxgcQNXPU1sVhcUu8K01H/IsKoHd48Aa9otuvVSKyDXTptNxclPFBbGH0/8W
	KLPwUPl4Ia/176USbno8mxvDymJNFjKpcCJl0IV80anGeOqs8xK4Ahb9X+A7AkTC84bjz+ABBss
	mlO4CowR9C1dTnWfUrQuGzuyAQ5LISoClsKEsyA/m6YJXw1t0lc7Oo1nH5QnbvLDvz8XDRPy/+k
	hYxND24oUv16Fuo6TOe64JjI3dGElYd7U3NevT05ffLdAVoquWlrBGoC+/GZYvDjINEvGv7DCIw
	==
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5623980485a.24.1796035821033;
        Mon, 30 Nov 2026 02:50:21 -0800 (PST)
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5623976785a.24.1796035820570;
        Mon, 30 Nov 2026 02:50:20 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:19 -0800 (PST)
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
Subject: [PATCH 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:55 +0200
Message-Id: <20261130104955.1288089-11-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: zWeYE1dmymbq5H-QTOXoJ3b8V7hL4T5D
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d54ed cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=GqJqK0DqGAcY9q4-nOMA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX2a57qbDB9ggL
 y+LUMgSJ00hDF+AuDi9VaINg1t35sDVgh+o7ZySWVQO8s2j7jGfQEbso9xbKrb7QpHNwYNarNt1
 TMiBGYOHvDJcaiOBnKks2UTSk/jXj/xNmCmnVxGCM6fYZfaUh9Zh2qlyCuzgOXgbh3Xx6rPWx7z
 O66yNXeG6XW4r0ka1iDRDjwkLlmFhC6msQ/072vqMLIHQq0chw68SlillWWZjnuy8sai/9R64Uw
 nazFfOkNz3Gvvy4AacPv5ZNinEn2iGmEs2Y4OrdTK4etzwoFBdiS66ePOwLBDt38EfYU5LPC9Fc
 +ci5ILFTOfK35UNtnP+2BPWhCZhL26cAGdvD1ImaHg3julEVc9HWJP1VfCv+SygI8mVTajULA/R
 s0TCEUG89K/P2eOiA8o1DHXfkWULpFoMkMsmiviHfi+Hy1wlFKh1SzMCXDEkbb6M+M6fZZHJYYe
 dYMiAXnO7GM9rpJNz4g==
X-Proofpoint-ORIG-GUID: zWeYE1dmymbq5H-QTOXoJ3b8V7hL4T5D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX6yfulo6mHYjR
 MAlXAqileeBfSstwYRh2eWH2VHL720YcPkkIMCg7hv+XfhMdQ7uuFJ3dF42x339Ux1896S1OiO6
 dBEePIPyhnvby1v9Zexzy/WYAtTB7EY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi |  6 +++
 arch/arm64/boot/dts/qcom/lemans.dtsi        | 58 +++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
index 91c97a55f278..ad7463a701ba 100644
--- a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
@@ -3,6 +3,11 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+#include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+#include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
+#include <dt-bindings/power/qcom-rpmpd.h>
+
 #include "lemans.dtsi"
 
 /delete-node/ &xbl_boot_mem;
@@ -21,6 +26,7 @@
 /delete-node/ &pil_video_mem;
 /delete-node/ &scmi_mem;
 /delete-node/ &firmware_reserved_mem;
+/delete-node/ &camnoc;
 
 / {
 	clocks {
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index e298747c06bc..18148e1582e3 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3348,6 +3348,64 @@ cci3_i2c1: i2c-bus@1 {
 			};
 		};
 
+		camnoc: interconnect@ac1a000 {
+			compatible = "qcom,sa8775p-cam-icc";
+			reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_FAST_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "fast_ahb_src",
+				      "cpas_fast_ahb",
+				      "camnoc_axi",
+				      "camnoc_axi_src";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SA8775P_MMCX>,
+					<&rpmhpd SA8775P_MXC>;
+			power-domain-names = "top", "mmcx", "mxc";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC 0
+					 &config_noc SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>;
+			interconnect-names = "cfg", "hf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>,
+							<&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>,
+							<&rpmhpd_opp_nom>;
+				};
+			};
+		};
+
 		camss: isp@ac78000 {
 			compatible = "qcom,sa8775p-camss";
 
-- 
2.25.1

