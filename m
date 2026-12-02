Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205739;
	b=1xEYxuMsneErAgdofl41l2BYrZQgKuM0ZnSv7uFUpxXf7MCTBnAjzn21/2LSDvDaRPub
	 Ty/ThciNabMxIFMQ6cJG+VTmUTJXp8EaF0YVlIQFTKsWKN3hnoM+pOE1WvI6SF7WDMRjR
	 cKZyan5GQb357PmO8aCyBZ8vdLHAOhJT4VSQkMlu951q0ufBaNx/dgTyksfQ3vkr5qxQl
	 1O+01fmep2G8eSnsD5OSdwX1Ql5aeFsAVdAT/t3DzrLZoslzxas4PZRtHp7PDQkaX+HfA
	 yt7Oxj89tJ7TRA6TxS2wa2a0Zzsk6uf53MK8G4sucNHFguts+/fzoVUVFNs6XcsD16Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
	b=bUMhxOP6OCWoflhdD2dTBfcl94CdDyPNsYPOq+lTX3yA0s8CAa6Uw/oGutJz6LD5rcvZ
	 sIPY5jaP+4lfbaxMo/ppYRQ/eNXWY4cPi6rgZ4+pq/LP8UPLuS3coSbaWodRrgULHKzUB
	 8xSx+CpYcJWeV9OmKcZGdx3A9dvgRV+84rF4SXAWEuN8iJ0jXX3+FbwFQCuzQ2fal+lEI
	 ZghwWQseAzHxHynOmc26K5C2pZvdJF4fevOFVD8c4Eu37ZP8dzzI6CZ2k8lKqHAzqEdYJ
	 GcSbIYJBxNHVQb9KiymTd1JqmhcowuQmmSSTkpfLBuKYURLhg/tUWjAApHuqx+GoYGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTxSPn79;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y3045LBe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDE9606A6A2
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDE9606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTxSPn79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y3045LBe
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3fX854649
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:02:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=; b=YTxSPn79CArjX/9e
	RnGjB5qiMLVkkgsFfDxrww5GeLGczu7D/G8w7SZs39CZKcizizCmEhShrivB1Dae
	nYVGRu4ogXTxsvx8J2Sot5vg1cGagAeCDiDZVGqURGnRZycsZLOd12hoqXRyRvYk
	2FV1a9DTowGSkKHc9udLQiJoMpEVyoxP1pJrRRBijukZuFnxDeAaYYrGLheNWHk7
	7jfYTtQClyZ3eBqL2EsP1fCW7kIjhIAfnxzizGflXkJ+b+09k3SxR0/M3+3nZws6
	ccW1+yew+ZJNNSmZ8j9lD/n/iHVg7wfEWTL2aYTWnPxc8B2RaSCCxSTaZNFOR6vX
	9wQPKQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyb23j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:02:18 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92134f1eb00so171835486d6.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205737; x=1796810537; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
        b=Y3045LBemxnfqLvJcfL31+Ja1naSkhPPNBHRiLe0sOEjrp3T9EDCmeDi3AzJycC6Kd
         3gKFxWFvN9XstJfEiRR9eRIUQjk/r16dmyZsv3NNY87RN5rjUYzGhZahXK57EYAElcXn
         pCggKJFWZmRnk9gNuDCb1WmBtJCEmtPhLRXe9xaRVcwO3Xy3qsQwEgEJmW3bzTXXI+F2
         7aFJnR8BzZN2ihQxYislE+IGgEY+GZ4ZIdlZgfY+30vU+KyXHkPlacGX5LnO+ZOhBVEU
         9U+t5QBVwmg3Dfy1kVeWH7l5QgrUVAGn5zMc7SAXM7m66GJKy+bjT5Fw7VwIKmKSDPsf
         YpMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205737; x=1796810537;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
        b=qOJdM9E7rHDk13V5lUw0/fp16FsIWP4op4ERvx0LgVnut+6l3RJjHczpFCeiaNN9rf
         IaJnL0PuLjVLJdj2Hn6Zof0zr7O1QTjABmwPMnm7bI7fdBMAqBrndBjvfUsvM1ngkzRa
         JYBRQu2QYyt2zetPIY5BTzNkJRY43RF02pJXhKVGcbL16qAyF26FwXSybhPiJMXiBg2Q
         zg4/9lvgkLuaeiDrEjNhsrkUjm+4VA0GCdXTjEG6RId+n7Y76/AIAiPY0iT7ttbMlLr6
         UaTvtINNkR2o1p2Fq/NE8RHlOEckzO9sHoA/fE2JaXwHhQga78IMZg9QpIX/DijT/+1z
         uM7Q==
X-Forwarded-Encrypted: i=1; AL+hErHs1GVJJ6drffHShILVTMpodXoQqDkdoffvP3ZA9FvupvaSlSLFH/LOy73eYTfOkZxqGKWvinv+W50TEw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9+WZJPRYIZhDizeSBZ5ucEMVnlFk0wmPPI9zmIQrvqjwDdoUdK
	RzP84aJMyJvlv4LqUG1dls3lNWKDz42+6nc0ys5yX/InOmEX1mhIFgWfmRl9glp8VDL/qOJzIs9
	sOaqOSop9ifagUe5RzmFsBR/Mv2HSBQrzEgUFhOWruoEK2YAM0F6tNdahA1Cy1MFqrw==
