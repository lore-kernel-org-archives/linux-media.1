Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848777;
	b=xIrzYSjUSXPo45ciNP6rtisbEqZBlGA8u4RyUN5l+LcifE5JMG08Oc5Ub1vBq573pZQa
	 g5T4/WOCaGfB+oqCu3gPvuT/3I2lp6AF5SZQu1jtNVmgOKvfu0bS4nLUvFT+WXXkhev8A
	 Ny3cdncoMYeuLr2jWFl8DtPZ5MVAJVR7c8+nt5ZiJ5PmZiwLV7fRgjbioilynDnVLzFZi
	 mKNCVc8bcz9JQplV0lrdFZa4atSXCuziiy6seLQwmRQBx5GHJQfMfD7aR8m6uKrQHjt59
	 Lv1KcWXn94Kh6YLMVAzeZcFzl8Kbala+LDdTZ75K2EBi6n0jD4Ke+EIL3TN4GxEn7jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=;
	b=BlovXbbXoTAxskNIwaYiI5ilejXZ1d02kMQ0r+9F+8mnV39LKva86UsEtleZOZQyLqOg
	 YJFIfI778X9XBUFBhU4HN2Sy/l9gNmWE0yWniOl17rMXy8rI8LR5/WjXaFryuIi1gV/cX
	 8jMv8OAbBSOkhNHLI4+yPzapAQB41E6ovIHq5efOorClte9l2U9ex9s/wXbsjxVSIoptY
	 tXXO50aI+yhX97f3wnkvz7DElyAHsY06pfWXOe9CwTF0SlRs0pVFjo3/WSTdjb28VOSqm
	 tEJ8ktq2czcBAzTwkTQWpBnkgAVeRSJSxauSBdcQ4OqHlZk2uIZ63sG2wJVUNdm6xHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VsIWX7MF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cfo0EFxD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E7A606A334
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E7A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VsIWX7MF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cfo0EFxD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9niYB803999
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:26:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=; b=VsIWX7MFlmFKJEbw
	lXuQ1hCs9fbWZUjOrcpLaZYI7tkD5RkORsFuaoRTeOsD3brdoHQVkrlHWzQKteyN
	ZConK56n+O4qpon0/Pi40Z7hZ72LRCYaFwtDKjbbQlpaH6MRlnSfRCHXziugggke
	L58WvvG+ersIabJItLjPPgkq7CFQDsNz0yhrvGIR/hgDZwsWMGWHw8YnNMOPDdP6
	BBIT+AYWUqO+Yes7sVBGe3f3uq78aHMzDgnlAV0t7Mo6hPqu/8KPaMGr6i9FFVXV
	JDrpO801NjSSNdPN6nqhtxDiqtcYvr895Ju2J8zCId2WptIeaEkmVJ022EsIc1Yq
	DTL0jw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgsaw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:26:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94fd8fa45aeso99328485a.3
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 02:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848775; x=1798453575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=;
        b=Cfo0EFxDbSK22OMCr1iTV+7LgEA4exRbMHWCfdEWJC6B0sCjPJMp1Dpa3VapiR+ko4
         AfAJOrZ+Belao3CgJBSePnFtJ+Nycdl1TnhQeVAkVu3+nXy61I5egH/QUaP1pDe/AJ2M
         zji2BEhIniAROeAOQGJVbyvIV72XpBKz8CcIrg7cA92IJDWPHiA2RVNLJMq+bpqvzBUI
         GG3e2f9I4L24eUvTakRF9ogLRD6nRkIzQEzEWhVQv4hgBxi5gumzbcgubW6ghCkDNbAM
         zoqNg79AUF6fM+u5lR+M9WqXHc7+qNK88YcXlndFrkb0+lbqreL2dnlmsctflSYSIB8w
         t90Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848775; x=1798453575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/B4GnwWZ6TNOo5GuGFTlCXWqZpUEi2Wk2suomQLgQo0=;
        b=ahemzNLsWjI0zkdErXp8/YdhUCO25/EvTniAsUx2itwxCBBPULW8c0BV7ym7Ir5FLc
         1CS/uvwwpSjvbyqtYHSwygGtDiGZfrp7jkWTqT4uW29XGASEvTGtHaiAt91A6Lw1vGv9
         xe3fGVKOadURpgwK/MwqsxtWQZGdjOQz/VGeAVk9YVVlvTiyYN73sEh/HH687nxgpFfg
         in6drkFFx0gKTQaX9F5E8WxdinzosRfhlIjXPBWj7+ZvaehGV1hu0Ool4RjBxCQPWqSJ
         EAnuOBQ0XXl1YAF+l8YwOOifxQ2+3aB8VPU/YTx8pQhEN+V4CGAzomY85rDqCVrZMXzo
         mSfA==
X-Forwarded-Encrypted: i=1; AL+hErEhQupsoF/HyEVxL3cGBBkr3qxSFCwi4ndqZkQ24jU4cK2V4obhKBqXBAgam54jlIVS+3wWGwQHpMj3rg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvNFNeuqYAl1WW8fNy9safrACLbhCkLSpZ7DAmnN8K8+kLIrP4
	zGXVPBGWmC/HgRFQ0EjwgBMsBIa9Ckbb5W+NRBFybSPCcsCZlmzKTvjAAUVE7/BWlR1Dy4tVDJ9
	X6Ga5dg6P6jUMoRSs2CfrLRo2FB+GICscybLUfv09g1kJ8H2ZA4TBlJxoro7rAVDfAA==
