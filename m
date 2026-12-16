Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448566;
	b=eq8HoY69U4WzyIGDofLaLZm0gIXBQaL26AEVvGKKNHSPquXkM74GlyRX+ywuZEQHakan
	 EntY10QvNX9hyCN5b2RLueh84i3e8el3bt4NXkLUmpbyYxZqtBH9tuopKW1NQG/MfZ9Gr
	 oHq1/uNCqVufkrex3Kf3cXaPciLc60SAQv4V4z0xCP98HrQxETwkBFcDvUody3bQgRZAP
	 LQ/IHCopZpLKlypJI9GP/Un9orHc8KU01H2VnCQpBRcpeHimxi48jpr3kSPimtVW094FZ
	 ZNTGTNVtFGkP1FcFuMkT1V3oCJ6rpOEarTvPNPih6XbieXM6t0I6t108Gt5kedab0vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=;
	b=fXogk339ZhjHqgcOd0RhZ0oe4gl4tDdOGMErdofrarkPPS2Nq7URS+N6lL1/pbJJEaS4
	 focicartr5OoQutTDej1glRI4o+qj3qxiMAw4IOVJYBR2YUJFvf/p0dor2MUWvwXqybuH
	 cl7Ob9PGU6hrWkfg/tLezCevptnDTff6rWE0kKvZrzKVVuwc2F4Rn3TjHgPTbjLW5qnap
	 Bd6XG+hAoPYx0g7VdEhhKE5R7sTbnZX/7j9b0B4ZY/dDNFYYDKoeL/PnQJovoDwlbyCPv
	 dSHfcn7S4iWhNR7C/s/xbzPSS4damBBAQhMmT5/VZ0BVaJrEPcsAQd1IJm4W39wbicQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NKIXe/7w";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwV4DN7V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183A9606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 183A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKIXe/7w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwV4DN7V
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFoxIY2893736
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=; b=NKIXe/7wqbZDaAuC
	y21m8jF7UXvlXfk4yuCfuNOqlbgZoWm0mWD/io7OGkgpJcbOHwMK6lbbzcS4OLps
	BvQIvt2oGdOJz6jTjOuQcj7eAZlqV69Dhm2UYrAchW99u7KIs/tbIHD8g6dJPRP1
	WpFUeDf+024OOmDN3YHywCbyicLYCIUGKpWeTeIcEPbFo+NDCeRZ8jU2IrX4AnLE
	PN3B3LFGwf7r+fmYCF8LjB2HpHG4BjJ3Q9tayd8PiH+GDVv7BWYf7UHJqcYXogCi
	wDWhXxO7L5uAG2kNs4j1//ZmXz+1WzvtiKfGDXHiDAjJAJhvcZ5bYhvuewXd1Q7R
	Dk7O5g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9csb86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:03 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389adbf78b6so220103eec.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448563; x=1798053363; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=;
        b=cwV4DN7VRMCsB6NA9w0/ZrmIQ4LRW6zJokC4TvaenyoSHc+V1C0VG1ls8i+kPtFqzy
         hlpAFoOhBxn2hDxU7bFV0Z9dx61f7Q6oa/h23XHaSEske9bbKKV4b+jXajWair+cc2fG
         2rdg9dTH9b7V4BR9eHQjdQduQZ+hjn6Ojx5cPzYqz6T6tboogXLWRvYv7vOKmLWokr9y
         jDEMVQOFerpmAJo9CAjeA6dkZ03lQKYMK6ClV9Y5g4Wj28TN6HXpF6OZwUYxIete6DY/
         W6TwaaSSvfuZYBEypmewkU+UANYGdsPgpt2a5SOnu1Bz6rufS2PmkW9u0bTzWJuNX3X9
         ui/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448563; x=1798053363;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKeGZpgdk2i8MXHNhZGXl/Ob2fR2i8WWS7EwMPBVaRY=;
        b=LexVsDiz+PPtdAms481Xgg5HQU4Gzrp4j9RLoIV4tCBp9fbH58mhmHTKiiB3qsaz/U
         CJtI4hYbDLEJt7E7IWe7cEXBUWyf10M3o2VIfxHRa845jPWC/o/f5bIf7Bf4mybt1D+u
         L/yK7tuNqhd0YPm4fP7PjjRe2FCgAJKfn+PIxr6Z6xVj6RNFlGiL0o22AlfV35lpUhZy
         zC79ZwC1A1UjGvxHhZ/7n/z035CpnzJbbjjqtuMxuubj+NLlp0l3h5cbsrWUGGH1GJx5
         zmgN+tV3jOh4u0z30ua4eUflZXzXfm3jg75yWM2oR4uwldHabVrlcz9N1DWllPCNsjC5
         a5Ww==
