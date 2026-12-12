Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062132;
	b=FsCVdSklLPJHJl5pskcf5BsJEUxIryEzJvtJNPIG92VlO1lbrubhuHwvssivGPxjtReD
	 f4opZlAHI/Kg/bG0BY1+bgPAAl6WFivET0UaisvKvVLgHZGpscGnStZGNHxvrIyfOXGM4
	 f8g5lBpgk5TOOsBE4DNVMwnw1g2CzHR+XDcZ62Qb0GIoTRsHBbaS78jPq4jiAhVcKcycb
	 /vGepjp4YC0eSFOBfYalpZ16pe3EUN2l/bKrmloMmSaxYUQDaYPPOcQHmDZHOpFrP6aq4
	 V8dvFngfML1Ai/Pj2Qz0OX7Xrx5GuLLKVOlBT/KIM5mThBXRweu9Fk1LTGwTPS8T3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062132;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=t2rKXS16/m4NpLOw4toyNrsJl5Z/2lZspZH3z+t8RT8=;
	b=2l74XEQgWD6WtKGGlUYOVZeaaZ5yQkEGYOBQ2Q77s4ak73vqDOk8C3qicTYGZeUnhO9V
	 jyuCP0faIOTVhIaEIHI49K2SzxRWu+l1zWDcfwMOCdTLoygHgiqXGpM30c8dZNUWsHaBO
	 /eQ9PYX5pWgpxlD98IZnccB8Dxtg2wxpK+ZE6+mSjQ6gh73FybmKItnqM2z6jyrEGxh1c
	 nCZecKoLHG6aRpZ2wXpnsQrRHkQaCw3bZBjoyxcFOF1PxLwOxROivFYD1qxQTM0i1ChM3
	 wl+T33kWYc9GPMUp6jMRt3oxQN+3QO869sdfwOXIptNyRwnN+MzOiDloR35KLFDVHKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b="c//o+zGa";
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE69606A32C
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 07:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE69606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=c//o+zGa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797062129; x=1797321329;
	bh=t2rKXS16/m4NpLOw4toyNrsJl5Z/2lZspZH3z+t8RT8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=c//o+zGafcyea9Zgqrw67NvN4hNNCZeEiNEQ2hSoezLQKU9B1KlGZCTnXR0rCr0gA
	 gqWsz3vhKXF0d5risRlsuaT+Ub9+XJT627piXXzz+Z5/dQQ9smxlXhf2eXskLALIEV
	 7Q4GO/oWLq2ax1/JPxezDKC6FWFX0pg1ZtCoiVoZG7QXq+Z3w8watpKtNtwnagRFeB
	 e61urDAIXpGOypjmPavCef6t4s0BL/m+1jGFGtuqWUorMkSOTm7QqR6V78pmvAZfFN
	 17iKrBslvEY0IXEbODZb14ligptPHRb1d2aF5bOAy6Ov6vPjJnZ/kaSL+3LU4gSQFG
	 udfzfTCHNO3jA==
Date: Sat, 12 Dec 2026 07:55:22 +0000
To: Joonhoe Kim <26rote@gmail.com>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: linux-media@vger.kernel.org
Subject: Re: [PATCH v5 0/6] media: Add the ST VD55G0 global shutter sensor
Message-ID: <20261212075515.69048-1-lsa.uz@pm.me>
In-Reply-To: <20261211090053.12788-1-26rote@gmail.com>
References: <20261114095815.74012-1-lsa.uz@pm.me> <20261211090053.12788-1-26rote@gmail.com>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: 421674a0a8c000aeb22978b30a794b675ef07f41
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Joonhoe,

Thank you for running it on the Surface Pro 9. That settles the open
point in the cover letter: 3/6 works there as written. I'll carry your
Tested-by on 2/6 to 6/6 in the next version.

Sergey

