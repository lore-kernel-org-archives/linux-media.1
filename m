Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205763;
	b=vXKt4s1t2De7wK2jpQdXIn0CVm7oQf9pMLKuAvYcByXRaUX5Dg/cYLoaVEQ+Q17uKiwc
	 57qWVpgUyZIUShwcz7JqDhKnryQYIWoxSafT6muXHde80sAN+LCWkitgYA+g6pOlPNnI5
	 o5Kxbabu2OKHr7M9tKJdaLKZT3QQ4VZbZwcwcAOjllNvvj+pGH3HwA/J8ysP29D9g+rgh
	 0q68J8AuBhb0gXIwtIyi0tf06N7kz485Ur6BNusrJGP7T2dSiM5tp6thUvFs6W2NoF2w/
	 0NBYP9xgojV121tmiN1WW886o2nc6xt/x9AdiPGJz+x9K8J8XP3tTL3aIzcQmPND5Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
	b=Xab/3NI1SvYqhTmgpX64pW0lkKISKtt2PPO8zYhqcwbIEjt344tQsPfl2wh4xtIxt2Vd
	 6S5EuzUqD1KOwFjGbtQrpsntlkGOl3y+JuZVRytV/7sIiHo6DQvA+irvf0VV5MaUvRUT2
	 vXpwd/lp/y+kj9RzWtq7m8Fh4xCbPnctuJvmeM34SuWavFdiBqOwWFCZKlh3DqUm7vcJC
	 V8pAq0yzjvJhx+uNXQH5by60ygGYvvT4CrrCOEjfsuuqSNvGy/lHDPDgsw860IBpg7JMU
	 mDLG2fAvmrBTwk+wzbe8b82c57qVpjBqaSIkRa9HyRgut5OuHaw1XfWKnn1tfqSMbHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj43zCJg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGuilbbR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AAA606A337
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AAA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj43zCJg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGuilbbR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCJI1566387
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:02:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=; b=hj43zCJgHB7kC8tJ
	KrGmQFSRy4tP6B78CKxVdQgbW0DYUF/wHQvG2QRXFfNYEtpS0V0EONGydzmKeVJe
	fSMUmJzGXU6RLoXZEqJTJ1MhDoj8OFIDaEZCPl8Qeb0pfaENfrZcKItVgaqMwFpe
	ity1zFP1xl4ir1FY787zBQOoyVV5fKB3kf1Q13vJoM4IfFjsznbzIjcFJPWsDbxs
	2h1MqntyDuWVEmhinV49BOJ+RjpuC/wzxXITUbKCwRlTHRwQzWTGkbYA4rzu//Ne
	WlqfP9aqVKdsk6240FrVEJYD9VhN5CWJSP7IIuGwrbZN/fzOuqIftkw3Iw8cDkYt
	d8cSQg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8axex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:02:42 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9211d51dcefso231270416d6.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205761; x=1796810561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
        b=fGuilbbRfZxTOCKGhZAd+UqBsFWjEwwbKnU9fLSYa44px8tLUoOc6NolvnZEgjW1Vq
         NNGpm6mPpy3xuuEBocIKubnn+CDGS6afZTfhDGKk1JagcCA2c8LPplgxpJ1kWcTNzaHH
         4qAjy7t4HLSrkB5U6v+87fmmxi+nmrdB2GhqLHIpSSRjlpc/bQnToEU71oR0uhFEt0PU
         /4u2n7KtEP9wbP61+gQs036zQ2AuLFS5bYwEqNNsLJ6QihthTF8geQ0INBA6xHTnBitT
         tgyuTfvD5zuvu/65l/60Y6TPsxlbgeVGgLHe03LvHp1Sg6GLBJCft8aC4FI8xL/J6VXR
         26CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205761; x=1796810561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
        b=EOK7G4jB+Nr+i2+n6usjAdzQlpbTUJUtfnVaHYSDClt9+ZG+OqcX8FMDNFmT9pMmtD
         QqYsMwPgY0nicdFdB+4RDkWWo2p2+l1y/lJDAJQLi1c3gMdk6urC8HBSzO7gsl8rFH4P
         3fAS348fAirrcreYY9ZXTo1etwSbQCr7IdCqiRd7hufP98x+a+2zEIaHFj+hngDwhF2Y
         xPj6YLbuK5vkAH/2C/KZ571eLxjKjraldw4d2MwKh5W8tZ8j+UxuD0X1DkrVEoHIYqCl
         bqRR6xadG6rW5uuMvXfHW79oN7aRCZO80YvZBiy8ZVKIWk8uw3OARFjgU1IEP1yflkI9
         WK7w==
