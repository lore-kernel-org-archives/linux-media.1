Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679393;
	b=mgaEOsn20PE9Rcg5oAEOktXufa8V85W6fWc67aKhXrVMOv80CrUuUkMT768XifTjxHai
	 qTBqRHSnEVd8yRy882cIbQppst5knBC1dwvs2vp9vPmyh2AvMdETfjnnDYGEYgs1j2z67
	 wBlkuJODVedDg2/XA0QmnRuF2gBcieNZp8PL5ZNdzFDUijpJ+7JxsZgOsfjubuPzgqo9W
	 IcW+tOYPKQ4fI2VTcdIx0/Uszd7eJqNv6X9nTaSlOaFxGtrtxBH+FxqEpBqS4Y6SRlI8Q
	 1pr4g2PkXrfTXTKBPZrgUB1Aur28HphbeLeB2SQQSknjmXh+kvHuKVSMzQ/yCZjfT9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679393;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
	b=SMsIRhyh2w5pP37iiEcgSiwvkwkyaXYm6m+5jCRMyvtt3i/cJWcUbNvA22WOIx1RMZ7B
	 0PQXyU6I+zynPm8SEiCASrbBBzWkeU+GCX3qNHQ5QF16OqZ+obrA5HkgM3FTuX3pX5x2C
	 Ox7YWrSFHZr6cp3OCh+ixU7UamqgX63mqGDuEb2LOLCnj/mp7OnYHnDDY861zH7qPsC22
	 K/nWhiYcyUpY1UBSk7aEfrY6g+6sx8z9TOMTYyRBZwr9sYk5jSf+9L3GRL4h4S3P+ovTK
	 YjkD7KNjxVRME6wKmJPZcLnBD0E2WaeLH6MB/QaawDwUbpN9p5BAczR9AduywuGr+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mG3AbWln;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Gon4j7p/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C157A606A334
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C157A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mG3AbWln;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gon4j7p/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uAJ02716636
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:23:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=; b=mG3AbWlnATLQ/UPR
	XilXaEg8S8n74HCrlUH4sEjchR821wvzAz5p9CuISc0UEJSdPC+hDSM9TLPRW4o6
	C/HODKf+MGys3lpT8mChHm6ARSN5VwvQ2iadbsT4PtsIk9mazI/u4+6IVQKEt127
	AusFKRSXHPZOYYiKMKwhxz6mv1m6YY5Cn/r5bTfuEvTolGgKL1FnzwoCIg0MevkJ
	1OwbcCzYLVtH6X6arnb80ai0bZ5dENNnj3MR055RdzVZx6ucHjpOIrMRg8PB2aPl
	wlj0n+4dSgNLlgpu9gAzVg0FPIJatsvntSSXYUO/uceep7aybBEz4coNJbtLT3de
	4FfOOg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8p6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:23:11 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so5167541cf.1
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 03:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679391; x=1798284191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
        b=Gon4j7p/pyG4GUGfgIksM5+eIpNfYguzOxXeaBEyJBs0GHSd7zwah2Ve8iCBgDr3t0
         N0DywiPMJWsoGxgx086RWcTzYtpGvZsNh3wHxkwpoF3VCUwXFBi3k5HVebwD/fWA51fo
         VQq33P4IhsKZc1WmG1pz01aOid1JahCM1lnNXPGFMbrv4H2JstYnMP2xz8UqsFUtd3lt
         IW3YkQrsud2lUnqGP25C+ro/+7bTcJ3YltRULKqmn9sDh64EXnR1MY4cWby9sIKn+Hef
         /ZmXRxDYz1rZ2my5xX4+DJLUQ6MKv+XiTc0ye3Vp3fWTuSK1fqf5/O/dR1mfTjG/LB/3
         2Bvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679391; x=1798284191;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
        b=BiI5bHCiIP480URZJit5Ybdo2v494sRKjMGNaMCe1AuF2Uo3to/j9PQ/B4B6ZbYsG0
         LzhTMDbv+lRpClPPmO+6Sjh4X3XPnFXgwKbvq4BvW5yW1CabP0pyXSqMXuUD1HmHI7pg
         hA8lZ9boNUiCF2/G27d7tuFKNidTKwEw9p3wok5H4xAnJJ+uHeNWvufn+VUgKMUNJ2B3
         hgVMG+zVtZRNLSD3fmqRfjunn/96NETNHBfkTDSDQWBkRdQALGByKIdo6xMyUr+aFQPO
         et0+jzCLJAHo+JgCPcTzeGMIMD5UPZZSODQ2ykyeLvmU/aA1k9SqIpyfMd2uajvTAAn7
         8gxw==
