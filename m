Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035820;
	b=IB5IdF51JQiFBHQTFR8PhxHmNj6GQCBZki+eRm+eAqqeDOh5IpgeYxQYn77yiX0KQdun
	 viokf8x+V8FdSKDncqzb+feltzy3TTd3yE0E9sogeFeWh7lRf9sBSrMDZ662maOYDFHzh
	 J8RyB2bPvSU8X4T7VAiQIBbdTKr+I9GXZ7JfcDTRMJqABHGjNZc4eFwDi/I+CXr+OdD2F
	 c7h4WsQRcdNmjAytf/W+NTUJvibykRFjI6iJLI1XL6zEUF+xxfc4LjOm0lUKCtYXN/07e
	 /9feaKIU8oAEPxu5U8Mxvod3T1MHcQfyNa5JRK7IVltjYRjEwpNGt8Y9Cp3lLZx4aDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZpWdneV4n4yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=;
	b=yYZLafcdYIC18Lyl7jKNidasCzdc0I71RLWLzKaoLdgZN5s+pLk3/OHUo3B0v8MRY+Am
	 ynX5SOqb7iNdMuU6fk39aHDoMErYY1XsDHmwUxw5RDjrHHFCZG9NJvGmFiJzjIYmb4HN0
	 ZokcxqnWYhSJmlybUrHfNLV7Cvs2Z8Rr/oatGkmd7v49FnmG45yjrdNc/Y0mFuB6YSvNX
	 WCchgEapiWVBC+onFIyLFHbsBsRsJboi1og5cFmYxyHvI2UBli4MV6t2WL+nuEKE4Ik0+
	 Ioswi+ukrYW/eSWd+gdoeMAJTtUYQ9I45JFDpyDr7PhhuyGsn4ySIH1CYMtkCl10UtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=caooa6Rc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSq1aGb8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FE6606A33C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13FE6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=caooa6Rc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSq1aGb8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Up4Y2375729
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KZpWdneV4n4
	yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=; b=caooa6Rc1sD/XH5hFl3DNRxXhVa
	YYMjn/Tz8830wgwBrA4KP4jQ+tOO3aD62jVvmTGqr6YJbPww6LB9GY4YXoXXKkIN
	IRCkawHXk16RtgM5cMb7sH8uDaAPPJZkgWx4Oai/oZlh2HMmJ4oVkndVWLm1emwM
	iLwJMkFn60DQPXGUMlDCpvEDXJMuyTx5svhFFbIUq10nKm8se/PZzXLsjDztH5oL
	oXkBJyGVs9+7k+y7VclSKJoD/yOkvP/zF4EGl8s5iwXKlOjTJ+/xO70tYk0inobC
	VOAZuf0cEUJi502BsjBL6JPZgxxYpAgsrjajos5MTG8GksfMFG4qMZXXolg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rc04-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:50:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d53d0bd3dso166752101cf.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 02:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035818; x=1796640618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZpWdneV4n4yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=;
        b=CSq1aGb8HqQuQpzzutVP7551IbMNZur4jQWDYj/8zzj2v1Wfgp5gHgYfSoTQd1yg5i
         RBHLAkhjFDuZMJ3ibLvHxFP22ccgd1rawkYVMguaS0QdLlQuhVxvWQG7dt4asuhYv+yY
         9u888FugQSvMm87mUwok0Aclk6nrMNI6J8JGAWssshHH1L4H5tcbx4o+aUVPQOzzzpWE
         425JuCezDEne3jAsHZ7oWjAGrxbnWQCK3NBPAcNj5j/1FP1BIYbGXxzuq03/7mBwdozP
         6UucMY5v39bXWB+LEEF4aDDeb4hJSWD7bo4n27cx5VJ+GqU1OtaGQ9W3EobDe+xja41b
         5ZzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035818; x=1796640618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KZpWdneV4n4yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=;
        b=YmW7A+B4YhVrBI011yWIojCUyn+hxFrRJ4Q60V9By/Ph5NDZB4p3mNEzfc7gFhsGEX
         Q1VYjvbo/x7T4Ii4xGT6fgZJud/tn4BufHrz+n21LOvqldJHhKNPfFSOF/r9uvb6ls5X
         bP3d2WeTWY2F43FJS3pRjaZrV6ibme20icECd+3Rz6EIzjnX13eVcJEY56W1TkT+8bk0
         jbaQtxETYt85eNMqTDoSS+tXXWCSf/UWynam/rlDT4iA2M+Ozf9IzvABCueYsaymABHX
         /Ca6CNT0N4EpJytKdhTR+pUrFVTS+HAcUa1EKxFZULrZg1Tp25HqUGFwNdsIEMBSfUl9
         uyYQ==
