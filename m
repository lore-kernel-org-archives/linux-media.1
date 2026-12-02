Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205770;
	b=RdUXSOt+X8OzuiATgwSYOBikIrVVHd+I9FE2q0VeqN6RYhBTqaJMJLKDLzdXHSbvwvLD
	 MfspFMemLrQWRsusnhgKeSfHI6cvr5W4vR5Gjdj5uZv77+1rsReWTqzwQkIueMCoXKXcR
	 XCKxIVIgzcgzme19iBDAIpQJA4ZhfqoW+2geQWnzNmbfuvm3gUU0mVjF+C2tDHUZGUAsd
	 015d1mBnPpzXZAOZwdgJ8McLJn6+ejJGhB1PQU62ZJ30ulfSpQMRUJRVTP+YKEFceF3WW
	 KmiZpQDguVpcoq+eBmx8D+Spd+/VFoqgEdp2eU556DYlH0q0YZAmoNMbZNVAx2Ggvnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u4Oly2ccZ0M2EddE7iLjGix5zbXSWGoTjOlAUxiJPBQ=;
	b=0Kad/Wwu9hWmKOAdq+X6KyehMYLcFX2XhZd6hoDvFYPS98GAIpryB3UCJv7KYdiX8zT2
	 Y+hsocqYyVmmEvFpWGXhfN3xIV+IqLwrsnWL2/HNCpiKCavSKqEdOoakBDEOIFgu7IGeB
	 W/OCykJRyYxfanfikgafxbaFaB6ubArJlDDrEc+oJbF4ump+DHDdVE4D6QyUxSK4Gw7bT
	 thqMLGkFkPr6Xm8s64bY9+6/+DeIzjvhlgCgIPVsrT3ptHgLWaSZxIbX04dKlO1LM0upa
	 +yq9+jqN0Ya51s1tCRTBJ8fUOLakdF/2/ohA7aCF9gB8dsoVaHZ+tbX2EApVwujx40g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyHHAfLL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Atuiais5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEA7606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyHHAfLL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Atuiais5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJr9672435
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:02:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u4Oly2ccZ0M2EddE7iLjGix5zbXSWGoTjOlAUxiJPBQ=; b=JyHHAfLL10iC98PO
	tn6GYMBIEJemqD8gDueGbw9JQxfPH9mORy9MGa7EPY+vblcX2jThP2DD5kOLAPVE
	Yde1aKdepsW47dNdqA0Mm5yjTDszhD3qeA33eZyYbASq40hGW03aY9P25nBJgv7W
	EPY32wWehHIroGxIsnR1Nb7FyGBLJc2PhcQnB+fNqWzbdVHBcYBaqJ137KR4DLRu
	9tEVa7WOXOwIZCz714mun2rj7DV6BUfnMoZGBSMdPh9OX0E7D43iGUYVjnkaQYEB
	KC7gT21rMy/s6Cx1U47AyLNFgSKPzEJfgYu6B3+ruTmtEhmXO0WF8Mzq4alWR4Fi
	51A/ew==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2ymp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:02:49 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213730b07eso206751356d6.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205769; x=1796810569; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4Oly2ccZ0M2EddE7iLjGix5zbXSWGoTjOlAUxiJPBQ=;
        b=Atuiais5gFtdavNR3HFc7NEXAdoYKw6vwf61ecD+k6q90SesgjSmk1HwhoEwcr0wr7
         SELW9pJFVyoSsr3aRUuNy2KqlYsQS8keyM1uzNi1lwX0WMzhBLsmNlXNM6cZ1Kpv4Ytv
         AekJQG0a/EZvVaiYTwfJhMhJR6IHM4+vVi+H1XdvcLutQnepKG02HlXBhBQaylewlgRw
         SyK/IzA4eNMvxOh3QfUViBePQL7ytGtewxSOAE3p5s1VbNMtegqeuLwqOUw7ZwlVFZhi
         0tzZsunRPBbJgiOdq3ufWYC4F+6N883c1lbXeANr6PYnQJ11XS6GooNNoAUiX6NP7jqv
         djjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205769; x=1796810569;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u4Oly2ccZ0M2EddE7iLjGix5zbXSWGoTjOlAUxiJPBQ=;
        b=ctUV1rwXwsJRktukZyPTxgLDNZjoRzInS9v4broIGP4MVxWRhk1sswFO4t+n6XmgXO
         MyhziyMW5hoctF0A3ZFC3e2uTxLlplnjfJlxXtcRdnIZPcaJOcr3/S8lv05RARCunUxJ
         UuGTGs9abmLh/67yBnnr5rChmC5Q41aHuayWOs1USk9yqGAv/ubJffMuYAhzqsU0SGAR
         UnSMdXQz7AQQikdBfP21BmojiDzPDN3f9HOfewEY5CGCwM0pt7+v92KNxsfGZGaDE0K0
         +XK17gDK1YBjCcRT6KpRgoCquxk8M8o5J6ZfkWMzZ3GzWZzBOqdI1n5gwr3YuTMUGh6i
         FLEg==
