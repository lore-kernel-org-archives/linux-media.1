Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603448;
	b=RXUaliyV9B6E0HOyZcnXhZEsUu1rwl+YQAXJaY8Ikv3Cph9i13A+jWlMybwN/BpGELDa
	 7YK8+Ubydxcy5An8af6HN2A9JDaB6gaXw1INwDiDnITQPnafjZeg3ZWkv5FrSvRJwPhU9
	 v6iDb+Rw6wmfgormQwL9qIO25JE8JtKH1m5gFr18EF2peeAwAhv6xX0Sf3TJI9grz/tL9
	 A/xga01CGvJuurya400m/jtJzdGFX8f6rZAZ+QldY4AogzrFYbB3hIK/mI7GKIAPxZ2ym
	 hsnYG8AyTHrB54zsyrF7Z0/VaKvxnT/gfT0xCxZLuefjYbT5CSnTllkF/GK/n5MEkkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
	b=EDQub6YSfPUW8WMtEnTrhx7AKriomMZJ4+g6v0S+MDvBnIth271LWmKb3uAJwO7yuwmO
	 AqwjDHJGc/0EICceuU3TV0Q1i4SXYU3To721qSIguwTRtygYIArJKcOjveovjqFvltgqm
	 cNFJE+lKmdjfAGKl11Cn5zfzuuY0kW9Fr4t8EiLV3a3Aeq0bj572pPrYyp0BHplES1i0V
	 xkaJFarUevuJEOKZWX6HZppTM8QW9TwLiHYvJBPIetkd3NIbSpvz10m73EcmM5X54+ECT
	 xp9MZH+9ReYhepRRVTC1ssbk7KZLhzxWxTemBETWs0lrO7WVFf4GPD+3ROnmmWtnoLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLuRwHpX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdpk+HP8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9038760A381D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9038760A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLuRwHpX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdpk+HP8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsdD2436776
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=YFqb2yHmJht
	92o0d6nvykLLGUiR24GpBOglq9EWIeQA=; b=CLuRwHpXR8OJVr75tXATCjcHRWU
	8gORPChnHtX4CxWns1NbnIIJ8+5vv/NsytlJ/tYG+XMi2p5F9G6Dg3gXVbMQgZfL
	rFYevvZ5tz1sN9GzdvTGKid11XAz+3mphZtmF+Vb4Md3tWnXnePVVym1CGPfYQwG
	RhcagFxjJPHWjfrPDmguJzlM9rl1ppLkbTIl9kB12op97L2Qfi7teYAt/8laSHpP
	KYCw6p/2aresHS1oCqtRcF8uBQCRy2iOI/u4+wWxD/15a2uD63j6Yot4arroiCSP
	ylLWbO70vXUWVRt4GcX1BaSch60s1OlKFvPlCQeHI4x4b1k2Rprwtw/mWHA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a30hh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:17:26 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so569196241.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603446; x=1798208246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
        b=hdpk+HP8YSwkiSvioIcFHop7+U9aqX3W3ksXg9NWCjMYVEryEqQ1vaD5m7svc6uT78
         8uj3vGKHYYi6cpH5zRjw8EaKvw8VtZVPolrc8HBaNH1flKazrqjGXNI1dmR/UGATCSzn
         IOXU9BsZyKynqgwSj3r6lviYEZJlk8/ZYFLOmdB6p5cr/PPweBnNWM7G/vbUW7M8KWlv
         fpBCEjog4gf/8tafyw051bRU7uI+YKYvZfaRGCHiPblYdBs9DDawZmW0XpiAL8WhflMk
         Y7+NFGfAaOhMdAxiDGl5jt3v4+I014Pz98XbMmXrT/kplOP8/tE4yyimjv9uwBTQ3XFV
         z5xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603446; x=1798208246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
        b=D5oY3AJau2TbABjiXZ36tx5RvioSlDKk8MmfbSfy5mFx02UTOQKvel9rYGKxTlJ/6k
         CSWJQV5ZA1EiIkT6/bxK0nc/U4AeKJCqak4h3tEwVWbfZMzY/qDRY3s/MA4mounFtv9m
         TbmmsS04h5Y5+beQmeVUNQvR9IuizONCrSg5JxNI3KidYIOw/LmP0t78yVDx5RxMhMTM
         HbaN9LfGnpEH47Lwe/hbSYAk6+o1DHF9Tg/zg5JbLpXAHn1bn7jxtAR1kIoGvbJabP2z
         YKaAftRr3kW4JCBx2b4yMTbJGF1tnn6FIT/DmR9DY1HhOlY1sHxLswxYtPDvvShSdFQf
         OVNg==
