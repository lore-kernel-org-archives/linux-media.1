Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848802;
	b=kIvQf7Y7WwGdMKK5bXa3TOz3dcfCMzVlKPedfZhbNRi5gV2DS2BVkKRJ29hI/srHqSPt
	 n1AxDEMf/R9BXdjhGWb/EePdCNsTpzZbc/1ET5Dtpdy3Va2HrdQBhiV9nzFHv06Qn2Vlc
	 19IBNeUg/U2MfQPVln7OEYDWUBcmGZrriWlvnaf4SDf/Hu24eif2CfKUCDoxuBNr8KpCy
	 ziRJqsrPma72rhVVOI/Rlhnkl2GHiYgEEs3kPzJ4s3q2s7k/vaqQDbfc1vJdMk70wNHNz
	 jxDsPTMNd/f5kb2E3VHnvaI64rOyk1yfuncJz2dBcjdbI3kPilQZKlFjV/bhVupV3YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
	b=fiCnG6bfZj8Jm6Qslh4D6mPeWm8qUq6nyZ0O6Qm/uFLGN2IVeV3bZnZbJj759IgoWKDM
	 JguOSw54ANCPEhwSPlCIv2moFZw72qg4k0VnZzKn9CXBv2jKvyC9+Jx7Ra/+lrInM3JSg
	 BcDbrnWJQ1lvQwBNwOntS+rSB5Wj7uUeNWnRDEqYdBsSWVyExOfI5ZU+T8YOPLpLrG1pY
	 td71CkniaMOh7AOSM/HeCntVlIwDJAJlcFrT62xqKZpwtHbeV+lQNT/kop+9hAZ46AIGN
	 VwXYuh9wsvZfKAUVM/Nwpv6OYWc+RqLzIvTsdTD/U+OMG5d51vbUj+hQqtSKDZlrWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dED6vbwu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsLSZqRM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7053E606A332
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7053E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dED6vbwu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsLSZqRM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9olaK118684
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:26:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=; b=dED6vbwuQysv878o
	26f8dZg97mgaivbw36c0ir5ShgVbuOALlT5mJYoJ3kRqjw62Vgw3MLXu9wjH0bnu
	mXGWScnDvS2uQVYpoyB8MPcHW8IIYauIKPbOccTAotwGGAw9/H6P5kB6PvKyMzYG
	CObR+v5LxRGJjwQ3PICOWvqe1PVDnr60YlAdfbxxc/1xjT6iUoqpWwUHtciJMxa4
	1IOSJYMT/9v8kQOBgsJsp3nhYXbirrCn6MuX9oakzcY9voBkppIlw888WQtCheP3
	pv9G2MgphswS2hrupn5P4CQv4fziiZZennjbAYPzbH+SKTZmMD9BM/A61Fy2pnPP
	OCquDg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k5nbs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 10:26:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9537116a6dfso39596285a.3
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 02:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848801; x=1798453601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
        b=FsLSZqRM7s31kGLnYMKqCfDZbw8b2FvWlDeLjiQhDsd91jcXoE1/cRzXR6otH8mk9C
         SbR0sMWuPtbsYrzcbioiVCqTmj2/pPZ3I5vJRjBNnxVhlL4OO0Mc8uTxLgCVr7N3Qbdv
         AIjEhTJNt+ntq8diZvK7soknNmr+3eZC+LtYxpJwCHPt4jwfKnB8mx33dSoikRFzO8qi
         M9CCiAB1RNeQ+r3TKAOJmw/xSyXutx+XbqaVwU43Ef29G9mIITciXmx2FJE/UuBiAAJ+
         dynta0qh13tyZNuiyrKX5QhdFpyZdvUtMNb7N2754kphq5eEm5AcEa4IzXoHElsoyiR8
         2SFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848801; x=1798453601;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
        b=RgqHFTfSCW5WWQ/ZR29RLcV3qNSfUE+IdFlTONRBqhOisFGoDNJKI5dAHdm4Bt5fv8
         B1k45+qj48W+LfzlLmcQ7nUeJwHq2no+JvY/WHZOFRKVWkYSmnDtKskyxUNuUF7cFhhj
         AxcB3UW0txKZvX014vcjgZJi61wlJglfIqFE6g/IPSSpb4BRhE+P+Rir7tkJ9UijH6Lt
         P5nfYU/wyD1wmMjngf/cXcTox8aduHj9vRmsih1q2gL1raoMvFxuSPXjiSlXkZAOGGgD
         z9rJ0ZxoLMAgILFt0i7j857q8cn+xuxJUhSFYDn+OMR887IEWaVAdud87XREDjP6QIjP
         thCQ==
