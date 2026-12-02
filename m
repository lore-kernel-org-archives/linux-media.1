Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206043;
	b=Qw5BFpx3LWFrW9Ec2vlJZaijNqTNmy2NBHqkCifm6B2539Eibh7VC6liv3oVQSsyupVC
	 Zds1zds0uKyujZf2lsIS9R1V5l9Lb4TBH6oUHxezfjDvkwtG1yCpE4QMNKYAhgVhphQEh
	 H3rsgl1Hagc8f5+S7F5AZtMgisfHw/IGs9JAH6EmiCZkUpjowVRfsiZBpBuIUxVUkDmeL
	 h8F5ODSOuRK5iE39V1hGCYS1GgN2VeT65Z2BMN4utduUrXpcQ6K8WNfFGDwUnb6cvTZ15
	 e4n7GMC7rSDJjqxakbb9eKS3H3yDrq4Y9KxAg9+6rHviAUSMQPVVmbsmgXdJdfETzlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PSbh77BNwETBt2qIxdX01BRDhxsLe6BKVlYuhTTdSQw=;
	b=liPU/wdc6ThEJ0JFcDiO310MwZOhQo85IDCFUKXhlhwfBIm2ivovELDsfve8gaDvm6S1
	 6XR8L0LwmXGUGo+BL+JlAnokv/IQ4G1uVG6Lp9qTCuYTO9RlQeEwrtV8N/kvrDyESE/Sz
	 rPrdlR9FxH8TkgYbbA4uFVzTGRWgd11UOKUQTSFpkZknyfMJcBhEnvu2KPryEb//Rvn5Q
	 AbVruicMcYLKpiQ1CDQ3637bhqTA7RuJtx3FlwYfX26VSmb9CfTsMoX26jB8SbPhNP3sa
	 Q6elt8/xK0k9S4H2icr33uHykGzlypEJRrjrG6Quy3ICBh2p4Jw8gP2G4IBohDu+6ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UQYo/5+H";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kU1QMIq5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C4D606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQYo/5+H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kU1QMIq5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9RI018878
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:07:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PSbh77BNwETBt2qIxdX01BRDhxsLe6BKVlYuhTTdSQw=; b=UQYo/5+HMGla9wgf
	X8Ach5uylRhcKSAtKo5OxYVOwWEjw9rkkSIV5/FTSunPExMosyRnLvDwGPhiiGz9
	7XAJ5FhbTyQ1GTs7FlAU6dyZuZUzDg4OGbXM5UbjpBbuH+yvonqUsZU/zmmqSMn0
	v/u5G34uBDjdO6H/W16U9KKT2x3o4+JeWlpqVDZ1H7HHtBEOqXBP/Y7RSzahgyfm
	UhphLPK0wswnGIMwmKYPwOQEbY/rrNZAn7k2EZ4UavivvxHozqeP4BbERRARmkwg
	+GNo0S9X32q5qtwV2jgbxx1dgS/Q1C+Pfbb/f+rx6JTUn1EFV/gd2zqrnorhglat
	vTM5eA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0ay8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:07:21 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a1db3cd3cso800362785a.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206041; x=1796810841; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSbh77BNwETBt2qIxdX01BRDhxsLe6BKVlYuhTTdSQw=;
        b=kU1QMIq5sENmkdBOpy0zQd3rpmJah51h0h72Gcg7ALAmTEZm5FENoRKGwWvBMiauGJ
         8bjNtbIJ3TRd7VI+28WyogY6ZHYqGMv5iREId1kiyWUmcAK2XM53TneJPIZHh2g4ciUD
         i+o4BRBgGdK56jnbgpIf8HFlpHVANfDqAIfKlNNYAym635tgM5X+h2EqF/tfoGCdtoCD
         y/B4jKgdrJUOzudgS9Dhr44irFXZh22CfPC5l4yUTvaIGB4XNwyIV8PeSdiGaNVR6zhe
         QUZkThZ4n1qvVAqbcIc1iGEld1E4BbO4OSsKampIQrXEnGletdW65cA32ajeKXuSLN6r
         SZ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206041; x=1796810841;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PSbh77BNwETBt2qIxdX01BRDhxsLe6BKVlYuhTTdSQw=;
        b=iP41h16pW0o4PW64ye+HoaYNmaZ5246K2Dd1I5mt+/r/cZm4jo5zpbj7v5pJuoeY0v
         N4WiJxPYK0gnu12SRyW9AnYGgQsmBgHB9nRafPxkVLdtpjITxaNcnZTFAXvm1FsunYDf
         fAhaTDvcPAlAlzH2oFYh5t75OziQR91Pa9GymLy+zHEWhnYngd6HhSlmRNEFDWz/QY+D
         9+etAAbrwzCR+thPKScV+2a8WKDcr+hR5qfWCjIQvFGgZLhCKXjuyMEZ1h/7+6q3aVAf
         5fmQc4zyrV6ervS85Z0rCRIwODuH0KzjisUnPoVByf0b/ka41KNirtcsdokAaumvamfL
         fUsA==