X-Forwarded-Encrypted: i=1; AL+hErH+4pRp4uGQ3KkcKxZC/sQdQvTZIagwcvpgJ2XQyVt7CWY94Tkadsj4k4RwO2wEqy9ow+gCSfl8jf9M8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPoNDe2SOpz2vAWcASt/MFaOWE98Pj4KQ3texXf4jxJgVRRYD+
	8OxdIwz1sbUmTnJuaAnXJsQdBMqBnaThjn9tPUojYmJmeFNC5QmA3/Civ7tT9ayLMxXeBLK2PU2
	6gCUpp0YLgd6p93JOBcxlFSHf7haxypO2NecbNk+p5Qc2Dd1wCGoKkxcvmYxe1NRRGQ==
X-Gm-Gg: AZFdTZdRU7O83di5f6HsINjOh9nxpJ0X/PiZmORgQduNz5k5c7h5wjnrRdPnxCNDeTc
	k60nJEe/qTlPlUa/FX1CxGw2xSZLCVhCrZL/iXnPdnFxvw2hMXf4kYgni9ss6R4NUlSUo2zXeGz
	jgi911wIl7w7tuQQ892Z2Pafp3O6Zya4YBML8vcp7H1XXNiYRR9Ak70eBqGYeJglyr9/vWS8cwm
	M7BxrsMpq6YVPYcuy/8YMWutEJXTEdI7Lsk48Umw5Vp/UGYhxMTLa2G2AP3qFXI74vh/eXFYXwg
	i2wPrsAf0L72Pcb7GOKrmN1v05nIfq5QOP5iHGq8w09qrCRXFgxfmXOywJpMI42lBWpkx8l0ZH3
	gAGSkhn4Th9sULTyuewS8UyiSmCLK9+xngXT/GtomdyHopAO0z5il4W09pfU+NBpmhOGlz+WjcC
	20Wb2XotDm
X-Received: by 2002:a05:6102:a4f:b0:7d2:7707:e6ce with SMTP id ada2fe7eead31-7dd8afb381emr10848137.9.1797603445918;
        Fri, 18 Dec 2026 06:17:25 -0800 (PST)
X-Received: by 2002:a05:6102:a4f:b0:7d2:7707:e6ce with SMTP id ada2fe7eead31-7dd8afb381emr10826137.9.1797603445480;
        Fri, 18 Dec 2026 06:17:25 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:24 -0800 (PST)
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
Subject: [PATCH v3 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:02 +0200
Message-Id: <20261218141704.3506896-9-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b254076 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Hf3ziJuzjxKbxx8xgMMA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXwRJldy/9uWvd
 RHCxPtHykq5+whgq3lkVskGXLzCMimZew9a580V63Mp2eIkxoaBg5eQZuStRg3x7mcLRRIjPxor
 rVVRpBr5F7cO//kgzKWeg2al11l6V5dey6MWh7p+mdk7vPKuCxhksBU84Z6BeAqul9UkdpaOGz0
 W+h3Ql/VZI1B/KW7bhBPQRaeyNbLIZu73zyeVVQpSVkdSxCV+m8gE3ewWvlRkHi1grq0wWPrzfN
 hbddPWe3YlHEFxVPN5YzXcFd2OjZw0GAsNTe0PymPibBMmBnU4zgUCCY9JnVgY4YCzzMwaFdHBT
 DGTHd1q5JkhW9C2w92L7XQTRVOJ76sC7ysw6dDqyNVYHmasl9hiTRZExPzOA33Vtq4H+EP2LxSL
 ffe1NyB85UCmxzoc+6yqYLb/OXfB9ujR0eFXLG2ZBkGzE1gnB1xemJfJssxG/4cComj5elK5jrP
 ty7ORtmO6dkVfPMdEYQ==
X-Proofpoint-ORIG-GUID: YPexQggEH9PHx0fMPsa0qyF0ue6uszYm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX4b1T63YdGMlQ
 8KS5n3aF5HOOZXKpFSx66rvfTnPPGeosG2coDJtBw2Wqjkk8cMb9+Zsn97gT6Ec4NUqxq1kjPsu
 9GUGE0jqQ8ad5EaFSe02+rHqM6vzEpg=
X-Proofpoint-GUID: YPexQggEH9PHx0fMPsa0qyF0ue6uszYm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..85f7ac2de269 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,50 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		cam_icc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-camicc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "ahb",
+				      "axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			status = "disabled";
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+			};
+		};
+
 		cci0: cci@ac4f000 {
 			compatible = "qcom,sm8250-cci", "qcom,msm8996-cci";
 			#address-cells = <1>;
-- 
2.34.1

