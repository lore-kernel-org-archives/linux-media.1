Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334861;
	b=YoRtkQj1nitMFfhx58dTzQe66uGD/rNFq7zB2wodO29egrALrPbLFKYeOVs7oomGvXWT
	 stJXNSK0XW0b17uxZol9kpk6vLu5jLHceGzpqhYev1j1dACHL+yAJq1vR1+7dvh1Q0HwU
	 Le4EStO029AsCwxmszf2qE5VU4hVWDdJWvT+xZUEKleRYBHO6ygMXMg3DCM8ijSIb8KW8
	 quY46wfjue9fgeAkHu+znL+eqa7ZjAR8yVvukflGl+2VWiNyQ1WnomlTuZAUjNv62VODB
	 DY4bkC+6ivbYBmPHOm3p/OQjExOKyXkgjzs1MW7AIiXTLMljPJp6YCaZUaTwATTyBKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
	b=j4ll1XxJD2iNU9lrNj5hz2uhnj+ft5bxmcr2804+oOtbNoVSFyVa6gGAXf8IzWRABlsg
	 z/PEjCgQOOf2wdvyZcMeaqgfYPHI+cbbzHDZLH08RxLeJ2JyzQfp32y1+Sd3Jp2w56wcJ
	 cmFmpewTCZRBKk2SQGjR+eyVpkWfvz415GBJ82uVMtt/N3fkiS542SEfzOjCaKPJm9eIC
	 cYm2MQ9KYfhAPY6rLgmO6DZdhFx0V9SA+aJMEYXg2lcy1nMzHo04t7gWw3soGfar28vgY
	 ycCln8M2oPw0Kcso2BnfPWuJaLhQ+Q+cukG1pXu1nKcIow+xQ8686QsZcWeEhomHsag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5nFHDu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FXfsA6u4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C347B606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 11:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C347B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5nFHDu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FXfsA6u4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBWODB1748613
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 11:40:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zzFJthXX5ZcOLRFEiTrKB586
	cm+vQMxlONzmlEsK1Ro=; b=QH5nFHDuGNI8R2XU7ZAWKh3X+xe5iMcVuLwxybHa
	BvQqIYnZZdJBRTcF8T+GYTMJdFec9Z0rlg+juTLb2ApvYAN8Nc6a3AxevIx7omYD
	aD0szrr7Sjkps3sRYGYXnhTlrZQfXjww4K1Kg3rRQq9aROGrbqfVkLun+MGQ40M4
	lKOuvUfqHBz7GlG98MLThs4zSLmJjqZmLZOQQdJzMtW3bsEzgDrODrgn+DCVFUDx
	Rh9y1nuWjLWa+SwegtSi2ETYodWa6Gm3Hou02Pq4oDoYKHSGq9Khm1YMTbFE9VgZ
	nExK361vhTITRBcSu1yEGsQlh5c+6HSY5CDtOhLo9SUBQw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1a98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 11:40:59 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e8d663d7aso12214681cf.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 03:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334859; x=1797939659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
        b=FXfsA6u4dvoJP9fxdQGhwKEs/E5hU13wwnGy8zO4tCnhipwTHjdKoHq9BeNByEgGDV
         6i5qaq3C0yifagVkkkpWA5wnyKSdItm8IqZcA4uSF63Zq4Jz61PrGv/6bOP44lkFcZf3
         KSWW4M2GWtePK/A//majDATOxHwBMHO1kPqFRBuLrd1BJFIe0aOF4i6pXBz6O8oVdTnX
         FCwOdEPLoWhUJw00irZ9DPsR0UujmTCQzvLu2B8USzhZeK4IlLoc8iTV8+LbHAIQ6bGH
         R2nou/SLrF8pJxAPnhszstAhh6KwXPGzEhTSpQNeIMU0gCP70jiufe39xjDpsyz5pKsA
         8lAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334859; x=1797939659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
        b=BYKYArQvtc709TeBCvInoa1eeRo1fLC3SPM/ST7vMYWBDBgWR38S0ZvMhasduWJdIl
         LKw0C0fH4LfGF9/5coAgrVHp52NM7iAde8BbGPqyn4yGcecMZTLnNRqPmN53+WhT8pOY
         n3UXKmniB1P5q8jrQZ/yN20eW0kQd0mm3DmDyrEGNcDrmEt/15+gSd+iKSkBdL9p/kli
         X53vs3TZ9tNyi30L1gQA1wAiHXq+N3pcJYEaddCp8TzPma3sjZe4wCKY/EsPLDsJIkwl
         QTEY8JlMc6KS2zPhGHWtw5oqc0EALbFwi5dSANBGVWrKVilVj82uKg7Uxmpp/kNIBVUT
         hGsQ==
X-Forwarded-Encrypted: i=1; AL+hErFLxYnR9AfO8Iah9vTjlXPrYpmeZmDOGLkpS+uXWVuvFfiY/bjDESqhAQ1i8g6EN9w8q8WxWRiKCM3JSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHv6lZrcL5b9OdzzFFdkyR87AIFfcPFlMsrDuUuk3AgBIqHuqr1
	wN6AjnjyTjfsvu/KB6JJFldRnx2SBxYJcWOP8jc477irHGxcCMtxdRxlxG2hIAh+VcOOOZi+s/6
	p6auIx8yd1JjmO6r0iz/oWFupMdWUzf4gcTTjVAGlwbZIILRZ2ZIJsB4z3kTNWrbQSQ==
