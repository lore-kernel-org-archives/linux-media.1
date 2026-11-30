Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035803;
	b=i9fuLvbLkuT+l7B5pEFhHHLuHwrGerc/1oS8OJUVNHdiEXQ+mPh13Y+4/YeYurvFZohN
	 j5oU5JZb3wdawAuxnW6AWKVlmQ9Hp64Jp/YbvULOAOFV4yIL9WbskMJDvbK5ZT2fuz9O2
	 /NaVSeev84yHpphgLj8BG/p/BJ/ytjTTIu4lJ4R0UorP44THiqPMUkUB7OT0e/SnUVn3S
	 ecce7roz2/TxmbMdrc4C5E0FNBFtRfomhq8XckgDCcp/rhgWxgUOjjw5zFuLP/dMOS1oq
	 0GJkamTxOX+q//vgzU5KQBoDpDiwnhmtY6dbVaG3QbdevLSCJRf/oTK+avbLlz1E6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OnNvaGswt+cROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=;
	b=ygi78Kl0qNlYdPNL4+yZ46eyN5DAurYkbPGBn7CjWmqUA6wM9Gs6aeIJnJQrUmwEDoyP
	 T1RfN2uPvrt8zywvsoU4wFwjCWGbuy2NbDVbeaSGlqdWcfFaMJM2m3pCafv6e4mpH8a/m
	 wM7pT81kn/uMbOl21+zC8Ft5SXQSXEVsKcWvCbv1++Au1ib15YiaGylqU33SkFOrPG1C+
	 QarzmPuoDwy8jEdHcvX45Rjqe8d62CB68sdcytyTvpKyGJ4YGWf7KaDD6FzCnMsqHXHyy
	 M8fGWcy4b2Y+EgepbvBA4FDlAnHC5OiCmgUSR86x1xNVuRuWsxKs4gA2I5TEg6n2GRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mE1t9OZf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OxtqhRiq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5A4606A689
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5A4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mE1t9OZf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OxtqhRiq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0QS576169
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=OnNvaGswt+c
	ROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=; b=mE1t9OZfvMwUtkdm4mFaW72AFOE
	z8luB6UV94iyH1PCnLvJx2VsX6Jvqj5MEKkDlLeIhaM+U2ZMeiEJ838D2NMBoRQy
	irTcFJmlw1tQKWdwZwhJF+636JoSfXE63hBOAU6JC3WbHWM770vNMKyOC1utUabs
	cUuXHouvoMtCwTMkzV2u0ggTngxLS9DDtsoiLluQ+EjzMu0VqjdM2vm5VqOpfr9X
	XuOrxVXlGo+7KVYeBCY24Go9s2qewBG0bpuDbsauVqLGkpa5DPYCh5CLD97PD/bV
	2l81kqLllxuuyglu4YL5dzKu42G9tx4+i+ixnWNgwiBUCakDFCV550KTJCw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrguke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:01 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so970691685a.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 02:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035800; x=1796640600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnNvaGswt+cROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=;
        b=OxtqhRiqTkPd4fN323gLWrkjuLb1juf+tVn7CX2yVz9JZk+5S0fLpGrJ/VfjxzcGoI
         uMvEVfbDi96HtqAObBw0cRPCMcvcrdqw+GOC58jRyUIYXjbmwgeEYGPnObSMhq/2A/qZ
         wXY7kqDcR3wzi9QrhQFPX87EY8MOYkpoDbET3pNDiYsWCZ75GMzUGo2K23mNYrmYJSv3
         Ikvt8BTEYdd8ciI+jxledxLClURyTYGG8PotpyT4pY1PCKQqP2Jikb5SLGDarpKOOCSg
         ZOuUTrKnyL+ndpMFBfJjtcbF3tBLFMCXrqPPsox9zdYUbv4SP4AltRMvBT7oipIYn32b
         7egQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035800; x=1796640600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OnNvaGswt+cROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=;
        b=pGpfIujdTNjhU6/gUlghjPo4P7FfM2CBnzHZ6RzFQ5l86iEUErwxYInAtbAiMdQLZ4
         /WMDikpPlaN9XAoog3K3Sy8Oa6rbU28G+XEIvhRwLa+dAeCC7krPE3c6bBRdQhWn1I+v
         b+tP6wXPRegQUEa1A+n70V+p6sKVX2s2xoAlw62OJzVLnJePRhjkpTQViBwSW6rhui5/
         vhBbXQ5CDWl5XuS4e10fAuGwx25qR4y6KZQTU4JXfmdRcdOLIJVZtJ+j9n5D2QANffq+
         8P0oKkpnABcC0SaRgBtincwm0FWbAteZd9Odr0V+0fIyXbhBv3h37/eLqiqCIbxzFyAb
         2DBg==
