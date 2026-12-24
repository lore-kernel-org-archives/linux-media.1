Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091875;
	b=A1SiauvRFBV8UxYmFh/KB3/x3blhGrEHzeJDbFeOYw/77MAghzsc/7E5Ae95kLUvEgZm
	 UWLOitGwdGqV3lb/wybOQj3YlmVohrBYiZwyfEcGSVnNZqaq+4kgOkGYhdzIA4tsv6m6w
	 Bmr0VgPcr5C71+VavurPeYLtl9uihNY5R7HjIt7pqBSqEn7xIvANHQmCwg/jDlzV1NAbz
	 ZH9N2vPjrjBbJ6iJ7/f3KASHO4JekTeyUsLt+k1942b/pQNrO9QY6K6SRMi7rxM2n4Jpy
	 1f+D5vrq4GFUhmdXZA6heqc2f4KHZDjk6diCGt20Hd7y/RtTbZp1P7OCooDHnXtfoQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8NYkwpaxwEntUOYPV+Y4W6Mguxf4p86LhQr6BS7kNKI=;
	b=ddh/nennzybE15sT5I52Hk1nA5S7Ub5CGRIzdHX5yzYpkdO/PenULpUdHTasGtf4Qaz0
	 zEsZvhcVXy12/JYtaYf5fhsgULeX/eTYkG+AWPPxrnR/McmdyuE72b1riM7VuB8MLaV7L
	 2WppljOJnUYRg7VgS+1Mq+pQ9R1CJ0Iadp3SRIedCaVU5+DOXd2PwZ1iEBtPdJ24+EsRM
	 rTuNKmPU6FqF+RvaSyP+Q/tpMQaKc1mmHRXakTR8Pq0kKi5r/j7BbzjZEFA42Bf4HlHPD
	 qzrD0DU4GW6ar+DXykcdRHOTrH7GAjHVufhQtuY2OCwCjn/jJ7zkpZ9S5yczBkkJ7yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouPT3e5N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPZ2hLce;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00539606A334
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00539606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouPT3e5N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPZ2hLce
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5STdD3660805
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8NYkwpaxwEntUOYPV+Y4W6Mguxf4p86LhQr6BS7kNKI=; b=ouPT3e5NAG6bIajL
	YAIIRLOlLAutPgJSRHP/K/qyt5gGq4a3o5cZTd8+CTNIWzX4854SzSLAjc6h6bFr
	YERSxYBbR2WzUrCL5nRrbnreWcYIegDhzHNDmafP18y+OJ46KLprTwBJCJl9Asbk
	2wzgl3HEskeqOEALy2EdgYjlpIXrCVTZsxJIP+JUtNX6ROXyon3kLmfzquSHVT6R
	AG/AvBFKRipOsJrOGu2QJ9VdZvqI/qG+ySceeS1Wp/nukiJ4gVd25RUVgqsGEBjK
	gU0/5Pdhbn1L5PJHsbo/EevTl00PC5RJxHJgX32i2eRliUwZJA48Ek02wvEG1SN6
	Fo5PGw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcekdsk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:57:54 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1987689a12.1
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 21:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091874; x=1798696674; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NYkwpaxwEntUOYPV+Y4W6Mguxf4p86LhQr6BS7kNKI=;
        b=UPZ2hLcejPiL8pSwYi65aHg1dXZj1BzQAFdyWvasOFb5CTJBhVQyxci+fJL+r1Aj55
         o6msjcFCDsKQdU+/AtSYeUizgdq51gPGIlHrOQQmz46smbVGh12PBCzga9TyjuSYFrzm
         GjHzofTx59tToSiCwGMUlEdmktBpYTuuyKZMyLB0Sbd32IMveUVzH4/iig8KSBWFHiAY
         PO4CyCzYPD5GA8aplAOTFdmkM+F1uB1WhGlh+Nso23c7m2pbQS4M9ThkCjlbyOrub4jA
         VzPSQaYyRCR9u5ehiyz+w9Jv9AgPn7TmD2NT/b7ZRsLIsRrhusuy7YyUFtzJDW7hEP6H
         sYcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091874; x=1798696674;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NYkwpaxwEntUOYPV+Y4W6Mguxf4p86LhQr6BS7kNKI=;
        b=aVJTTjY3hfuf3igWoME0mt4+C/oTA1dHR7CMaTZOzaqNrfLfMiZpJboHK9IiVm1NID
         j8vc1pi/oPvHtnDdPiN+FIjp5SUV+HPR1stpvuSCa90bA/f+drSvX029zvFSJ0PAOsYB
         6jTP365KjX/grPS/gwjrM30r+3LjJaxxPYArJdUR4jGsc/X/tx8a/+SSG7AxxUMonWrO
         lIdU1KQBX4swkxckYtVPypVaPx583AQrEbF1QhhMZn3Za/LiyohHB5zU4A/CW4OERDL3
         NPLZaXOxCQJJEtjGuyelzmW/zSNLxvj4RQnUPSUprZD1+ewfhVQrtF12zwgyNpx0FxK7
         K3Xw==
