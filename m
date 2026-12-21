Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848795;
	b=ZESO/dpT/u4v2OIlaSqDSMXplm7mKjDlf8Yedc0V58nlhcIxvR6HabLeGqY0YVT+2BkP
	 pD/3IY0+BQi2TObHzX8eFsxygVjQjlU9iWChmS6kSo+D33zWWd7e4NITeoyWYvZ5G7SAF
	 LCDWXRpQQtjbPXrX31dXwdkfhALP2NoDO0MihfLp1e9Q8f17HdP8OokpAfz8Ar3rG9NTk
	 xpDZvegRZ6XXgo/eiWWq29YtQsjxqkie0eFHyqPNItm2OC0uzFuz2AnWW9zVC5PIvZBhm
	 cpLJBVLjiIyA5MAB35+2c7FRFgsN1WRckE6m3aMVf6op8nQJv8eVZrcWIDmAolRL8aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
	b=sC5bMfexe9t1FsMR7MIxTmcRsnZLUEEA69b8reXJydAqIJ66HiRIARA027EXUkSUAEZC
	 gBWtEJ/Xruw7RXOShel5r8CcvaQDIcMh1kI/aOdCWvxgvVO03pGqFZhv0MHKu+2BYViuM
	 n6BlYGmw6Xq4BYNodcYMUJD0rrL0w9R7XuP/ijubq1XTkV+jMQ1cH9kpJI2YCZKgIgIbz
	 hr0zRJnD+6+SU/8l2zRK03uryPz2/QvFhiEsV9FlND2Q1VcsIYaILcqvpGT/Z5etVx8iX
	 usaWJBfiIn+5kqycSfil8CEqKr6MT3P79piEeawhl8JqlgVLLXHNVlfqahXwaIpKxEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGIO3bed;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A/bEXSoA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF325606A335
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF325606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGIO3bed;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A/bEXSoA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nhV73015997
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:26:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=; b=KGIO3bedx50d7QkW
	lOhct4MmET+yy0BxR9DFJ5vUG4a1LyjTMka48UxC56ddPOn+ktqXYYi7PvNZcvwl
	4o9uCQzuXU1pDDPb5vZ3ARnAQsYFbifgPTNLCbUOFgIFgQor4xnSkzrP4ccTSqLt
	5iuVjBNmCJKIuzMKmvFpfSaNbwPMEtlURiH6e3PhDYY+Yw1hSW8i1JodpsNmLIcN
	V5OFWfZRTkn18flBfjetBWUt6wFCmt77uslEEAG8kn0HNQ3RByeTmTS5U+WuIalT
	rjIHQv9nO4Mn6wTJznlCnhoebmWWrGltJ8qlVxBHWvxoWF0Kd175mu6Bzjzr21ec
	B55jKw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188tdv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:26:34 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9528b850684so54829185a.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 02:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848792; x=1798453592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
        b=A/bEXSoARk/hgyTGyGtSbaW6jjLqt8jHbUBcfK7VN5qP0osW5GUTqm/0J+HfBOHzkZ
         sC+068ut3aEBV6UwuojHjsUBFBrqklWE7eY/kSaerX0lnGO9CPaai1pwY9pU0W/HCiF8
         HWxb/LUiDx018urgPBtePSZqs/moGIhsyb06mrzhuJ60SF/Fh9QfuAbt6jtZY9dbcEq+
         ZW1IDMhLxXMVvBlevpvdwKn5tYtjKTbCpLTnFZFwyonHrHNHQHRUfvV29WM5Y6r58Dyv
         WIMNIAWwavOHKIn6NYJ35QRFeBQWntS3NzarYKb1oWXx9LXMihePeRTyLvU7VtBlUkdb
         jffQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848792; x=1798453592;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
        b=kyNkXhvtDc5x3hwTYf50eYqhHk+N6RdlJBSLHRb6evYLcGfZEZHji9l2VCjX8F3GcL
         RScyd78oev7ub0LeHaYDJRqyJmSp3a7qUcyl0Kh6/rTVAiO5lDhNla1OvTGCPmHWMa4T
         KVBbWCZEck5wS7lw4Fn5C0DTGvpfNcdnqahjJfI0x75UB7NL7BJD9SCyhU29Wlq1Xo0v
         Wj70YrJS/MOxUGXO+UEc0JPRo/Pfny764tc/VvO1NJFu64xQgU1fStz+RHPCv1sTBJ3z
         geGx8OgQxpak16nK0tNlc0+7EkPT+iWjI69WR7k18eDuA6xP2AgUc9XlW1qsQjbg/SWi
         pCUA==
