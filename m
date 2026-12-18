Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603436;
	b=00r9bhyh6hCk3jo4+i209KwQXdEfVMbx/Uso0TZqcigRr92lRDEq/o3WWh5/cMgqp/+P
	 RuNAB24J18blE+cT/shUv9/8v8v3dptjZGoziVXgwMmew/QJUK1jabVaVgmVSCkU/c7yy
	 UX48j3cV8URaZ1MF1n6AuPNeBnAblR2sdHN2rYuXJJ6K68HpWU4DpSZPODQFNMxaOLxHm
	 Z9R2gmmp2RH2XB+Gp/y4kKrY0IFiSaVzW+GYu81KMTv+RNe0kL2P8k4Gk2pjxt3jGy6n6
	 z7hS02kykVoxvI1EMO7Wml54xGxjv6RTumedSwNhEeq4LrYcatMNQNtL8c6pwkWEk0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q5gMgpLdNNz/ZcE5WzQfv+QD/8Y+KVceuOpEj1mGNd8=;
	b=N6CqAmiRJZYUEazI/5muUevc514xqn/Hz5opJ1By8vOPzde0mYA35rMPMzDnQEvrCbvX
	 Gi/s70xY5SqFw42Y6A26TQ8GANJ3eYkVmTspqaAXrhfCbrm3LFBukQLN/WtXPVSUrxFdP
	 DzRXS1b0WjTeLvWTXfs0CL0gwxEi/8h6oP11YXdTxyTtomXEtZu9hrMhErUkr4rpVIeEh
	 yWGY8UmqvDI1mIpHkz9MoNKuq5qvgGvwEd2BRFxO9YxZYevOlEzVht8RYHe0pgvPLmDlP
	 DlzrlyQCKMN4fiDI7kumZxiRQ4HWfyDenjR9xS52cBsy9Hqg0lxOH/nCtB8eQRq4HQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5xmwfk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWJIH1HY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F8C606A683
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F8C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5xmwfk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWJIH1HY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmp43460788
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=q5gMgpLdNNz
	/ZcE5WzQfv+QD/8Y+KVceuOpEj1mGNd8=; b=QH5xmwfkopZyck0ca6LSQoMVfT4
	PYiV4DMaoWvPP6lWRNrB4cs9DSOinbdaIuFgAMjBd0NuAKaZvIqDMXb+IGUPu7v3
	WZm4XDz5FjujjdL58mbJtIGxmPbb2J3hw9q1/hPyj2KX99JV6cIOBxjvAMR82nlS
	2KKkzrr8esJBAhLPwAbDvHyFBJ1v8r/3VeKdppeBeAPiWY3juZ2uG3YDiDnxOc4P
	XrjUsZfPUvMeHfpyeBYU0Hg1mMlEqG+OjDg0u+Nq/mOv21ZyHFNoHGlDvlk6hjW8
	WdLyPz0yFo2+kW7pcWY3L7Gha85Ix17e4oWuFJ4SlL9KSMsSZ9DPNWUsomA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9vx4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:14 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd849cae8dso285167137.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603434; x=1798208234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5gMgpLdNNz/ZcE5WzQfv+QD/8Y+KVceuOpEj1mGNd8=;
        b=gWJIH1HYgLhrU6k4dMPmULLeMnYZEUFLrF0dG3H+LdRF3ggZgwh2w49wNYLJZTXmBj
         N7ypU3D+Gdwdl6Hl59/JDVN8ZbpJ3bZlC1nRpHj4f4nBTIg22JduYNWQ8BZk9YxLXcui
         I+C6Aq2gZ/BjVxT7pR3dobc28jcvqgUmOfUS5UTJqOy+Bmd7k/Q95vTNVQotlIP0KO0i
         dv/IUerfQ4O4UGhRdxNA6xUb419oZp6ZOEcJB9lNhrRQN88tPoI3IgBMqbLCDZtnJMW+
         +clH552q3LHJc7rrSyHEr4H2gSY8fRcxqa9NYa6xdta/c1YTsI1Im1FznMql5oQvwm0j
         DXzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603434; x=1798208234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q5gMgpLdNNz/ZcE5WzQfv+QD/8Y+KVceuOpEj1mGNd8=;
        b=CDqBwS/SKRjMuNBjbHtiHGyHsdAEQKWyvmRpetmeZYqlkjTw3TW3Af7dPoRlaxkkFR
         wRFalf1IEt1CppoycytybPUZJA+HbJJs8oUCgI5k3V3Kr6SOkq1LndgJe2VmCyA7N0nm
         Ajy3kuCTsxv6jx/ss6x7VC+9DsOYtBSY2yepWS5NUxGHyMZG9NLgIFG546+Y5A2tE90f
         WdAz2FhA3hEQC9Wnv5rlbN/aNCe67w0vUbNQuvXIKOm54FG9CPzZ+QRtl4p7AyQesvrL
         3qj701bc98kEmzhZ+qarrjrEYOKZyY8tisPeis52WwuHxJgE5vLHlq09NT34P35o526H
         rYFQ==
X-Forwarded-Encrypted: i=1; AL+hErE+WdK3iuTWIpCuuG8UjC0ZtR9B0FHvsy3FtSQCJrsVfv/Fu6Yz1FuTFbv7lgSQt1N5Qjn3j/yZyRbp3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9MP47FmZjv4G8Ic7oMN0dKYEV1bTreJXIjAf5n8pXWyIiYPvQ
	rv/16V9ej2y5CqqCi3p3V5auSBaQlpvVQjm2B+Z8+GHilP8oaJocY3CsiU5QtspaE7zu4K7K5xa
	rJCayM+65b6RlQaTkuvfszLlRJ3Ii8CSqGVX9XUy/rP2eyhBsnL4Hq6UMfJxJ2iUwWg==
