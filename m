Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035807;
	b=cmHZgGyvzaEWcJAp78QuUDuTZBgxti5qgGPJbdQ1YbNUXz53fDQ26ujgBgZZSfVxbTDA
	 kiZnNObSD1a/bhNM8L1kOufVn1P0QaymNNFJmShUEHDRdbNj0WuwCihCmohTaKBc28u2t
	 QYMs1uJaccfe9XOh83tSGAtmIEDO5lu4PYHv/D9DBSnFElXHCLhjPuZV5MnuounMUsxam
	 CvVvIUIR/iDqkU9R82+D6xtioOu0FtzfrNNmtlp6OHcUvahVhJqqDd2PLcHTnNJE7Im5H
	 aPTJPqYVyRFW1NcB9bMoiqVDifWwGQJotQ/TT5fADpRAlRj/2Og/cBrH7HmnnU+duZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ABjMHfSguU0VcxHqLYF93z88HQFqRbGQfMHRLCfSqck=;
	b=rVvsE2taSjHLr2pBGN4X+50tz/lDQ8hjbB98guk95Nspo22BAFKzY/uOedLbANfL9JWF
	 NC8GfiVFnpP5/kLWuM71yyN46cRMo18krpIHvowGo1YgDPcaMrBVkZoy3Ei7jNeqaEeIN
	 kIvLpmVBLXTYuFd/FxsG3MWYRC8EjubdCo1IOnMXIrTWbdbPR5MnnKRQyBpzUfQ/aeVmP
	 2o6vyVWTxqDVWr3c8pCTm2rHpLPm2BY9jaTYu+Zr17Og09/O8EeVjoEX+DotbXGPqS1cT
	 ZOg+dKzg+aBOxkPyFXqxp4luLTesaROLkJ8fb4FWX7zywmBmLUnVfv+Uabh3K+9qpgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yg+zbYtS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UE+zv6yQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62CF606A33F
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C62CF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yg+zbYtS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UE+zv6yQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0og2283530
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ABjMHfSguU0
	VcxHqLYF93z88HQFqRbGQfMHRLCfSqck=; b=Yg+zbYtS5b/eLjxCgsJrDOWbSxK
	iQaGmA7ijjU+CXDinywpO7ndH8wKVXwNqipOh/G4eFYjE7mfA2BKQBe3aI3mUE+x
	JpS15m4rkiqjFtPc50BGNLfA99D0UMSPSfoiVerN/J1qSfK52Kcl2iQUE8x4cu49
	YEtSP7AgqAMaycPKBCxR+PFwWnTNVTd9qicjghaf4nsb5Ar45fPR2d2tWl5NYcFL
	7vt92mlLVAhgytYTKCZgAB7IL2ETIqBBgsT41SM1ta35s8sA5wjlSuqgSdjUR8xg
	c49Xo7/v+FtcvCUFVNyzpE8AU3y/y000MRYAwuo0wuCtNYxeyIzcRxcNnIw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrk2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:05 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so82483185a.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 02:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035805; x=1796640605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ABjMHfSguU0VcxHqLYF93z88HQFqRbGQfMHRLCfSqck=;
        b=UE+zv6yQRF2MdJLM7RUquVRyVgTdHTwXNZvfEZ+x17YD1SpkDuyC6ATD7XOmGnpAxr
         Xz+3h5ckk6PsJurx9LVqH2ocRIlJnbXaUowRyfJ5g81DiCI+z7NBodKm+K+IIPun6zKe
         2wyvkkbSouFTQpY2w2DOexGsLV3u4HJ3EmXdOO/JzJZClQCt7QSGhlay3YGPlE6M00FB
         QtkQoCIoKjD3u7bfX+zpV+lg7IHMRHgjPwxzXCxQTSv0pSULgwJFVfILHIYVYRPBE/Sr
         DTWhhCkTFzB9fJFGPjUGlYG/SLx/t1Ic4Z8byGfwQMoa/5+RjGoDOPFqhnJMGgAj5Otf
         GPWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035805; x=1796640605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABjMHfSguU0VcxHqLYF93z88HQFqRbGQfMHRLCfSqck=;
        b=xRovDXzN3NTpQFsG0KzNNkYmVYyEuUlbH8EYJqpXuKQc5ElqzxFuUaUupLYqyx76IF
         8Nvjhg68qan7b23TQ2s9E2J0lnN3JSh7hEUOe5GlsHhogxgech+fxR2npLVKmdLsKomu
         btZOIARdYeur7ZIhYHICTtLt85EpfpjP+Ql5sj1Xt8gP+SIKPwVxu1y/vvnFcia09fVC
         eULNIeGJHnuBt1GbhIiBVjtjArxD+eLoz/8uPVVUCf/VPasYYYZu8SvJT3BY3XnRFKuL
         tsbieqE6/x948HJEReh+m2tLMHgILZTb94u1+lNPq7PtS2KY9gryeK9dwVkeGoj5z0vI
         mBQQ==
