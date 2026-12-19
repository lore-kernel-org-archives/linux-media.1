Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678871;
	b=y3NGIsqp13Qrid2XrqN8Vj+/Snq0gSa8MXB8jowXwIF3lBMr+TM8yxur8NxWy8+dktg/
	 Fw6KAz6YET2CRzNvXt6xLu9RY7FXbyIF87UKC9KJIOmeJFS71tP7s3qvV7QqnVabqCgLj
	 AnTFGLEMJQeXTM3wxKy2hK3HTsp49x+4zKz1zSMEh2/cMkQDtP0JKzZUKAFOt3YdfXrl/
	 9eRk74qDUGNHmWXMFUrAy2Zpg02bMnqCASIHeLjqzT03NypDbjEh3nTD25C3HpmpI2UXf
	 OU3Xn1IHckazyHMYTYuG1J/aQAnaTOYwguEhbJwiFoo3+0myVVeiIawk5d6HFUEaKmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678871;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k9bCG1WKjftBjDc5LgptlUTqOP5/PJCFmDsPZqxeOTY=;
	b=IFlLpc9apo7QvKe0yExrfuTkuLSpVqyRXEI3TUAxpOF2LpFNjZlPT7lLCzi8SvflA/SR
	 1hbjaWx9+pleLGnWXNj+qUnygwAH76ZbJjPDhKOtcqJc9VIO+flHMD+OxiMOxKPmmrp1l
	 /BD0AcEYYh23DX8RcxRLbXMP7NABXCG78/FdLHY32BP5dbpRZbYf8kHdOgpep3vdLGInd
	 qK1DZm/l0spfBpBBNDIqpf7eBZpPrxsLlJy+m7/BdfDgnwCxL2zaBYLJJTBMJGWcDrmRF
	 d1xp8doKRwovTMmmmnLgxd9l3ro5UD2KZWuZ5q9RQu5nBjgEuREjDVsJkHR71GQnbaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7BdC1Af;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1KMEF9g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2229A606A682
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2229A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7BdC1Af;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1KMEF9g
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uCGY3612713
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k9bCG1WKjftBjDc5LgptlUTqOP5/PJCFmDsPZqxeOTY=; b=B7BdC1Af0/e2kG+a
	EvbQUzFeCUnROqrUzAxQgpT1PTkSGJa95YXnU+gSz80XU7bh6rYYuSmXwRthqvQa
	nPksrCVPTQ9jHt5qwtdoIzqEgcc1Sxke3Qej9yOHg5UZRogAtoqJl8bIQv9bfKkC
	xY/70aQzXFDPr5KXM8cGsnyBzKgQLCgN24qwHk1wvRHt/YoCtDesIFd22MbLNtt7
	ylVDefoNR2kIVHveYvsPPDuEbUQEraP5jRisG8Fqqs4FMDhcvX8SAqPzIEIRFagt
	t1stK/oDMPsjaQUqhryA1HpX4JDSebxbsR6M0hnGbs4Oe0Xx861WV8QM8wFYMkBf
	EV60Kg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8grcf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so835056985a.1
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 03:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678869; x=1798283669; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k9bCG1WKjftBjDc5LgptlUTqOP5/PJCFmDsPZqxeOTY=;
        b=j1KMEF9giN3Wpx27bAQ6UQ1aiApCYHZHEBXz/d/yVAwBUGOgOows39OaHIaCQgHN1t
         tDugVish/Gpn2dxwHjATvzIr/L40gwaWCUb98JLLY9btmdjKJpEeh/oDmT/Npg5uhDv6
         D+Z43qv8O42oAlWfTZkEZjTXcGOrDphAHyAAHbf8BSbPxR2zBnqt7HHX6o4YFEurfsgv
         mRK/NBW2/eWW59WNiP47EM9oS+VLhqDdD1c3Luz+ZR6xhCifaoa2ArQzGMEtDM17zFNe
         OHEFX5Vjlt7WXWvUshO5ibg17BbNhS1ShFrcYHQpUppjuZp3Zw0h0wqZ1PA6A+NSATK3
         w3Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678869; x=1798283669;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9bCG1WKjftBjDc5LgptlUTqOP5/PJCFmDsPZqxeOTY=;
        b=fGbpusDBh2QctQZm25GLutaur7AbOU1/q987344jG+q6liLRdMYnJ+bzDUxOchf8OW
         /37HNEfi4C/xYXmTBH+Zani5h/Sza/e+vhrBOPM+Cq6F/GlcbQt9mSmtI+aTHEzkLPQt
         8SSTaTqRWxbrHQ+z8VAKYpkbcSM34Xj+3CErMx7kcuWYJ4FNr0L+G+xNE2zImIuxVpLS
         PHvMqjXSlBLkxJl5pkFGBt2t1Pmsf3tjc8u7eRaiiNmOnH1n9g3ZmjbrtaIAbQjuQ/+1
         vOTF4Q2cz2bJL6+KEL4J58duQLNyxzSffzcDG2CI6U+Oyb55PQFXhkgNxEICeTFdYlP/
         dqkA==
