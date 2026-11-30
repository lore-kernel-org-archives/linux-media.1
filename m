Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035804;
	b=4cRrspw3B3+9M6dBgQUqJsxUrviQMWGtpFT1lLDri1GHMDmpy/ggLme4S897hISG0hMs
	 zIyQtkghtCICv7b/OQGj7IgWzWrQFj/cR/CWWTb/b5v3eX7hknj2B9Bx8mDJ3AsgzIRHH
	 g0kkcqY3TqJvEk1OeERwdRHd5a9P/hkkmyYCFOIY2u5wfA8VUtF1QML5EU+Hf4udebfQL
	 6GaFWOldFZTzgPAxx5TTVuKkgHfJiobJyxBKXLGrkQRZqRwxfsD+qYK4ZoJCuf+J3wEY7
	 qey30TPSfZqo945Y9QIaPPHsnFYxq0aIZpi5dbOFPpRPjkngVcohLQ9CbXdiHc3fEeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
	b=VGDkYnPB75jGTcQynBu6xvVKUVgVwjlXvHoif4mNwZXHD129dfu9QXhZP/wqZiGZMmIY
	 fddkwYO2nJHcqxab/eD2X5PigbGbiIz+df6XhX823T4MitRBs0D9iHf3fKzdK4l1GRHvm
	 vUNvBKViR57cjf9OL8ZOgE/5LucOSPvhdT5UfAF2feZAMS7ymfX8FWPTG10+j6vjIP4j6
	 Nltmxju3sEcAo7jFJ6GvW/0giGOvjX231ZQIN2rv9cSq0Za1VMGhrvwMpxJeL9HdFghwW
	 N4vejDMPm3OGvPdMwgBJ69mp1oSkaFtcEv5UzqEYep+n0RJd9w2CENA10OWR/8Qx7QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ylk3ckFP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RHZzg8Y/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674CA606A33E
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674CA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ylk3ckFP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RHZzg8Y/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UwoX2375833
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FvB7ezT+Tnv
	Ugf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=; b=Ylk3ckFP7+EhvEO6yGmIEAeFkyL
	nxeY5R81B0dDPPpn0JppknHX6pU0uKP7/o/xxHX4CDvVg05Za05CbBrAbTFUTGy8
	srnKKxLYAiRjRvZqSD4T3ns+6WFH4i0JAMoB/xVgmtiww4ZfSE3B9Q6Ih4aazK11
	rz7Ytb5pXJm76ZlNtn1rrLsPOBugYjdK7UJoc4zpGm+19jJMtHz1JSjPIYn2E715
	3619OkefkKh7RdMLTPOvWjKgB7ECia+IsI4ODSn91b7/jelDCgxf3lbApYvBau6y
	trapD1h/ruY4+lgI0x0LWgNB194ZAw6oLA3OoVqgYATCA8ly+25XTuiTVTQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rbxm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:03 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so190751361cf.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 02:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035803; x=1796640603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
        b=RHZzg8Y/+/9vcOPqH9MYBEaHccYVU6pKzbCNI92umB+swHSSWT6WCI7Ac5YceQdJhk
         t2UgvDsop8VTcF+gY2id5meIBk3TTcrIc/W4/5wklaF5TdvwZ/UTibhE9X0aY7p0mqQc
         3ANDAg/CKNYnRxSUBXahyYxOKPhDeBDV81/X2Xkz4oCxInZltdeQR+VpR+12s9vbg4jm
         F6+DmRwgvruzjZkq1ZyT5MSgw52UpLfD+nGY8h0dc9iRXJYfGwWeaguVrfsqsF3McMRk
         W68AHyIdjwxrR80NF/5k6f9XWRu02Eb/NEnwMEyKEptkLliRD5pIJkeE+zd3rzrPmCtY
         ajNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035803; x=1796640603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
        b=JByK2VW7llnpU9kPt5S4rWHiceZuuhXu2zoXtPz31acOpVf7gbTaed2OxITFve8pnn
         RZCuTXOW71nAEyxbhNQlxobpwD3GQNIdcxkwIRfOrKCWa4IIhqFTsHBbXotTQfSv98/O
         Wbb5LEuNh+fD/r1DYgXHEacJI8E1VW52U0HaFGvj11lJhShQJ92BAEEQuQVikfz7iVyp
         m32ijdnjf3NQVl8GQiz+o4wv7RyI2BttACBl7FLWmDkumV6geItG1pIVW+LEHQ5aEJKA
         HYjwWuH19FCcMtvGXn/unSSzH8/6h2C12q6P59v2gZ6PEutg8TG0vnJT226MbVoLAP5e
         yfsg==
