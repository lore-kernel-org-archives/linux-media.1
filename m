Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533236;
	b=dwaOoSWnDeKl+Tb8qKrKUYtel01rhtYgqz6AGJ/RplWzv3fYM5H5GNQ7+bXq83T0lJk5
	 tR+W75EoorAsmxShFtkJMOa3II5eOWaJn4U2lbWo+kfPTZolNTowRDqg+nSBdcLPYBeFs
	 NRiahIPfyGNJNu7yj3FAIzkIe39snQEqrr2kdTMjGq3jKRw/EeueUxf6Ng/mjI+K8WoVh
	 Ndfp1eCnjmLnIyXmB2d3huufNSFKbAtGODCXZHYelGR6As2vdR4baw0EnA6XyuKmf2Jeb
	 663osmogy5PtSgD2xb4dwzYIfGoMkbU4zVd2MSxOzyWwz7UuSMsedzott+CUkZveGrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=10EIjmaHakzByoPckoALtjof28GBxND0MUQ+TD8JP2k=;
	b=FBhrXthJ0Ka/Cx88BbNvTleL2cFlZUQbwnvuWU4V85b7L31OKDCK85KWnmxB9H5fCWak
	 PUdQBhvE05f1PZpzv3lZV6PaFZ7pe6vowUgmbkH726oKYu9/K/Z8uzrJrwrESHfsDFrTF
	 s51mxIPNiSdcrTamr2nwnBpVdRlLnO8Hmp2bD7ANapxsheZa6X8gtBaFtu+L4DOzq+6Vh
	 5GCZave3f3x/5og1UuyuDWezphqsa+Wg7lJFCosqyCrVmdY8Ax1rnFQoSuP4AxmQOmbh0
	 UALyrvK740cFPbwXvmVFC+kAuiDSUJ2PBH6TXpSJVQ49kSHEPHsNZLGD2aY9kE3/GJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iA+mZEL5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byxXVp1W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D95606A32C
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D95606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iA+mZEL5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byxXVp1W
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8hPT4074215
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=10EIjmaHakz
	ByoPckoALtjof28GBxND0MUQ+TD8JP2k=; b=iA+mZEL52CXoS0b8bTZ/VbaJgoK
	7I8rtJCoP/WjL/VB1LLOHoa8qCwTQ4Y67aUG30Kj/s+zWRPwutB0/UOT+3YD/wFV
	yN3Ixgghen44ma5ACsBLwsA0i8yvYueejSVZBsQjPqcWYFk1h9jzeOIyUiJ861h0
	NXlExDdjFyerfK0KfarlnLSpo0JdwjH9x2w6ivI+tGaTDO2wryUs2ZJni8XpV5Oe
	OPsr/CavghbNi2e0JLFzk6E/9n86n7MPM+ieKqAjg0C30p2aJQ8Rc70dCSPB/4rM
	mw33tDN9sAvasjj7d0Vi33+4zWgc4RzMZmREGzprtTz6gQlRthbO3Kgoqqw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6938p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:13 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f074b87307so9815345ad.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533233; x=1798138033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=10EIjmaHakzByoPckoALtjof28GBxND0MUQ+TD8JP2k=;
        b=byxXVp1W3b7LSJ9jVcyFtL59GLfQuhTDbW/T+6naBkuN2R2WCaY/wgREvkGEhFusgB
         0WGhbgvx88Dl7GL+JjzTskH5DJiD6Q1CLQWVsvdPHE9RpftsEjTLobLft8oSy07lI1/f
         Mbk5WHiE23R3j8SoSLsFoBgzJaChr6MyzysFIkIbyKoquQWUDarAd5kyHjWeng9gjyLZ
         iBGWACbVmBd0f5Y4bWvI7GhWP0klOfUt+GLz5oYLG6/oW2lp7OZZnRd+EzcARxyYVVxS
         SQZDGvUuKsHShk0IU/WpA9rRY/n6D/MOSwvX6zO5zZhGdzpmUDtTOIOeuCDAw4FNUM14
         vIng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533233; x=1798138033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=10EIjmaHakzByoPckoALtjof28GBxND0MUQ+TD8JP2k=;
        b=vaQDRRU/IUKz/9fEF/Zt14HlXEq/7mc1LfpzNzD/JmxbLmcPNAmBv2DpBLfyH8szXA
         s5aavKMI4v3y1iS6WRHAPwW3o0t9kgFP1XWMMXhJSfCNNKeDgaQwnPUCsc4XRiP3Edlq
         G/7p72UjSgr8XdnAss/s9wI/rJtsVza/bdF4wJ+0n+GRTVvumIiYo6H275OFwDVT8zxw
         ItCJkQDP4o8Y5HU61yu2PvEMaRDVMpIIJsUx3eETLR3Pmog7G4YbXVEmD5hd3morKuBK
         pFZZVAglHLM6iuczURaY3Bvu1uYYeoN0Fs4EoilA1tuOsDr+6hlGvd6GDA9tEUbL9DuK
         WQLQ==
