Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205716;
	b=Oa9nTQKRPBO+lYxkUIqNcbtVDhP+XIz6VdmeRYq9bhLFC0l+YSgrgVfOBJz6d3lAPHvk
	 5yCR4SSUoIAbnJIYHGgkN+E7cFvT6PFYsBbZNfcumJAfWGnuPQg+Cut7aSi63F0iyOdzf
	 3idfbTgFhTq7LbJ1wQRBojH5rzYJ0APOR8qFRjKL5Hn+FCIUzEjPidSlQC6nRasIfXCA8
	 cw//NLHGtot3sCsQhB+32PvilBkTbfe5xeZAVQqMFZJAIhKualVXCjuWVY5Kw0WWWx9nN
	 uED6MKhcfiF+Q7E0KuNTg3ERyFVUD7t1A0tl5zfUa2AAy3ZiLOGLFrTpM43rDXczPFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=;
	b=EAlrf5oqTC1Zrp2tUgFEepQBf5HPnKtNRq0+6n3nQdrGwXDnwLbzQeu4v7BeRKf+cK7s
	 5L8Jp93w7FVaQrrjA+u3IxS5VzURZjQP5Agxhr6b+6NfQ7fucTLqWtEAFAMDJHM0imdpX
	 tDsKtGOl7depZv5Sr7lhOXofCiH4HWy1bFKFFkMrIxZ3oFkDAkjwVPXgPH2AnAN5CwjJ2
	 /CFIbQUbYnKk8TnFesjq+CoI/1iK6swjSUyK7nHDmMsFqkuuLvwjQGYSP/heHe9I2PSDj
	 cH4j85hOnmLIe5xKfKt8l9+4LyEnmO/dJQ9huZSqguphbDb/3RIsE7kaQ5HMQuGXfHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="m2/bymdp";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzvwtkTd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA654606A339
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA654606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m2/bymdp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzvwtkTd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6gg2382932
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:01:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=; b=m2/bymdpo+l7mf1Q
	Z8FZs5ERpWKtysvKXer2lY3wTq4/1l1oaTMJtIbsL0pdAiloFgAZVd6A0ZjQKDj8
	hmwcP5sHrXF82Mh+jcEjQo4JRITlhEn9WosJOh/BEin3ANj7XpHSKCDfQNkbF5PW
	3v2w/qGiNSrkfNXI5uI9n3UbiEfi7yXQVIy2JbzDmxmSmA5TNVlmVc5CXxDiKqYg
	bqvljbQcXLZM6org5rJf+1gi4Qvfj6xhKW5wDZwphn19FVEaGYSDkfHSyY4/prLe
	tBZXcVcbLhFz6mrHAfkU2PCjrYeYSS9mGecuKkhdjG2u4oq6GzENf7shXvAD8G/6
	ASzy8Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jr56-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:01:55 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ece5510b79so8370541e0c.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205714; x=1796810514; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=;
        b=WzvwtkTdQlinYJ7dg2ZMnhEfKnMgBR7bg+mnFpvuK0IbOfSdkcolwyT9QwsyirM2Um
         5FwS+FgpcToW4Ldh24AoqduvfKZFkrhwpumTo10OTYmb4Gekj8WI3F5LZXj1SsShUEMn
         nk4ybcZUagATXTyEwF9+Cn0syo0cQHvxOn0LbX7yaGsHrEv0m/jb1xNgNsYd81vCBA7c
         RtJ5GD78uvYAwDi10lKQ1XVIpCz8gB69iTCGc/N5CamOWPRTFNz1r/NJVDz50EKLXxlg
         ui1v7SNCS24lwrUu84r0YQFRYNea8MzsWzJPqdL9lOOWAvxF/WlIlqeXu9118Zmj+kNY
         E+ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205714; x=1796810514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=;
        b=YG4g12UUzGW0RgDeNU1mNaGwca2+8YIXS7iSasCgoSR3c30UiUuX/UXnLu4VfT0iFf
         iEftNsfCUdHl7JTc6MKcVSwAIt42yq2qkcbt2j9bH4UAf2CDFcqWgOlQ3nemVIEto7QD
         k16AGKZZCU5Mxde2wqohQQVfiMcQ4LQCF7GyiBFZ2LWxlNKM7qL9d85rECfCsQGR+0Nw
         SustphbLjJMbxpW0n39fT3q6KuqtqBRjszK7DU4EG19/nsPLH3fn/7RITmOzmmj/+3bw
         5NE206DPYVdX+QBWk+Qq6ZkML+rkxTxKWjRN9v6xQ4jlBPUZHhd75PwzhYHiKnM9OJB7
         1JJg==
