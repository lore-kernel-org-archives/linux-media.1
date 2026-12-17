Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515596;
	b=cLTuo+yNhuNm3RNKJXljMLnNAgoMh4+J2WhqcxnT5te5i//kdeW13FpbbiCTU2YbztRk
	 rCHh0XdErm8CO0DDlr24X06Z7VhzYetj7Umu0oqofrFDrfsVSBt/7w3bjmNV2crLKMYZk
	 eeAqSn5fnzW9OcjbOYoB/wlfLQoSDCRWTQAOR6ykpcTAi7NaV6PX7DzOANKOKIfswXzD0
	 HGZyygPHVds2ebIsaUeUtwqHoz0517lT5SVEeAnuUKaZ+rkub4IsaHynhSwlfRwPBOJrs
	 kiO2kMuIME/fd6ZJ+JAd8JbJ75/A6Ggybq9vrEhe6F+eGD1Qw+mwYpu3CPVAZ0cYT3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
	b=GOqgrkkZ5A+2VoAPBMHggX0u3bb6mMC1LGBO7TklK4qRSKA5g4oz2tUrp8XdaCrU3g1y
	 WKH4O9vRoK4QmKf6P9951plx9ri+4vgi9DBmne/KkgYNITyalgRIh6yeccrUGnAXFVKse
	 sq2XhJ0CgJWhILGWshxdiRRAQKpxeBJaiciVLK6SsuP06rKln/2QbeWlqZQ2Ma2vLsiR1
	 ixK7Bo1DftvsFW20aNeij8z0IK7u9kUUnO+AyATO1Aw+xfdvWSRhutpBBgPle2w2jVS/S
	 QY5o2gxN2ARUMNkuvW0hHM6GGzfjTTBp0s4PpfUjq3XWJhdoUeU5ZqMeEyw1Z1xhx+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTVG3+S5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBlfWpdc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC74606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTVG3+S5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBlfWpdc
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbKF4090600
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:53:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=; b=fTVG3+S5/lNnfakA
	b2iqJe4bhTlcxnpGVn5hcA2JlEJGBaLq2c/2i+FQs7EWQghcOni18WlFx6yMMg+I
	b+/VevQkFsPk9Zsz8t2N7BdqQmHovlsmubbRdK/R1EZzB3lkPHGNTAjFFA8BUABO
	T6PVBVnrbG2aRATTa4GrWme2hYkqdP0OdnBfhPlB70KxhtjeZaEcxhmTXVQFJtYQ
	u0fYmfJS1UTU5xzIbUKEUjcCasM0ktGBwGdiREMmklpxMQ60BjXNiCR64ioh+Emi
	hPRTMCnFuuXoyTbGh4iNX3mQCCNykMXSvfsHEaaglsK96/4kEh7wSCPP7aHe5WbK
	vH1aQg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8wgy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:53:14 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a17e55fb16so20312241.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 05:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515594; x=1798120394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
        b=CBlfWpdcghfzBkm+liCYHajDJRwjlEM9TUd5oO2RJRt1EgONo9Coo+sPbKtCK8sc4W
         cuR43dNLAF/UnIrd7yvwHCZaNNdMd6+MAr4VF1/OvKGlJLza+Tl7DqW6LokLI4u908MG
         nRlHnOK/PUiCC7GAG9GOPMWR5CGCEfkfaFmd3xLqCHzkzdc+CZp8oGqyo3/z4vZceswC
         sjT67u3KK7GwZJqJSc+ZISb4voWnDVooRrU2MwXN7Y8r57oVarH4XG8GHlIxVBT+5Pw5
         8TCDKrSO4p0otpLFZizrVe8Ia11abb+d9Uo6/qjSfnjsiO3ne6A7FATtW9r79N+Z3LdE
         CpyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515594; x=1798120394;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
        b=xZTb0cid2eRvlXh9iiSqIinBIkMkRW0D1zsiUsRJ3WMfvKNFxidoiSdyoyQ2rz5e8V
         1gjHLRYphs8OgCQQB5RnBWCFpjYF85waje9lyvfY/ll1+Us9+uE5oUCDHzWNjdficcLk
         KnpuLy8wG00Wl4Mny6HdnHz9yU8P8tQScpULXHVBzR4xjqv925uCMl0QIG+N84rN2Qke
         P0q/XJnDSHslVIw3J1AowaanHscJUDqifFMP+cG/rFn+nqwvJ6A/nlF2W63Sw6VHuxDK
         9li57LPH/D4qLxKZrlKrIPF9XbXZG2zQ0CKCJExNgaqtQZnwwA+8IyHNJuB/lMSH3cVk
         BTBA==