X-Forwarded-Encrypted: i=1; AL+hErHltxgQtosXU1FtKtaTHL0IbXu5XxjCRRWVL4wNSpJjBI+mgQ9bftXHPmVpznMPYfiPGKeiXZvtzI66IA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHaJvHFRjSGEfJ9zMcQNgmwQc3hSd72YPj4w+zTDuByJqQnSH85
	A3YQs1nGHXp3g/XWfac8W7ZRSpc62JmLMDFN3FMRnYivkqhRbAXw/R6usgBtwgMnrybx8wEC1iO
	xTfZQZVmDQXxe7ALTobfiRUzFNr8W+bXz2bSWCvFSgFCqkTXJ6yvkFwEjsXvkqaiT8Q==
X-Gm-Gg: AZFdTZfkKwv0FofbcDPV8dBZkr1k6zQNUzcLv3Geis5yKCaEszMaA1PEsaQrAFGgrRv
	Bhhos6NvjWAqVHnSgLCHsIYuHqjCVPebbN7UstlripU8Cv5LWfQYtBwOA0pOVGGHP/QTyXj2oW1
	/gtPS6IVhRU+1El1jLnK4ZEEmnlajNnUwtM24oW0B1rvqgMf62epXPXCHgQU0YEVZLmNn0p/zIi
	QrlOjWXLnGeUjpDhFyyexAWNNZWw0VuazGKhkTxi5uQ0/XoXBCIw7Vg8m/fS39s9+TX/hkFtbVv
	7onuWbxz/RSOknuMOQgD/EiAxOUjP/2XfPtuNCvi0y8XTJXb8paE977tEIAzH4hu7XX6mzXrHhs
	NQ38+h3+XYz1UYLkdUK6uQnIF4MUKqwsb6TikOZXtgUDqxSYuSG7S9xENN+4i9iDbcQVpuzgkXn
	2SFNr9Yw==
X-Received: by 2002:a05:622a:a509:b0:560:369c:1a62 with SMTP id d75a77b69052e-5606a620d9fmr24305711cf.1.1797679390802;
        Sat, 19 Dec 2026 03:23:10 -0800 (PST)
X-Received: by 2002:a05:622a:a509:b0:560:369c:1a62 with SMTP id d75a77b69052e-5606a620d9fmr24305381cf.1.1797679390413;
        Sat, 19 Dec 2026 03:23:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm34316866b.5.2026.12.19.03.23.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:23:09 -0800 (PST)
Message-ID: <339a6270-40da-42da-ad65-3b93598e28f1@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:23:04 +0100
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
Subject: Re: [PATCH v2 1/9] media: dt-bindings: qcom,msm8996-venus: allow an
 OPP table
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
 <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WW7otaFY0rIksZsqA2RT3G083p_ySgn8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX6wNye5aaUHiE
 211LPVv892yS7XwMqRV4GOwvwv/3WpDkab9MDygXuZgv6Gm6vZfxXslsRfQjgoqb95ieIDHylj4
 3Uyd9n9KJ5xWivQgNr6MD7OAg+qClDM=
X-Proofpoint-GUID: WW7otaFY0rIksZsqA2RT3G083p_ySgn8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX1tmryrynUvgZ
 b536/HhPzvbSt+2uIWRvu4rJQLggdfpu0rJ07/L6B5C7566h/ftj2NHKI59/TXU7Zl8kg44G4lm
 60qE+06R7nytJNtlZd4rwjkpgt+lf7RI+L3rH8pSifJWVlnvKvgkMwqUDHn2KNY4zN7FbpxqDGY
 iZmzfRndNsCv4a14lwfwNfw1gHSRKu02abkWIxOaZJJf1FOCdRrI9Rg+LjwQhxLmbOdGNhpTO7g
 AdcoHcOQPdWkkWgEJRehUgQBtl+98V9DY8Myxvv2x0i/4mK4D8c0/qj1nQhCLtB7p9TRzw9qLHV
 sbIpZqD+aoHT8PhetX6sHkVp6mQWL/OaEGu+uDfAG9OjmAv1Ogc1pNz5I+KD6s+HYQDuZxGUv/9
 rGO4Prk4ggjskzYUne2MQA5N3JGg6TvYhLJn8SqZWLLGRmRWKN7Vpf/vQw8HFrxTAIO/e33c0J/
 4y57vX1B7yXG6/PRcIw==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b26691f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=kdJQrhbK8EyJ1XKeX2MA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
> The venus core clock rate on MSM8996 needs a matching voltage corner on
> the CX rail. Allow an operating-points-v2 table, as the bindings of the
> later venus generations already do, so that the core clock rates can be
> mapped to CX corners.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
