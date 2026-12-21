Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848505;
	b=Efjn5cSYRL4NQHOpWjtbetDavjHJU+uJCV1yaHmdex3PiJRYncA98o1PCDKpf+46G+K8
	 Fb+k9ueXp9oAHXDLGLnHNNwSTGHaicEToH7s5Ird6KvgKF96fa/LxItAAjeIG2RTEf6VN
	 YEtQfzwHvWeBJZsD7bgujDqj1PGPQbnU2xXzFa6y59ry0nsFkdONONbz0zPhDafHED7bI
	 Lo2PYDHHHRcHFkH1sUKmxqLrm2oF7scgPmU9KNPtNtbh7+KTUYm9XxIoE/K4ZnpMUkqBL
	 EdgVdlW3eT8CZm/DbmvSOdByhqyx4UKDSaf3U81m4BwdjDT5ZgDMH3kKHTKslB7HRfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
	b=dvmbor+UsUqBrHVpczlrrQFjElkKTd1IV9j2PWEy7Gl3bOgExx1J8MkWWDmDtpttMU0E
	 jnD7NpZxWhgMtYoQmOl7hCcJGirk3CBh0LpgZg2XEfDgsLTeoJFUYilBNk5VocA5Zp1NT
	 bnL53tyVtKcvCZ28v7Xkkl7vqE/kKYSs8YTlg77mF3ZUJQxyQ6rB2Mib+S1DiyB170Uii
	 s9a9M77QHKQjC1C9W9KF7GwR8l2zTT4peZUHGWKhodspwaWsHPvWUDSsOXD+cj4kH3esB
	 JSM2bgn/JauCKb/pySj07+MYGiKHQQNMHPGvi23o98j08WblvMBOWWEwnkEhL13DRUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaT4ZKP0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAN1xHP1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2152F606A332
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2152F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaT4ZKP0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAN1xHP1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9ngfJ2695701
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:21:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=; b=NaT4ZKP0nM6hb/ab
	KkcRrDX3qHtUMkPWOQ3fsCF4FEJ8Ktmb+Co3hFLSY/Q4c35cxJdr0XV/HTshG4Tj
	aHBM/LVgT/rTk9pnNq0Oo7SmxBNcfbn2sBbnOSwZ9huiF7jNlFo+PW+iHc1kI8zm
	NLze0f7LbzKyevkzjWlxq0ceGpYZFv3QKumy1V6MhrbD9poq5QK6CD6eXtAgAI8v
	apYZW5Km3w9p7e+BTRsr3wQMhvNjpZxuzJJOH3HWSK9rTQXpKRTNF3SGxL4JSNPW
	BK1LIdxcNiny59X+W0hedCURukoOxOtxaGnCa0Ov7PJsVBKEGQfM3YjBrPHZqG7j
	/4u85w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrsee-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:21:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9550c070f4cso4139385a.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 02:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848503; x=1798453303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
        b=KAN1xHP1Ny+8x1L3Rr0lsWCjcNxehT5d5zVG9vaO7qMviswWzXdqnwC6qtYma8yATD
         4olY5okK0JAjNMGg3McySD+ZY8/1PcCwbrKlPQUSYIo4wFhDyS7WcrnGyDeh2bDCvtNc
         GPHkpC8/eMelMwd2Uv0NgVKB4Iyy5YDYcoJ2+1hbAXhVsZYOrQQz8OqpvxEJwH2wmpar
         BeF4gg4Mz3XJ/XQlvG7RwfwmRSdRDh/cw+I6WJH/EtHNkMSljvabPyaOp/StCELrRCfX
         CfoBcDMNCQNw5NTqlq2aF7V+QMgVFuFFG/e8WQAAcP2o8gCsVeqjhqxZigLxe/bvToWD
         DrHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848503; x=1798453303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++xfCjnby+gpnhi9+40kIYLOM1vqyIEKy2VpjfzA8Tc=;
        b=DcgrETt+POjVsULnAJDT3OVsfPqDylSLnyq83sZBBQp52Dc/Bye7UFu43zZmwOfCMt
         NIkeZkRCiCViSg9GTW/ik3mym+/D3jXgGcMUc75S/9Xryt5Ado2XLEWW2HniJTRi3Qy9
         LBni9Sl8ws/+8GemJWJlW27qnxbB9xvGpiarmo8Xl9c9G0r7wzUEm4jPN4A0AFtMrfy3
         SWQW7W44Zy8z7NYv71RTmLCTlQ9oTPCa/PMCG7DPMEekUYbwwXFDcJHfDfFHu6YCjA8x
         +7WP/pc/DzjaozEuecakA2DtQQJsyQ50I17ok1df4pf1iFGK8BXGzJT4EOzzq2xRMdL8
         VDhg==
