Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514839;
	b=3SGcUhbJjftjjf6pZmiY8lcBr3VRghYO+UjTUo5wdmSwA2ivzvKxoecttmsSaYL1W4GI
	 a/tqtYK648XCqR1040ASHNNaI4Vwi4Kxq9qO/Jb+AEmcF9wAFnIHZhfdnbY7P30jI0dKB
	 Y/wcgUYbXtUoyy0Zk8PxdbAQnmREO3yRG6aQ/ar4nTyfAniQqE+q5kXpMFK7ZT/ezDDC2
	 +yoloLzYRONQ71j3jfoArarok1xHCTeD9Vczta9HPR5bR9ScKS8iGbXv0NmOdqr67/gLG
	 u+ySVVN2zvw9RNco14cRACyXEzFP+/AML4hg045O+P001iyBBYpBvCBJO7got4D3Ywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
	b=wX6j2Qye0GHvJt0rN2axA8KtHBrX18w8yWefvHoCf8urY/mY3NZLxHhXm32AcpxKQHfW
	 FWUBYWxKjo/OTKegaCpCML//s8RKnPCRSwYA081ore3CP/Ztro3Fv24IYhUnzns1ty3IN
	 b9GlHa98vAXCi87JmFs5lYCmSAI+g0FWCPbV8WLxyLKxLHSSbWvwUOMV4amp8ktW30P4e
	 JYLZxOPl2GVVq1VTHnxuxZRvbkRRMy72LaYULW8dubkYMH+1+N15hCsXFNWOpbSrKHpEW
	 jR0775QoZK5p/Lc729cTXx95u9r36QKRjMp0fr6FYzxoAhK4gEj0XZrnz5dzIkCILaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bp8yISjC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E9St5rud;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E22606A329
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E22606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bp8yISjC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E9St5rud
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQfrt2376242
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:40:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=; b=bp8yISjCyMDfUqIm
	jtRKh4oeXz5KlhsD6ySTHs6b5wPzODEUvu6sPglHul97OERmK6DTJrF1RPQ1twEU
	hNjdILsHzTBKSXepr9nsHNBnDw2R5AXXSsaGLX3/h0+nj8eS6U6apd9FRb1j2ZiH
	3D8OXe6QWfcjGGcmvu3GduLG/ULqXPfEMCcq6kZcspDlWAHDQ76MluplXlUAb72c
	3jPrvN/6FGHMuWT4/srEO7ZvR6beTpZBzazBVKImBzVflIH7VoX+4YKfDfsoiBs4
	fokMQTiTGFFXnj4v91Vk0i4ytzT9plQyjzjoI/Aor2n1qKCAnW5Tc5O5SHy5NPMH
	83Rf4Q==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjurg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:40:38 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso24306137.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 05:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514838; x=1798119638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
        b=E9St5rudikbgBnlo+QsK6axfEqqJ59rlVFHIZMkw6iGkoL1fLd99RIoVU5kuAqxw9/
         nknyydaTW+wfX9pjDNWCCdsqBAPwa5SvAreKXZC2Za8DBJ05C4Wsapgf4DCKj4xz4B+8
         oU3kL0SFYkA3Jfn7uFLizutwq53MTlkLRn8NGyLzcueeRDsXqZ7TieFbCTP8mtT0XO1r
         zAKftLtkxfZix5l/jkwq91iDnFm3OXYuTGotC6Kk8/CqLW0oW/UhOG5ADLpHiptNGtgU
         ZNtvD8gwlzbjTpdOAQsZpI8mxYlEMV8aOlZjzv8NaC5KsrKMt9KVB8QH/wRtd0MGGMdH
         qOjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514838; x=1798119638;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
        b=m3duS8KxdKZUUes23de6lWxXqLRRNjWkECTB9wYZNz+1+E5ShrTjSUiLo5Ks8/+glQ
         lcwxrAbkGuO9pYL2OfMPjbgMSSNprhPtsdOXc3PN1isH0smO6biw+TvnTmx61R2v417M
         mkCGafVCOf5pwmtFkEok/smSclAtzssmJwEky3gVpdhgbwnkd9ArojaIsVuTRKhA66Sx
         F+TCT33gj2MkeJ0e7mIV+6gbXCPV81gRQ2wTciBmStgcjdANyTSo0UM1nQTrfSyF2Yat
         A6NXZRvHNol9/2gcXTm1hDowHGmm7x+VW941S2JgnTHIdTRVqrEiGsTdFsy8mmtymRw9
         rQ/A==