X-Forwarded-Encrypted: i=1; AL+hErE6xsgLFQZGLb4saQzZiHT7gLoFJaB+SB5J6AU1Yu8SKUL5FGmnDxxTqmod5VFIYdLxICz8N70atEk39w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+uoPh11rd+qBj0PdOPPX7iEDyUBpogM3tO97n7ESfrQYr4AUXS
	3nFyVU4VokKeDsym9mR3ETKtqq6mVh7ZkCCJBAlKqhBHMojFeXQjkofva2ig/2JnzKkV7F7aO26
	6NbnSkSQtLfL/TX0LM7FaUy21LyGxtDdsDKewF5TwV5WXZ7eEBCmLKV48srfdhpvJjA==
X-Gm-Gg: AZFdTZeCuARzTCBKy2QsX+VDR72xx0s5I6kq7yINhgIPq5gQajuQaUdEfqG9mIzeVEm
	iwRQR2dabPsAzklN4+vp/auOyzd9IFPPnLUkgnyLdn9gsJDhYjCZhiuqhLPurPrVJuMS9XuO/MT
	m0rNlAP8Vk7gMB4ba3RWG7I4qAg2hBTtv2OM0deE3oS5d/x2pYSdDrCZGVr8NjUsGNtrjA3jHHJ
	xD4wt637DeGg9MIz6FrjP8aXYBapN81fO8qLVx/C7w4Wv6UyXlEoZkEMBeQdnZDQMpfehFeflZ8
	zF+cYj3pSOoDIGQCEeAatRV600y1FcB6GDFrxqfA/PsoJaulZ8/jgfiI66KLw8nn/e9xPf6tYAI
	81MSAOzh+cBFr4kohbOiSGfCEA8L7xFxh4bev6GAm5EzVCVSMysdTaYTwk+zDO96/rzLvfkMang
	==
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr607671671cf.22.1796035802628;
        Mon, 30 Nov 2026 02:50:02 -0800 (PST)
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr607671421cf.22.1796035802201;
        Mon, 30 Nov 2026 02:50:02 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:01 -0800 (PST)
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
Subject: [PATCH 02/10] dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
Date: Mon, 30 Nov 2026 12:49:47 +0200
Message-Id: <20261130104955.1288089-3-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: ClYdJIka2DDdcUJIWYUTqesxxSfQE3wq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX6Os1IA3vE43G
 mdgdjM/yHhFbzW5FplsxaBBWa8Q/9uL2P4E7YDxZjnzVVhI1DXJmyviG/naLKD7875EIusUtNz1
 zPsKyUSsXCPEKhM01tdiw4v8rslKEBQ=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d54db cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=NPQDqd-LYjGnorX5ZkQA:9 a=a_PwQJl-kcHnX1M80qC6:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX6hROjv7p3UYn
 V4Sz2NvJ9vw3Wwfu1I/mZmWMZGAvYJHWdq6avxd9GiIjva6tAlnbpU0YyWuG38GEUJcpVtguJ2P
 +eN5tpfSfNTnHgiX4MXTX/i0YCmttO5VYDe/mBsQM1kwyQroaoQ3gcaWKyhWLieRKLlNOj5I2ig
 ypQvKkUi4o2x4v93UjgLWzv8HJgTsl3JA2G/ceQgXC2CSvisldV6d14b3OvJMLm1AbYmdHTMqBp
 itMKvnpqiruP2W0lVNDXPoA5j+vJCXi/eajEUtd43RiE3hUiBCzu0SFEj773vDEcjFhPBRGeLkq
 fbfC/Qv0+7vhUhbP9vMb/I3rcJh0xbhE5F9wP2SCwNM89AeSTIXXIa40EWGzpPcRSbjYo2ZC+a1
 A/33nwKo9V5Dqv1PK6+H2ZaLAlmNOwztDBJT1ABWoLwpL2sXM+hmKYRhfU2MIeDyHLSMQ0zFjAM
 AQ85iLd1g/zutTlj3vQ==
