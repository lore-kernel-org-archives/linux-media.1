Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329234;
	b=t5fS/gn11L3ogZsT+RkAV8t7pVgiViSqgvtVdd9Uatj/ppSIvkhttHg4S1po83fj3/uc
	 pCQtvK+3ICz6xYx6sATBdRSMBFckRFPSqxndZcvBY6IbygGCCuPdVXjPO4NdWiHbZXbN5
	 VeQ1Fl/+omqEwmxLLG2yEyIjTw2hohz1B/i+zwNQN9HdnVmpaaxkPUe5cEQFInfXnuqSF
	 axeyUHeMimV5IOdqyWZiQQTrygj4vWmMt3OcK41MaAXYRXC2/c18AJEwEIgkXPm+yANjT
	 PHCOeDtiEieB/s/MT+opXp6hkD8gJhM2j4T8QR42XNytaiYTQ20Qfw7VQUHPNWVghzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329234;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Uc5tK6L3M7c8ekZjNiLI2FX12UERkg0KxYY7ZXItgyY=;
	b=NKygObw+1MMvHLddyEepUPv6iHcFjch2GHIxT1m5FKwAjQJcdkiqVSKXMpLZsRi8eO0N
	 izRnDgttehS98ibO7W+rzb+FKrs/kYz+ImAMx7wxV4i3dxXeVw795xtxncUfmx4WCynmc
	 SJYCSjlDwaJpDFv8UaRbwtn3pOqHKrCFuxa6+Q5s7rIg2scGzlbo0Ff2La7w3gxA0v3pi
	 jb7AjA2wfqnN2OFw2J5xUG2mJccJIzjoA2gFHSgEhYINKA1Cwy48T44BIb59ZjqnuA3zD
	 G/cKT8HUfuktX+ht346I/Rwmg4Mh2PQboNwR7CP/9kVCLAA5+8S/0f9cVcIueYCo/eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EUxhX3oL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I6qoQgK2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F0F606A321
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F0F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EUxhX3oL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I6qoQgK2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cwQN3917762
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Uc5tK6L3M7c8ekZjNiLI2FX12UERkg0KxYY7ZXItgyY=; b=EUxhX3oL7F5u+NoN
	9NcYyjbK4Q1+XiiSeyi4uAaFW54NYSIhXBrzYsvbjHAsmLtEvkuUASbB4F2qObyM
	lBJjO7HtkH+0iaaF+EofuVoovurGRt9TyjsV6Mdrk8/SCc5bjvPOiHxWsRftMA0X
	ZTOUNDQf92ucyu9QmLYqiu/C2uaVtWZQZCsPHDsc/RXkwzecPGsux8/0OUZWxZgz
	4YZZLPDqxA8D1jHcR2dM3LmVLvuB5h/gx/Y4vBMNWEOle3zXMpX6i+/CWnfZDmWu
	2U2vN42bfu8fX5yM3eW0OxQOMo8TYf12rerzWFJVanpJnJILAG8itZSMyQfT3G7z
	lsqXQw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrpyw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:07:12 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923f6e82993so10716866d6.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329232; x=1797934032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uc5tK6L3M7c8ekZjNiLI2FX12UERkg0KxYY7ZXItgyY=;
        b=I6qoQgK2rL1PYydhcJSHp0f5jXUd/sqvtWvw9jYtZEWaZfhGsOUwm/c43r69cnFxyn
         Ps4gV3Fufh5rPnXhQrq1pTBkADLHSH7qCUimlMNEHTZU8H2/WNdigUxu11P67f0zTL3y
         LDn4PXR1Z/nkpE2tDD0NT6eXlRKtknbWtnE+n2Tz6Fk/NDPGuhHZjCaMuHBgWnHfmFPW
         Q6jyENCdD6n2lu5yCTpMcrDFrbhtD/AmWG586CHOPQ1DI+NzNIpH+CuQtND3+DXTAZhA
         zjfpNGVXRD40jrCgVIik/EHpv69DrdWrS3RQ+2yXVG2eBLAd5rtI4q54gJN3TC3MDp/B
         n50A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329232; x=1797934032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uc5tK6L3M7c8ekZjNiLI2FX12UERkg0KxYY7ZXItgyY=;
        b=ChwEXcPjRP4bl7LF9k2I66gg2mIJs00oP4QpO154iP5UR7S1aELWMiqfY/Ur8QDrDE
         NMSQpfcnH8d6PBAZLNm6gYwuvOY0ZeMaL03wgpS2SOp9xy8ApIUuTECOHG2bmwYlMIoY
         M9h436ulMFRGzenqloKTpFJrf1GMVydArYDD/rErtsagRmNqB/1bKckkQAU4gLhuyiUt
         G+09cSVpnrNiHW4Suzai8O+LmvHeVZevdxSUXoUQ39Ue6uM1NavdkfoiIiRGY3GkMcME
         0lygtbGThqSKkbvrNnKwL3MWAHIXa3k0DjrbI+j4gfAuu1zmNcFqTBBq6aLtJObjM6nP
         Sf0g==