X-Forwarded-Encrypted: i=1; AL+hErEzp3IrunNe8hmqfBZ0899gdJ2q7W8F6/1efJ9WMAVwpcbAKrQ9fOLb47+FEKUDTv8sjlRUffYnrAMHfA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJRuIqpKRzKwRfQN2T02o5K6tWw+8dK+9+vzyeNxOdsD7Miy6l
	aTLBSNycZ0+8l6fDmiyQR3FkjWE14qNOpCrvU0lSMZkwpOET6g4KMB+P9CivIpXOaiv4CciOGTO
	Sham2a+cUE8S8sYRwZAP+cX5iX8kPXVEum2INbkV6f/ZFk/kGcC+HBTb6HkJ4Bq0+6A==
X-Gm-Gg: AZFdTZcfDQraN7HrcYy6PuAsFlrvI3CbMxfnw6xxdj7tIwuJgFtdE22+LDxntTTMxVC
	FVhx7t39U6HBRFmrGZyJUFXHRpW1b0xKV694nLsW1RE1njsRraIjW1cT1WbcFQrFc6kR7Cp/IV+
	Xp0UlH5zOubu8Q4vaRyYtRA35tzutHLjeofbYbDVb0oUA3Aq+rb1sgUh2nTW6I+1Jg/jkSEmkcS
	FBSUizc5C5jVDadjNoAJKAZ3kLda7boyfvvRvllFajJ9gqsY4H9VMWOsIt9N3U5blwomd6+TGMX
	ARkbVYs4eZ37e+T7p32/r2SJqKUZUrRpxIb4qVy1C0K2c8vll//1BKLCTYRnsBCjfdngU8h25Qt
	iXytB0USWaEdAVRV+0XYl33psszjPFh22mnS6rap/CxHTS5vT10LwJq3UG2vIGMAhBlW6NWEGkC
	bGPqrsRg==
X-Received: by 2002:a05:6102:912:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dd6bd4e181mr487605137.0.1797514837540;
        Thu, 17 Dec 2026 05:40:37 -0800 (PST)
X-Received: by 2002:a05:6102:912:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dd6bd4e181mr487587137.0.1797514837035;
        Thu, 17 Dec 2026 05:40:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4305f290sm625472a12.28.2026.12.17.05.40.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:40:36 -0800 (PST)
Message-ID: <c2dced84-49e1-413e-974c-395250d2d1ef@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:40:32 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/7] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7xRNRZUTSdKg
 WxkunNBkrPzDgiz6mnRcU3jJGDZYUAxCWPV4FIAWsJ0YHZkiDT0b0XtYrU9rNRgOHoQelyUAitd
 hWi2e3QeGh7gwEBWrhM5DAkyrBzF0CE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX1OU8E8x7sic4
 40rdui69UE3IgIsIu6fhbF057+1K+2WBtrcuJySmbqAj8NZ9UTJg8rouGWTvMX7Wp4i1U28XdFV
 jk8lY386vYLbxdyo+sinM2ZS9PxOM+2xXMhZZb+JUzlKG3WW2AN+XNUvCwudPcIXlov7IKfzyKu
 CkWXH0UmQy04GMExRmfxsEOwjU5Y3GgX1QPJOzs/ok25V/0GwrFEnpS17xrn9bgMCAwDo3Pn/rX
 qaWnTTrt7ZdpU0isQMiFcsXSSeMMyvFnbGsk1qKBgFZsylEjL1CeWu2Jb/jpclLICHNX12FimBa
 sNc0xdK7a2fIg2sT0YLtPsY0kwQIfDZ4slHeKMrPTESInzDgSwy9Ka4jyp4TfnpzGR6dy1R4kUR
 a8CcH3HsxcVXbdPx+RbKz6KFUwI+d9PELjt0AvvhjiUzozHPIvoyjZc+u4ez9hn5Kpg8k7D61ph
 ocge047hexgO/sJZUiQ==
X-Proofpoint-ORIG-GUID: JWFB17puS-dH_Vno10zgnrY9edFlfFRA
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23e656 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=9RjiKY80woZDA-fvT_oA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: JWFB17puS-dH_Vno10zgnrY9edFlfFRA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> The video core clock tops out at 490 MHz instead of 520 MHz while
> decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
> used on early (v2) MSM8996 silicon which was never used in the
> commercial products. Both the video clock frequency table of the MMCC
> driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
> and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
> MMPLL3 divided by 2 and 3, so both come out lower than the rates the
> voltage corners are voted for.
> 
> Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
> subcore clocks.
> 
> Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/msm8996.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> index f1050d528957..6c5acce82a7b 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> @@ -962,7 +962,7 @@ mmcc: clock-controller@8c0000 {
>  					  <&mmcc MMPLL5_PLL>;
>  			assigned-clock-rates = <624000000>,
>  					       <810000000>,
> -					       <980000000>,
> +					       <1040000000>,
>  					       <960000000>,
>  					       <825000000>;

Do we need this in the first place? Shouldn't we have a
clk_alpha_pll_configure() (or similar, with the new driver desc
stuff) do it at probe time?

Konrad
