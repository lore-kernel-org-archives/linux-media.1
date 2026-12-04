Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370826;
	b=L5M40G/XvSUDGrL0q6+30wvfwzyTCdWCHC04DDGy77lQFGU/PNn3vmF7lE8LTtd+CRn6
	 08JmBvihyILQ1gwSdxZc1OMnaUTmWt3R/LJFWCq79QcCYDcdrRFlJcAxC6Vj6Crg0WRU1
	 RsOwYGeiWT49eTIfJVyjENW+mJT0DnY+/xhZ0u51RHAUNMSJLrvlVwI4v+MLrBXi0Ag3X
	 RNvIiysHVl526oqtnJVMFiQuHnKcs0nmubZJ9laplt48IjCtp3Uf+bRTW9qQqdP4Yg3N/
	 OLcwfTCAfsJ21jUsNb26EAifoyTDPU7WmXTNUJW2xdWQ9mxhIHlEs5JwOV8nwLBMXCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ljDJ1753XYJ5JuzQZnCyKATy1ytTaTwykF2oAfsgRw0=;
	b=ktCorz5nWDyxVBqcUzYinwyjBkJDahICnJGmT0L88cGKgnQKkz1LfWkNXJ95jkOlEL8i
	 aF/6bfsGv3NCwascKwSGacbxVP7LEvr8Ol+NKgnQ46ge+ndfcNmHsaIFrM5jtQ/2mRsat
	 qa1VKynmikFzsxj3eV3jz28wBDTXK8kr7M9tbGtPQI36PfE0Rp9ouLV8bGF3JO8khq9lh
	 MrcrmGOi3NQnkjgZvGie36ZEQPt9XLbNTwvzHeM87AqTO2cA+kQkE4MEc4G4PMg2C1z+a
	 TKqNsX6UeOWvHnW05TWfniXJ2SrGkbR9iV4udOVwJtvqlfTq2OMMsfAoLBx/Nio1v4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m35Q83R+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cptDYEc5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069F1606A699
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 07:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 069F1606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m35Q83R+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cptDYEc5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Ia2G1542231
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 07:53:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ljDJ1753XYJ
	5JuzQZnCyKATy1ytTaTwykF2oAfsgRw0=; b=m35Q83R+xEDqXuacIWlTzcE5JvS
	77qsP1UjzNZsSuyjYKiQdSrRTlM5IiyaNptJc8+NytCQ9BUiYYliiVvT+9cUYyBn
	QiflSkTDY9ReJHoH6+80OQtwlzjTN1nNEDAPxrLizR4UT0auSxN+71oqz8+RbQNC
	OZXsgvDmof5B8GpcWhlqXJHJTH16JYFbH1QlSiv2LSyjdFjFAGiKku2A5WfeXvTn
	XAAja7nOq8T0lmVwu/wpHdfpJRSRTRE8SU/qMN+TlnipmxhUCCqL+ds7MsIKX3Sd
	lJEo6Vl3vlL5GW7vvOORA7C+TiLI5vxMDMRNKWoj1CO+OCG0uGuK7CBvetQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ngew4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 07:53:44 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so191915137.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 23:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370824; x=1796975624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljDJ1753XYJ5JuzQZnCyKATy1ytTaTwykF2oAfsgRw0=;
        b=cptDYEc5JYEAeJxyWDnC72JV/KbUthB2ZJxeIFnBYzlNhai80eg0hO1CgCnTIFE0Yx
         R6gA2dDQhYrJXevcZSjxN2EdD98XFhsU0uwH6vnxZxfb/QNybw46fTt0UFiF+sYroXaB
         q9i3Y/9eo5IIV5CQlkTy+Y3tBsDsUwe5RyO5Zkrd/tnnPXG01q8zMHI58KegGnc6bFGr
         m2wymbp69+U99Ll42x9CJs7ozDXP9+vU4udMoHoaxsX5OR0f9PowY9wu+1x2uzj/B43Y
         8fSWvuFHaqQjuZbOOfJSIT0tLjXsW8SN+0YTzAdXrSYUkGKNJ8XEK/E1PP5ITs1qeIhC
         KlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370824; x=1796975624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljDJ1753XYJ5JuzQZnCyKATy1ytTaTwykF2oAfsgRw0=;
        b=k/5OsC/bIKcLxfF8cGnUCxObQuNhsHKXgvt3xwQk+zsP5o+wgbuDyRTs4UaWNUPtQj
         RMUkWrDi9e+e4yH6GjgKpzpISOhSTZ8EmjU0uHNmOiIe6RzRUjt+JUGe6BOgUps9Cjt+
         wAahddhnww4xSGyZGh7ek1ovzNeCQBHgFIWRQVA9JAhkOIk3TdZtFD752vMysq7iCEkK
         ccJbEb7xQMq+rdznUQ7dKF7zJsWJJFQZCsdP6DvzRE7GbpEqa45zlqBvoJkLck5xWxOJ
         W11ScuS2guYY4oMLTm6nRn8g6qBC3TKJhITNstgFshwd3cypsh83+43Eb/h9VRftP5nz
         NjGQ==