X-Forwarded-Encrypted: i=1; AL+hErHIL59RhKmgecnW5ZDumI2LQih0KS8GlJmk35j7s2+QuBU5J1WRJsilhYdRjviYhjXHkyX4wGEg68GE0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGCVJXNbI3w/g4FWi8RCJYXzSPiirRlxTuqqhJZI9/vnbn3+Zz
	EqtZSVLStVp/ckhNSd0B3njja/tH0Co340J6BTvCjD7AJ3J+0Yrd0hsTMY7zzNYs4zYuicyKjY4
	wELy7EkmUqJTrYs86kNHhtlS3KD422j05TOIwGFNn1butrsSLLTXEgzCJdy8KiMiArA==
X-Gm-Gg: AZFdTZepQDV7GmhyejQDZQaCDMACVJWHhGTJUFyKyYPbnH2epijLOWviAm8OnR8UcCe
	aw20PrwBRDyi6XWkM4aonmkYHXTevYzP36tdyhSlL95fcQb95H/6ru455lIwhyIeDnVH4fXqNMJ
	fgr8pUWSZqt0MnziRqN4skuvyBYOqmj+DLse47BZEwG3rG1uyzroXCEs8J++wvRSilrwpjw4i8J
	pLsIulXvAxlRJeFcgvlP51fgkQTrpRhXpeuMh6TcTdwPb3thxx0cB7UnaTRlHQL901ezCC92ch+
	uBgDa5VGK884moETrtoxg+F/ouobZrW/CdF5AmMzpc6wSV9fUspArXmZDnKNjh/bLXsho9W2CXE
	Xg999jNpKaeKW6zxvIdWuLC7mGZZaPdCmiQiFN7qBL4X598XbEPnF9GyX1Hsm1GUaIEm9MBW49I
	qsKit4QB7bx+W7
X-Received: by 2002:a17:903:1a30:b0:2ef:d9b8:463 with SMTP id d9443c01a7336-2f549026da9mr25777485ad.35.1797533232819;
        Thu, 17 Dec 2026 10:47:12 -0800 (PST)
X-Received: by 2002:a17:903:1a30:b0:2ef:d9b8:463 with SMTP id d9443c01a7336-2f549026da9mr25777175ad.35.1797533232268;
        Thu, 17 Dec 2026 10:47:12 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:11 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 01/36] dt-bindings: media: Add Qualcomm Glymur AV1E video encoder
Date: Fri, 18 Dec 2026 00:15:49 +0530
Message-ID: <20261217184700.2460913-2-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXzjLiPmcw+/X6
 yktwzs7Zx22L3WFZ32bzs8uM5HXWWuzJJF2cGC+EZ6rC0mpkJGWEVy7cUvhJVGonB8UCwzZPszC
 0qHWLyCELhXjNq+NSQIeWAfYXE2+NrITJocthEgTwfp0zQ1MYgxLnY7tzoLw2epZB55wbxDsYNC
 cIgg/YTEO3lR/Ljrs9FkM982gJ7ty6D6xlWHjws8q5TNP0OLUldzu42zsqTl5ihzAR8Q3mCwymR
 VR/Vsyp1mnu22rfXHCQr6ES7rHBWiBfGXsiV1SjWaKYVNl/4dSkjGCogh1236zT962jNE9Pta6H
 wrAdVbsFkzB6GGXk6xpPxOZ7qEd+7fbxA6C/I2koGPZ0+rZYIKGU8ExuISMkapYCQWVmCxbIFsv
 VbYrHVdosAwfjz9n12fZxWO4juktLYswEiJ/oP+FE+wxxL5Ua6CBVzwKwp+UAvcwdQDc64qUiTh
 cDmvZM+4aMdA3TOM5Xw==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b242e31 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=Xersh3f-FRkZC8O_QkEA:9 a=IM44j21dM8nSHsRx:21
 a=uG9DUKGECoFWVXl0Dc02:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX2NMDRTEStYkf
 t7k5aBaOoFyMzGBp2AFcoSPPGLo+otR3bzKwVXTi18DdKu5UGPfm2IruwxTCRLGX5lfHTZygdVt
 5jmc5iXexNNkdKYSt17WzjZYNsKx5nM=