X-Proofpoint-ORIG-GUID: ClYdJIka2DDdcUJIWYUTqesxxSfQE3wq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC of SC7280. It is an interconnect provider for
the camera clients, with one node per camera NoC port and one node for
the camera AHB path. Compared to SM8250, it has no GCC camera AHB clock
and no camera core AHB clock, and the camera NoC registers are at a
different address.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 160 ++++++++++++++++++
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +++
 2 files changed, 181 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
new file mode 100644
index 000000000000..719b8e1ef577
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
@@ -0,0 +1,160 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sc7280-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SC7280 Titan camera NoC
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
+      - qcom,sc7280-cam-icc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: GCC camera HF AXI clock
+      - description: GCC camera SF AXI clock
+      - description: camera slow AHB clock source
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+      - description: camera NoC AXI clock source
+
+  clock-names:
+    items:
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: slow_ahb_src
+      - const: cpas_ahb
+      - const: camnoc_axi
+      - const: camnoc_axi_src
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: CX power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: cx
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
+    #include <dt-bindings/clock/qcom,camcc-sc7280.h>
+    #include <dt-bindings/clock/qcom,gcc-sc7280.h>
+    #include <dt-bindings/interconnect/qcom,sc7280.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac9f000 {
+        compatible = "qcom,sc7280-cam-icc";
+        reg = <0x0ac9f000 0x10000>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+        clock-names = "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "slow_ahb_src",
+                      "cpas_ahb",
+                      "camnoc_axi",
+                      "camnoc_axi_src";
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SC7280_CX>;
+        power-domain-names = "top", "cx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &cnoc2 SLAVE_CAMERA_CFG 0>,
+                        <&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>,
+                        <&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI1 0>;
+        interconnect-names = "cfg", "hf", "sf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-150000000 {
+                opp-hz = /bits/ 64 <150000000>;
+                required-opps = <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-240000000 {
+                opp-hz = /bits/ 64 <240000000>;
+                required-opps = <&rpmhpd_opp_svs>;
+            };
+
+            opp-320000000 {
+                opp-hz = /bits/ 64 <320000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_nom>;
+            };
+
+            opp-480000000 {
+                opp-hz = /bits/ 64 <480000000>;
+                required-opps = <&rpmhpd_opp_turbo>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h b/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
new file mode 100644
index 000000000000..4c7721fa503e
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SC7280 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAM_ICC_H
+
+#define MASTER_CAMNOC_IFE_RDI_WR	0
+#define MASTER_CAMNOC_IFE_PIXEL_WR	1
+#define MASTER_CAMNOC_IFE2_PIXEL_WR	2
+#define MASTER_CAMNOC_JPEG_WR		3
+#define MASTER_CAMNOC_JPEG_RD		4
+#define MASTER_CAMNOC_AHB		5
+#define SLAVE_CAMNOC_HF			6
+#define SLAVE_CAMNOC_SF			7
+#define SLAVE_CAMNOC_AHB		9
+
+#endif
-- 
2.25.1