X-Forwarded-Encrypted: i=1; AL+hErHkYpLNe3dVIcyW0htLomvDJk4gAiXTfcyyasHngMolE4K+BQDHYQHCOFKRccMdwUegGCIiss+lpzP1FA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGf5/lEagIFSPQNR1Qial0pDd42F3KaaxR33w+lO/xpTTWDjxEv
	4H+EoJywitMP0bfsqVYAAx4fFLbXNYoTAOkGpPKxUPfpiw310rQ+bvHPTYVzxDv1HQ+QiAhjX0W
	cqF9yFI5M03zso8k0PuNmDbItAdQz+VWlQgH9/tT2d/GlWGIQnh5lNKyjFcK1p4QMBA==
X-Gm-Gg: AZFdTZdmvq9XcC5FyEiK6Z+7CXQ8Sv5Oz/fWkG4Iwn5Xhj+q9urTglqlxbf8+qp9CeM
	37V6Vbsq3CYxuv963vsfJGauCsW0ozfU0F8AOOF3eXXBzKpixDKDwAr7IbCu8rLVx7tVUbpcg7B
	EDBPrRarxAqfj5SlXgxajTffp3tcFgE+Iq/nSm9ZCrdlO7W2iYu+Jmcf97sXt3BrzfRjmOIrCb5
	NjTQ7XR8jcAytsi3yRikU5SOcJMc33aUwNkCQyNY7H50oUGpvfJTEtTHWU3Bnam0GE/2G/bNnGQ
	bRlaiLD8miPsUgLOjrz8HlO7Jy4fziwouycbVpeiohFTeleD6sC9dKj79vO5UhP19tc21tOmlRV
	kuaEpsi1qdZKLDymy5JI3InwobOLi5qrVJedxXnrbBqdx1VIiejfrhMlkz8WAE+hRDLh/B7SNaE
	Cfqo1/zt3TZlmcq3CTsXPoQ6krzoXS5ptLbYk1Yqs5wKTFRq54VT9NCXPCZxueroJp0SE898Y7
X-Received: by 2002:a05:620a:3b02:b0:946:2a0:a11b with SMTP id af79cd13be357-9520b307786mr107665885a.35.1797678869392;
        Sat, 19 Dec 2026 03:14:29 -0800 (PST)
X-Received: by 2002:a05:620a:3b02:b0:946:2a0:a11b with SMTP id af79cd13be357-9520b307786mr107663785a.35.1797678868879;
        Sat, 19 Dec 2026 03:14:28 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:27 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:04 +0200
