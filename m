Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954519;
	b=t4THj52HYR5vf9NAiKyvPW6Wdrs6BotnfezQaEiSQScV19lrtpJylVQrAKvslcb9j9sV
	 at+L7naVuGhgEpbuSLPyF+jbZdg0La9SBNy2Jd7ze7x6ZPWvyq50ow2dDFVJ9KbvEM99g
	 abdJxtcDP85QPr31/MOpwxgreGcTmn4zLOr+mnVUm16qMCHk/okqNls1onj2lDikO9ZjE
	 s+eE0gi9+YpFYhUGQUrq4ZTVFQ/6Aol0gGByoMaFrvDoy/o1fQOyIoLw2V9Ez5QPM83qT
	 XNyT+Xfi//KVFm9OV4mx2oh5dd81KIYD/lgo0Uah75IzLdJg7rOPKE6UXXV+LIdCUow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
	b=xBiLEpVoBJ/2WGjikPFfq9f+HzshU0YrIqne0EYOQw+0TOY4rYB04xzPviwEQPbpJ5+m
	 H5ZmJor3KEnVkaF+Bvm7irPFQItbQCyoT9jHN3rqzNQ63aCaaGunXmdRFzeKWBdJWNOQ+
	 2GeehMmAPrSGi5Um4JOrvSEmGFrl9YL5sOkwu+isZ3FPf9lnE24y5venkQgS6Wh4NOBxy
	 uLDFD5MFp7uDkJ50pMH5rVKtTxzJSE5T9dEN6Bn1YV7njLpzD+6D3UL3yfjJ84RRc+ec6
	 DnliUzZ8C5mJrFKz8HV65Izc/EZghkaSSmjZbiNOA12XbT+sKm/AkJLZyLtQj+Kf6Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="E9/JFg5G";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USdGl8oX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA3360A260E
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA3360A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E9/JFg5G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USdGl8oX
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELV8x3716698
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=; b=E9/JFg5GKIda6MPS
	XsKrh1wBL0xIN7J18BFETi4T79uOTkXKJAWMQbjhMO6PDq6zGlHRN9Vi+TrLeI9y
	WMrUtYpSn+N6NYSeD1b57FKk6bCQdIAs9zJ6HPboMZv9VYCrcmnu7Td2LBKFub3m
	89m/QVNCiwQo/Rfsdl3H3CLEBhSMhmrnMUVOZEIGZ1rQ89eCuPF/tBK3rshm4iBA
	1cZd1Fkvw41b8hnuJegdqKvTj7RbjcImStC7fJf0likn6RKkxezwLjIuobEy5k30
	G8yD4sVyi+KNZNO+7sdXrfm1D5oEfopWKkM7P4Ltr3AZj62aS/7+lD1Hrm/TxlbI
	3MNryA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj29aa1r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953c4593936so172730085a.0
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 07:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954517; x=1798559317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
        b=USdGl8oXrUGkoTWchWY3BB4aZ1tat4wP8EE0gBFnX+594yYMsO/yq3zutDttOOp7Mj
         taQSIcyv8CXCh/rV4ZWgjTD8geYUrUfkvpz8uaLPPJJUjWMhxdGLlQ2iJ17CFjrZD8IW
         EhC3ye3q0zeLojm/VxlQ/J9NGPMKgQKn66EUNYN0h1GW/4SAKV3f2/OSxex4p1FGtmrl
         pnmkurB4YhyWrnJW9aJXmhLiwe/MK/uIi2zzKfaVg0eW77Ocyiame3DsUTPXJs1wXmto
         wsg1pHi2AtmD/ElKSCHeMCHeJe+df/ajcT9XTu6DUNMTdnSZgS8BnMWyBKZRasNkFzZk
         MBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954517; x=1798559317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
        b=dzcPD8d4tRuEN8Jm9pxcjgbNy6T9+p2WtegMx8Npmu/XmyWtol7w/B00q8hXnORaTG
         8hCkYbCo+qFgbaRogx//RVzjxIzrSoTmhEmhb3FZszOEEBOccZGSoxIeP7Te3BfX2egA
         Jq6i7M0PTZ/qv//K/ieUu4Cto7xceMAZ84gPHzG6zvt2TFpZA7fcoJ7Ytfk7Lszl3WRt
         ArfA33UrRCEE5g3EGS/L+FYa+cmA2CNH8NCRhfAwBLF+TwqdP3c7kCzuFXrPtwe7ZB2l
         YQQaGMp+mgeWo0RvLfiBXzS0Yx9ntPcSYf+1KJWvTIpNBHMLBn5ljPQxnKzPKubFxGHU
         2X/A==