X-Forwarded-Encrypted: i=1; AL+hErEPcIch1YADSkIbVJ2f52+N65S7C14qqeCLCTn7nFlH1LQQTBtv6FdurzTC7AXl/J/V7Ypq7SF2Q3RSeg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y6UsCOFGxBxhbIHwAd4U6T+eCgi8BfI0XXshLJcfDjZAlCbt6
	4zfKtx9llzZbW6s+ft7HBZ5TenHAJoN/vaHfu5Cwb0tvTEE/zUkQGIiGZi482dMQJNnJVqYaSkI
	Yp6wy1WAMbtvELxRsoSoxGKU+1WHakd7IY5Mw22txk3lR4rBZ0yHefIqowstDDUE1otW80ZPOSn
	0l
X-Gm-Gg: AZFdTZdBHxRRcjuIs/82k93NNto0qe7Eitz1O5dfahIvq64VW6MlU+GVMkMnc9ZIsGb
	umbhM4dhyUsD1lp/KmMIw6E1Cxlv4XaskgdzWuPgwoXehAL3dMRQif6Ir6mnBuIC3ZlWib73AWi
	e7Fu3TS/EHeLIC8r3OM2yE7/jTWc8lZ0UyB31CssGaGdThwhjcLrLSHNi1myJY6RZBiFZ1zHmtC
	3ATJOnz8BO0D57A0zB+kl8HHaMkefauDF2zMWT4Cl8UcxIgsU/79h461cvSxJtb8+NyyP2+TcKO
	oawhvOJ8K/5nMBCozRcIzrQ180b98AHTsv43ol1ZGhxx9uNe0D1TpS211BJtsZ4nwmqPtpdG7Gb
	a2HYPtpvazCSwsDfBuTof8jmD5w+56iBuyFTUs3s0X8C4JivBrBE9MD1HOSh5EgyDi0MOWeyiYj
	27PRE/bXQy/AozgyDCb2CVYyiQbS2wigd/PfalyXRKkA==
X-Received: by 2002:a05:620a:4453:b0:949:6668:a8ca with SMTP id af79cd13be357-949bab46a64mr7140989485a.77.1796206040657;
        Wed, 02 Dec 2026 02:07:20 -0800 (PST)
X-Received: by 2002:a05:6214:f05:b0:921:b8cb:b6b with SMTP id 6a1803df08f44-921b8cb0cf7mr131256956d6.51.1796205632247;
        Wed, 02 Dec 2026 02:00:32 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:31 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:36 +0800
Subject: [PATCH v8 04/23] dt-bindings: media: qcom,eliza-camss: Add Eliza
 CAMSS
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-4-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=10241;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ztrwpMmLu50KhdSZ4VcqGTdVcHVyePP/J7aQdNwPtWc=;
 b=FV2t8G461BC6Cs8W4Bbk5eW3B6i49H44dIJo8WYJnNUAk3rAu4gFarCLhAc/MoTFA61MzmNvo
 5VdG5NWajfyCFB2AWYiNJeH134h+LyayNQfpB4YUAxPcMFY6dfgI9fB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXx0lZjPYYQ1NX
 ZbakCeU37S5lIZHl8PtxG2V7WGeiuLqeAhR8uz6+dOy/Lihi/L0GT4lNg61mpxeptv1jF0ZJAfx
 lbGWWFIeH7H+JEnt7DzGFI/7U8huj/W69+yrI0kuhy/Oog4Vqa1RpQUI3KV5dCx+uCl/+3+FlvT
 xe0HNWnArVye5a/ZoWHuPOGY1YLrCBBXq+HoKixlwGU19c6VQL+8IQwelt7kgbqAdaVvOUyyG6Y
 IBf6hdMBD3RTXrksd2KecS/D2i0pVORgUG72bj/0+CMwYTqDnLOKcSYUP4bYKGzxIXFZ/uje9o2
 9hgEFb/YurfghKWLkW526Ud7igFPmb3Y57sPGqzXbydP3Op5wZF+/eHXD3OMF96sQpNajjS7N+Y
 l4jLTy6dGKGxneML6GkCuILUcotNLZCEX+SQm1PN5LM5B44FTPH+sO+wiYpgbkVbj3tMeV3RTXO
 +BBlKTwm2/ZjKkjrwwA==