X-Forwarded-Encrypted: i=1; AL+hErFLSsuy6UY9DW86XhMCni+r+8OXENQ6JvBZdBfXzD1uw4ImuXSiLXsVV/ufaleqvT7SVvZZtbSUf/IY/w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Wn0SMW6tYkgj/jr4ItY+C0iq1h+aRHuSgj+IQSfiXPxBndBIz
	glfSDUxDxslbju/EEa7Krgw4IpGiTCFkYajlcJC/dZu/+BSukcqX72jgvBawARNlEA7Ct3v1np0
	9V0rLh7sqqMop/enSiuqAuJa/vGuFLuocAUKysUjgcY5C3GdyIB5zY1JpFRrbZL5eVA==
X-Gm-Gg: AZFdTZeTM3Nl6m6zJ01ZyMh53Lewvtx4q80YT4+MsNFWU6RLJ2S5+LrE2LNgL0DM/6s
	AHMmJIPvQvQEPgXOY2V9ws3IueYaOQpb1nmezj5p2oATkUlDPhKLVoTRWfFUvIJoosDj0MO+Oyk
	2wQAU+iQvJJousWeSky4zvvFRIBgD1dlxJZ/qMi7RaqdKgeXJIEAf6nQVst1iVEdYlGLgHzBtr3
	bGK0W/xVywS07pc6sBrfRAiI/nGHDM1RyCFbTm5I4jq/mxEHCCShsHDloxARPTireCJIxu8USqA
	RyLxMoucO1CkhgmXLj0fpEVT+76ReBPsHTvjhHR5gvCLho0XrnsjX3eBaH8y1Yw4WnJ1FfKHdzL
	7sypUR5oEnbup8Je8WcWrJlxh8wocSlvbmWxUTVZjIjpE6NB5lcRAAVkcxA+FkLKznYqUIMBReG
	aIl9vjqeGGjUrlfd8XB9V/tsXWeEVfsga8E+TJd3b0wQ==
X-Received: by 2002:a05:6214:2f01:b0:91e:9074:19da with SMTP id 6a1803df08f44-92134a55d68mr791950406d6.22.1796205768436;
        Wed, 02 Dec 2026 02:02:48 -0800 (PST)
X-Received: by 2002:a05:6214:2f01:b0:91e:9074:19da with SMTP id 6a1803df08f44-92134a55d68mr791949936d6.22.1796205767988;
        Wed, 02 Dec 2026 02:02:47 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:47 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:53 +0800
Subject: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=6334;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=qEA/VOZEPJj9FtavWPFngGillqdti7IGX6O1SVnmft0=;
 b=PNRIgeWhhfRpAtBvlIBheGD3SiPivaBv2Jh1kvtAyD3cLTCLr6r0KGo8IIEVfhPaKh3h6Rr7w
 sHRuCAobm1kBjQLuHLS4iAlBOBa5ilxFaiXJEMDIu1xxGnkHwP7h4d9
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8p8TERDaAQvx
 4kNzjMwBNwj1c8d7xnKW5DhXufF0JkcpV/93ZWtXOH6a4lPst5lF1lPoMouAg6OlizI99leSndg
 bFfWuaVRPfTSeMqYJz0x0j42mSjdU9E=
X-Proofpoint-ORIG-GUID: my4URwTGNhJwh_EKZ8GEUAeVACOVpIcw
X-Proofpoint-GUID: my4URwTGNhJwh_EKZ8GEUAeVACOVpIcw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX2oeFtkxy4FVF
 z8caOjUJRjC4N53zSjUxGX4uGpbQaz19Kx6tFwE0Ha8ylm/Wh9tZOtDTV1ot16RgKV+rwQszhEQ
 in3Trn8CHBXa6KpxTgAndNieCWU6dyoNSivXCXJPJmrvOqRflA8iXUBWeQey50JKxJxWYrw+OV2
 2tum5a71Tlg313IC6XIcj54zQpkFaX3fOfGf4/Js/4mKVdKhhB75tDTLDYPG9DEMSN1ORrvMooP
 fAYAorviVoXD340CdCInvSCRP/qb9M3E6dehbwHd+fYk1k1go1qg1YS/+cKHuTBQFnaJI4j7LeB
 0gXmyrEJuJ7mczBoU04uBMCziSSIgQK6J4u+GS2WwmEWLCdLsN6QlKrF7MAdvGtt5RDycxU4xmi
 gZI0EV4ysd/o2YxSgufcVICXuIGvwTBGAmpgWWIJrGIRyTpKUU0jAVEWOHpTog0dtl4ee7YK+HG
 eEX8UJBk+DZ0mAYyxcA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fecc9 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=THGDsv6KT5CLo26r1dMA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