X-Forwarded-Encrypted: i=1; AL+hErGMJBTe+yn8RnkRrza19KDERoM/R6MnViuiqZsOOU5NzLJH4q7fzfyVd0HEShahyqusBzbliLiir5d3Zw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9pdwly2snnP8LImCQ5kf5T1/j+xIj2ehbDwDKcRgx7t6BNAK6H
	8PnpAy3EXIQLcFAWcvkoO2YEd26EHwccTPxhyFdj1XgZ3ubTAqZf13Aj6pXDxteX3yr0pajfMnn
	rBu7E+uf1xiXZokdg4TilAdmuVtqu2AADOPmP9eWh/klnCEytn6RWDkWf389wpyMDfA==
X-Gm-Gg: AZFdTZd9loTf0Ze8hqYdysYJpXCic8q1Ftex0zFLjyIDX99TUKfn3zXrNX8Z0Ae8fWA
	z35L4VL2kX6K5fDXRFfwBcURvV8Uo3yhMmlFkI0ooR4rBLmAumy2jRoAc1SU7vA0Vn6hUr53vn8
	3fvgtCs5DIyax3+o1fgbXFP2gwhxzTqHVNgKL1rI5zCJGbv+Ka0RWyEjcQl3hu8Mn674GxT2w+j
	mz4FRKJUUUiu9hO0BuqpkW8yVW7cJpsUShM2SyXmI/2d2W34aOX406yYYgEO86p5w3vCrBDzUaH
	uV5bIrd+DJ1FcoRmieY04dziarwUS1MuPwdY59S0lQ7npEzIXKVTS2XXP4tsZ8wfvS2GU8ySQL9
	lNCkP4Tu1VFZtYWaR0Do6RJvfvG9ddWVM8H0UTKgYF2t0Ue5kuqkkvkV2H0YU8oTYo6bokIlFxQ
	==
X-Received: by 2002:a05:620a:1d0b:b0:93e:6c4f:bdf1 with SMTP id af79cd13be357-949ba96e85bmr5658008385a.17.1796035804865;
        Mon, 30 Nov 2026 02:50:04 -0800 (PST)