X-Forwarded-Encrypted: i=1; AL+hErGcd82c2RilS1w4Iw9YjNFmWTu6YFAM+vD7EQxhDIgBfmevwpOAIev+zd0TgRFl2q0OStAfQtTBHNoqDg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/j60rSAtwEiR4O1CXkkpco2l0cwedgV99LuzhnudnQeD/Aa/yX
	DQEnWKLKByFm6GrI+ntO1h4gjbtMCMmz+2fb4iIBS2L+ncdRH9TrUAupRZaCtzJFqwhNYPkgqed
	6MNdOBdGO664IIjaZzc7Z94lxFvg7Ac+CgObfbe8W/oyBkWWdPiJO8xZt5ievT+V/gg==
X-Gm-Gg: AZFdTZc3nhS5fXFthvFD08aYnSjKRQMHogGbLHZNoFjwX9kZlsnCctY10NrzuIlSMvC
	U2aYHq1oG3vS+DvZ6K2VKXtQgVs0euE1NuLUE3nUbcr1ah/Wf0zCoN82g/kEhSxWgrNziSKesV2
	zXWLkI8G7qMLxa2L6fDKyr+1287KbIE5SpE58oNr5Qx5KTytfFLk5Sy+fdpo2sJDDo/6EbQIYOI
	KLwlpRWis+EZw+k1l2uTSNVGZJxaqCeexgWlt5QuPakhlTZhI7TshQ/xHQAhEiIBytwiI6w5fkn
	4Gx/AsHo8yraSoMoK/ZwgJbKCI09u8b+mmqiAPKbvt2WomNKbJ+/jRlmpHC4IfjR0C2uN8ikRn+
	rcgzP7Nc0YttjL2FiMrAfxqLyuKlz3AZytnrkzGsAlWdT0QkfYYqU1Fgykl8y5Y8ZOvL27I09G3
	Clzbi6AM5efG+zalzkH+c4PkVTCaV/CU/gZtw4TBoUfA==
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr251451806d6.38.1796205760769;
        Wed, 02 Dec 2026 02:02:40 -0800 (PST)
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr251450976d6.38.1796205760165;
        Wed, 02 Dec 2026 02:02:40 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:39 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:52 +0800
Subject: [PATCH v8 20/23] arm64: dts: qcom: eliza: Add camera MCLK pinctrl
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1625;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=3UIIdmKQBGhTdqlb32xA/DtXGU+muInw96xmbhDFEKE=;
 b=AjyDNuGkcKTQBniZBIW565JFOVG5Fn0o+mAaDrm9mWeey939uxDQGFHXrfRgvsgk84t89I46/
 x/mi9e3p9hvAFkV3pQwnqFMzSZLYJKjqxth0V85pUqdPj/5+tIXMYA3
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1Ypbw25ftbb/
 o/XpFTKWivKOstKGuaHsdRDxssvzsKutrVmeo7qHzLo/mo8l8LBTxs6G4KaylDtYRlnSpMBZ87a
 AswLz9D34/qlsCETc7WT45pGqIin4rg=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fecc2 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=LM6Kg1mColL0LhShjW8A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: BREjiFD3xy8xbGeQ8hxglNo97Vvi6FIO
X-Proofpoint-GUID: BREjiFD3xy8xbGeQ8hxglNo97Vvi6FIO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8YNCWYiB8Qo0
 8kTfRlYQmvGGDkfDt4Cekvw0918TCHrCEcP6RT8yBCwSj6OqJKeEnO3QiDvcPO24vZN3oVNE+I3
 3mbA3r1c9fJBP7VtxSeA5h5/zZyekIcZ7x6duF/XoMnQDiz3yP+suCAkAGKymxd7DZ2ZN+YFCWz
 ygf0aAP40Wz8FH2gUyH2pHkV6vpCvDmLEx5JOOV6UZ/UKm8yLLPd1k0Bt/W0/2j79Mf6+mbIUjw
 rcoplVPIx5NotUsqu+RbN3A+NMA9ImCGmnp5bkrLeGt1fbkhlphXMs3IY0EQThCghU9JhLfAFi4
 OTD3u6uryrpoU70S0cPpKmlmd22bc9px0eenrDp1trMfQRir9Ax7qhYIdmwOVYYi8M4lUTEp6WQ
 pxnh4LbLkNXXHE7f9Wah+f+V25H4YMz9T1x69TZ/XnPiRxk7K3Nv6GtKB7j6ETA45zt+AKjaSgj
 ntSFNlSpOQRK4gCUukg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

Add TLMM pinctrl states for the camera master clocks MCLK0 to MCLK4 on
Eliza so camera sensor nodes can select the MCLK pin functions when
enabled.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 3bc3c9413f57546c981622f139cc533d83a030e5..5fe04303647055138c8619c745607b12f314dc21 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -4027,6 +4027,41 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 186>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio65";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio66";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio67";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio68";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio69";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				sda-pins {
 					pins = "gpio70";

-- 
2.34.1