X-Gm-Message-State: AB4q+uHOKZA+6YipKMteTe8BASPXP461VWSPXWWvyHaI00ySxeTlyPA0
	Ky3kbgGMqHztu7uxttyb9NYe5gqwcCEiXgD52/eb7L2qsjl3hppjWSsS1UN+4QhancMnbGoW9yZ
	fZGPm7McoSnduhLdeY0tqKVkoHfIajN81EXeiI0mSHCYbLuR3OTSLVMHhxQCuc8qjkg==
X-Gm-Gg: AZFdTZdkvUyHNv8yUC//bFYXm2tKmtUyNYJ7+AsqiEdOf/8IkKNDdoOkruiTZ6s/Lt5
	28LwvlgtHVPYVad+E2zIHTpsln3EfhdA4bsG+INr2h/rfMVy601ON8kWa4r+a5FmGIGsJA2uKLK
	sb/hwktzDbKcwUsi0EpDj8NRT6wU23rUaOQBs5qAIo7bfsOpGcScigDB2aE6FyQHBmdBpXnKkue
	X+G7iDBW/oIWbctCWu2a1z9yK9lA4E+aZSLjtOXtNX5HgFAVy/V0k19gFGpxsqpQLtxogLSIsyY
	Whh1xXsitpn0/kj5wMQ69BlSrkwiZnV5oJoTuZsm3qd406580DX0F1rdSwhGal5kabYEZG1mbuE
	m7qfvZOdOo6anHMpP//hjHZqQmEPH6+K0xDp3kRqWZmuCe0rZWslTKU9EJqe+qZCQFoh2vjSSpa
	26Upe4lRk5eEWgDNQvrgIlPSab6gkdAcWEiA9rD4QuelCN
X-Received: by 2002:a05:693c:a788:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-38a54484644mr4679561eec.2.1797448563194;
        Wed, 16 Dec 2026 11:16:03 -0800 (PST)
X-Received: by 2002:a05:693c:a788:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-38a54484644mr4679502eec.2.1797448562517;
        Wed, 16 Dec 2026 11:16:02 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14919116eec.10.2026.12.16.11.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:16:02 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:15:56 -0800