X-Gm-Gg: AZFdTZcswAAmxp5sdZsVTghYwjTmOrNIPrI6GuCq/BcwtfnnmwDR9EWTp61xj0gNHY9
	3XwiGI3RECOAxEPCUliQAOTSLjiBML3fT2IBJygkL492NSlEJ+w9q+I8Scymk0+NRDc/g+Z/5WY
	GD/mPxwMkDAyo2oQWNpHce4q+gQ8C5npsgRaK2ZMbWVohrUCnORrvsnwWQyBrXTFDrGl720JgMw
	qUb2TLLJY5159shjgnJQF9U4O70aFsgGrTb0AvB46WXbc5zAonF7N6aup6R76BesfSypvKpku95
	+gMQSCa5LZnHnRPQGkg1Nd3PIja0y8MUtTYGh1RMcNNX8etV7fzoxYQlJdsfXL5y6LD5ywim+7j
	mkDt15gmUoNGdientxs0xI7Z8AmfmPY5NpLTPieCIv4kZ0L5D2fti3FrLE0+RoRi1I65i8pmhQO
	QutifasW9S6R2tC0um4mKV5BvIPgDldLvSjbRn32j6dQ==
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr768868356d6.50.1796205737446;
        Wed, 02 Dec 2026 02:02:17 -0800 (PST)
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr768867566d6.50.1796205736878;
        Wed, 02 Dec 2026 02:02:16 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:16 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:49 +0800
Subject: [PATCH v8 17/23] arm64: dts: qcom: sm8750-mtp: Enable S5KJN1
 camera sensor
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-17-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2630;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ydDbbVc2OcV3d79MHnzt/4TrRY/6XS54que98UReiFM=;
 b=4uPs46QF9+8W4LsmOIrRmQoCYM9uy1JifIBh+o2/I3lkGVaA+xPh2ItRNHB/xjgtwy9PEiDyS
 rSrUcl1UXANBMzlB62LsMhZC62RuxVsd0r7MqmG/858FXUnvAXNr3TQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fecaa cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=2P3Xd4wR9g5NvcxdGpwA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX899RE8TnJd/4
 QJDxihVwmJQ9HCH64oBx3EHL4hIS/EY2T1xaZHpMsBUt0QbQNNfWg3aCLcX3NUnuI8BSldiPrSS
 7FaGb3bPU0K2JsZ1SbEI2PrjBoDkLVg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX5S5qVo5W3iLs
 N/pfggcuT9CZYmOKX3VMcU2V86fg5Hfyicx1WNCV4cEUL5dkP1mtWZH5YsdVdYrS0OQAWGm5zGc
 1RDpP5mUL1+blCRbXpRukU3SdD3U2ZbGnV/C7+g/4tvtL0tEHEKI5uwfKCwdM91o8PLC52LNG4a
 guRjwn8ppejocZuMthHO4wBTKVydG/3y3hte2ck5vHyasSQHLy9LHbK4wMQ80aXkFAriAN5ewje
 YwhiTqtFu4HwPqSTzgPjRRg0AX6tN5GSa2ylEOcqtYeGBZ8qq8k5wi10prcKVvW0ZOP/x8I6Da4
 uvUbJx0XLRH7NRzFlwoUFwO25kjyD2bgv4angRa/9HPdJv3Y0efk3txvQ7bgjeDY1IyTX3eRKHR
 u4jzTzRhVVFcwk8HStTP7ec4RZJmjVv7SxUgn8auU1RgLxPyKTXACPQtzut39T+puMn7w7wbi1L
 fruWv6XEQeNLH1jjiAQ==
X-Proofpoint-ORIG-GUID: dgI83bpmaX3pCB2DkePvZHD72sN315ux
X-Proofpoint-GUID: dgI83bpmaX3pCB2DkePvZHD72sN315ux
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 MTP board. The S5KJN1
camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
connects to CSIPHY3 over a 4-lane D-PHY link.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts | 71 +++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
index 64bc1cec612efaef39ae1f567cc92fae12217233..9934c6510eb217417663600fe1862ba755b0800a 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
@@ -7,6 +7,7 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8750.dtsi"
 #include "pm8010.dtsi"
@@ -935,6 +936,69 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy3_in_port {
+	camss_csiphy3_in_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy3_out_ep>;
+	};
+};
+
+&cci1 {
+	status = "okay";
+};
+
+&cci1_i2c0 {
+	camera@56 {
+		compatible = "samsung,s5kjn1";
+		reg = <0x56>;
+
+		reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		vdda-supply = <&vreg_l4m_2p8>;
+		vddd-supply = <&vreg_l2m_1p056>;
+		vddio-supply = <&vreg_l5m_1p8>;
+
+		port {
+			s5kjn1_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <700000000>;
+				remote-endpoint = <&csiphy3_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy3 {
+	vdda-0p9-supply = <&vreg_l1f_0p88>;
+	vdda-1p2-supply = <&vreg_l3g_1p2>;
+
+	status = "okay";
+};
+
+&csiphy3_in_port {
+	csiphy3_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn1_out_ep>;
+	};
+};
+
+&csiphy3_out_port {
+	csiphy3_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy3_in_ep>;
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -1327,6 +1391,13 @@ sw-ctrl-pins {
 		};
 	};
 
+	cam3_reset_default: cam3-reset-default-state {
+		pins = "gpio109";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	sdc2_card_det_n: sd-card-det-n-state {
 		pins = "gpio55";
 		function = "gpio";

-- 
2.34.1