thermal zones, and instantiate their RPMh regulators on the MTP.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-mtp.dts     | 116 +++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi |  81 ++++++++++++++++++++
 2 files changed, 197 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
index ee05192adcfb9f79cba59f11001b640a8572cc91..af7450fa2020d29a4ce98eb958dabd0cd8c61860 100644
--- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
@@ -12,6 +12,7 @@
 
 #include "pm7550ba-eliza.dtsi"
 #include "pm7550-eliza.dtsi"
+#include "pm8010-eliza.dtsi"
 #include "pm8550vs-d-eliza.dtsi"
 #include "pm8550vs-g-eliza.dtsi"
 #include "pmr735d-eliza.dtsi"
@@ -420,6 +421,121 @@ vreg_l7k: ldo7 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 	};
+
+	regulators-4 {
+		compatible = "qcom,pm8010-rpmh-regulators";
+
+		vdd-l1-l2-supply = <&vreg_s2b>;
+		vdd-l3-l4-supply = <&vreg_bob>;
+		vdd-l5-supply = <&vreg_s1b>;
+		vdd-l6-supply = <&vreg_bob>;
+		vdd-l7-supply = <&vreg_bob>;
+
+		qcom,pmic-id = "m";
+
+		vreg_l1m: ldo1 {
+			regulator-name = "vreg_l1m";
+			regulator-min-microvolt = <1104000>;
+			regulator-max-microvolt = <1104000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2m: ldo2 {
+			regulator-name = "vreg_l2m";
+			regulator-min-microvolt = <1056000>;
+			regulator-max-microvolt = <1056000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3m: ldo3 {
+			regulator-name = "vreg_l3m";
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l4m: ldo4 {
+			regulator-name = "vreg_l4m";
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l6m: ldo6 {
+			regulator-name = "vreg_l6m";
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7m: ldo7 {
+			regulator-name = "vreg_l7m";
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-5 {
+		compatible = "qcom,pm8010-rpmh-regulators";
+
+		vdd-l1-l2-supply = <&vreg_s2b>;
+		vdd-l3-l4-supply = <&vreg_s1b>;
+		vdd-l5-supply = <&vreg_s1b>;
+		vdd-l6-supply = <&vreg_bob>;
+		vdd-l7-supply = <&vreg_bob>;
+
+		qcom,pmic-id = "n";
+
+		vreg_l1n: ldo1 {
+			regulator-name = "vreg_l1n";
+			regulator-min-microvolt = <1104000>;
+			regulator-max-microvolt = <1104000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2n: ldo2 {
+			regulator-name = "vreg_l2n";
+			regulator-min-microvolt = <1056000>;
+			regulator-max-microvolt = <1056000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3n: ldo3 {
+			regulator-name = "vreg_l3n";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l4n: ldo4 {
+			regulator-name = "vreg_l4n";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l5n: ldo5 {
+			regulator-name = "vreg_l5n";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l6n: ldo6 {
+			regulator-name = "vreg_l6n";
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7n: ldo7 {
+			regulator-name = "vreg_l7n";
+			regulator-min-microvolt = <3304000>;
+			regulator-max-microvolt = <3304000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
 };
 
 &gpu {
diff --git a/arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi b/arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi
new file mode 100644
index 0000000000000000000000000000000000000000..7fe414970b27c483706c86491c4db124bdeed43e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/spmi/spmi.h>
+
+/ {
+	thermal-zones {
+		pm8010-m-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pm8010_m_temp_alarm>;
+
+			trips {
+				trip0 {
+					temperature = <95000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <115000>;
+					hysteresis = <0>;
+					type = "hot";
+				};
+			};
+		};
+
+		pm8010-n-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pm8010_n_temp_alarm>;
+
+			trips {
+				trip0 {
+					temperature = <95000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <115000>;
+					hysteresis = <0>;
+					type = "hot";
+				};
+			};
+		};
+	};
+};
+
+&spmi_bus0 {
+	pm8010_m: pmic@c {
+		compatible = "qcom,pm8010", "qcom,spmi-pmic";
+		reg = <0xc SPMI_USID>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		pm8010_m_temp_alarm: temp-alarm@2400 {
+			compatible = "qcom,spmi-temp-alarm";
+			reg = <0x2400>;
+			interrupts = <0xc 0x24 0x0 IRQ_TYPE_EDGE_BOTH>;
+			#thermal-sensor-cells = <0>;
+		};
+	};
+
+	pm8010_n: pmic@d {
+		compatible = "qcom,pm8010", "qcom,spmi-pmic";
+		reg = <0xd SPMI_USID>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		pm8010_n_temp_alarm: temp-alarm@2400 {
+			compatible = "qcom,spmi-temp-alarm";
+			reg = <0x2400>;
+			interrupts = <0xd 0x24 0x0 IRQ_TYPE_EDGE_BOTH>;
+			#thermal-sensor-cells = <0>;
+		};
+	};
+};

-- 
2.34.1