X-Forwarded-Encrypted: i=1; AL+hErE/4wg8FM6kgGI7DVYA3uCBu3gJ+UF7nOT38b5M/eUJv2xOFBTigtLzcYyk34G+oguOYf+yKtDGDx0/jA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQLOVqhOA2kwNmQdbmo4Fa/qKAVyZls7yC/hwu7yd1MdBl7lUi
	Uqof+pbZ8LBFXj0ddmFttq+ButnQzlhnvJYBAt3aGte9gDt3FW2tEiQOHFXgIBuZygZSn9EsdgG
	BLQmw6kVVkOK5xZX9bGRkGckY5713BNB/450Hh0XK6hAOscC6+Lf1IRc7SSiFh/Al4A==
X-Gm-Gg: AZFdTZeVqJ86fv93Y3/AsteMnhXtFbQ5//+7wG7SR5ETumPxvpHKfWPI550PpPp9qS/
	eUUWO456nPqLUtKrygCGzJSlvBnID5K1L6o4j5jczK58IzY/R49dIs7ZhKqxMADddPpz8oU70hQ
	jIy+G5al+vnj2JXunwBcZUWsQbvmTgPkjxLdLJodjU4lXA3Ia4FHVezjndiE0i+WI8mb3gZ46Js
	Y9Uw8TYo1SbDyWQdXANCXdEU6EB9f3q4Ot7EDk/N9jP96ZSgY+Z+1r5w9HaTte1hu4wB3Jz2VlR
	2y1/cyDQrVVnXB6JlIL5HRsO+LGYaARZFpMbGyGU0WvC2665/EjGET++UG53lBrEBZvQNU4qfo0
	+3Xa0bbq+675+POaU2sOcrSllGMbtgOixcJB1MApjVybTtHb9MEbKOgEd/WoKLn1G2qxDUEJD0z
	jILhQiEOV/nxnN629mDDU=
X-Received: by 2002:a05:6a00:98d:b0:8df:f053:7236 with SMTP id d2e1a72fcca58-8f274daa0eamr7015474b3a.47.1798091873360;
        Wed, 23 Dec 2026 21:57:53 -0800 (PST)
X-Received: by 2002:a05:6a00:98d:b0:8df:f053:7236 with SMTP id d2e1a72fcca58-8f274daa0eamr7015458b3a.47.1798091872843;
        Wed, 23 Dec 2026 21:57:52 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:52 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:03 +0530