Subject: [PATCH DNM v2 9/9] arm64: dts: qcom: msm8996: drop the assigned
 PLL rates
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
Message-Id: <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1196;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=VaTFcuCTYHxrck1ghWntgl+DT61Lm+XPLh4evyRD90A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb5acQsKolvEKLb95WdhfeGaHPl0xyxYf2c4
 MezYmuM+0mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm+QAKCRCLPIo+Aiko
 1UrGB/4xNgwp9zHws8xBQprl4rtEqtqvkyxReBOpFJbxTCrcN1i1cG+YHuHGaKcdJWpgD8AyWcF
 r5BNoUBbYLS/IlAD8xVa7aCkiYlu5leWgVJ1mh0mJvSQqxhSeBTrraps58zU+r+qQoFMNi3dzNL
 sA1c1vaJKZG+j/lRw0ZsI7FtFLWpbicNdesO2K4Tj7CTrlayMTe68k37rey3nKgY5doX8WKpqJE
 PTyWZ+gZ7qJ9W1SL2N4g8nA4QKtqncRGL0e7saEwSTk2GZm2dVkZndsBbfjlxdNYC07L0oAUHBK
 htnbdqpD8rnfn6I5IriF/BAQ2vMZS2aWn0Hyzhln27/lkZOT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: H-AczUlQ1dVqF-XfdGHcuS7LZP__Hsx8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5XSyuwoEfHQD
 dPGf2apL0gnUNwlaExamDRSEnvNKu2vI0msij4wk76ISNeWOxCQRaS8olmJVEVYTL6ns8v1+52V
 cVDF1k4j+irTO6YwVhgJEWqhswCfmzI=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b266716 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=Xin204I64Icz2LOe0h0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: H-AczUlQ1dVqF-XfdGHcuS7LZP__Hsx8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX10HEusKXeUwQ
 obCs5mysrxO3C2i49vjLC2ac1gx/qdzxPGD0MDrXRK5n8alkGoknPfa6HUwngYj+kf+GirdBmN5
 dpoVmLKbDDL6OxDRzS3/7ZptXVVnuREZ1tVaSYEG1gIIfrt/zqeeQK54e6/3GbqwusTU6/v5U2B
 MvnTOjwQsoe403UJHDtyVV0KnkYcvQQapLaSg+qBkD2VrP+MGoKlFuORD0xEjN0kmuF9zoOnrSZ
 yktwznNCAOvS8MMSF7KQA65Lj8TVB5r5dHeHXcqlO0+dh50nRmLiQdT0qtvic1ujR/cHRZm3uC9
 Srr1IgX1qF2gbiYny+ywhf8rc1YTjci1x5umFNmTGcBNQEUzhYM1DQL1//thQ7biFoXlPs/HSpp
 9mFCgQMycU+/rlSLDk9GI+zqheNSehMnwwfNMCnw8+s1wmGXfsx5hCvWHMsKTRR9KanCf2BkWyu
 7rXYikyWm2r84l2VFbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The MMCC driver programs its PLLs at probe now, at the rates the mmcc
node assigns, and MMPLL1 is set up by the bootloader, so the
assigned-clock-rates are no longer needed.

Not to be merged together with this series: the clock patch must land
first, older kernels still depend on these assignments.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index 46c60f6151e6..40015c4894b0 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -954,16 +954,6 @@ mmcc: clock-controller@8c0000 {
 				      "dsi1pll",
 				      "dsi1pllbyte",
 				      "hdmipll";
-			assigned-clocks = <&mmcc MMPLL9_PLL>,
-					  <&mmcc MMPLL1_PLL>,
-					  <&mmcc MMPLL3_PLL>,
-					  <&mmcc MMPLL4_PLL>,
-					  <&mmcc MMPLL5_PLL>;
-			assigned-clock-rates = <624000000>,
-					       <810000000>,
-					       <1040000000>,
-					       <960000000>,
-					       <825000000>;
 		};
 
 		mdss: display-subsystem@900000 {

-- 
2.47.3

