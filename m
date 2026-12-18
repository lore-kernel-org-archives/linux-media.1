Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603431;
	b=wiYextcVQPD4VDAC8oGlEbHdHOuCwVlMev7BXCKPCFhkBM/CO5dx+oI06l+rHGBVt5sL
	 2vEBH+XVzeN5m2xOqPX63MpHiBXHyjDHTdkQMWL/+8hFIbUj+iHgYTP21hACUQgpDs4di
	 kWiLjLotdP+v5KLP1PiAtPzsdTgzDKfW9rmbsnSJENd1vF36930EUeYJyc2s2NKGfOBrC
	 FjVo+cnbJykBlumab5T/DGHggR65YuAYPqo+y9jhqmAjAdx094RzXZ0bDpzCNpIKC30hP
	 FSU/vzMSK8bAzI0j6rvJLGtomTGhrAdej0dTuQoa7bWJjOQXDi/ZrEvQYzPt/g3hLNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=udiMIiX2WxAYK9z5L1TNhHye8k6ejw+W0Mk6nX63fL8=;
	b=kw5brhmGLzLZUb6ke5uacW8KRq3TJMbnF5/GlK77zZunZpkNM8EZ4+gmx+5Wbv3BOEt9
	 70SmFtm/YvNhhB+H/UnuK/a8/giQ8Soygd8BYIRdEdKtN6LuQpuZog61T8rS1O8RNRVW4
	 Wjx1TFeQnffnKds0hp7ea49GYXN9lKIX8Y5498aDr541iCbgdrVF56kkD7aiR4n5RDGiP
	 slEDS+nuUN1lp9iVFwPkJ6o6zlTLgjQoe4XZ43DdLUAibZYMcvHuWkTEerfUClntgtaIP
	 gYILyUI0oX9coBK4lnWBWF7eOr2pJsWc2aI+NzSfJAkjbbFWdXsE4aR0cxQuzvpZ/jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PC+YzDCu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PoKexgiL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23071606A331
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23071606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PC+YzDCu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PoKexgiL
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg1n71084122
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=udiMIiX2WxA
	YK9z5L1TNhHye8k6ejw+W0Mk6nX63fL8=; b=PC+YzDCuIqU38xEd2BxIvxSAPYy
	EoTiiWiUwMZBserxHDTDrcH427y8QPg92/V+jRw/OePgmCZhXS8sZkiVnEoTE8kx
	Bo+ORHR/4I52Ezc8ZEp+aUv4vFlE9UDxe89vwb0lsjv2+3ceeNcojBIkkRLKUvxx
	UrsRkClev0dUz2uwdw5NSevmKuuYqruRlHp96ypEjXdL9b5CiEztzLIbuKiGF7z+
	fA0UNVvQbNvYKaorcIDTgG7HOJwbx1kIvkCVy6XeQgrtwfFUVUCRVV86/4EhiYEr
	G9D73QyikZrwTcLzZDVxsVjxEaxdv5GKgPTqD0cL/ZOEX3WO8/83Me8/IdQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hc3xs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:09 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db153cacb6so1141573137.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603429; x=1798208229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udiMIiX2WxAYK9z5L1TNhHye8k6ejw+W0Mk6nX63fL8=;
        b=PoKexgiLOzWnxtVJMEMLV9qWQQd3fZGh8nuSMSqcFL2CyzjT58tAYS2Fd4P8hZUHw3
         lGOR3MSlcgf6SkoNqN4foUY9IKS0KtQE5S/ohURk5Pc/Ug1w0RzkeOttMiuU+UqJ8OEv
         PjVr2OLCpjgFzd7X0ni6Lr0uK1gZMsjKI3H4IWUZ70eqRoVrFXYaycfrc5eS7S8MsXbi
         C6EaTsOs8Mta4+k1qxyl9uxwEVoewwXgPZNJsspR6258ojBSZrJvnpLbl68fh8UiKBs2
         l0YBdLPpJBmfIzuZ+LsC7hD64sc6txbkyhbHx2CnzsZdVT8YbL3fu+mObm1iOzQJkOO7
         qG+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603429; x=1798208229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=udiMIiX2WxAYK9z5L1TNhHye8k6ejw+W0Mk6nX63fL8=;
        b=CF4T+Tp7QSSLKb8YawLfHg2pFpX5iZzekOGt4XTKlFoS/Wtjy1aVQD8biMpfLKqNaD
         aL4IEjyesZPbcx5RE5rePFRWbq+5EqChN2uJ3NPF8cNxTHYB+udlWt8uQiQOIyQGjTMw
         kDVS5SwDpbG9v20JQby0Swyuvu4A15zyQ9psS0GDrIuhJ7boTMFJxh9T7931naa16Ojw
         pyChnpU1gkWHwy16M1HdtAM4fhtNvB49TVe3X/T0vdsJoXniF1L41ecJx6qG73OKdWf9
         7v5GhMhRcWbzVOzJcAedRtH3Q9/EGFzaFe1wT6gn6RbY5px269ah3OYEoXNkyfOX1sif
         7SHA==