Subject: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=9949;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=WakrHLxbx4isx3kE5LpqLXlW3V5JOMzxkeJc3JzB2wY=;
 b=7kYYRDyFOhwYasYr7tUD7Xgrv/7md4krxzJdQMXsem5ngVgOic/qepNu8o305cCfzrPng0/vV
 Kb76aW4UvlsAv5jcVYUmxUE2ZDNVxbvV9Si9e0GDkSlJ03lE4YEG42a
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2cb462 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=vS1U3al2Kfd09dDMNe0A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: WAVLEPwZfmXsWbDAXIExIPfFNaGhEz_r
X-Proofpoint-GUID: WAVLEPwZfmXsWbDAXIExIPfFNaGhEz_r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXwhbjwFcyPo+W
 lFYKAoK8/XqZxbtG9jDxiyuWL+vkW9435ampBhLUczfmvx5GGHl9S9ZnYgznJimyUEeZ1hddSZp
 Jb3B1LpOVlJfpcrn83fLRn0kH24qyP0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX19CmS/6ZHSOa
 gDI5hanTW75b2ghm3jna/e3SzS4Hkwvi8KnGWuY2yO8Uez1D5Xt2+0uHsiCe3d0SJa+sd4DPYXf
 LHDLSRql09Jpxk3B6R1w7PWWGizsAkldWU1B6lG06bR5l1i04ZI9dV1SeVwXUR4F/c1CfzmRtma
 JvtLq5nGt4XLOXflO8Ln9XzKg08qNhiFcV71cU/OeuP5fu9l3O84zgsUlXnZKRTTHdRzS3YVI0D
 lP8AhLLpJWKmI/wJ5Nef1vS9jmuNiyQcmxN9uXHrlE6MEDrKi9RY9giD/CGUZiuX21OF5hUGiQ6
 OL2Jj16Bqy7/a8Qhe9i2kQcvy0vvx8QF5bnwRhmp2JQb76643jj1qxUvdBPDEDmQFwEa20qa6kE
 klNZmk/HTyD94VAx97wPbkDHMw0RqS77uSSpW/mNoXU3d5uwpF6+upW4Z0YK16IcqhnLlLyADBO
 Eg/OpWpBoJxmY4Uu2+w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Add a binding for the Qualcomm DCP VirtIO display function.
Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
indices, and connections to the external display chain. Firmware-owned
display resources and internal paths are discovered at runtime.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 .../bindings/display/msm/qcom,dcp-power.yaml       | 115 +++++++++++++
 .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 177 +++++++++++++++++++++
 2 files changed, 292 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