X-Gm-Message-State: AB4q+uE1SW2+YI4ctWjRtC+HvH6vEngItSV4vTtGz3Fpmt56z+g4X+O8
	Q9gS4exKcFQy3HJZ2SkhcNtr/xVBaxK0fz02UbCFWV+95UYdVGMcFi3yOxY0GYAKUEJcSST5FVM
	hNWnIX/lZRR/9CEovsS7bhku3vu2JefC4le1N3Jp7To4B/JMbIr5jZL7t0RIWFw5u2g==
X-Gm-Gg: AZFdTZfAmT+0sKwxBI8HyuDzb6TsthFuUGq1SD9ylxT2ZTQd4hz9fhMxi59spZGcqRx
	BtnVHZ4u/M7sFqdXc+lNiywoEddlh8FrJ1oJ1Vu7iBFMV/3JdhDRGGJwXvftVMpVc5rdj3QWQPP
	PPUGrCX6cZEWwHNYgGoRFgoQFjYkTOwKHzBluvxluygDIm37lPhxGuXbh5Yom+hkeZ88qFaFhIx
	qKGlxlrY9/OaA4MHJWkOQqJrJzXm5UXrimLOr8RmxpYFFBPEPY8CFcX0VqkiAJpJ26e7KOfDteb
	GIk8lNXSdISDu7vNDivOjRe0XPeh/6BNJ+Op6oxRuVE2gdWq+npXBkTtTaaXnwI8QMp7nMwKmEi
	2XGPUmWSKyFwg5xplWp8keKWA5y42LIO6hUHa/Z/+h7+jf4GSxKBtWT/OcYM2Qx3WyWjeASrVV5
	kamwIIxb6M07NZ+kZ8dA4EwDMEdSLmGwKvaaV890e/vXlbQ997Qvaw8JKKejahP6F873e5Wn5uG
	Ybwe5TrkSJxOg==
X-Received: by 2002:a05:620a:f04:b0:94a:934:6e97 with SMTP id af79cd13be357-9562be121f0mr391381185a.50.1797954517022;
        Tue, 22 Dec 2026 07:48:37 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:94a:934:6e97 with SMTP id af79cd13be357-9562be121f0mr391375485a.50.1797954516514;
        Tue, 22 Dec 2026 07:48:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:27 +0100
Subject: [PATCH v15 7/8] arm64: dts: qcom: shikra: Add OPE node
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
Message-Id: <20261222-camss-isp-ope-v15-7-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX8ZPTvHtrk4Q8
 OGYaWFmIPiS5kQ39Y+7qafY8B74wSd6vfeW+FKFwf6FOs/aEtqWpmOWUQwd0D1Qofb36w9iO7v4
 rS4ZODPFJmVkMTR/mGydfOI42ACwies=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX2B0aSLVLWpyQ
 UWF0xBgPitW/Z/BGe+CTDa6xQZ02SWe+I3m0fSkkR70w6S/WA3Njt++C3xkU0AGeZuSMyCqnF2z
 NRcAoZTXJWTvEnD0UYjnQlUBnncuW12wkRK68STxBkRTzCx5RJeNCb4TIO1ojK9HXlCrFBQa7vk
 X6PMIIvOsD7jxkukTrJ2BHVdNIxqIfLH8mtL7p4rfgUvKq4KL1pT/Qqe90bZlsZxBI7fTjqH2Aw
 xvkREHTFBaewslzlWqaOJXpudPiQStCNMKUWImQM6lswizxWXejMPFdZ5lT41m9JezP/gF7/2td
 oW+DVbAvHPMerNV5ufV3V6TLJr03rOZMoDsD+3GtMKDbXXFRSbMuUiFXp1HnNfHNUttvcWCJnSQ
 0mj0F+aMAUozR5nLYAmnJlhho2Jq19QqUG02P3l6og5G3iBaUGcd9iIjMEYd3Kr3bNMYEA5jVeb
 swn3ADADvOYafmRZIJQ==