X-Proofpoint-GUID: diHo55b1UXFcJl8jFkUsQyiOwesk9DNY
X-Proofpoint-ORIG-GUID: diHo55b1UXFcJl8jFkUsQyiOwesk9DNY
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fedd9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=nzTIdK0Ps9Aro55Xt-wA:9
 a=PhjHnEHqanOwT8um:21 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX9cmLgj1YLq0g
 0NjDIvwM24wjOM6t58ZVxfd+FzcdIGy3glACpF1X92x8ldrdzyx/dY17bZbYq8CzWslKs1IB4uw
 Sv4H96KhElm6bvg8Exk6LgC5/zFl9hg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

Add bindings for Camera Subsystem (CAMSS) on the Qualcomm Eliza platform.

The Eliza platform provides:
- 3 x CSID (CSI Decoder, version 970)
- 1 x CSID Lite
- 3 x VFE (Video Front End, version 970), 4 RDI per VFE
- 1 x VFE Lite, 4 RDI per VFE Lite
- 2 x TPG (Test Pattern Generator, version 2.3.0)

The CSIPHYs are standalone PHY devices connected to CAMSS through the OF
graph, so they are not described here.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 .../bindings/media/qcom,eliza-camss.yaml           | 283 +++++++++++++++++++++
 1 file changed, 283 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,eliza-camss.yaml b/Documentation/devicetree/bindings/media/qcom,eliza-camss.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..3e28d61fbc22f263078e3b236a7959f26cd5a766
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,eliza-camss.yaml
@@ -0,0 +1,283 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,eliza-camss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Eliza Camera Subsystem (CAMSS)
+
+maintainers:
+  - Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
+
+description:
+  The CAMSS IP is a CSI decoder and ISP present on Qualcomm platforms.
+
+properties:
+  compatible:
+    const: qcom,eliza-camss
+
+  reg:
+    maxItems: 11
+
+  reg-names:
+    items:
+      - const: top
+      - const: csid0
+      - const: csid1
+      - const: csid2
+      - const: csid_lite0
+      - const: tpg0
+      - const: tpg1
+      - const: vfe0
+      - const: vfe1
+      - const: vfe2
+      - const: vfe_lite0
+
+  clocks:
+    maxItems: 21
+
+  clock-names:
+    items:
+      - const: camnoc_rt_axi
+      - const: cpas_ahb
+      - const: cpas_fast_ahb
+      - const: cpas_vfe0
+      - const: cpas_vfe1
+      - const: cpas_vfe2
+      - const: cpas_vfe_lite
+      - const: csid
+      - const: csiphy_rx
+      - const: gcc_axi_hf
+      - const: vfe0
+      - const: vfe0_fast_ahb
+      - const: vfe1
+      - const: vfe1_fast_ahb
+      - const: vfe2
+      - const: vfe2_fast_ahb
+      - const: vfe_lite
+      - const: vfe_lite_ahb
+      - const: vfe_lite_cphy_rx
+      - const: vfe_lite_csid
+      - const: qdss_debug_xo
+
+  interrupts:
+    maxItems: 8
+
+  interrupt-names:
+    items:
+      - const: csid0
+      - const: csid1
+      - const: csid2
+      - const: csid_lite0
+      - const: vfe0
+      - const: vfe1
+      - const: vfe2
+      - const: vfe_lite0
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: ahb
+      - const: hf_mnoc
+
+  iommus:
+    items:
+      - description: S1 HLOS IFE and IFE_LITE non-protected stream
+
+  power-domains:
+    items:
+      - description: IFE0 GDSC - Global Distributed Switch Controller for IFE0.
+      - description: IFE1 GDSC - Global Distributed Switch Controller for IFE1.
+      - description: IFE2 GDSC - Global Distributed Switch Controller for IFE2.
+      - description: Titan Top GDSC - Titan ISP Block, Global Distributed Switch Controller.
+
+  power-domain-names:
+    items:
+      - const: ife0
+      - const: ife1
+      - const: ife2
+      - const: top
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    description:
+      CSI input ports. Each port receives the CSI data
+      decoded by the matching CSIPHY.
+
+    patternProperties:
+      "^port@[0-3]$":
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description:
+          Input port for receiving CSI data from CSIPHY 0-3.
+
+        properties:
+          endpoint:
+            $ref: video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              data-lanes:
+                minItems: 1
+                maxItems: 4
+
+              bus-type:
+                enum:
+                  - 1 # MEDIA_BUS_TYPE_CSI2_CPHY
+                  - 4 # MEDIA_BUS_TYPE_CSI2_DPHY
+
+            required:
+              - data-lanes
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interrupt-names
+  - interconnects
+  - interconnect-names
+  - iommus
+  - power-domains
+  - power-domain-names
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,eliza-gcc.h>
+    #include <dt-bindings/clock/qcom,eliza-camcc.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,eliza-rpmh.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        isp@ac04000 {
+            compatible = "qcom,eliza-camss";
+
+            reg = <0x0 0x0ac04000 0x0 0x1000>,
+                  <0x0 0x0ad27000 0x0 0x2b00>,
+                  <0x0 0x0ad2a000 0x0 0x2b00>,
+                  <0x0 0x0ad2d000 0x0 0x2b00>,
+                  <0x0 0x0ad6d000 0x0 0xa00>,
+                  <0x0 0x0ad8b000 0x0 0x400>,
+                  <0x0 0x0ad8c000 0x0 0x400>,
+                  <0x0 0x0ac86000 0x0 0x10000>,
+                  <0x0 0x0ac96000 0x0 0x10000>,
+                  <0x0 0x0aca6000 0x0 0x10000>,
+                  <0x0 0x0ad6e000 0x0 0x3000>;
+            reg-names = "top",
+                        "csid0",
+                        "csid1",
+                        "csid2",
+                        "csid_lite0",
+                        "tpg0",
+                        "tpg1",
+                        "vfe0",
+                        "vfe1",
+                        "vfe2",
+                        "vfe_lite0";
+
+            clocks = <&camcc CAM_CC_CAMNOC_RT_AXI_CLK>,
+                     <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+                     <&camcc CAM_CC_CAM_TOP_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_TFE_0_MAIN_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_TFE_1_MAIN_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_TFE_2_MAIN_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_IFE_LITE_CLK>,
+                     <&camcc CAM_CC_CSID_CLK>,
+                     <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
+                     <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                     <&camcc CAM_CC_TFE_0_MAIN_CLK>,
+                     <&camcc CAM_CC_TFE_0_MAIN_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_TFE_1_MAIN_CLK>,
+                     <&camcc CAM_CC_TFE_1_MAIN_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_TFE_2_MAIN_CLK>,
+                     <&camcc CAM_CC_TFE_2_MAIN_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_CSID_CLK>,
+                     <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>;
+            clock-names = "camnoc_rt_axi",
+                          "cpas_ahb",
+                          "cpas_fast_ahb",
+                          "cpas_vfe0",
+                          "cpas_vfe1",
+                          "cpas_vfe2",
+                          "cpas_vfe_lite",
+                          "csid",
+                          "csiphy_rx",
+                          "gcc_axi_hf",
+                          "vfe0",
+                          "vfe0_fast_ahb",
+                          "vfe1",
+                          "vfe1_fast_ahb",
+                          "vfe2",
+                          "vfe2_fast_ahb",
+                          "vfe_lite",
+                          "vfe_lite_ahb",
+                          "vfe_lite_cphy_rx",
+                          "vfe_lite_csid",
+                          "qdss_debug_xo";
+
+            interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 433 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 436 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 457 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>;
+            interrupt-names = "csid0",
+                              "csid1",
+                              "csid2",
+                              "csid_lite0",
+                              "vfe0",
+                              "vfe1",
+                              "vfe2",
+                              "vfe_lite0";
+
+            interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+                             &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+                            <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                             &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+            interconnect-names = "ahb",
+                                 "hf_mnoc";
+
+            iommus = <&apps_smmu 0x1c00 0x00>;
+
+            power-domains = <&camcc CAM_CC_TFE_0_GDSC>,
+                            <&camcc CAM_CC_TFE_1_GDSC>,
+                            <&camcc CAM_CC_TFE_2_GDSC>,
+                            <&camcc CAM_CC_TITAN_TOP_GDSC>;
+            power-domain-names = "ife0",
+                                 "ife1",
+                                 "ife2",
+                                 "top";
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    camss_csiphy0_ep: endpoint {
+                        data-lanes = <1 2 3 4>;
+                        remote-endpoint = <&csiphy0_out>;
+                    };
+                };
+            };
+        };
+    };

-- 
2.34.1