X-Gm-Gg: AZFdTZdCptTpUCmDPuAZfp4cyc9+ztNDK8aUmn0mCXAWb6ma63hdLz2DdG4njWJlpm5
	tUkC/ojOAWTKXuKtI5AwQFT0OhLnsbUdgBVZSJ7AHSGk2gpU2EJpjvKO4res53olWdVbR8z5XCd
	ysBf4+QyHHmwNjzrx5PwQv2KInh5EMVx6sfqhPKTWL3PLjKXQY+J0N55IAL/GBEDqnIbeOPcfhA
	mrFC+i/MvaD/XBW//zLszeFAhq/RdT0eQpgFCGXNkYUa06RhwWWL9NAjsp8fn1rjaTZigoJNhck
	gRL0NYsKsG4xtShJzsR5AL+YzoH9umiHCK0+sRUrSI425b3/aPrWGDlrjmp7LXb8ZNB0fX0Fa8k
	LW0Bgj6slmd2tMDU88OWyXyXTiIf0pp+3mWFZ6Jb2SKb8rKOXeUpMDmmwv6Y2/GOitFzSua76
X-Received: by 2002:a05:622a:5446:b0:560:27b3:9851 with SMTP id d75a77b69052e-56027b39accmr77390351cf.13.1797334858920;
        Tue, 15 Dec 2026 03:40:58 -0800 (PST)
X-Received: by 2002:a05:622a:5446:b0:560:27b3:9851 with SMTP id d75a77b69052e-56027b39accmr77389891cf.13.1797334858331;
        Tue, 15 Dec 2026 03:40:58 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc7070sm3239780f8f.42.2026.12.15.03.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:40:57 -0800 (PST)
Date: Tue, 15 Dec 2026 13:40:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: mahua: add iris video codec node
Message-ID: <6vxpn6dpgs4eguz5y6fgouyv2okquiyzavzxte5th4mdzrsln5@6pnjjhp3znyb>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b21274b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=SIEDkH9lp5pcqqo7mPgA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX9PXREQ8U7s08
 e/yC5MZgwJWMv0WXzreWcbs17s+JWTmvV1bvfeg+9tCxOOihm3Kb+NyUwPwjP4yXlxdE8m8xq1e
 JNoynftbHiICd6OIFwcQ8zQRLh4u6mEz7RHeQbilJEiXm5/GrT0hBnABXdJ/QSCUxtt9J1fLJXr
 R4A6SdDVHk+fiKHzHh0uxaExCGNBFmUJVaoVJzyQ0Bol4nYQzyKhtdAnYTATB8W3KwiC2wvVkD6
 w4Rt2zYHFdov+QZ9Oh02v6mXGZZUYJU8YuNnj1hx64oJqyiCP2qa7PaRnvb3dUNl8MlzMijIbWf
 ZeP0jI9YqY3VOWkBafAuby37P1hicOWmSfMxJYxG51Scjh9aA6O9Jg3IfLv8CKxOWwBY5qL2FCh
 sEchsdGYnIHq0FquvUu9uxcPxpkhPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX0cF5H83o073k
 TFsOTbFEzOlrxWqnTUlMjqjp6hibakwXYnn/JMrlIfLMhZe+WOJJvx4GKkVfrQA+90MAJK+qGg+
 a/eg1LOtd4kRuwdBIlbrJq1Ol6F8Xdw=
X-Proofpoint-GUID: spv74bxjzeLLULzV-_T0s8d5NPJiJoHU
X-Proofpoint-ORIG-GUID: spv74bxjzeLLULzV-_T0s8d5NPJiJoHU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 adultscore=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150046

On 26-11-30 16:00:18, Deepa Guthyappa Madivalara wrote:
> Add the iris video codec device node for the mahua SoC, overrriding the
> fields clocks, power-domains, resets and opp-table reflecting single core.
> 
> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/mahua.dtsi | 77 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 77 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
> index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..f87f651d7bcc544a94c5c02e3c23be78dfb3d651 100644
> --- a/arch/arm64/boot/dts/qcom/mahua.dtsi
> +++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
> @@ -150,6 +150,83 @@ &hsc_noc {
>  	compatible = "qcom,mahua-hscnoc";
>  };
>  
> +&iris {
> +	compatible = "qcom,mahua-iris";
> +
> +	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
> +		 <&videocc VIDEO_CC_MVS0C_CLK>,
> +		 <&videocc VIDEO_CC_MVS0_CLK>,
> +		 <&gcc GCC_VIDEO_AXI0_CLK>,
> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
> +	clock-names = "core_iface",
> +		      "core",
> +		      "vcodec0_core",
> +		      "vcodec0_iface",
> +		      "core_freerun",
> +		      "vcodec0_core_freerun";
> +
> +	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
> +			<&videocc VIDEO_CC_MVS0_GDSC>,
> +			<&rpmhpd RPMHPD_MXC>,
> +			<&rpmhpd RPMHPD_MMCX>;
> +	power-domain-names = "venus",
> +			     "vcodec0",
> +			     "mxc",
> +			     "mmcx";
> +
> +	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
> +		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
> +	reset-names = "core_bus",
> +		      "vcodec0_bus",
> +		      "core",
> +		      "vcodec0_core";
> +
> +	/delete-node/ opp-table;
> +	iris_opp_table: opp-table {
> +

Nit: drop this empty line here.

> +		compatible = "operating-points-v2";
> +
> +		opp-240000000 {
> +			opp-hz = /bits/ 64 <240000000 360000000>;
> +			required-opps = <&rpmhpd_opp_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +

[...]

The rest looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