X-Gm-Gg: AZFdTZfBhAQK7Px6Au4RsDhgcFNnKBEuq4cVMb3bZrrK+3jjIJ1qw+/4UdgkIxBV5t0
	i5xJE0ORKwNgpgdOqIwpw2La6Oq7WvlWLKoz2clhm5bJlxSRUqGHKs923Ggb1pF4604TQJZJ5Pz
	TqNdvH2J3IORD05p0I3CL4neFBO027tHM38NftB6LxOOFK2uBcHyZ8VpmxFniyjfSfRK1BBu5ao
	eOkTVjt7lpREHDBiwU989NizqK9wb5L1lMxKeaPR2VetDAEtZJ72v/d4BlPbKoX0yJIWNz6mm2U
	/LVX8eI0du0jd89g5NYFnaPdTT5YXbibFR64/21N3NwoU+bZiJIuv5ePLxIQuR6AKLUCAmPiGJX
	a4cVLpMRMQP4BrrrqURkmtmVc6UtQ89uHOIoDgEvx8DcWkCAm30ojGGNI2+2XxLf3jM+A99F1jL
	yhZUTZIg==
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr109625751cf.3.1797848774879;
        Mon, 21 Dec 2026 02:26:14 -0800 (PST)
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr109625371cf.3.1797848774350;
        Mon, 21 Dec 2026 02:26:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm162770066b.25.2026.12.21.02.26.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:26:13 -0800 (PST)
Message-ID: <0077a5a2-c539-4468-b834-f646b7fb6d4b@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:26:10 +0100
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
Subject: Re: [PATCH v2 6/9] clk: qcom: mmcc-msm8996: configure the PLLs at
 probe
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
 <20261219-fix-8996-venus-v2-6-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-6-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX986Zhbpboot/
 x1hSqfYHqSG48fTM/JzKP0yj+1DeY+FKg6woerUgcGVJVpRQ/0NsL0o4JrvDbHk7yvdwF4gHN31
 39mCzHmx3yMkdkAupxULBu+CtVpxug3W4vaz7GPhYTHJpM52TePxZD5RlAxlAVAlUIv4/95kQRw
 9j7jFHvnXKevdnWVZLC//z4eG1CufeM8WzS5b9b0AFgbxKXMMuX0pIk1yDCGmR6o/DZEtRpIH3V
 GzKkI2+g4fQ/CKL2g068KTv0X80lM6P7xJYSMcU/FXXK1nQeo+9rOc/yJKtCQsDPEKNgr+llzk2
 lsIEsIkyOh5vJJ+x5oZfW9GKSF5Ns9cjAtS+r0NQRBlHC+G8a8tfbSom1BfzhD6P/53treKoO8C
 UBEPKI30QNIzpOKfX9G33d0fhHdU0/yp8MWNYqfTPQtIa0djwDnvKeUjtv5q4yZ4GBYQ6eSwyFy
 Pe6fZkstM4BDC0a64QA==
X-Proofpoint-GUID: wHZfPrSOXUbQidOtOl89ZbI0c1jQru_I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX5OWEnZOR4Jg6
 cO6iS4/Ixx26gThaFhXdZIFWNvwL6OpjGqD6rmjetioG/SLT0mOnu+QP12eNprrwGY94VJrwICi
 +ZrYFTDNqnji0w6qYbU0dkO16XamQA8=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28fec8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=fzPj0LnuiPSSRbFblxYA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: wHZfPrSOXUbQidOtOl89ZbI0c1jQru_I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027

On 12/19/26 12:14 PM, Dmitry Baryshkov wrote:
> The driver never programs its PLLs. Their rates come from the
> assigned-clock-rates of the mmcc node and their remaining settings from
> whatever the bootloader leaves behind. On the DB820c the bootloader
> configures only MMPLL0 and MMPLL1; every other PLL is left at its reset
> state with a zero L value. Without the assigned rates the first clock
> switched to such a PLL kills the board: when the display driver moves
> the MDP clock to MMPLL5 the kernel reports "mmpll5_early failed to
> enable!" and the SoC resets.
> 
> Program the PLLs at probe with the configuration used by the vendor
> driver, which also sets MMPLL3 to the 1040 MHz that the video clock
> frequency table expects on v3 and MSM8996 Pro silicon. MMPLL9 is
> programmed to the 624 MHz the device tree assigns to it today. MMPLL0
> and MMPLL1 are left alone: they are voted PLLs that the bootloader sets
> up and may keep running, as on SDM660. A PLL that is already locked at
> probe is not reprogrammed either, so that a bootloader display using it
> is not disturbed. Device trees that assign PLL rates still override
> these after probe.
> 
> Fixes: c252659770db ("clk: qcom: Add MSM8996 Multimedia Clock Controller (MMCC) driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