X-Forwarded-Encrypted: i=1; AL+hErGya1QZdsR+gzb0P56VsQVCJSyZlXy+QDKHE6t0B8FSggwREW10K2Bie9GLI0YEUqjf23gT8k72cSlzzg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+jMO33s0uJCpC/T5EQvjllFuPZuinJFO/gTSFkqYu9C0TiGjgU
	+w5gjdpq2SpSU8tlhP9ZWLik7S7xBXDXY6GNvVCqXoB9/jHOll9L/ldifTx8EnnXA+f0XEjZt7g
	Gg1VQZJhjfpFDEX6EtWGx1yyKyvmsvSLQNFaF7R8Csj+a+G73hBpUSTFokDMzTX+eoA==
X-Gm-Gg: AZFdTZdMLAC3ZUtpaB5bs6LMlW5n7lzZvzx8Qgxm2PrO3Ip+L+FmXZWSXrIFRnfTb07
	4Fo9HFQxNY81g6ZwTcdbgD8H9uKyB+JZ/PPnyukKnZghjOrmbltxwdF71Ck5JmsjqhKc/2UixOK
	qIqBavtB1IA4RuMZfIXCVUpdVaFjcBM9iArOCRGc9U5VNpiU/8HQcSho9k4yG5kHiOtcETyXQOJ
	bjOHJKBjdfA2RnBq0NaEU5erUBjP6zBQIZcXHAuQpgNF5bF7u4+mH3nO9hpNwCyLFovKzYmeUxI
	r3IPxLbRdbWVGWD2mridquN4/YyXQuXP8W/FlvAbQlpW+K6Pzh6scXFYxT9NlEQHKxuzwi6w5aI
	oqVH+cEiY1dEGDsK/ECXh1SVVaQsMirA2115GkfrdN3ElOc+mTdn2oKpMtAnoMn4PXdee73dDWg
	==
X-Received: by 2002:a05:620a:469e:b0:949:7493:7c09 with SMTP id af79cd13be357-949bab2b324mr5945516885a.47.1796035800179;
        Mon, 30 Nov 2026 02:50:00 -0800 (PST)
X-Received: by 2002:a05:620a:469e:b0:949:7493:7c09 with SMTP id af79cd13be357-949bab2b324mr5945513685a.47.1796035799727;
        Mon, 30 Nov 2026 02:49:59 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.49.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:49:58 -0800 (PST)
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
Subject: [PATCH 01/10] dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
Date: Mon, 30 Nov 2026 12:49:46 +0200
Message-Id: <20261130104955.1288089-2-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX0jiJlv0o/Yn0
 Wyl3Lt0sFGJ53EmxaHN1el09dCBmdY8BU7RRDIbSDdVrwBSbKR2wSnxp9QsV7T8lWJrEbqk1GII
 zno0yUK64tdlrHl94LcGWCvWrcWEF9IhBOhJnWhr9PS6ikDl7l9z0eoS5aFoT61Qb14L2hIe/ua
 Fvn8ff+Qhadplf9jjfRKFQjDTROS+hsO0SVlbWYngoXbKyh2hZ+y4nwREQ2fTGen5ScTNKw15FZ
 xPnSABP490ewcWsv5sQMMNjk0J8IOL3kVWAEyPQTBxkV1xuHXd+4I2c3oZ9HBcIeKL8DuMhIy3l
 IFyDV6M8gUwy3jtdutj7Dmeqd0wrDHnbfwXM4aedwXV5NuLkOmxIsfTxcsMMfsNIIyT8pCMXdJa
 Zzv1N79QO8p3IKk8tFWJMejidDkikHjSe6IYd4dil2etpi9Ma++HuKigxViRBTYxMmZ7urUo4ve
 Pte8ys4k5ICJSO/UM4Q==