X-Gm-Message-State: AB4q+uHo+NtXNLott41XcA3a0dvaUI1AGvD+fVfkVF9N9GWEEKhyC/5h
	XXOowrPQ0VFNTp6yDStfK0iWclDGLzIYfef11tRC0/bvLO0fiBG+riP1z5kyyi0R79ByIyxIpxJ
	Esd45NMxorIj02FNpWK7ZG4X4EDl0urPSoQyA12k7hEqOdeGXktkwyHZ09slq1P6QMA==
X-Gm-Gg: AZFdTZdJbUgFaMBLFIoPxDCO82N7aIk54C8WdhPWc1RFcFnpdALLUH9DFHvbagWixiZ
	oV5eIbRxICnLTWXj3Y4AbuS0xrkTpoVmEBosqZgPOl2DUqo8oc5Fd2U8dfXKnZDuw4YOnFLq3Cn
	BLeJa8RoS9jU5Egtt6aQEkCldMKXdvL/lMYv5v9MI5GdFtrek0GG9D3Z8b5y3nxYUBcSYHIG9G1
	nUlHwnYYr9atAFx9nJF0P1J9v0fHodkDHFABf809IoTh3k39qlrbrrxzDSsRqtE5s5BlH5uDM15
	iQF8hyceMZn8pp9hbgudHmlE+RLMD3nWOz/B6yF82DMNtf67fevosvc9cpK1C5Nf4K5hYX5w18O
	RDFijRVZaMIzt/ZmMqBp+W7mmzOCkz9WrsRR1o4BJQLkMYpLuGqPzRw2ynIdVUPnXSecpdqxofr
	M24mxSdc+jB89WgJNrnTS5G5yuyPnYyJqSsFRGwHisoa8JMkOkm9xptnE=
X-Received: by 2002:ad4:5c89:0:b0:923:f350:767b with SMTP id 6a1803df08f44-92423b3bb5fmr29416496d6.32.1797329232079;
        Tue, 15 Dec 2026 02:07:12 -0800 (PST)
X-Received: by 2002:ad4:5c89:0:b0:923:f350:767b with SMTP id 6a1803df08f44-92423b3bb5fmr29416206d6.32.1797329231597;
        Tue, 15 Dec 2026 02:07:11 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d6111sm7282006d6.7.2026.12.15.02.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:11 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:06:49 +0800
Subject: [PATCH v2 1/5] dt-bindings: media: qcom,nord-camss: Add Nord CAMSS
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
Message-Id: <20261215-nord-v2-1-eba48ff9413d@oss.qualcomm.com>
References: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
In-Reply-To: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329219; l=14785;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=P7Th0EwMRHspMpzXAOpBYAu6VBzYBC/7vC79EPGtynA=;
 b=vqEu8zmG8wKHQWkQ+2jGTWI+ffjraKWjZWDZz8tjQpIkJpMSqAJE4QlIOOrzUxzMlMWJEllW3
 8Q5OzRPT0zcDD5Udjrb0Gywe1t4kGG4rt5ldCnKpO68qrax0bANKmEQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: Vyf0QEMG6-LPROCSkIrMf2ln-7cIMED2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX2Gw716jauuNU
 I4GzSzi6AwsP86OnCg0MffmfdK454t8yx7SjeuayiIIkc8+uQqI4miW2aIkohmH9zDuoQFXuRAb
 fjK3s+QrVzhBaLpnMqGONSIqhc7r0MY=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b211150 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=7Lj6VqmjGphfb2gh5wsA:9
 a=GkTlIp5-W5FC3LvQ:21 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXwbr3EqQ/p+A6
 E5+DdJUHUVWvg9mFuKpkftRjwWN5AXVqAND541yU+pCLDivd2ZEMh7M2eEkposid+3QzpAs50Qx
 r1UiqaVA6ns31S8L64b3wHxMovDRTulPYZjQinrsO6drNpemSlhQnqVoyD8KEoSurp5VvuJmPqi
 cLH6imxAWtgqr46PmBbvi42YSvKJCQTe+c14/Kelld9EXK7bGD1q+NaPCbPk6lXHvxXQGmFoBV8
 l0jKlN+AdE3JuceuN22bvfrttMAgNJ9yVOPKIF+aOxP57AwwMzTzzMf04/OteXKYtr74P7CT0yj
 F9QuV4ZaiHLwVvsMAsEHrZcTdQsbTpipit07XLG2Glpx/PkcenMCVwEra3sQAmBucJG8JNlc089
 AXY66odHILtDHj7oAVup6isfTNLsVPgQslnVnupcxpfBIVy499eZqHhhA5LuXZgB/kYSb2zrFro
 Rlo/3NbrBHhdKUk4tPQ==