X-Forwarded-Encrypted: i=1; AL+hErHeh8BxUkJQwK3MSm6Wnt3DhOlINXci8Rzb1AWSX0IosyXdBzGXMJXswkUBpnkQdNs+5DiqcdB4clPHNA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qkljscr76kjX8toOOoZV//H8DKL07pu4huygr8Zug3+Kzbhnp
	jvDpg7ykp7/7f0tde37RLjATBIpQg+ZZUtpUgcwelLB7OIsA2AvfVqRSZEMnHqnKWccjkYjdoZQ
	AjwK3VaSM6EhRqkGhhbLo/huTivc+LvOW8yJnzzkRpP+P781y4hGsJk4lYOfrWKas2g==
X-Gm-Gg: AZFdTZcHG4vtdwY+DTjtcnVrxsx0hfCdnKZBLnSgNGJVEmPMANkCwGzS3jnt4DOghwg
	zwLyOPC21pcxajv9yXRiZWj5mRTaVNcbe81h/ZtzCN4xn4iPC+64Es/zSLiXuk+ztk/fF+qVkQA
	TyQ1c9W/lIFYBdCI1YyJuVHCxqvIYydwUC6xJnav1RSojFnYq5eFkDNVAWjHy54DchhEgOjOYRm
	2VmFGpGAIeu5QsycjkPwV0NBZdjPKO/PWgIBa1itEJURV6/5LvzRdhzpqLw2td+O355Ydd+HPz0
	2l59cK5+e42abNCppS93K7Clegl31XPID94ZtGIc/xid7kiyZlObS49wnLz0/hLH1z6pPoJEkvo
	cuCfDXoaRh1p3B8Sizz4SXY5FnlD3yUH1osbRGBml96gKC5OYlEWsJUNDPEwtzXEVXdeCSiVZ
X-Received: by 2002:a05:6102:32d1:b0:7a6:cd7e:72db with SMTP id ada2fe7eead31-7daec86b605mr796133137.26.1796370824217;
        Thu, 03 Dec 2026 23:53:44 -0800 (PST)
X-Received: by 2002:a05:6102:32d1:b0:7a6:cd7e:72db with SMTP id ada2fe7eead31-7daec86b605mr796122137.26.1796370823789;
        Thu, 03 Dec 2026 23:53:43 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:42 -0800 (PST)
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
Subject: [PATCH v2 01/10] dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
Date: Fri,  4 Dec 2026 09:53:30 +0200
Message-Id: <20261204075339.4077387-2-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 3hCemsR3LOn8dGgZfwpGlsWuRQIXeEYd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX1l6VNvK2KQWv
 CZOV88+JUP1PoCquJkU8C/849BEPKoAm6tBQfyZ/XQCUJ5ljtw1xAedCANrV2DTC0XYtoAH6DwP
 t7jGf/h/e1pPHuQfEVkXPYXZnJD0S2M=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b127188 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=M41CIS_5RSKsciRy9_IA:9 a=gYDTvv6II1OnSo0itH1n:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX6y76Wupcpx5O
 yrwzK80/7eseuA76reumb+y4tA8Ud3ogJOpHeTwPoYGQsLJpqEFwlwuzp/im6YKzSFQctfvO3f1
 4z8c6tYM4EH5wOmILCWXAAmBNstG7dSIczub+PuBijcK+CSCSSU/2PkhAdFmrCeU2cOEnA4ri8o
 XDrLkh3UOFfMMWsTwyktvTHthkJ0Cb4Zh5oZFlhJq38uiUlJ9zUe8BwfLjyR5Zr+hzUJK//oyle
 Nm0dFflQo9BTcMXsosbA4Zd+/9kg1yveWIZz9CDtN4TPo9AlLtgLrddzfugwBiwT+pHcAoFblUG
 JwNzay2zInaGKV7lGA3zq1A/7otx8B5eK3u2z/sRn3iDmiJp7hU4n3o1/kq2pxb5Yzjf9LBOWeC
 OfNAtcdnXj4IYwz/Xx+FEyYI6weUyZDjr/pbt7bsxnSgKI2+QIu6g6r+mBvwMJqFvFpHE+HlCYL
 T33N5tWWgzZnYs/TaFg==
X-Proofpoint-GUID: 3hCemsR3LOn8dGgZfwpGlsWuRQIXeEYd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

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
index 000000000000..7b35a0640c7f
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
@@ -0,0 +1,149 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sm8250-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SM8250 Titan camera NoC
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
+      - description: CPAS AHB clock
+      - description: camera core AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: iface
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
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
+    #include <dt-bindings/interconnect/qcom,icc.h>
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
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CORE_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "iface",
+                      "gcc_axi_hf",
+                      "gcc_axi_sf",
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
+        interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+                         &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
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
index 000000000000..0461d32c8ab3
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
+#define MASTER_CAMNOC_IFE_LINEAR_WR	0
+#define MASTER_CAMNOC_IFE_RDI_WR	1
+#define MASTER_CAMNOC_IFE_RDI_RD	2
+#define MASTER_CAMNOC_JPEG_WR		3
+#define MASTER_CAMNOC_JPEG_RD		4
+#define MASTER_CAMNOC_AHB		5
+#define SLAVE_CAMNOC_HF			6
+#define SLAVE_CAMNOC_SF			7
+#define SLAVE_CAMNOC_AHB		8
+
+#endif
-- 
2.34.1

