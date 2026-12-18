Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603450;
	b=UHw6bHHs2+/DORwZnYQ/Dn4C5eCQERbSKFVn/PGatdGFKDeke0ZRn30j+kLKfaoajcCF
	 pOwp7OqcY38nRMssxOOEKJPy6eoNpcsKCTPO8ifWt5PhQLuZpTi2FtBKTYN+tPMzUaLsc
	 bAZTQ6SaCiiZI5NbgNjVxAmplT9auZLRxnNhJ7f4wl872Df+oEnpA3+GwoZAxG1gXiOQB
	 Hig598wJwxXTnps3BZ/v0fbSTs3eRf8XcYwOciE/Cx1Pi4FarIRVLO2noVnC5WudZg8ZO
	 8YwZQYuHR69dYSEd2R1fQZzuMPc+AzfeYJQygawIV7WfcLCjtaSdg3UqbB32kGfM0nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
	b=N9yDtF/kgkoTUzRQbhl7U9LvvHG+Moi/RtLbMLhcg0BuPGTM0aEBRSokuHVKv+udsHUD
	 7g6iDnj23kFf4iQVny/oM6WIRodu74KUi9LYaaUuBRSMoDS+z4oS5JpbabKEe7HFiahAz
	 8W5Q91r1PiGZW6UiVzEo0eLOiHEh0fc5CzfDOW2IisHvkLvcEp5sxY8Nr2FeEBT7SBO2c
	 eLE6K1m5Ei1VhEO0q6SzAsEyL1gnFtGUp1V3Y+G2Ofm1ANT1teC7+w4/MR3SP66VuKtuO
	 b4UdNHb41jyn+/MtIEDiEqmNZV5MRAc2eJYRCcFvuuOeSyC1wriRuVrEe55QgxOBnPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDPsj74E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnInnSmd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE47D606A693
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE47D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDPsj74E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnInnSmd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICx8Y93972252
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Qu8KcTVqZ+y
	hZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=; b=UDPsj74EyhhXAdU2sL6NEAqlA9Q
	CS+C7yr2VjdVqPQrLsh5+Ucr7bHso/VmeNLuT8Tncg0aG3oaTqpRQ6B0dPR3BrJE
	CqONAvhXhHe2ZbBV4wcYoWNYt/25/bYuq/ADtJ2r7+N9UUs9VzuWomUdvybjIcwk
	nYcb8w692cOqSTR/Q/yyiB5C5mQlij2spq+NggsAzAU9Cr2MqZVNyGcqo56Ubj9Y
	jbyRWFqs8zaWgimJraI9WMy3rRB6JNW41JbM8rEhWDj/LPgAwsiTcptbIZIsR+Er
	FE+Vo2YxdBz4w9x7FJG6iZwigmw2BbGvCxdmTwtVaktVxAcroEyGJNwQRaA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5ang9gt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:28 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd81fdcbc9so388396137.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603448; x=1798208248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
        b=XnInnSmdDv1rIs18Eg01tk++S7+/dv0zoSpcTWgBW+ngNjz0uRjvUt3v+5hPngAcMs
         FhNqZZMEYSztxLVg/jjVqlfdzEKutxv37jOw4zLxR8Zgw87e5FWWsIo5xMNJi/RPtalb
         gaFDDYDlHNpLzr5dyElF1VXMj6WUXrIivTE2/mzG3uqcJnVbBP6NYPD2Vy3d7R3xYcYS
         TgbHYD9u5qiTBty+ohyGg1KkcvXy31JiBS8jsxNrB0CiT2/FH7JTpbPrbXZAwm4vhQSZ
         pNcVna6BE2YqTssyENw9kxovJQImr2VbTC3Q4DexKMTcdFlHSd5mXowpQvD650tZYeSC
         RIdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603448; x=1798208248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
        b=SxlYv94T8OXJsE2zSeNSiOwU39YYlb9VA5Bdvn+c43+RdG5eMv+Vb+Eem09qWSQNm4
         jitbzbwVQv4Bdz0mVCnUXlwfC70bLjjTf1YqgihBIwMWZWwmgFdfJdy+QCaR8oIWtgPG
         ACR7v8fX4F/dQJEkh1bdYBufsdz2NUneKsDDaYgQD1fXuKUH+/rOOiAcoBVCjS/+mB6n
         pVb7L6Xvt5BMHZlImUN2q5p/gY25Vbf417r/8BSoNR7N0K1drHNAMpYdDQP1gNJbQ3Hm
         tHm72hj0sHQUzeQEDThHRJshRc2Cb3Qa9YmHXuUCSBkqKQEYHnyAUMB5tRCPs6rNXPyS
         lkEg==