X-Forwarded-Encrypted: i=1; AL+hErEXNRB8aGvcyaaHYX7FrHowqH0m4yOYtzXDwWgoUvYx2tuR88tSmiYzjICMib1EG5mkjoIUFRkS6FZHBw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+GdpyW0TEENSycUoKnx3GjC6W+L5oStISVOyjZ79SDrzA8GF5k
	Y4/iA4bTGfU9Prga9hJuEOVj20IduQ+09e0Xob+8CuYDLi6IEP9Th0I1JbQDyEOytHPJoed9WaD
	M1djK86l04hieAeWjopsjXG22mOh7/K9dGREmTambR8mJfAZdvKozJrXVp48JSv9uXQ==
X-Gm-Gg: AZFdTZcYo2gYR+OlXaaDhLJdoXzZx6KadUycBHakq2j70TtrlSc1DAtZ5mhKcroRdnK
	NodSPPn/U4Yhbkvcp2ydf5UbgPrygk68ad2g5iicAvBjktgs4qa/6Ns1sjkdPqFLufmWeqKgxBa
	rT/3jKr8xCzwc4mKt8Ym3eVnVpNuSKnFxV6BkQ1mXAXIL8HdUdMrLPSxiM4g4/EG3YjlNT9qA4D
	rvxT1WEiGrhey8MUSh3wfTBVRCi33+1IQfrNw/Xg5f+TY/y5hz7hGJCXeyqyjBArsal/ZNhFOX/
	lFuzRD9Bo1PCI+NX6ZJptTQqaPpOZ7eQ40BP0Qq4etdOMgWvKKH4osr1fTcvXyTTdZQagM115KZ
	kd+hVgMMFKrJ3rfJR0bzs+ti9/FTziZSaujpGeKxz6XrtVHATkEA9qf+12cWU8jTsHykgRCiuZk
	ikDGl8DdeC/o7eyvoEpsbrkCB3b9lek8kfXe+NU9WsbA==
X-Received: by 2002:a05:6122:4307:b0:5c9:a60b:e5a2 with SMTP id 71dfb90a1353d-5ee8af4fbdfmr24936631e0c.13.1796205714076;
        Wed, 02 Dec 2026 02:01:54 -0800 (PST)
X-Received: by 2002:a05:6122:4307:b0:5c9:a60b:e5a2 with SMTP id 71dfb90a1353d-5ee8af4fbdfmr24936574e0c.13.1796205713333;
        Wed, 02 Dec 2026 02:01:53 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.01.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:01:52 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:46 +0800
