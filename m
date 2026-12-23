Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024937;
	b=LRNPdmg8OfoGV8WfdK31/UH8uqONd0lqqMBLzCwYNIadkJvOefvcx0lUOL3Gtd129phz
	 vHlnN4Ipr6sEzaec5DCBz2Ql3BkDKWcn3z8LZhYY5b29ikuRvLewLwpdsUXCNqt1g+LIe
	 swT7eVJ2n/CeDWWwuMNrO+8vwEGL8rKBVGTjb0zwZS9Gsk05kazZHV9e7KCbBpkt1GEcg
	 2AVALakYXkBub4AwUpC5Qd6gfFmhsIzyKWhcAaW8Jo7Jf4LfidNi99KwotPJ5yfmK5jMX
	 nqiv6l1T8DqpPPgKl/ANXWanhlAG66bybHko1hLZELPaWEY5i+CEBQXHj5XJvsCTQRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024937;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UaW/jfLvHwUeULqTbGKccTxVAjlrO/5Hx/am4asLBaU=;
	b=ij6LhxcsjybBYRGeNLaqXtJ+3BOlvBFFKVIVWVRarlMRhQyNG8Qp5VP+30N9T1J1WWQF
	 NTCV8ywdaB3pce3hWzHGLRjJ+BUlmqaH2a958lrvzoonibYzlTTgYj7SoOwJyU/AEcf9T
	 XFodTRDVDAL/+Xs4GxJExZ/5mPVpSFQdfSsOJcEX10qsH8qMwjlt5TUL5UbcJSvB+Yx7W
	 3ynwnuHgXMbqsUH/yT+o40TBW6HRNQjh0jVRpMAmaejCazGP/lkvguIlksIZf2XxuO7wM
	 RjmJlENcR/jdtHX5ejbuvGX6uvRlXkX4d3QeZmxueJGU6Tgx2keszGFBPooGRk2gi6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht+Q653S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC7D606A31A;
	Wed, 23 Dec 2026 11:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht+Q653S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531A61F000E8;
	Wed, 23 Dec 2026 11:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024937;
	bh=UaW/jfLvHwUeULqTbGKccTxVAjlrO/5Hx/am4asLBaU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Ht+Q653SCcZv9lz+4qUNOd/a2QrsohMDWa700zhHW+LJSJusPUM/K30DUqLyqIpop
	 qyZpAbvKibZxFGijGVSbIWNa9EZiig3ZmSde1A7wlbRQhNxTarupc/8BC1FTMLMbpM
	 k+Ne6LlmPTpHYnvN9FPWRSOVy0tdkd351mQoVDqU0cLsgEfwLtgv/Zjc9GHIZ3vhb3
	 2vwS+h1R+TD6CVHB5w/vYGgsNzuOBUGn6PZoiwSF86xzCPag0i7wFuAQLH+hAQGsnG
	 Gdqxno2d28UcHrJzde5xwnLDn4VMfJ1sVeZ2cqxWr92Z29EtnFnTWUB3wLPib8wGUx
	 iB944ALnIx4qQ==
Message-ID: <99468219-d890-45d5-8f6b-449629e78bfa@kernel.org>
Date: Wed, 23 Dec 2026 11:22:12 +0000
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
Subject: Re: [PATCH v2 2/4] media: venus: pm_helpers: support OPP pmdomain on
 v1/v3 and guard v3 power control
To: devopenm@proton.me, Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>
References: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
 <XofuBU2TGDw_3wuKFNZMNCb-WkJb1BcGsq5GI3mdrvqqKidBRxwz2vCMUcJBjM55GU9iHDOy54_qQCTOT9o-SA==@protonmail.internalid>
 <20261223-b4-msm8937-venus-v2-2-f29e4eb6e7ec@proton.me>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <20261223-b4-msm8937-venus-v2-2-f29e4eb6e7ec@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 11:13, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim<devopenm@proton.me>
> 
> On HFI v3 SoCs with a single vcodec core that declare their core clock
> in vcodec_clks and use a separate cx power domain for OPP voltage
> scaling (such as MSM8937):
> 
> - Wire up opp_pmdomain attachment (with PD_FLAG_DEV_LINK_ON |
>    PD_FLAG_REQUIRED_OPP) and OPP table registration in core_get_v1() by
>    extracting core_opp_table_get() from core_get_v4(), and drop the
>    performance state vote on power-off in core_power_v1() so
>    dev_pm_opp_set_rate() properly votes on the attached OPP power domain.
> - Remove dynamically added OPPs on failure and register a devm cleanup
>    action via devm_add_action_or_reset() calling
>    dev_pm_opp_remove_all_dynamic() in core_opp_table_get(), so dynamic
>    OPPs do not leak on probe error or device removal while
>    core->opp_pmdomain remains managed by devm_pm_domain_attach_list().
> - Guard vdec_power_v3() and venc_power_v3() to return 0 without pulsing
>    WRAPPER_VDEC_VCODEC_POWER_CONTROL / WRAPPER_VENC_VCODEC_POWER_CONTROL
>    when vcodec_clks_num is 0 or vcodec0_clks[0] / vcodec1_clks[0] is NULL.
> 
> Signed-off-by: Devon Openheim<devopenm@proton.me>

There's too much going on in this patch.

Your bullet points indicate three separate things, I count two different 
things, OPPs and vcodec clocks.

So breaking this up into logical, individual changes is required.

---
bod