X-Forwarded-Encrypted: i=1; AL+hErFNo5gkrys/HWfrRwzg1iAL9tcNxpYCqyVTW/jmTicurQ3lXcgsMdC/u+UL6RdHh8Cl7VtU4TrSzgoC0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqZ5ZAlBHXRw5FUp2RwZzHsFAMLvyjo5WygX0P69PPvahrg/jw
	ZtCNuod2aUpSicBDt4ZbsS7NXKqDUwRXZuWxxrsbXdukn4IHALn7nU1OTzpFKAo/AigFEssdDLf
	QjbHzLHqWLidoUbIYAYqT/LtDr8L+6VPfjsxXv4MopUnEVLeGqBA5eG++vMDwp/Scmw==
X-Gm-Gg: AZFdTZeauB98grnuJaRThRNEwrxS9Y+Wixa31JrTTQxb+j3sgL3QFMXGHbV84KPkJsc
	80/hmcZh0BkxB0xKQ74s+3tp/310hJ4n76KGb3kgYXb3639btQVTFhZ/lsZdOdfmbBnd6zNpWuY
	4a8n3VkHpfO+DUnMCgBy3xYUjcygF3V6HkbZYRmq0T69TfFz1TiJYYKNmfWg9jAEH2MsU/4wUAM
	9XwMq/RKBbx9lggxIqAkG7zWM7utd99ImyjFQyWNAZmcWAOVxpxON5PuyPIhBqVt86DDGvSQ0+L
	Z90dJNRC0JgXcAOrlWwdn+ahljLGKhANYq5+SYP/CznTOKN8sZXURsqDVi2QXtR6FXaoOHTfb4e
	2Zynv9wUOcrglCP2aB1Kia1n7QiTvK8stV9c3/YwO8JPceEX1Hn8rg8agksF6H2GUyYqqAXwrAX
	nyjDkUbRvq
X-Received: by 2002:a05:6102:dd0:b0:7db:1e51:2732 with SMTP id ada2fe7eead31-7dd6c35eb6amr2509768137.27.1797603429338;
        Fri, 18 Dec 2026 06:17:09 -0800 (PST)
X-Received: by 2002:a05:6102:dd0:b0:7db:1e51:2732 with SMTP id ada2fe7eead31-7dd6c35eb6amr2509733137.27.1797603428850;
        Fri, 18 Dec 2026 06:17:08 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:07 -0800 (PST)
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
Subject: [PATCH v3 01/10] dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
Date: Fri, 18 Dec 2026 16:16:55 +0200
Message-Id: <20261218141704.3506896-2-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX9gU1Ms/G7JPR
 DAWTb8LCaU3o4Wdo3U0Hmr4wc4NjwOfJMRLC5hYqnCEKsJGejzxbUulSFHEwNyToGx0a4rqkqbr
 ZKJ2JV4txUKeXM433GViF5FljJDUcEwIF4YYnYHH2KWjCmKMilh8yEu4h164Cn7KBzJ38tEFSvV
 2Q7CrzAWHl3rMamuRm9vjmqNGlQdy0r8Rj5vhBq0WGsODt1uO1q+OirrS/iGDwqKSGEpR98Gv0B
 BFzpFQa+WV1YquEeGq8VswTZYSDdm/hMrYKWtDbGEQMarLzsEyYkE5HykQbQcBXPYoNtzFBUMvW
 6K8EemD7vp3kKVcd2uhMM6mDEfwAzvGk36tReylT/9mh4ww4zPo/wPhsRiDfP+sAgSM0cRQozSH
 EgEt/fEAbt0yA2esraTekoVKhvPIRJHDyFBicFynJY+JI3om/UKXuWXbThPhdwrRLcPJgDj3nE2
 EbyDudrLG99sqsJWRxw==
X-Proofpoint-ORIG-GUID: ISpUjsp-TwSI9yV7isyMMhExIbyYd20h
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b254066 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=MThuA9UshF2adT2djDMA:9 a=ODZdjJIeia2B_SHc_B0f:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXyf61agOHWK79
 TRRRFl86En/o3k4dPJ470U19cz97wRZ18/D+JZdLD2x/XjBC2tS/Bu4ZHj4ua0p8hcr4hij/30h
 mDY16DVSQmvZZsS72s4hHPC5SAuUlAw=
X-Proofpoint-GUID: ISpUjsp-TwSI9yV7isyMMhExIbyYd20h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

Add the binding of the SM8250 Titan camera NoC. The camera NoC connects
the camera blocks to the multimedia NoC and DDR.

It is an interconnect and not only a clock: each camera block has its
own ports on the camera NoC, and the votes on these ports set the
camera NoC clock rates and the rail level.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sm8250-camicc.yaml      | 132 ++++++++++++++++++
 .../interconnect/qcom,sm8250-camicc.h         |  21 +++
 2 files changed, 153 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-camicc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-camicc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sm8250-camicc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-camicc.yaml
new file mode 100644
index 000000000000..cfbf80b66620
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-camicc.yaml
@@ -0,0 +1,132 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sm8250-camicc.yaml#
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
+      - qcom,sm8250-camicc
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
+    #include <dt-bindings/clock/qcom,camcc-sm8250.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sm8250.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac42000 {
+        compatible = "qcom,sm8250-camicc";
+        reg = <0x0ac42000 0x8000>;
+
+        clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "ahb",
+                      "axi";
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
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
diff --git a/include/dt-bindings/interconnect/qcom,sm8250-camicc.h b/include/dt-bindings/interconnect/qcom,sm8250-camicc.h
new file mode 100644
index 000000000000..e14c1536119a
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sm8250-camicc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SM8250 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SM8250_CAMICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SM8250_CAMICC_H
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