X-Proofpoint-ORIG-GUID: Vyf0QEMG6-LPROCSkIrMf2ln-7cIMED2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

Add bindings for the Camera Subsystem (CAMSS) on the Qualcomm Nord
platform.

The Nord platform provides:
- 5 x CSIPHY
- 3 x TPG
- 3 x CSID
- 10 x CSID Lite
- 3 x VFE
- 10 x VFE Lite

The CSIPHYs are separate CSI2 PHY devices that carry the PHY supplies,
so CAMSS itself has no supplies.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 .../devicetree/bindings/media/qcom,nord-camss.yaml | 394 +++++++++++++++++++++
 1 file changed, 394 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,nord-camss.yaml b/Documentation/devicetree/bindings/media/qcom,nord-camss.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..9abb3253623111f1a5eaa264fcad544cdecdcf0e
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,nord-camss.yaml
@@ -0,0 +1,394 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,nord-camss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Nord Camera Subsystem (CAMSS)
+
+maintainers:
+  - Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
+
+description:
+  The CAMSS IP is a CSI decoder and ISP present on Qualcomm platforms.
+
+properties:
+  compatible:
+    const: qcom,nord-camss
+
+  reg:
+    maxItems: 29
+
+  reg-names:
+    items:
+      - const: csid0
+      - const: csid1
+      - const: csid2
+      - const: csid_lite0
+      - const: csid_lite1
+      - const: csid_lite2
+      - const: csid_lite3
+      - const: csid_lite4
+      - const: csid_lite5
+      - const: csid_lite6
+      - const: csid_lite7
+      - const: csid_lite8
+      - const: csid_lite9
+      - const: tpg0
+      - const: tpg1
+      - const: tpg2
+      - const: vfe0
+      - const: vfe1
+      - const: vfe2
+      - const: vfe_lite0
+      - const: vfe_lite1
+      - const: vfe_lite2
+      - const: vfe_lite3
+      - const: vfe_lite4
+      - const: vfe_lite5
+      - const: vfe_lite6
+      - const: vfe_lite7
+      - const: vfe_lite8
+      - const: vfe_lite9
+
+  clocks:
+    maxItems: 22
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
+      - const: tpg_csiphy_rx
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
+    maxItems: 26
+
+  interrupt-names:
+    items:
+      - const: csid0
+      - const: csid1
+      - const: csid2
+      - const: csid_lite0
+      - const: csid_lite1
+      - const: csid_lite2
+      - const: csid_lite3
+      - const: csid_lite4
+      - const: csid_lite5
+      - const: csid_lite6
+      - const: csid_lite7
+      - const: csid_lite8
+      - const: csid_lite9
+      - const: vfe0
+      - const: vfe1
+      - const: vfe2
+      - const: vfe_lite0
+      - const: vfe_lite1
+      - const: vfe_lite2
+      - const: vfe_lite3
+      - const: vfe_lite4
+      - const: vfe_lite5
+      - const: vfe_lite6
+      - const: vfe_lite7
+      - const: vfe_lite8
+      - const: vfe_lite9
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
+      - description: S1 HLOS IFE non-protected stream
+      - description: S1 HLOS IFE_LITE non-protected stream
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
+      "^port@[0-4]$":
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description:
+          Input port for receiving CSI data from CSIPHY 0-4.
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
+    #include <dt-bindings/clock/qcom,nord-camcc.h>
+    #include <dt-bindings/clock/qcom,nord-nwgcc.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,nord-rpmh.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        isp@9b32000 {
+            compatible = "qcom,nord-camss";
+
+            reg = <0x0 0x09b32000 0x0 0x5800>,
+                  <0x0 0x09b38800 0x0 0x5800>,
+                  <0x0 0x09b3f000 0x0 0x5800>,
+                  <0x0 0x09c32000 0x0 0x2000>,
+                  <0x0 0x09c37000 0x0 0x2000>,
+                  <0x0 0x09c3c000 0x0 0x2000>,
+                  <0x0 0x09c41000 0x0 0x2000>,
+                  <0x0 0x09c46000 0x0 0x2000>,
+                  <0x0 0x09c4b000 0x0 0x2000>,
+                  <0x0 0x09c50000 0x0 0x2000>,
+                  <0x0 0x09c55000 0x0 0x2000>,
+                  <0x0 0x09c5a000 0x0 0x2000>,
+                  <0x0 0x09c5f000 0x0 0x2000>,
+                  <0x0 0x09a92000 0x0 0x400>,
+                  <0x0 0x09a93000 0x0 0x400>,
+                  <0x0 0x09a94000 0x0 0x400>,
+                  <0x0 0x09ab1000 0x0 0x1c000>,
+                  <0x0 0x09ad1000 0x0 0x1c000>,
+                  <0x0 0x09af1000 0x0 0x1c000>,
+                  <0x0 0x09c34000 0x0 0x2000>,
+                  <0x0 0x09c39000 0x0 0x2000>,
+                  <0x0 0x09c3e000 0x0 0x2000>,
+                  <0x0 0x09c43000 0x0 0x2000>,
+                  <0x0 0x09c48000 0x0 0x2000>,
+                  <0x0 0x09c4d000 0x0 0x2000>,
+                  <0x0 0x09c52000 0x0 0x2000>,
+                  <0x0 0x09c57000 0x0 0x2000>,
+                  <0x0 0x09c5c000 0x0 0x2000>,
+                  <0x0 0x09c61000 0x0 0x2000>;
+            reg-names = "csid0",
+                        "csid1",
+                        "csid2",
+                        "csid_lite0",
+                        "csid_lite1",
+                        "csid_lite2",
+                        "csid_lite3",
+                        "csid_lite4",
+                        "csid_lite5",
+                        "csid_lite6",
+                        "csid_lite7",
+                        "csid_lite8",
+                        "csid_lite9",
+                        "tpg0",
+                        "tpg1",
+                        "tpg2",
+                        "vfe0",
+                        "vfe1",
+                        "vfe2",
+                        "vfe_lite0",
+                        "vfe_lite1",
+                        "vfe_lite2",
+                        "vfe_lite3",
+                        "vfe_lite4",
+                        "vfe_lite5",
+                        "vfe_lite6",
+                        "vfe_lite7",
+                        "vfe_lite8",
+                        "vfe_lite9";
+
+            clocks = <&camcc CAM_CC_CAMNOC_RT_AXI_CLK>,
+                     <&camcc CAM_CC_TOP_AHB_CLK>,
+                     <&camcc CAM_CC_TOP_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_TOP_IFE_0_CLK>,
+                     <&camcc CAM_CC_TOP_IFE_1_CLK>,
+                     <&camcc CAM_CC_TOP_IFE_2_CLK>,
+                     <&camcc CAM_CC_TOP_IFE_LITE_CLK>,
+                     <&camcc CAM_CC_CSID_CLK>,
+                     <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
+                     <&nwgcc NW_GCC_CAMERA_HF_AXI_CLK>,
+                     <&camcc CAM_CC_TPG_CSIPHY_RX_CLK>,
+                     <&camcc CAM_CC_IFE_0_MAIN_CLK>,
+                     <&camcc CAM_CC_IFE_0_MAIN_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_IFE_1_MAIN_CLK>,
+                     <&camcc CAM_CC_IFE_1_MAIN_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_IFE_2_MAIN_CLK>,
+                     <&camcc CAM_CC_IFE_2_MAIN_FAST_AHB_CLK>,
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
+                          "tpg_csiphy_rx",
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
+                         <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 19 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 17 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 15 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 13 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 11 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 9 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 7 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 5 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 22 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 21 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 20 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 18 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 16 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 14 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 12 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 10 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 8 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_ESPI 6 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 795 IRQ_TYPE_EDGE_RISING>;
+            interrupt-names = "csid0",
+                              "csid1",
+                              "csid2",
+                              "csid_lite0",
+                              "csid_lite1",
+                              "csid_lite2",
+                              "csid_lite3",
+                              "csid_lite4",
+                              "csid_lite5",
+                              "csid_lite6",
+                              "csid_lite7",
+                              "csid_lite8",
+                              "csid_lite9",
+                              "vfe0",
+                              "vfe1",
+                              "vfe2",
+                              "vfe_lite0",
+                              "vfe_lite1",
+                              "vfe_lite2",
+                              "vfe_lite3",
+                              "vfe_lite4",
+                              "vfe_lite5",
+                              "vfe_lite6",
+                              "vfe_lite7",
+                              "vfe_lite8",
+                              "vfe_lite9";
+
+            interconnects = <&hscnoc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+                             &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+                            <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                             &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+            interconnect-names = "ahb",
+                                 "hf_mnoc";
+
+            iommus = <&apps_smmu_2 0x1401 0x20>,
+                     <&apps_smmu_2 0x1460 0x00>;
+
+            power-domains = <&camcc CAM_CC_IFE_0_GDSC>,
+                            <&camcc CAM_CC_IFE_1_GDSC>,
+                            <&camcc CAM_CC_IFE_2_GDSC>,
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