X-Forwarded-Encrypted: i=1; AL+hErHzaQkWegcqq7GFw3/lenNngfgvk28/n5YVwMJI48kYasHGTGqhN0ZPBw8ODpK28tPCZBBHCCGggfaPzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG51YC+Rrn7VC5UU+qCzxvgHheumObZJfzEvWyAFntqetWcklus
	Z+QnmM7M8RsnWB2d1a3Fo7fELI40Fz8BSGTkx+Azz49Ti3lwO2MFpQl5fzAbomRxwlS4NA5JhOS
	OOYnULgzubCa8r3rzMOFJ0xEUHuP2zQDC1y9VfQ/WiKdVZw78ZoLYcRW+AGHTcEwJmw==
X-Gm-Gg: AZFdTZeSSvx6WEUoKQp1CaTrnMArwpyWP0JghAie5fq0GElJLJBwXYS7dimnclOJiBT
	sA25bXo20tND4LDSsXYIhcnooL/X4yqG7uaCl11jTKGHNoFP8FdU7Qd/gjB9NOpcVQoC48bsGFI
	U9yMbO5R6+hOGnHb+ji04cB2NnpZf3vccs4OvAg0VVl73J8BA0e3hNiAvXoIfIx17BnolaFHVOe
	Ix36ixOGrtJmkT40J/Jn+RvU37+FVuTipHWhydE85FnRjms6+obFZpSuiuzzbXT5r0ihs6bBAlC
	WRIDPu7ajtCd2T4GC182Xo7Hd8htbRU2WreY7n8rjJrzhPfF5YYj1/paLJaxnMbx8RwG3S/AMYJ
	mdfsXZ7x2GYvUVjsBqEaqhvTmexs/jKIcSE/dE7D5y6SXZWufSQmGAUwz8VZQOQ2/bXpZZMylVk
	wafBDzPw==
X-Received: by 2002:a05:6122:4659:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1bfb53ad9mr529143e0c.4.1797515594305;
        Thu, 17 Dec 2026 05:53:14 -0800 (PST)
X-Received: by 2002:a05:6122:4659:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1bfb53ad9mr529114e0c.4.1797515593850;
        Thu, 17 Dec 2026 05:53:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dbesm177202766b.70.2026.12.17.05.53.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:53:13 -0800 (PST)
Message-ID: <064d7918-7cfc-4d28-a371-8981b47a4abf@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:53:09 +0100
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
Subject: Re: [PATCH 6/7] arm64: dts: qcom: msm8996: add CX voting for the
 video codec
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
 <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23e94a cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=vn6dB1LK_0rwgivJaFIA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: QuWQN3LYIZh22dF8PA-15v5YU2hPlIQe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX7YL/0HdNjrQv
 wNpX5p5UMikpAs4T1g8MPlpL6FbQKkCS4Xpet+HkQq6dZcpjcCwxuwy34dnTDHroa5OlBpPJ8i6
 D0gLX501JdchlYM6QpePzZMoAj5Y/lQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX0cIrTTm7dS7e
 zdWWfhDSiqSfhw8RWnVcZCkY4i8FMJOPJwwB8c5CS1KUqEQR0dFfEj6gG9wcfBB0omnhBdUUx+k
 KOkFfw6MlraJ7TlvQZWDhQIp/A9nxi/cVZHeC0w6QFy6rYuEJ2Z6Es+BVcGzKqXgZ74ItC0Gbq9
 1S29M16d3RjxY+8z9XAtnGsQckQKighgl4xQ+7W85DLMYvbEpAeQmHJ3deRxI/veyybHoIfQX8z
 Lbgd8WyMMWRZ+R8lnH03eJaAsUoYKnY7JJN9h+6QJE83i3dSepKrdU32FuvxZ1XaWKBq4x+SolO
 jjmBlHXUGOha9nJYbTiynMLTMmprlH6q4hhVwlmArEOcAiDuP2qOekmByU3mMG9kH1SLOBoQ5bO
 e+J/hryr1eA5dQgqxcVRJ4hKwWIFIFbfcoj9Ok37JvcZe+3PpshTyoMioHmGKgkZ8BliWVo88Tc
 RM0Ch9LWg//Ug40Lx4A==
X-Proofpoint-GUID: QuWQN3LYIZh22dF8PA-15v5YU2hPlIQe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170055

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> The MMSS clock controller drives clocks whose rate requires a matching
> voltage corner on CX, but nothing on MSM8996 votes that corner: the venus
> core clock reaches 520 MHz for 4K decoding while CX is left wherever it
> happens to be.
> 
> Make the MMSS clock controller a consumer of the CX rail, which also
> makes its top-level GDSCs subdomains of CX so that performance states
> requested by the multimedia devices reach the rail, and give the video
> codec an operating-points-v2 table mapping its core clock rates to RPM
> corners.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