X-Forwarded-Encrypted: i=1; AL+hErEJ7TJvfWjolIH+zRCmijUV9DwLsO54HN9FRLqyF6FkaAXq5MXgWtltjKMaQZRwC4KdvxtslYIVjr3hrg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFdodp+/KpN3bEiElBYFbv2p56lmbC4F3fbXqqHWLhTF5XIeIKb
	D95mZ9Fgj8q/+4JK/Eh9rd1WCNfk7gwgmR56MNtxXZ30RXwOglgmMiyUyh7PI55tSdQ8FCemf63
	UBhFXnontx1NGy7qSVVSYDGoAeChAznSL33y0nvTyHRZC11uYNn3s3aMqGzA9HjVIZA==
X-Gm-Gg: AZFdTZdL+mYjYfrtoXQlwxsiydKDdQdFjs91w3tTaNN6SI2GDQu9IjnY5PLL7Z/Pjvj
	5RyjEL4yWdUbfG2YP1OB8IRZrnTf4KyCRTDRHMpnPA45zC8NMsZvYZ3JIxA4W5JJKloF5RgdqS2
	L5ux9WEHXlc8UTZC4Sq0tJSe6ATbzHonbgdG71VVaQ6XuPNm5P1ZcdIXGzHS4h74FpDB88O7Vxe
	206AJy0iJ+zwoAkZK2gboWGGt76jb9fDcOMjiQiusK3emxwBLOqjhL2ztjdGzvv+g/UXrQDu7Dg
	IfpAat0juFJV/9dWXZn6mco1jsk7p9sNT8MtXxA8hlyA2UjuQ91FLmyFDljxpXIFI9NhjwDhgMF
	7sNWuVMqTYg/MaxTqyLUjBguLSzrIhZ3EfypMgnSIsCrtw1/DrBJZhDi8avmBvgYTT6gEL30dzi
	ZtvP4K1g==
X-Received: by 2002:ac8:7653:0:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5606a52326fmr119238811cf.4.1797848503370;
        Mon, 21 Dec 2026 02:21:43 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5606a52326fmr119238341cf.4.1797848502814;
        Mon, 21 Dec 2026 02:21:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm166692866b.31.2026.12.21.02.21.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:21:41 -0800 (PST)
Message-ID: <11911f3c-15e3-4e1b-b643-aaaad522da86@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:21:39 +0100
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
Subject: Re: [PATCH v2 3/9] media: venus: lower the subcore clocks before the
 core clock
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
 <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bV5lwkC2aOMRAFXl3hWwvQ3yyezznmeS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfXzFgxsEI+AUUP
 MOOwV8f7ZoIYQgmFmRBT/P6lfFIienev9L41cyjlIS2wvKteBg2YJuwr2LXZz5oGN8PNAeIIEDc
 5fkuSRbfngTpq74jxK5jm+fw5LeXV8A=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28fdb8 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VyDapPC-cjC9BGaOTyUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: bV5lwkC2aOMRAFXl3hWwvQ3yyezznmeS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX91B1QQ7hOMvE
 wjsu2gE8vS2l7zs/FvTDW5n01jSEC/EJe1U9ZQ1uHy2zulfHiuzrSdoV+lQzc+OpCgNAhbO+t+U
 INYon+Xn8GUOJ63bxEU7Fu7wJzK+2E4dRfxIALI6P1X3iykFMsJKI39ZyqXmGDxVLozsQ/kB7Wy
 IfpBVldYHBjZ0o/6GAECtnR/t4i5LYg8lXRH8nVVgTj0CwAg8DP424kw4w56xQeGkOl2QujvodP
 z47bFpDo3FENb4yI425hj91FgtOksYneYFhMA9JM7p91gW00AoqrEvLWDWSXac4cFtfqL16ElKP
 nINl6t0Kh8iqgc1/X7rIoP1BM9x424fXJoYFJxv8U3k7qKcBFZe7Eqw58+092DZahQnsq85jj4w
 C2+GeO8huaZU2L9LysYBaE4imao77O744ALOW2zM3fPx6lVUrRIx85Fx+hXTJ0ULvD2nX+Q5OjI
 mdre+old7gwe5vPQrAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210027

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
> On MSM8996 the two video subcore clocks are generated by RCGs of their
> own and run at the same rate as the venus core clock. core_clks_set_rate()
> sets the core clock through dev_pm_opp_set_rate() first and the subcore
> clocks afterwards. Once the core clock rate also selects a CX corner
> through the OPP table, scaling down drops the corner before the subcores
> are slowed down, leaving them at the old rate on a voltage meant for the
> new one until their clk_set_rate() calls complete.
> 
> When lowering the rate, set the subcore clocks first and the core clock,
> together with its corner, last. When raising it, keep the current order,
> so that the corner goes up before any clock speeds up.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has concerns

Konrad