X-Forwarded-Encrypted: i=1; AL+hErEYrcQ8EvoHjZ3mHL2zv+dxVj7rr7Jt5NRg1+6NmWp/RQhG50cbbkNmIKqqsemjNGcCNOol6wYp8v+duQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+fXMLTl7vT0hSd0nMlfFWC1V/g4hjzDR2alHW7+dobQyzR4sPz
	yqzWtPdiwr8a7nV8IP2abVnTU09O18wi1H/3QCbSXbM98x1jYGNRVnTlbl5o1S1p09D4CSmFVvT
	F3SMSmeBWnTuh55pGh7iN8amU1VCm1iX40yXyEIoNIi12YmTLl2YDRVI/OWNPI64FAw==
X-Gm-Gg: AZFdTZe9t/E69b1HI5y1zOJcs5duARiqQVa1yqaZp6L5i/DDrn1VtA/n+JVC5digjNV
	5AGdCLgEnR8Ru3vD2GZlKjNv4/N17bRXDEuBx2C5IlpfrOhkyiDg1P0FsHg6ggIyi2egVJK2mT9
	Tu+t4JGpIQwF2W4WhX3w/Dd6abizR+Ja9eZ0aVBePerehhZ3/cBw5sq3TDfyVQRF0bc+cgdKcsq
	JxXJFYLMNjnzlmbzawIXmcy1DROHUsmsWkmuMxf3pUIaHGIzMtBWT1wQh0iBtb12yGS8XCC/HR1
	WihSEUEl4JaX8zqclFxXXEdzub/Lv1u9YIcm5Ui6LIuMWg2UXuLYd+LGNMTHaZ0TWn4Cqcbyv2Z
	GEimMKB/YFRBdsvhJG5yZtW5k/FIv57lhL7KvxWcI02sDW01RWpWTWGYbgE5iObTRqEFmlzVP7A
	==
X-Received: by 2002:ac8:5c82:0:b0:533:2366:7ceb with SMTP id d75a77b69052e-55d6fcabb5amr626596381cf.15.1796035818486;
        Mon, 30 Nov 2026 02:50:18 -0800 (PST)
X-Received: by 2002:ac8:5c82:0:b0:533:2366:7ceb with SMTP id d75a77b69052e-55d6fcabb5amr626596121cf.15.1796035818092;
        Mon, 30 Nov 2026 02:50:18 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:17 -0800 (PST)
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
Subject: [PATCH 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:54 +0200
Message-Id: <20261130104955.1288089-10-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: MeIOiDtCzBArJ2TFcSPWiiE9Vw6f-mtS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX4N2kP0GyBt3A
 39P3b4XysD+iSGFbYgN5B69TYIgyXymXB+9pRIPUV0iRxyRZJYHwjh2YAsRZkkDCu0/fKX3i0nP
 8xHXc3nmSFW2yF/FGSPQJ4JMflBOZfw=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d54eb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=98FoIlA8JKhVxcQilKYA:9 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX9VIxWM97hotT
 IKL/UiNpNVYuh5r2noYUOTPdngT8/nDlWlsa4Ht9hmJUMkvFRDBW52xQTHA4T8U7htTwlIWB6iP
 fwNWk8yIhZZJo9pQm+3Dbm+yxCbJS4wJx9PaxGFsgTE78WRP49khVj/ckyCKfWN43w208reIb47
 2rBUTjecXXbdu35kPsECT9nmRC5IO6+JisX/OiFWy+SUQxoXYIqeAEjbHtR0V2Hg2oSxrRUD10u
 SGtONKn++6f5Tcy1OijIXUrmWaqgJ/h75fbs39KJa+/44DxjWGfbhI6TcRtd0cq0zQVinsAh7nU
 4lNVU1kPA7Pyy13n3uuIJuCeeBY6het7FSDoQHTnrpHYgbO0M63RCQN9GaGW37eWPVVHeJ9Qdkk
 Qb2Js/we8csb+NC8P4gjDUupTaXeyUqoipc15ALFeZcWI7JvVcRI2nIS22cdZKYV0IkM0vuOoXI
 jYoXSIoeLJc+k9nmnTQ==
X-Proofpoint-ORIG-GUID: MeIOiDtCzBArJ2TFcSPWiiE9Vw6f-mtS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..5c4f8c7d1540 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5179,6 +5179,68 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		camnoc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-cam-icc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+			clock-names = "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "camnoc_axi",
+				      "camnoc_axi_src";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SC7280_CX>;
+			power-domain-names = "top", "cx";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC 0 &cnoc2 SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>,
+					<&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI1 0>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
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
2.25.1

