Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370845;
	b=2mxLuLadylRxuaUJKWMWQNlXLB2kN4Cf1RobC5iOXKyPDdB5A8M1voQaCE/PY3lE/QTT
	 6Xr+Q2x2aVG+hQWpHvvSDCD2wCEzHOHnCAwax7YYudHzehs8zxWAxpcyWmGubH7Hnzmkh
	 euMCJzJXTsCrhhuRQ2ybQ0dbcL335Mk8QWEAe/GMNLFxVdFuEM722WxLdDFLSJNhWqaht
	 a7zHkjDQ50T1WsDBV+v3pjoxlvNJxTqV5DVqxUGNqkAilXlid3uCSN8etzFUi+DIWau/6
	 OQwyEL1cAhq0Opx00h/iPyJA2y2GQf+QYbASWuAAnkYNVFKQ+aNTX6bjEHyk9e2ybwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
	b=4MeZgxChgyVPqcf8VXDipgQIY868i1cJ7cNtUEDqY8ToWWdxsgANlyYKTiSeqP4em1HN
	 PFKzlgJ4IXQHUp5r1ae/bL4kvU2guaVLsAsn+A86LeYJx5CGwLmBYJHOy3H24lKtlu9i7
	 mPmCa/N3pvsdyB2so10mXlUmk7efiBo4k9bo8QX2eR2OVV43mrgqqKEF7HvLen5hXswt8
	 fw652dg7EidWqyE2Bk4UCMD/xZ+uUM7gMO3pkNS1PczMajWA4FMwBi+5770JgHZu40Bgz
	 p3SzGBSnwPFnHwcE28m7YEupuHrQJVfhAEPwRvLahyYPOuhUyfnN3ghUHuB0vhK0A/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NFNEkftl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv00wNfn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2D4606A6A3
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 07:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2D4606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NFNEkftl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv00wNfn
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GIib1974774
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 07:54:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=J77vPqD8T0U
	yU4WFKsROyHObYSSdOslKbja5aba0tNo=; b=NFNEkftlvZqHFWg2DsgynXay2B6
	vQEhFnJZkGK/VoM4T+Z8HsrIX4G36LtImENBO9KhkQtpaN+Xo4ZJyLXfvsUbZ6i9
	MhXeE+CbALb5OZzJ90VJbTkRBoFHFzOROgpaB2TgkYkcozx1wEkERd93TF2EEhjI
	2oEw+pJxgGrHOU46U3PHOYb2WyxKJ7PGT25BRWOtav2TYAj5czP7SnXKye7lTB+W
	VyWlxfqyaKozO7OU5r65fJx70S/UTo36ISBM3Sgu28V15L6VV0ONxmKGuiemdJVK
	9DWPBMbxVJDdq+9uVFV3VaCzEDhPrsFWpRWMO8s3S4i8L7tRXZ3w58effHA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0egy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 07:54:04 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e109028b4so449498241.3
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 23:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370843; x=1796975643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
        b=Wv00wNfna70A9by84r+bVkhK02e6zNsHX2zt80oLZRkKNdVpujZsbz81iN/6EjMXk+
         J+D8wWkUbjyRsRBPEx4zEN7l+EwGaSGzi0hJ1qGuFy8JC43DKxezIblqtyg4IlD253jE
         Ds8U8mHaUxFp6UEoXXMi66dSewZR0tQvmj1LTrC+IRoIbrFztEmgddT0QqEc60k076YX
         yz12Npz7wnzbFPOOOZ4/fMZHz0boC82wMu9TKMolAn2FfAdX06XrMatr+CBzSwJY29tS
         mJVt/s/++g+THl/nXEyd/HKh38k83JrRP7wATT/+gOQ9L3JemT4VNbjEHjDrBk/t51FH
         gHfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370843; x=1796975643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
        b=ciBXZlKxfXSwCJ46A4mMaZ4yNNvQM3pxIx++BBY4AJrv+DWC/AGLNpuQCGAqWn5C1s
         Xut93T9gUPMgj2uRhsSN+jrGV6W64KMaNrYlXtXSuquWfgQFdSEPVjAhwJjxUBZzyR5w
         nCRP0rfxiB98Z+0OqtucOMuD3vNSMwyZv5bCXzc/1NFP8EQhZ97GAPoEekBUhp3ahzy0
         TBO+7w9NTsL8I2pW+6uUiYl9Syx1LkyntQMQiznHBHuwwhsRV4yybEe0k2/Kt6jcglcS
         313EVBMOKEm4m/D2POWKyyHvdoXhKsYfL7tCA6L5E+5gG6l3mA+gDRatC7nmvdCMBsmg
         1+og==