X-Proofpoint-ORIG-GUID: ku8Oyy5QAwi1X4_kaqu1krGnNbByQjyK
X-Proofpoint-GUID: ku8Oyy5QAwi1X4_kaqu1krGnNbByQjyK
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d54d9 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=M41CIS_5RSKsciRy9_IA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXz3FRjx3xHkOA
 NLTcLLljj2Z8Jh2e6JJNPl7vrZ/al1AIIXF7xp7iKmnsRRC78vE9NnhvPZ0dA+litr3txurCF/1
 p2Dja0M+y+0jUhPyhmFfx/lwcXIn2K8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300042

Add the binding of the SM8250 Titan camera NoC. The camera NoC connects
the camera blocks to the multimedia NoC and DDR.

It is an interconnect and not only a clock: each camera block has its
own ports on the camera NoC, and the votes on these ports set the
camera NoC clock rates and the rail level.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sm8250-cam-icc.yaml     | 149 ++++++++++++++++++
 .../interconnect/qcom,sm8250-cam-icc.h        |  21 +++
 2 files changed, 170 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
new file mode 100644
index 000000000000..a3d77e7e6886
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
@@ -0,0 +1,149 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sm8250-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Titan camera NoC
+
+maintainers:
+  - Atanas Filipov <atanas.filipov@oss.qualcomm.com>
+
+description:
+  The camera NoC connects the camera blocks to the multimedia NoC and
+  DDR. It has one node for each camera NoC port and one node for the
+  camera AHB (config) path. Clients request bandwidth on paths that
+  start at these nodes.
+
+properties:
+  compatible:
+    enum:
+      - qcom,sm8250-cam-icc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: GCC camera AHB clock
+      - description: GCC camera HF AXI clock
+      - description: GCC camera SF AXI clock
+      - description: camera slow AHB clock source
+      - description: CPAS AHB clock
+      - description: camera core AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: iface
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: slow_ahb_src
+      - const: cpas_ahb
+      - const: core_ahb
+      - const: camnoc_axi
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: MMCX power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: mmcx
+
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  interconnects:
+    items:
+      - description: config path from the CPU to the camera config space
+      - description: camera NoC HF port to DDR
+      - description: camera NoC SF port to DDR
+
+  interconnect-names:
+    items:
+      - const: cfg
+      - const: hf
+      - const: sf
+
+  '#interconnect-cells':
+    const: 2
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - power-domains
+  - power-domain-names
+  - operating-points-v2
+  - interconnects
+  - interconnect-names
+  - '#interconnect-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,camcc-sm8250.h>
+    #include <dt-bindings/clock/qcom,gcc-sm8250.h>
+    #include <dt-bindings/interconnect/qcom,sm8250.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac42000 {
+        compatible = "qcom,sm8250-cam-icc";
+        reg = <0x0ac42000 0x8000>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+                 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CORE_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "iface",
+                      "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "slow_ahb_src",
+                      "cpas_ahb",
+                      "core_ahb",
+                      "camnoc_axi";
+
+        power-domains = <&camcc TITAN_TOP_GDSC>,
+                        <&rpmhpd RPMHPD_MMCX>;
+        power-domain-names = "top", "mmcx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_AMPSS_M0 0 &config_noc SLAVE_CAMERA_CFG 0>,
+                        <&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI_CH0 0>,
+                        <&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI_CH0 0>;
+        interconnect-names = "cfg", "hf", "sf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-300000000 {
+                opp-hz = /bits/ 64 <300000000>;
+                required-opps = <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_svs>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h b/include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
new file mode 100644
index 000000000000..5afbe0372de7
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SM8250 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SM8250_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SM8250_CAM_ICC_H
+
+#define MASTER_CAMNOC_IFE_LINEAR_WR	1
+#define MASTER_CAMNOC_IFE_RDI_WR	2
+#define MASTER_CAMNOC_IFE_RDI_RD	3
+#define MASTER_CAMNOC_JPEG_WR		4
+#define MASTER_CAMNOC_JPEG_RD		5
+#define MASTER_CAMNOC_AHB		6
+#define SLAVE_CAMNOC_HF			7
+#define SLAVE_CAMNOC_SF			8
+#define SLAVE_CAMNOC_AHB		10
+
+#endif
-- 
2.25.1

