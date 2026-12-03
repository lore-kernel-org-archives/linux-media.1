Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333455;
	b=3HvknS8dVJR3VCfFusVXHz+5PM9MmJ5mB9gZWzjj8xAU3+bCnN/9Xlutrgd0iQj0DwC7
	 smFdTsCq1q8RO4QeHoeM09ndFK9Hc4Be1vfEVi6AB5QDwAsSJOcvfrNv2rZKPBfzrEqrV
	 xorJhylR20pmC/EMPPyLnA2vQMyImc3YOW5tT4rDGkNYFPgC43EaaQl7+xovf7k9TSyoa
	 /4bI3NFU8DB7mGuAVvy4sCZM5jzZPEIprGN95rtQlyqvSXGosABQNdIIaZ3qTvNKi99p8
	 aMs1I221ifZLv87Hk0v+BOX2SC5yO2VKDARC9hWKkXVkmPy8TqJGFeSaviIKU3FI0+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333455;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5sQW6obhfgtY4kbB1J6QclTk4vzFY57QjCNee8qM4w0=;
	b=zxnWqAOiDovaicQYjgkFmUa+Uy0Dm2/Hbi8GQ1c19bTej6qpRmVI0WuonG0++dzZSAGg
	 FDNhJBAU6hUOBWJ8bncYu5IWHUcn9jDA1e8UiCLYpWfPneM2DJcNat8yO6AY1dSSgJkk1
	 TSfTedjpYCOESvEBEerttDx53zJWz8ZgaqxhONoBhojBmDQcnk/roktarhQPGcJm/SEt9
	 mc3UAAC/LAA41928P5PrNl3rymeSv5pYY+uNNuRckIlMcqOn8YF7koCrRzG7TCHzqaK7U
	 vB4F08jzCWtvBF3Eu+P/KxOH2VMOc0N3ZSgnfQ6EW4Xgi3SJce8EFg69V3xRaixmQig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=eUa5+Qdc;
	arc=none smtp.remote-ip=212.27.42.2
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E418A606A322;
	Thu,  3 Dec 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E418A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=eUa5+Qdc
Received: from [IPV6:2a01:e0a:1165:2d50::debd:3887] (unknown [IPv6:2a01:e0a:1165:2d50::debd:3887])
	(Authenticated sender: jau@free.fr)
	by smtp2-g21.free.fr (Postfix) with ESMTPSA id DF1E32003C3;
	Thu,  3 Dec 2026 22:30:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796333447;
	bh=mMrk4KALMWsUaCUSD1AoppavnurCIzwM7FUXCbVPYqg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=eUa5+QdcfXwRJ1FM+0ZWma5htVPjohTxAy4e/GLmQUXN3fq7W0l6ytS9GdjvoYHr1
	 +ziwlCSG9hFkjUO+zsmiLfYgW3ZfquRqjylW+6Ms+q/+m4Y8dg3n2iqM+3sJaSv+Pn
	 7HunyutzSWayKJ5nF+oFCevMAwdMFifhiK164fgbCJ9/a0JDHwpIIoT5JE0RTN+Nsp
	 s3fBXRBb37yjnRWPUO1FGkeiBvA1V3gdrgwnoV2cHfZbV8XPt5Ls2AbfkSE9mldljP
	 OvKoJzeR9TosWko6f2y/c3BlGwel6zQm9pHElQdAGQhPqg/ujjkyIEbXAYeGh2StzC
	 5ohI8V0A/7zdg==
Message-ID: <934d637b-419e-446c-b576-74d35b217d0d@free.fr>
Date: Thu, 3 Dec 2026 22:30:42 +0100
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
Subject: Re: [PATCH] media: st-delta: fix decoder use-after-free on release
To: Sicong Huang <congei42@163.com>, linux-media@vger.kernel.org
Cc: hugues.fruchet@foss.st.com, mchehab@kernel.org,
 linux-kernel@vger.kernel.org
References: <20261028074439.2515928-1-congei42@163.com>
Content-Language: en-US
From: =?UTF-8?B?SsOpcsO0bWUgQVVEVQ==?= <jau@free.fr>
In-Reply-To: <20261028074439.2515928-1-congei42@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello,

Le 28/10/2026 à 08:44, Sicong Huang a écrit :
> Fixes: f386509e4959 ("[media] st-delta: STiH4xx multi-format video decoder v4l2 driver")
>
> Signed-off-by: Sicong Huang <congei42@163.com>
> ---
>   drivers/media/platform/st/sti/delta/delta-v4l2.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)

Reviewed-by: Jerome Audu <jau@free.fr>

Jérôme.