X-Forwarded-Encrypted: i=1; AL+hErEiknhaGa6GX47rsnsf8JS/ESzPBTJ0sAFD9JbU4TILN+9+fIqmCPdTaJPYo7cbxbXBpwW8kX8yAjZIIQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9GOp42tF6McHMp4vhOw2byZlgTHjxMkK7vnCnK3CRpP9UhMIHB
	gq/kEy3seXRLxA7zv0OL9Q7/xwCQXUC6F16O6RmpKdUsHKhq//sW5NbaP+dQeGeednH+U+m4JFk
	ug9Jk6KmiQWQ5YBgv7enjyVb/jJ3rp3mBdnxmFHoiM3B9xN6mM+LlAH8sNIs8j6EfOg==
X-Gm-Gg: AZFdTZctqvXysO+XOddJA+KCT7wq430xb0R74xzQijRvJnwKB0i4TNSoLMjp85V9LuA
	oZwmRmJkEJWXRVeLYWwCFOaE+KuY0BXyHceGBwvr2dIBSoL+3y8BK+Es+QJLemJir6L1SeoncgU
	PctrqWAClrPQH3o5usbNQdNCqRb18I2eIjRGhpBcM4g563TnhJLzLpVJrVhgN0Pi3fuLArgwFbf
	26S9+6SsdhTaIYqC6Z1EshKk3ia7guZluDF0/XQuSaYzyS+tbNMT7k0gHXuzgP7BcwedNi8JUZZ
	zk7OW2irGfKT9hDI7WVWuugWaArZa7uXRyxzgvolPA+3BTOEGmJmyktiss59Hw8jyueXJ6q77sU
	k9xYcmNs3upu/C8Q/TINVV1Y9oypOvjMiDRc5S5LnSIbfKieGW365UUloAJLEpyweQo67q6XK
X-Received: by 2002:a05:6102:548a:b0:7cc:3eb0:6ece with SMTP id ada2fe7eead31-7daec8df698mr872561137.33.1796370843208;
        Thu, 03 Dec 2026 23:54:03 -0800 (PST)
X-Received: by 2002:a05:6102:548a:b0:7cc:3eb0:6ece with SMTP id ada2fe7eead31-7daec8df698mr872549137.33.1796370842799;
        Thu, 03 Dec 2026 23:54:02 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.54.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:54:01 -0800 (PST)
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
Subject: [PATCH v2 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:38 +0200
Message-Id: <20261204075339.4077387-10-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX7nsMyeYw8XCh
 7koRXS5t5T3WBnXW9SApaFa2HUk3cva7xkI5fayFlg49x0ooCCagpixXIRLmNkYM3X/0H6SF7ap
 Zy2mdTO7qG4GKtDl2kcz+kQ1/gQehG4mR6EdYRgJzXQdQd5jlCP23SbpnbL/aqoPx+vsHbeF38T
 Dn5ybeaUgOVQc95R6uQvIt69yTguNd9Mca5sOXiYHIuFHzHR0jk/jDs+zjhpuzJ1rkDO4fdt4uR
 pzIcAKyXa/5zIBMNoLz36IuK0wrci8UKYEdeSdRhM2IT1Qn7fhQ/AHDkV6pCoTcnc+Cvuagm3lS
 GhU5rPpyjVnFFS9itTL5BiQEkYhNggki05K5L7CNnDyD98LkBrq7+OZZOiXcJCBX5VMUBguEHgz
 SNhyVUQv9Ncj9uTuXmOEF9/f/NS9RK9uVefm9GOLA8qFBqalVtDUW7FRPM2Vm7EdYLPw/kEt6a6
 sFf+uF2ZjniWLLTpUfw==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12719c cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Psu7JJmxz8zWmvWn8HYA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: 6sMlE4CLkRGsQ_fjFkMA8V__iggu5Ljq
X-Proofpoint-GUID: 6sMlE4CLkRGsQ_fjFkMA8V__iggu5Ljq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXw99du2kmf5CS
 dXiXt3Du5/H2ewPKZ9lr8KO6VwXM46YlTxCZfdb73dr1fL+y6r1bDgNDjaWcA2itBifpzx3NjZP
 dbXl4WEf0hXOV1h25ilD7PA0WTXt5ZA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 61 ++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..b331a4461719 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5179,6 +5179,67 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		cam_icc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-cam-icc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "cpas_ahb",
+				      "camnoc_axi";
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