X-Forwarded-Encrypted: i=1; AL+hErHDX8R73nWyzUJMIUK2NNfd6ZH/9oXr4mL2R2V/tmmi4CwNaFlUfacPj4cYkmJo6iZWruU5BUE9P8gojg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFynvmYzCY7inxUHwdU8V9nlWyRSEVrn46jua0wNXzBXqXh4UgV
	bTTtK3R4XYfyoHJw7WhJsIXILEjxYDOX6SH2sjR1aJrqtkXxphRALexG/Y81zBAKj/rsvdIvuHk
	8psdTHPKre+l7sG9+wOrT7RJs8xZ2xcdYyMpGOswmccTzjLbYSZzzABKWLi0ziFu5rQ==
X-Gm-Gg: AZFdTZeiU3JtQ0w6+Wdr7KPgA3O1AU5LhvvAhL2z7mHFD4g+Jq1Il+Gkza3OS4SpAh0
	w3NiuuIYdBXqBwxGWgXGjBTjiu1IbEGyw0d+PXm6GhWXW4VH9d1veiQaB6E8NlHD03kzOOcgaO6
	2e0TOePbfi72DwZy5kbbL798ngnQOMnOkz0fb81Mr6tKXl/gCMAbCyzG5s5+dh96+hUYXDvv4q+
	k7wAo4smdziG0jLk/e0Eaz6VaeFBeBnyGw7qcNOx/WNW//c1oXEpaKlvYV47Z0JLP3bLPgiidXz
	hQxHxiyO9v6cSRT97Qow7Uh6E9o0iVqbBYHSHHJ12lijxFaPm7Ht+7s9xkdQ1sQJ30JUqpgdtQp
	pSWObmd3lftxgksCdmDgZUCxPsFzgNUSha6279+9Ta6Nm7g0rIiBEc8Fo36ZRJw0QPBK1LhgbKX
	iykqopgA==
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr122281461cf.0.1797848800848;
        Mon, 21 Dec 2026 02:26:40 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr122281251cf.0.1797848800370;
        Mon, 21 Dec 2026 02:26:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm200789a12.21.2026.12.21.02.26.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:26:38 -0800 (PST)
Message-ID: <bd8ff62f-3bf7-4506-9bd5-553f2b9693c5@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:26:36 +0100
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
Subject: Re: [PATCH DNM v2 9/9] arm64: dts: qcom: msm8996: drop the assigned
 PLL rates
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
 <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfXw39Dv0FN9IAc
 uOJshjG7azqC7D5t5tYvIQHzHTGEqES7tOYXR0Y0+r2Q1e0jc2QJODUQZRt/zNKto9bssehSMN1
 nXsUzyBs6OFQx1F8+gNSakvdtIVpCDk=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28fee1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=rWradBSKijr3mg8Xr78A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: jIblABMnUcopYw9QY4WHUmmTrCnd950J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX3zyJmd6MGJA3
 SZowmJbS+qat98oBMrQemtdfzCA4sFy3wB0nhjnskGyfKyECibLOuXUFwLH7DVvs8DLRlCuiVXO
 6jERkYBaEO1KYBN+E3VhXbK0TwbLKcdbv32LLLkjP2s5sL3ByeVjdVU3ywZspwv095u3Ld/+jMK
 P8UlE3CxUTs/ZI6Fd7hc7pvnsTMaAGHUAMQHTqt072lPwJamxL0e4POueg4CaEu+shSOQIXj92y
 0PDV3jllQ42TYkwWL8gxPDltJUZvVkxIt70x76Ve/QRssChQXKDJaqNjFMDtm+iVjld1ySNdT0y
 s49M6ZC5wRQ0SfdvNnOL4ZeDYGSRFgY/X8nt+++pDVw3bnMklSaU42n+J3XFScv7vsvztxt55h3
 QifOKZPR/Z6PaJ0lBD/I0ncQidffnGZ8OLR579l7tsanxNGJS0nkzAFj0dJofQLh9MW5qDhrGPA
 lKXjczzvGXxwfMAC9qQ==
X-Proofpoint-GUID: jIblABMnUcopYw9QY4WHUmmTrCnd950J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027

On 12/19/26 12:14 PM, Dmitry Baryshkov wrote:
> The MMCC driver programs its PLLs at probe now, at the rates the mmcc
> node assigns, and MMPLL1 is set up by the bootloader, so the
> assigned-clock-rates are no longer needed.
> 
> Not to be merged together with this series: the clock patch must land
> first, older kernels still depend on these assignments.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