Subject: [PATCH v5 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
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
Message-Id: <20261216-mahua_iris_enable-v5-1-524f89fa4c91@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797448559; l=6364;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=tk87SX32wWAmf+nMPVtRrrM2scUJySC7gy98uFDo7to=;
 b=r5C0YtV3NJGmLHLpGPsTszjrZ8HCKyq18oh9FFaR+wzOLJotE2uh9HE8jSwqvu1FlgEEqTeuN
 f1WFHjUT+poBkQgrw7mTLXmNK6FSEw9533Fr9mYmM/jZ2d/WzL6X5xK
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22e374 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ZjsRUOjYzCQhN9IHvjYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX/zvTvSvUqnts
 NJ+2Ees4v1LKQ6DNUoYv1sw8nXS3FVMeqMJNFKVy7v0Mu/DsQODdhzookayI2N4XfPN4azlfPts
 NPzyeRRtFR7JvsuV75sdrTHQCLVAChw=
X-Proofpoint-ORIG-GUID: 95s25yaOBon3NoZ6Bzz7NkxZoLgowWuZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX2Ng+lG3QQ4Eg
 llZsfVK7db3WPaFvxzkQTvtFits1rgxhQlaXwesxv402+aa1LpZNKP9vQgDu7brdVAAiQ5gJHA/
 wYlosgYr8HvRrIgiGWlOvkpDKX62n2WRvxP5K/ctH4EJD1pdiw5TvrKtJvetciUZlF+0INBRU3P
 3OAW13bMKAYKQonZ7SXhPeI7ryp0P7Qt8QhrP9pKMivo75pEfif/wMKhz/1TVUHcMjZHFwxV7S0
 SnmCPny37xaaxBMp2wvHJ6L2IfjH3pyvqKLFAtnlzNfjrW+Y2j9iiXZ4lieYQlwma9ljXmr0F8x
 iO6aNRk6rLl30UVX3j3UiNb7/2e9MH0bnKg49h1Z8DC+jRMP04r62uEDZzyk9bpSAOKtYoyrckN
 7UC8hdnzJSLGs2NgoT1w8BFQgFi8ObQcDHjSDaqkVCTvPb1UMdb2bKbyVadtSo07285s4YCTtz+
 iFr4nmvARP2/pp+/NGA==
X-Proofpoint-GUID: 95s25yaOBon3NoZ6Bzz7NkxZoLgowWuZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160076

Add a devicetree binding for the Iris3.9 video encoder and decoder block
found on the Qualcomm Mahua SoC. This is a single core derivative,
leveraging most of Glymur data with the clks, resets present only
for vcodec0 core.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 .../devicetree/bindings/media/qcom,mahua-iris.yaml | 201 +++++++++++++++++++++
 1 file changed, 201 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..9d02c05633c00134a585fd49e4cba125f8d74c30
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
@@ -0,0 +1,201 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,mahua-iris.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Mahua SoC Iris video encoder and decoder
+
+maintainers:
+  - Vikash Garodia <vikash.garodia@oss.qualcomm.com>
+
+description:
+  The Iris video processing unit on Qualcomm Mahua SoC is a video encode and
+  decode accelerator.
+
+properties:
+  compatible:
+    const: qcom,mahua-iris
+
+  clocks:
+    maxItems: 6
+
+  clock-names:
+    items:
+      - const: core_iface
+      - const: core
+      - const: vcodec0_core
+      - const: vcodec0_iface
+      - const: core_freerun
+      - const: vcodec0_core_freerun
+
+  dma-coherent: true
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: cpu-cfg
+      - const: video-mem
+
+  operating-points-v2: true
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 4
+
+  power-domain-names:
+    items:
+      - const: venus
+      - const: vcodec0
+      - const: mxc
+      - const: mmcx
+
+  resets:
+    maxItems: 4
+
+  reset-names:
+    items:
+      - const: core_bus
+      - const: vcodec0_bus
+      - const: core
+      - const: vcodec0_core
+
+  non-pixel:
+    type: object
+
+    properties:
+      iommus:
+        maxItems: 3
+
+required:
+  - clocks
+  - clock-names
+  - compatible
+  - dma-coherent
+  - interconnects
+  - interconnect-names
+  - power-domains
+  - power-domain-names
+  - resets
+  - reset-names
+
+allOf:
+  - $ref: qcom,venus-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    video-codec@aa00000 {
+        compatible = "qcom,mahua-iris";
+        reg = <0x0aa00000 0xf0000>;
+
+        clocks = <&gcc_video_axi0c_clk>,
+                 <&videocc_mvs0c_clk>,
+                 <&videocc_mvs0_clk>,
+                 <&gcc_video_axi0_clk>,
+                 <&videocc_mvs0c_freerun_clk>,
+                 <&videocc_mvs0_freerun_clk>;
+        clock-names = "core_iface",
+                      "core",
+                      "vcodec0_core",
+                      "vcodec0_iface",
+                      "core_freerun",
+                      "vcodec0_core_freerun";
+
+        dma-coherent;
+
+        interconnects = <&hsc_noc_master_appss_proc &config_noc_slave_venus_cfg>,
+                        <&mmss_noc_master_video &mc_virt_slave_ebi1>;
+        interconnect-names = "cpu-cfg",
+                             "video-mem";
+
+        interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
+
+        memory-region = <&video_mem>;
+
+        operating-points-v2 = <&iris_opp_table>;
+
+        power-domains = <&videocc_mvs0c_gdsc>,
+                        <&videocc_mvs0_gdsc>,
+                        <&rpmhpd RPMHPD_MXC>,
+                        <&rpmhpd RPMHPD_MMCX>;
+        power-domain-names = "venus",
+                             "vcodec0",
+                             "mxc",
+                             "mmcx";
+
+        resets = <&gcc_video_axi0c_clk_ares>,
+                 <&gcc_video_axi0_clk_ares>,
+                 <&videocc_mvs0c_freerun_clk_ares>,
+                 <&videocc_mvs0_freerun_clk_ares>;
+        reset-names = "core_bus",
+                      "vcodec0_bus",
+                      "core",
+                      "vcodec0_core";
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+        dma-ranges = <0x0 0x0 0xffe00000>;
+
+        non-pixel {
+            iommus = <&apps_smmu 0x1940 0x0000>,
+                     <&apps_smmu 0x1944 0x0000>,
+                     <&apps_smmu 0x19e0 0x0000>;
+            iommu-ranges = <0x25800000 0xda600000>;
+        };
+
+        pixel {
+            iommus = <&apps_smmu 0x1943 0x0000>;
+        };
+
+        video-firmware {
+            iommus = <&apps_smmu 0x19e2 0x0000>;
+        };
+
+        iris_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-240000000 {
+                opp-hz = /bits/ 64 <240000000 360000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-338000000 {
+                opp-hz = /bits/ 64 <338000000 507000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_svs>;
+            };
+
+            opp-366000000 {
+                opp-hz = /bits/ 64 <366000000 549000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-444000000 {
+                opp-hz = /bits/ 64 <444000000 666000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_nom>;
+            };
+
+            opp-533333334 {
+                opp-hz = /bits/ 64 <533333334 800000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_turbo>;
+            };
+
+            opp-655000000 {
+                opp-hz = /bits/ 64 <655000000 982000000>;
+                required-opps = <&rpmhpd_opp_nom>,
+                                <&rpmhpd_opp_turbo_l1>;
+            };
+        };
+    };

-- 
2.34.1