Subject: [PATCH v8 14/23] arm64: dts: qcom: sm8750: Add CCI definitions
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-14-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=7737;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=u2qOSW/HlokMmjimTqLkLdjUGEQyiJIrEHfuzMCubsc=;
 b=1GOhVfP0bY5Y6K92Nt8w2Tb4OMD91EQ6Hy8jG/dkDwKOJZMSJDEttmCQO1sQCDDAjC7kWK+UM
 FwdUcSn3J47CTyMJ8eZZJaW6MueBfufxQFdmkuQRj9d02NwTiMADQgK
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fec93 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=mNor4viNe7XhxCYyJL4A:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9uqLHTeJqQ6i
 FUsDvdyXqa4tAJ+sB9mrLLH78UeIL2FH5sFFJBbu8D+nDURA6A5QF/TRHu22iNgA6b2q7Mf26ZY
 7N/A3k5JPSfV3dIAHB3QTc7CoJLE2Ks=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX7oq/0c6Z0adO
 iq8+hjVx3zLEciOh1uVYH8vg9L2e0jswocJGnh5JEH+WFc+dclegZByLxay/HN4uLbyE+QgPQgr
 htz2PyA9i61+/2EAr6TPv+dXxXtCnzcnZkbd1wl90vPKgVtj8mN4Ib2M9SUwwArQpFRAOibMKKy
 QEh7uncIb0V6CAkjN0p7VZgcxQhENkJsUT3Eis5W0DFP/6uCppUxb5ANBjfxkW5cQg4n0NqBjeX
 KB5fvVNRPFgI8KlMI+Hj2jfpRuLIR0vnIqD8KjWY0YLc6kswRj4OUjTFmhv+c6ldTMo5GjF0jLo
 SQxJ16WspLhiRDJ7c9hPeMX/8ZX3qu3GY+R1/q/WE2Bug46l0SnAtkPp2/C+oUSDjBu34fu0j1K
 kJ/y2zjEsZop0SSlXUzCdlU7H6iJ7QaZ8d2I7TvieO4++PmKHcnGt7hw0sN5r4UbpoMKdQJr+zG
 6KwDJE18rqbgoMHx/Pw==
X-Proofpoint-ORIG-GUID: pDrekdKKNHHiTHfRmC3P1cGrUDqlfgAw
X-Proofpoint-GUID: pDrekdKKNHHiTHfRmC3P1cGrUDqlfgAw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

SM8750 has three Camera Control Interface (CCI) controllers, each with two
I2C hosts. Add the CCI nodes and their pinctrl states.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 303 +++++++++++++++++++++++++++++++++++
 1 file changed, 303 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index c89407efa814afb4516ce352a34752ee46249c0b..91358e5d1406144b762176e584d14ab56bddc8a4 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3517,6 +3517,117 @@ camss_csiphy5_in_port: port@5 {
 			};
 		};
 
+		cci0: cci@ac7b000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7b000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 426 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_0_default &cci0_1_default>;
+			pinctrl-1 = <&cci0_0_sleep &cci0_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@ac7c000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7c000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 427 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_0_default &cci1_1_default>;
+			pinctrl-1 = <&cci1_0_sleep &cci1_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci2: cci@ac7d000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7d000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 428 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_2_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci2_0_default &cci2_1_default>;
+			pinctrl-1 = <&cci2_0_sleep &cci2_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci2_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci2_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		csiphy0: phy@ada9000 {
 			compatible = "qcom,sm8750-csi2-phy", "qcom,kaanapali-csi2-phy";
 			reg = <0x0 0x0ada9000 0x0 0x2000>;
@@ -4317,6 +4428,198 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 216>;
 			wakeup-parent = <&pdc>;
 
+			cci0_0_default: cci0-0-default-state {
+				sda-pins {
+					pins = "gpio113";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio114";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_0_sleep: cci0-0-sleep-state {
+				sda-pins {
+					pins = "gpio113";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio114";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci0_1_default: cci0-1-default-state {
+				sda-pins {
+					pins = "gpio115";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio116";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_1_sleep: cci0-1-sleep-state {
+				sda-pins {
+					pins = "gpio115";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio116";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_0_default: cci1-0-default-state {
+				sda-pins {
+					pins = "gpio117";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio118";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_0_sleep: cci1-0-sleep-state {
+				sda-pins {
+					pins = "gpio117";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio118";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_1_default: cci1-1-default-state {
+				sda-pins {
+					pins = "gpio111";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio164";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_1_sleep: cci1-1-sleep-state {
+				sda-pins {
+					pins = "gpio111";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio164";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci2_0_default: cci2-0-default-state {
+				sda-pins {
+					pins = "gpio112";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio153";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci2_0_sleep: cci2-0-sleep-state {
+				sda-pins {
+					pins = "gpio112";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio153";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci2_1_default: cci2-1-default-state {
+				sda-pins {
+					pins = "gpio119";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio120";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci2_1_sleep: cci2-1-sleep-state {
+				sda-pins {
+					pins = "gpio119";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio120";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
 			hub_i2c0_data_clk: hub-i2c0-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio64", "gpio65";

-- 
2.34.1