X-Forwarded-Encrypted: i=1; AL+hErFsaV+zGWz4tA7GiihM9a96f4BA8lK+LeNNe/gzerhFU57ovxECcNti1vNYJ3Wmy4Yn7Pv3zVr9o8/0Tg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGuEZC2qHUEgcoZNH44cuNwbLdzXmE3OL5Nx+3wsvOsOE/yRA0v
	h1QZUjkCpnTB3QSt/mJ/oijezBluQZ8PIETRqXEMB4JWS+9PuzYGNtV5hCGU2Ysfa4IUQUrK8cd
	jJE87N4/DUVdmDgIKX6ShTLEfkMdDI+N3+Wde3Y4YkRMTDHiQFdU3mKR/VLtzufcV+A==
X-Gm-Gg: AZFdTZcRQJaQYZyG40epuaQDYnHRF/aeB88Z66kCnU3GRFGX8z0YfT8uahIc0RsN8Gp
	K0KIAftvW6QxNvyKNul25+4He1qT3xsljrXDHSbdgSjL9Oy3ijRAcxVE8gUOLd27JVuhfPSMWsN
	1HkklpmQgMI9Qg3Gp/OPh3AlucDU/MphIQpdC6w1o8sd4+5Q3qmVPpM3eAWGui6UeOeUMJNLASN
	YUXZCU5HJthEZZLPluC6XVMyf2mFRdFxlJ7rF0rTB4bappFNHkSU3hSy9Aa6K9vT2wGaZLwcuI0
	R8dBXekAuqQJmpsuznyboGKLnw3iWIW/CWYVs75w/x3Xf6jk9iL5iY2QSsEXZjKBouKpfz7e5rZ
	CzFksTiZASBH0Ioza/hEpa+5X+ux5DMxI/SkpgPK/lDTJ0YSxaRlKQtpJMnyIzYVvK5cBvrvJH8
	+iz8KTSL+r
X-Received: by 2002:a05:6102:5806:b0:7db:7f61:7b7 with SMTP id ada2fe7eead31-7dd7d252fa9mr947295137.37.1797603448227;
        Fri, 18 Dec 2026 06:17:28 -0800 (PST)
X-Received: by 2002:a05:6102:5806:b0:7db:7f61:7b7 with SMTP id ada2fe7eead31-7dd7d252fa9mr947257137.37.1797603447758;
        Fri, 18 Dec 2026 06:17:27 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:26 -0800 (PST)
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
Subject: [PATCH v3 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:03 +0200
Message-Id: <20261218141704.3506896-10-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b254078 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=fx3xC-Cc4u6Mp8KCQTEA:9 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX8IljRqrJNu/W
 +TzFt9ZgVzDPPFrx2OKwtUSvFuail/tL1RheyrKYXOyX0Aapvl+1bdIS7wXAX2udm9xpQG3wQcB
 c8cAVybmCr6uwxQJ8ZW1QfOzMp6BBd/baSA4nMW2pq5UZxx6wQRS8Y6lecvc2TnppBE3k6JUMyu
 WWRhItUWyJ9ZxD/CH/vQYHbxCfk9DOt3eZeVqJEKeHAa+CYDWqZaCh5E5UaXvTLTQfwd/wCrVkF
 h3RK46REQvpSIkAOh/wMR/l12nJiezosAJv8csReKuLt1tp2SbpAjogwAwD5pbUVLGVi/9eudO5
 mRhi38dqQSBlelSFlsmgZ8j+U3L5HQcslQHEqerlUm8DN5I1R2ZP94RwuhHpfNYFFbWO3DmiX0+
 sb1sM1m18/ydO7ZWMMY5WEQ8Eap/dmdTKHeQRezXdYWxMK81bM7asAAdjSS/KdkK2bMU6+89Uck
 RwCzmc2RtZKhiXw1flQ==
X-Proofpoint-ORIG-GUID: VYUHMUAwyNLZJsEZQ152kPUiAHqmmq5k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1fjot/t/x6C9
 HlF+aX/TuNFDKwDKtRYY+kTQLmSHJCw/CLfKDWPv0FE/bNLuC+pGxYu9nQzK4NbQomIWEvo6Djn
 9DOqmT62R3O+H4+5j69/FIxA/AT3/gg=
X-Proofpoint-GUID: VYUHMUAwyNLZJsEZQ152kPUiAHqmmq5k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e..a15f6d5c4e0c 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5184,6 +5184,65 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		cam_icc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-camicc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "ahb",
+				      "axi";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SC7280_CX>;
+			power-domain-names = "top", "cx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &cnoc2 SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			status = "disabled";
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-240000000 {
+					opp-hz = /bits/ 64 <240000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+
+				opp-320000000 {
+					opp-hz = /bits/ 64 <320000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+				};
+
+				opp-480000000 {
+					opp-hz = /bits/ 64 <480000000>;
+					required-opps = <&rpmhpd_opp_turbo>;
+				};
+			};
+		};
+
 		camss: isp@acb3000 {
 			compatible = "qcom,sc7280-camss";
 
-- 
2.34.1