X-Proofpoint-ORIG-GUID: tyPr3VKlEBJomOMK4uWRQIqs9UUzQHlB
X-Proofpoint-GUID: tyPr3VKlEBJomOMK4uWRQIqs9UUzQHlB
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a9bd5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=EzCDy3pf2FPqfMyO2-oA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Add the Offline Processing Engine (OPE) device tree node for Shikra.
The node describes the six register regions (cdm, top, qos, pipeline,
bus_read, bus_write), clocks, interrupt, interconnects, IOMMU mappings,
and OPP table.

OPE is a memory-to-memory block with no board-level dependencies, so
the node is left enabled for all Shikra boards.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> #Shikra CQM
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 76 ++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..9eea7c6e7157 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -2322,6 +2322,82 @@ cci_i2c1: i2c-bus@1 {
 			};
 		};
 
+		isp_ope: isp@5c42000 {
+			compatible = "qcom,shikra-camss-ope", "qcom,qcm2290-camss-ope";
+
+			reg = <0x0 0x5c42000 0x0 0x400>,
+			      <0x0 0x5c42400 0x0 0x200>,
+			      <0x0 0x5c42600 0x0 0x200>,
+			      <0x0 0x5c42800 0x0 0x4400>,
+			      <0x0 0x5c46c00 0x0 0x190>,
+			      <0x0 0x5c46d90 0x0 0xa00>;
+			reg-names = "cdm",
+				    "top",
+				    "qos",
+				    "pipeline",
+				    "bus_read",
+				    "bus_write";
+
+			clocks = <&gcc GCC_CAMSS_AXI_CLK>,
+				 <&gcc GCC_CAMSS_OPE_CLK>,
+				 <&gcc GCC_CAMSS_OPE_AHB_CLK>,
+				 <&gcc GCC_CAMSS_NRT_AXI_CLK>,
+				 <&gcc GCC_CAMSS_TOP_AHB_CLK>;
+			clock-names = "axi",
+				      "core",
+				      "iface",
+				      "nrt",
+				      "top";
+
+			interrupts = <GIC_SPI 209 IRQ_TYPE_EDGE_RISING 0>;
+
+			interconnects = <&mem_noc MASTER_AMPSS_M0 RPM_ACTIVE_TAG
+					 &config_noc SLAVE_CAMERA_CFG RPM_ACTIVE_TAG>,
+					<&mmnrt_virt MASTER_CAMNOC_SF RPM_ALWAYS_TAG
+					 &mc_virt SLAVE_EBI_CH0 RPM_ALWAYS_TAG>;
+			interconnect-names = "config",
+					     "data";
+
+			iommus = <&apps_smmu 0x620 0x0>,
+				 <&apps_smmu 0x640 0x0>;
+
+			operating-points-v2 = <&ope_opp_table>;
+			power-domains = <&gcc GCC_CAMSS_TOP_GDSC>,
+					<&rpmpd RPMPD_VDDCX>;
+			power-domain-names = "camss",
+					     "cx";
+
+			ope_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-19200000 {
+					opp-hz = /bits/ 64 <19200000>;
+					required-opps = <&rpmpd_opp_min_svs>;
+				};
+
+				opp-200000000 {
+					opp-hz = /bits/ 64 <200000000>;
+					required-opps = <&rpmpd_opp_svs>;
+				};
+
+				opp-266600000 {
+					opp-hz = /bits/ 64 <266600000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+				};
+
+				opp-465000000 {
+					opp-hz = /bits/ 64 <465000000>;
+					required-opps = <&rpmpd_opp_nom>;
+				};
+
+				opp-580000000 {
+					opp-hz = /bits/ 64 <580000000>;
+					required-opps = <&rpmpd_opp_turbo>;
+					turbo-mode;
+				};
+			};
+		};
+
 		remoteproc_mpss: remoteproc@6080000 {
 			compatible = "qcom,shikra-mpss-pas";
 			reg = <0x0 0x06080000 0x0 0x100>;

-- 
2.53.0