X-Received: by 2002:a05:620a:1d0b:b0:93e:6c4f:bdf1 with SMTP id af79cd13be357-949ba96e85bmr5658004985a.17.1796035804387;
        Mon, 30 Nov 2026 02:50:04 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:03 -0800 (PST)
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
Subject: [PATCH 03/10] dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
Date: Mon, 30 Nov 2026 12:49:48 +0200
Message-Id: <20261130104955.1288089-4-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d54de cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=wxX7yoH8r4fqE3wKPSIA:9 a=PEH46H7Ffwr30OY-TuGO:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: TQoUIgO4foMuq0O24meUfM-M7AyiAAcM
X-Proofpoint-ORIG-GUID: TQoUIgO4foMuq0O24meUfM-M7AyiAAcM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXzJwg3K0ZpW5H
 J6Kr3JiDn16d7Zn4AGL7e44X8pV6ImLf63Auu/putJCk0PzLawrSG/6Ujuiakt8aQrGkYAU2LNy
 RpRnwaVkKZvnhuQg0xpFbBfN54LqjsY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXyP/2oYUQAiRq
 axXGHsjWQ8lirV6qFW0IjQPzsErYV5oQBIYgAwkSmVkXMCTGZfpFAgJmraFtUmmLDxPqqF8zcdh
 hSVI4rpf9VTOJi/nCzjvl2YN+LOTXhQ0Ncumojbuc85L3ZT20GucByj8MKwUKtKy2+HULmULd1Q
 GOAlhR5I4D0EA4fiH/WscRI2DzXn/eC/QQcdg5w+vpE4jCqg1Io4bVf8sJjilD9VbSWHI8yoIsj
 r5v/qSXsJSQPeu3LKS2emYNMQFMfLfDzoFdRqUu/rerjCeZE9X7mr2hZGkuli0jF7Tn2ETCl4wr
 b1nUsJNAl1M7CfARIM1uMBzec5lE7ZzC8hcLQORb2e8WOdI8i/UAEgTA9oKqYkf+pX73qxKmmhw
 PRRSNZVBQ+nW8WK3ZmjJ+twM6U8QTxDXW8iEQebs+MQ/kLSy21MQWEAL1H1ZY4VRR2JoFaTSznH
 IAfgg2T8xgH2Oi+j8Og==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300042

Add the Titan camera NoC of SA8775P. Compared to SM8250, the camera NoC
rate is set on the fast AHB clock and needs both the MMCX and MXC
rails.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sa8775p-cam-icc.yaml    | 163 ++++++++++++++++++
 .../interconnect/qcom,sa8775p-cam-icc.h       |  17 ++
 2 files changed, 180 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
new file mode 100644
index 000000000000..6e771d8d0e7b
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
@@ -0,0 +1,163 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sa8775p-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SA8775P Titan camera NoC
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
+      - qcom,sa8775p-cam-icc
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
+      - description: camera fast AHB clock source
+      - description: CPAS fast AHB clock
+      - description: camera NoC AXI clock
+      - description: camera NoC AXI clock source
+
+  clock-names:
+    items:
+      - const: iface
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: slow_ahb_src
+      - const: cpas_ahb
+      - const: core_ahb
+      - const: fast_ahb_src
+      - const: cpas_fast_ahb
+      - const: camnoc_axi
+      - const: camnoc_axi_src
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: MMCX power domain, for the camera NoC clock rate
+      - description: MXC power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: mmcx
+      - const: mxc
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
+
+  interconnect-names:
+    items:
+      - const: cfg
+      - const: hf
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
+    #include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+    #include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+    #include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac1a000 {
+        compatible = "qcom,sa8775p-cam-icc";
+        reg = <0x0ac1a000 0x9400>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+                 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CORE_AHB_CLK>,
+                 <&camcc CAM_CC_FAST_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+        clock-names = "iface",
+                      "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "slow_ahb_src",
+                      "cpas_ahb",
+                      "core_ahb",
+                      "fast_ahb_src",
+                      "cpas_fast_ahb",
+                      "camnoc_axi",
+                      "camnoc_axi_src";
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SA8775P_MMCX>,
+                        <&rpmhpd SA8775P_MXC>;
+        power-domain-names = "top", "mmcx", "mxc";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &config_noc SLAVE_CAMERA_CFG 0>,
+                        <&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>;
+        interconnect-names = "cfg", "hf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-300000000 {
+                opp-hz = /bits/ 64 <300000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_nom>,
+                                <&rpmhpd_opp_nom>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h b/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
new file mode 100644
index 000000000000..06c5769c9541
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SA8775P camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAM_ICC_H
+
+#define MASTER_CAMNOC_IFE_RT_WR0	0
+#define MASTER_CAMNOC_IFE_RT_WR1	1
+#define MASTER_CAMNOC_AHB		2
+#define SLAVE_CAMNOC_HF			3
+#define SLAVE_CAMNOC_AHB		6
+
+#endif
-- 
2.25.1