X-Gm-Gg: AZFdTZeRrwOjG1swHuJ9n0tHnwL8ILYiPp9o4NPJ8fdyPacLB2UlP+ER0QAvk8KDbz9
	ApSV6gBP38tOeCGcIzufGDsd7+qBloMslqBE+KwT50hMLtm0UlJZkQZ6wgvwDUpEOOCxNEhkuEy
	cNvI+/K+yUXddlZ/rG5fHwczNzm2uqH+4M/qdDHqhcSzkLril4B+0qcIKxsNeh1FazObO2bG0kc
	qbMkZ491mXN5nBWkGM2PMj4ILkGgJQbZjJXAu8m6PYlWM8DlcDtGswQSSZVsUs0rGDeG841j5kG
	u1b+RzPWzgCQ1KFN1UzL40Rzh9jG+6wQYeFcKuCDqfL/BaqKG4Xd9d68Bl+4EVtleOv2lpJYyF/
	kNCroqou9lSxrKJJMc3JuQzD3D+WB9OpyG/cBcAVsw1ajm9SiD2+9qw9zKSKPXjG3blLkzEsSTC
	KLQIxp13xf
X-Received: by 2002:a05:6102:149a:b0:7d2:7266:2c8a with SMTP id ada2fe7eead31-7dd6c50d519mr2824470137.32.1797603433935;
        Fri, 18 Dec 2026 06:17:13 -0800 (PST)
X-Received: by 2002:a05:6102:149a:b0:7d2:7266:2c8a with SMTP id ada2fe7eead31-7dd6c50d519mr2824423137.32.1797603433435;
        Fri, 18 Dec 2026 06:17:13 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:12 -0800 (PST)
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
Subject: [PATCH v3 03/10] dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
Date: Fri, 18 Dec 2026 16:16:57 +0200
Message-Id: <20261218141704.3506896-4-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: 3yNYdtu1kx4mUiqvRZltW5bNEmJ4BIha
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX9OF//G0RUh7d
 8TM81zAL2E03qTYWKauEcJz7wMHEqq+lpllKwT+QzltCoVOdv0OiMmGvNQmPZh1aLzoBdiAQe8S
 Fbm5u/vYqGf0bXxbOpUj+mAKtXy2sUY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXzgtquzhD23S9
 nR0mi4ajumGPrb4nsC3Y7WfokY7pl+AHzMon/KnFjr/07FDocrIG66vVCOJa5IcS8dLgcs+La+A
 jhzizlVQykpJrFwV5iko3gww01eIpKG/NbTsMoallp7G+K9KFJJAOdWIgRXQVnpg8jq0juIRTaP
 gRGVSmZ8bQ+VLf1PHjomI0B2PKKIF9acTMnMlWuoVw7Hi+Jim3mCK9q76hUvsgOJ5Am6qtYvS8f
 /CfwPYzqjq3sUiqnnne+CHXqgxC9mD/RbZvut8ldGAYD+Z+eF0zSVM7XA2eS37C5pxCB1KZJlE+
 GgkqJgtZlEfAhF9ZXPmDdcRP6ZjMsA5NWkzOw5KkoOEBWYo/3LLFhY3RuVJitY9AHpQOF+HsFpB
 nongU8qXj/wmP7Gzd0atgOi2vI67XKijDn2FFw53g4G0Is6Zw65jJ9RKqxXwMPgz0f0HI7TcSJE
 WEnrKgier1MT6w15Tew==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25406a cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pf8lZyejvn6c_wc__5QA:9 a=ODZdjJIeia2B_SHc_B0f:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: 3yNYdtu1kx4mUiqvRZltW5bNEmJ4BIha
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the Titan camera NoC of SA8775P. Compared to SM8250, the camera NoC
needs both the MMCX and MXC rails.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sa8775p-camicc.yaml     | 127 ++++++++++++++++++
 .../interconnect/qcom,sa8775p-camicc.h        |  17 +++
 2 files changed, 144 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-camicc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.yaml
new file mode 100644
index 000000000000..b3f8d8cbb0e3
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.yaml
@@ -0,0 +1,127 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sa8775p-camicc.yaml#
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
+      - qcom,sa8775p-camicc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: axi
+
+  interrupts:
+    maxItems: 1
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
+  - clocks
+  - clock-names
+  - interrupts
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
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac1a000 {
+        compatible = "qcom,sa8775p-camicc";
+        reg = <0x0ac1a000 0x9400>;
+
+        clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "ahb",
+                      "axi";
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SA8775P_MMCX>,
+                        <&rpmhpd SA8775P_MXC>;
+        power-domain-names = "top", "mmcx", "mxc";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+                         &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+        interconnect-names = "cfg", "hf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sa8775p-camicc.h b/include/dt-bindings/interconnect/qcom,sa8775p-camicc.h
new file mode 100644
index 000000000000..7b403b9deb2b
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sa8775p-camicc.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SA8775P camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAMICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAMICC_H
+
+#define MASTER_CAMNOC_IFE_RT_WR0	0
+#define MASTER_CAMNOC_IFE_RT_WR1	1
+#define MASTER_CAMNOC_AHB		2
+#define SLAVE_CAMNOC_HF			3
+#define SLAVE_CAMNOC_AHB		4
+
+#endif
-- 
2.34.1