new file mode 100644
index 000000000000..7ece3c5b92b4
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
@@ -0,0 +1,115 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/msm/qcom,dcp-power.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Display Co-Processor power and VirtIO-MMIO host
+
+maintainers:
+  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
+  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
+  channel used for power notifications. The VirtIO-MMIO device is described
+  as a child in the DCP address space and references the DCP power domain.
+
+properties:
+  compatible:
+    const: qcom,dcp-power
+
+  '#power-domain-cells':
+    const: 0
+
+  '#address-cells':
+    const: 2
+
+  '#size-cells':
+    const: 2
+
+  ranges: true
+
+  mboxes:
+    maxItems: 1
+
+  mbox-names:
+    const: dcp-power-tx
+
+  interrupts-extended:
+    maxItems: 1
+    description: IPCC interrupt used for power-notification acknowledgements.
+
+  interrupt-names:
+    const: dcp-power-rx
+
+patternProperties:
+  '^virtio@[0-9a-f]+$':
+    type: object
+    allOf:
+      - $ref: /schemas/virtio/mmio.yaml#
+    properties:
+      power-domains:
+        maxItems: 1
+
+      display-subsystem:
+        $ref: /schemas/display/msm/qcom,dcp.yaml#
+
+    required:
+      - power-domains
+      - iommus
+      - iommu-ranges
+      - dma-coherent
+      - display-subsystem
+
+required:
+  - compatible
+  - '#power-domain-cells'
+  - '#address-cells'
+  - '#size-cells'
+  - mboxes
+  - mbox-names
+  - interrupts-extended
+  - interrupt-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    dcp: dcp-power {
+        compatible = "qcom,dcp-power";
+        #power-domain-cells = <0>;
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        mboxes = <&ipcc 13 5>;
+        mbox-names = "dcp-power-tx";
+        interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "dcp-power-rx";
+
+        virtio@9be8000 {
+            compatible = "virtio,mmio";
+            reg = <0x0 0x09be8000 0x0 0x1000>;
+            interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+            power-domains = <&dcp>;
+            iommus = <&apps_smmu 0x15a3 0x0>;
+            iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
+            dma-coherent;
+
+            display-subsystem {
+                compatible = "virtio,device34";
+                iommus = <&apps_smmu 0x400 0x2>;
+
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                ports {
+                    #address-cells = <1>;
+                    #size-cells = <0>;
+                };
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml
new file mode 100644
index 000000000000..a67c03ac29f5
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml
@@ -0,0 +1,177 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/msm/qcom,dcp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Display Co-Processor (DCP)
+
+maintainers:
+  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Display Co-Processor (DCP) contains a firmware-controlled
+  display subsystem. This VirtIO function describes its display interfaces:
+  INTF output ports connect to attached panels or DSI hosts, and interface
+  child nodes describe the protocol-specific interface, such as DSI.
+
+allOf:
+  - $ref: /schemas/virtio/virtio-device.yaml#
+
+properties:
+  compatible:
+    const: virtio,device34
+
+  iommus:
+    maxItems: 1
+    description:
+      SMMU context used by DCP firmware to access GEM framebuffers. This
+      is separate from the HFI transport context specified by the
+      iommus property on the parent DCP transport node.
+      The child context is used for framebuffer DMA performed by DCP
+      firmware, while the parent context is used for VirtIO transport and HFI
+      queue buffers. These contexts represent distinct firmware-visible DMA
+      address spaces and must not be used interchangeably.
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    description: |
+      DPU INTF output-only ports. The port number matches the firmware INTF
+      index. The corresponding interface@N child has a reg value matching
+      the port number; its protocol-specific child describes the display
+      interface. For a directly attached panel, the graph endpoint connects
+      to the panel. For a DSI bridge, it connects to the input endpoint of the
+      nested DSI host; the DSI host's output endpoint connects to the DSI
+      bridge. Each INTF index is represented by one interface node, avoiding
+      duplicate reg values when different interface protocols are used.
+      Unused INTF ports are omitted.
+    unevaluatedProperties: false
+    patternProperties:
+      "^port@[0-9a-f]+$":
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+            required:
+              - remote-endpoint
+
+patternProperties:
+  "^interface@[0-9a-f]+$":
+    type: object
+    properties:
+      "#address-cells":
+        const: 1
+      "#size-cells":
+        const: 0
+      reg:
+        maxItems: 1
+        description: DCP INTF index matching the output port.
+    patternProperties:
+      "^dsi@[0-9a-f]+$":
+        type: object
+        allOf:
+          - $ref: /schemas/display/dsi-controller.yaml#
+        properties:
+          reg:
+            maxItems: 1
+            description: DSI host index.
+          ports:
+            $ref: /schemas/graph.yaml#/properties/ports
+            description: |
+              DSI host graph ports used when a DSI peripheral is an external
+              DRM bridge. Port 0 connects to the DCP INTF endpoint, and port 1
+              connects to the DSI bridge input. Directly attached panels can
+              continue to use the panel child node and DCP INTF graph.
+            unevaluatedProperties: false
+            patternProperties:
+              "^port@[0-9a-f]+$":
+                $ref: /schemas/graph.yaml#/$defs/port-base
+                unevaluatedProperties: false
+                properties:
+                  endpoint:
+                    $ref: /schemas/graph.yaml#/$defs/endpoint-base
+                    unevaluatedProperties: false
+                    required:
+                      - remote-endpoint
+            required:
+              - port@0
+              - port@1
+        required:
+          - reg
+          - "#address-cells"
+          - "#size-cells"
+        unevaluatedProperties: false
+    required:
+      - reg
+      - "#address-cells"
+      - "#size-cells"
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - iommus
+  - "#address-cells"
+  - "#size-cells"
+  - ports
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    display-subsystem {
+        compatible = "virtio,device34";
+        iommus = <&apps_smmu 0x400 0x2>;
+
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@1 {
+                reg = <1>;
+                dcp_intf1_out: endpoint {
+                    remote-endpoint = <&panel_dcp_in>;
+                };
+            };
+        };
+
+        interface@1 {
+            reg = <1>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            dsi@0 {
+                reg = <0>;
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                panel@0 {
+                    compatible = "novatek,nt37801";
+                    reg = <0>;
+
+                    vddio-supply = <&vreg_l12b_1p8>;
+                    vci-supply = <&vreg_l13b_3p0>;
+                    vdd-supply = <&display_panel_vdd>;
+                    reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
+                    port {
+                        panel_dcp_in: endpoint {
+                            remote-endpoint = <&dcp_intf1_out>;
+                        };
+                    };
+                };
+            };
+        };
+    };

-- 
2.43.0