X-Proofpoint-ORIG-GUID: DxVJ3UtLSOmzMUv8DhlZtmNf-ymBFTwg
X-Proofpoint-GUID: DxVJ3UtLSOmzMUv8DhlZtmNf-ymBFTwg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Glymur has an AV1 encode accelerator, AV1E. It has a clock controller
of its own (qcom,glymur-av1ecc), its own GDSC and its own firmware,
loaded and authenticated through the secure world, and is driven over
a host interface of its own, so it gets a binding of its own.

The registers are three regions: the wrapper, top level and NoC
registers, the UBWC read client and the encoder core. They cannot be
merged into one, the AV1ECC block sits between them.

The firmware runs on a stream ID of its own. It is described by a
video-firmware child node, which gets its own IOMMU domain; a second
iommus entry in the parent would share the domain used for the
encoder's DMA buffers.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 .../bindings/media/qcom,glymur-av1e.yaml      | 245 ++++++++++++++++++
 1 file changed, 245 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/qcom,glymur-av1e.yaml

diff --git a/Documentation/devicetree/bindings/media/qcom,glymur-av1e.yaml b/Documentation/devicetree/bindings/media/qcom,glymur-av1e.yaml
new file mode 100644
index 000000000000..add1829b91b4
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,glymur-av1e.yaml
@@ -0,0 +1,245 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,glymur-av1e.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Glymur SoC AV1 video encoder
+
+maintainers:
+  - Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
+
+description:
+  The AV1E block on Qualcomm Glymur SoC is an AV1 encode accelerator. It has
+  its own clock controller, power domain and firmware, which runs on the block
+  and is loaded and authenticated by the secure world.
+
+properties:
+  compatible:
+    const: qcom,glymur-av1e
+
+  reg:
+    items:
+      - description: Wrapper, top level and NoC registers
+      - description: UBWC read client registers
+      - description: Encoder core registers
+
+  reg-names:
+    items:
+      - const: top-noc
+      - const: ubwc-rd
+      - const: ps
+
+  clocks:
+    items:
+      - description: GCC AXI clock of the encoder
+      - description: GCC QMIP AHB clock of the encoder
+      - description: Register interface clock
+      - description: Encoder core clock
+      - description: Encoder core AXI clock
+      - description: NoC XO clock
+      - description: GDSC NoC AHB clock
+      - description: NoC core AXI clock
+      - description: NoC AHB clock
+      - description: Encoder core APB clock
+
+  clock-names:
+    items:
+      - const: axi
+      - const: qmip-ahb
+      - const: iface
+      - const: core
+      - const: core-axi
+      - const: noc-xo
+      - const: gdsc-noc-ahb
+      - const: noc-core-axi
+      - const: noc-ahb
+      - const: core-apb
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: cpu-cfg
+      - const: video-mem
+
+  interrupts:
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  memory-region:
+    maxItems: 1
+    description: Carveout the firmware is loaded into.
+
+  firmware-name:
+    maxItems: 1
+
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    items:
+      - description: Encoder core GDSC
+      - description: MMCX power domain
+      - description: MXC power domain
+
+  power-domain-names:
+    items:
+      - const: core
+      - const: mmcx
+      - const: mxc
+
+  resets:
+    items:
+      - description: Encoder core clock reset
+      - description: Encoder core AXI clock reset
+      - description: GDSC NoC AHB clock reset
+      - description: NoC core AXI clock reset
+      - description: NoC XO clock reset
+
+  reset-names:
+    items:
+      - const: core
+      - const: core-axi
+      - const: gdsc-noc-ahb
+      - const: noc-core-axi
+      - const: noc-xo
+
+  video-firmware:
+    type: object
+    additionalProperties: false
+    description:
+      Stream ID of the firmware. When the OS runs at EL2 it owns the SMMU and
+      has to map the firmware carveout for this stream before the secure world
+      takes the core out of reset. The stream needs a domain of its own, apart
+      from the one the OS uses for the encoder's DMA buffers, which a second
+      iommus entry in the parent cannot give, so it is described in this
+      child node. Not needed when a hypervisor manages the SMMU.
+    properties:
+      iommus:
+        maxItems: 1
+    required:
+      - iommus
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interconnects
+  - interconnect-names
+  - interrupts
+  - iommus
+  - memory-region
+  - operating-points-v2
+  - power-domains
+  - power-domain-names
+  - resets
+  - reset-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,glymur-av1ecc.h>
+    #include <dt-bindings/clock/qcom,glymur-gcc.h>
+    #include <dt-bindings/interconnect/qcom,glymur-rpmh.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    video-codec@15200000 {
+        compatible = "qcom,glymur-av1e";
+        reg = <0x15200000 0xc200>,
+              <0x15240000 0x4000>,
+              <0x15300000 0x100000>;
+        reg-names = "top-noc",
+                    "ubwc-rd",
+                    "ps";
+
+        clocks = <&gcc GCC_AV1E_AXI_CLK>,
+                 <&gcc GCC_QMIP_AV1E_AHB_CLK>,
+                 <&av1ecc AV1E_CC_AHB_CLK>,
+                 <&av1ecc AV1E_CC_AV1E_CORE_CLK>,
+                 <&av1ecc AV1E_CC_AV1E_CORE_AXI_CLK>,
+                 <&av1ecc AV1E_CC_AV1E_NOC_XO_CLK>,
+                 <&av1ecc AV1E_CC_AV1E_GDSC_NOC_AHB_CLK>,
+                 <&av1ecc AV1E_CC_AV1E_NOC_CORE_AXI_CLK>,
+                 <&av1ecc AV1E_CC_AV1E_NOC_AHB_CLK>,
+                 <&av1ecc AV1E_CC_AV1E_CORE_APB_CLK>;
+        clock-names = "axi",
+                      "qmip-ahb",
+                      "iface",
+                      "core",
+                      "core-axi",
+                      "noc-xo",
+                      "gdsc-noc-ahb",
+                      "noc-core-axi",
+                      "noc-ahb",
+                      "core-apb";
+
+        interconnects = <&hsc_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+                         &config_noc SLAVE_AV1_ENC_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+                        <&mmss_noc MASTER_AV1_ENC QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+        interconnect-names = "cpu-cfg",
+                             "video-mem";
+
+        interrupts = <GIC_SPI 739 IRQ_TYPE_LEVEL_HIGH>;
+
+        iommus = <&apps_smmu 0x1880 0x0>;
+
+        memory-region = <&av1e_mem>;
+
+        operating-points-v2 = <&av1e_opp_table>;
+
+        power-domains = <&av1ecc AV1E_CC_CORE_GDSC>,
+                        <&rpmhpd RPMHPD_MMCX>,
+                        <&rpmhpd RPMHPD_MXC>;
+        power-domain-names = "core",
+                             "mmcx",
+                             "mxc";
+
+        resets = <&av1ecc AV1E_CC_AV1E_CORE_CLK_ARES>,
+                 <&av1ecc AV1E_CC_AV1E_CORE_AXI_CLK_ARES>,
+                 <&av1ecc AV1E_CC_AV1E_GDSC_NOC_AHB_CLK_ARES>,
+                 <&av1ecc AV1E_CC_AV1E_NOC_CORE_AXI_CLK_ARES>,
+                 <&av1ecc AV1E_CC_AV1E_NOC_XO_CLK_ARES>;
+        reset-names = "core",
+                      "core-axi",
+                      "gdsc-noc-ahb",
+                      "noc-core-axi",
+                      "noc-xo";
+
+        av1e_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-300000000 {
+                opp-hz = /bits/ 64 <300000000 300000000 300000000>;
+                required-opps = <&rpmhpd_opp_low_svs>,
+                                <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000 400000000 400000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-600000000 {
+                opp-hz = /bits/ 64 <600000000 600000000 600000000>;
+                required-opps = <&rpmhpd_opp_turbo>,
+                                <&rpmhpd_opp_turbo>;
+            };
+        };
+
+        video-firmware {
+            iommus = <&apps_smmu 0x1882 0x0>;
+        };
+    };
-- 
2.43.0