X-Forwarded-Encrypted: i=1; AL+hErGIReAXQ82451t18Ooppq6Ff7PwpXajIxjFs+K3odTzj6sFVYzL5doWcmn97PHLPlbFfuuLexBp6xPTGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvhus0wtwV3yYcShJVPja3s/CCX43mtmN6qkKvpbexv5nHlxr9
	VEvjoPliB5wGO87LZbrtZTyrtgwH3dPqw7cT4BROLNI+FMKCHgoDalDb3eWTbCg82JpHl+X3sDc
	hln72LHJhFEs/hVKXLxm4Qq9rj414rYGgzcyPd0ec7MzQiGgVwUEKxCQAHase3MdfGA==
X-Gm-Gg: AZFdTZddGm5KbA9OD9M/q8fM08DdHATdD1KGuh3x4rFHnpEQR5G2ern7OQRhHSKI1Qi
	2hDuygz/1f1yc8JmMZOy0o8dc40tPubfmTbfreaF1MaeJ8cbYIF7ThurnhYprFjb2bYfWuBakri
	Ep8nlmcFVsOl+MBvq4p3Oo1AtlN837WqSwxpokRO2lsLjoZkFqIEsTPTbQRTgGceV59TRJYGc0H
	mevmkukwp/otcSV2ldYn8LBIUe6OhMJ65YdHOSKI3bBfPcKEND7ryNSlseLUIrDIt5yeAqWaTds
	aaty5IqF6pBo+43bolJbfpbkKKG/qQTGZN+DkGfYmFWON/tVTenjyCxAvPzuR3aOxvETTTpXQuj
	6saaBh4SMYWiVehIgonYLXMe2T3WxfsKhLxe3Umi7O1bXl1fFfeRkkGJJQRm6yfI+xi6isZMFv3
	Yzc4BaFQ==
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr6206261cf.5.1797848792257;
        Mon, 21 Dec 2026 02:26:32 -0800 (PST)
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr6205921cf.5.1797848791828;
        Mon, 21 Dec 2026 02:26:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm200789a12.21.2026.12.21.02.26.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:26:30 -0800 (PST)
Message-ID: <4fbdb567-d311-4518-9a3f-5190ef74b3a0@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:26:27 +0100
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
Subject: Re: [PATCH v2 8/9] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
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
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-8-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-8-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: yoWTSbOcMaHZa2JuFjGUTrc0wXnpAd2b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX3auvpQo/NXu2
 NCRkqK5P9L76Cg4R34F76JggXOKfXOcC52gylX5pVfgP0Q9dTibrUYjpb+VPm9ATKnaq5yYs5xg
 abibINfnXN5W3dm4fIBIOPxXMUTx4mE=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28feda cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=2ve781vBmJNEIDZuEWsA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: yoWTSbOcMaHZa2JuFjGUTrc0wXnpAd2b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX6s6tFlP7UVz9
 pRAvn6BZZuDNKcEekAItwK2Fx00CHucrbes/p7UH7rh8HCsdO5bMVcwdyZMwbB2PAcscBY2+qbE
 gCwCEtgPbQbOz5YLmYOxfUwnfyW83HuZuC/P/NtpwmuFfF1RokFny67KAkr/uXLiXUFWSm5Jc15
 C2PK4A04a43DhUOZCI06XPmsZqNAnn+Pk/V8OoXoDRAX3wvwvqxYtRTGlxpFNNneNGmMVaP6JZN
 gj7wsRFG7ZArDlAuUi1gMrArY1l3++gz25R/33+npawwQa5kuF/QQhwioLi8jXuC9VmkddLTnIX
 Yp/jh24lWjgfxrehHZGQYFb9tuOFNorHIqf/o4IfmK51MQ5ZJwasQ0OPrXSdz10lHrDu/AyPfL+
 em+WMDEvXtyEtRuCtyneuR/dP/4AWOk+AkgfhmpJ9MVpPb0mPyj3+F07JF8bbjJMoL5OfeiO6bN
 iRbr9YX9++8ARr1wEBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210027

On 12/19/26 12:14 PM, Dmitry Baryshkov wrote:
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
> 
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
