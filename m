Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629598;
	b=zLym07ru2e2cyYdsrEH3E//vtBFGa2HAOO0BqDRc3JR6QGoRgqsYsmhYJuGWLA/YmDtL
	 f3MhYG/iKGzznKivacQRQpVWn4xhQgGnzvzIKCYtDyoPLJJq51gLGsrtdW5j50VYPLHqJ
	 I/Hfzqtm9yh41DYHFxYbrVqACdlF0ZOombZ3pIt7JRkW1le9zYnGY/+40wd5Ns00IwP6e
	 0rKHa2pJ3H3NSRTZEIsSxyRG5VriS9GZxnJyE8Vzt8JWxAKlR39TE6mNHNI/1ImwnK5I1
	 5Gg3DMNY84hNhT7EnsF5Q5uaWRkJOvP87SBAGGO3GyqYz8uusts8CoRwSJl3bDmb/wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
	b=x1T6nEG0Ue372Gij1z91cK74aqlXdUlmsWYqZuV0ZBDqRuttmrBTrJ3MLZgnqx15uv9a
	 9EJFYayLc4D7bMXUF2SBzoTiM2UvnVpBZyadrbg4KGKhyf1TBIf2I/3fyHwyb3NKLiJ9Q
	 I+hdmbczsDIaMFKCPdoKROQk2Tp8xE0dh/Wo5F1mOpjMMI/3oc8gNYjr/bU7YbMz+p6Uo
	 TsfVxFzo0EUcSQWW7bHKY4uMHT+zXFwMBTe3cNh7GmqtMHehkuOEKosa5xEkA/qUvZdka
	 2U5OF4vuKaQP12VNoe2DWaEq5p3C3l9+3GXfQqC9Zw9xySbVPoXmCE53j7C1NqsAOpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4u79F1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820A0606A334
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 07:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820A0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4u79F1
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so283951fa.0
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 23:46:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796629597; cv=none;
        d=google.com; s=arc-20260327;
        b=X8wUm9nlWBerkqRWMGv9DiJJZfK0D1BD328/FPEwC0RjWdf65yJdjT9e5utb6JbJwV
         C2X/sCxXffCL24SgJrMQk+0jdM0xNBLogaUaKEY5xwdvDiDcspo7RPB9pV+tU/X+yldF
         K1AzHoU4rZu9nR4aRThVecBni9EdR+WB05XOcriVGtD49UtTKtsBbj5WTRZFcGmGVt6T
         5eY30ID0+1XZIK+z4dFa/ogksYD8OkQvINykAbVxBxqwI3zW4uFiXmvzg8m8ExGSp7S4
         XMz2oQeE6Z3t4ClrJYNJ+m5EtmzVWE7UZrrNhQN/nA+A3DQkH+5mbWLKHZ1wyRSUQGF8
         owFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
        fh=gN+TDThJv/lPHPUw0Kquidx9iDyfOjmNo422U76gq0o=;
        b=V/tia2vvvpICMWYNqJfKKSNrIV1kxXotGjmtkZQ7/Gw99QuPp3qSu6YvAW+/y6yi5i
         FUCeZa1NGRW36PVqKgaRcFJCYXjGsjf3pzROqtqrjgaRDXWlIpBHb19LeKDNniFPTypA
         Phn/UNcYoagjDy9tQvBgBDpJKvuB+hjl4PVfUbgiM9Wm5kL2CpiQPvr2M8J/f7+3vTcy
         bbAPkkumtJToQdEjk63PsllYudtb3j/IR2EXb9n9ix998+597rHAweqEDuOBI4Dz1S98
         LxLVwPTn8L/2WlgR2eh025wuWgQcqQcukOGF5xaxGoKwHdiXUQBZVHfkabUTDcPOfJed
         oYtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629597; x=1797234397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
        b=fA4u79F1ezOxJ3rKvmTkTlDKq7UWFRwdFHHukBFIHtCmVXcv7kSRyFq81T2YoBAraF
         8TXUwK/gct3RrGA7sTjRw7sFFFLMcqvralFnBUCcHtZRMETE9oPPCdJZENYhTsG1qb2j
         3kVOOM84Y7HoYxhFwuJZCjVvFbGKejS10hpUGaWxfFHYctnhuSR5vi1nBpV1zz1v3Ajk
         eeealgnJM3MbNqSepi+U1ikeCDEu/GVUk9xFSIWOKGLh7qgv2VI17T1dc2Jz46nnkvCj
         XSc5XlxFwxYTbAFuwiLlD8/wHnSUVZx2vDoOsIf5RsdwVHQWYpVO3tMHFBZzuhVlgs+I
         Rawg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629597; x=1797234397;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
        b=wLlUi3wzmZxLdrK0swDWo9xcSQFuLi7LYTzx4kL00Fru0MlaZADSSZsnm5I8Fzv9qy
         eIFwNQEgsKOMyywO1XQAx7QnwYlqPQfXTxEz1mWGvVUAD7dejXLp4vN2X7xIVZJjM38Q
         JbX5CEfnnp5LCKrHoeAStausTbKTRp2T+urP+2iztX1ad/ixfX/bsOjXKnpZJoN1rzj1
         iAg5Azrt6Kq1v68Mc6c11FFq3Yr9/EcUwiyToSpzrUfT6ZQO/P6opXch2HC6LHK9P8kB
         HBMqaNh7185TBilQ5Qq9xPWoj7JsLgc13MyIbF4RgvOjzVVl8BkwYOZyXutDYivAe4zO
         856A==
X-Forwarded-Encrypted: i=1; AL+hErGkVZZV7JV9x+BSpmnzPdsNoAy4EEevj1B9rSmn4YfnMUMjHiUfN+SyWHILZBQhKJCN3QYI0+wvLY2XrA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+4RHqRwnpCLGWup8yjFUcHN3PXRT5IgTuwbjENk/jBD9yJF8q
	dRHzvIMgk+cKKTroeV0Uv7iucCQowyCoJHkVxKnzCkRwbpzWyDCKf8k+2FLTNFJgcolIv5hBCS/
	X4FKFr5JxteVkB5rOQjhiKUA7wI4KmWE=
X-Gm-Gg: AZFdTZeznytqmWRAyfzU7x4k2A4PFj5jPean9ykfMAHb/30CJo4wANMGxz+LdaBqv2i
	huPK/e+R2+oPUfM9AzSZspX+pSRyBUmThAJm/Zhj+RZ1pThVjiF7/8yWK5zGYEtknMWwzE4NSHY
	ZNAwbQb28JLYSIhU/EZCjAmbHXDQQxSgWodBm9UhbEseKsilN9rmUq+Dk5+NUx1cVvt72U1Jgea
	6651pPQPDii0MLkdSN7EWM4O48JYpU2u333pqe8u2+XwGzkphf72miQfTF/UKyIg/IUHh6FGMLQ
	GsFhl98m0vGfWC6DgZY1UVJJ1t5ziB0HM1VBGamlfHB0rCFWTZJ2ebfD2UGWanlSi6Vmh6pBWk0
	Yothko5/VSHeF5j+b9T+JU2roVwIiCzyhU83WrzLRYkoTqBtYVNOoTNyrP+T8SrAnq6RqmODUgL
	qOZBYlsq5a2tBqkf5m
X-Received: by 2002:a05:651c:514:b0:3a3:61ec:43c7 with SMTP id
 38308e7fff4ca-3aff0ee68bamr29162941fa.24.1796629596508; Sun, 06 Dec 2026
 23:46:36 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 23:46:34 -0800
In-Reply-To: <179661713395.531324.11436943405336457859.b4-reply@b4>
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
 <20261206-ov7251-strobe-ncont-v4-3-f4562c3cf5b5@gmail.com> <179661713395.531324.11436943405336457859.b4-reply@b4>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 6 Dec 2026 23:46:34 -0800
X-Gm-Features: Aa3M54owa88us7lbCLb6PNYKKxG83XfD2PYh_LTmbZueXpvloRAq0pLYGb-YYII
Message-ID: <CAPcTEm8yHf2Rv-98TO_xcgkzQ-FFz3B_GZeP_DUqzfCz-fDLcg@mail.gmail.com>
Subject: Re: [PATCH v4 3/4] media: dt-bindings: ovti,ov7251: allow clock-noncontinuous
To: Krzysztof Kozlowski <krzk@kernel.org>, Robert Ijtsma <robertijtsma@gmail.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>, 
	Daniel Scally <djrscally@gmail.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Antoine Pichot <antoine.pichot@gmail.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 05:18:53AM +0100, Krzysztof Kozlowski wrote:
> It's already there through $ref, no?

Indeed =E2=80=94 endpoint already references video-interfaces.yaml with
unevaluatedProperties: false, so clock-noncontinuous is already covered.
Thanks for catching that; I'll drop patch 3/4 in v5.

Best regards,
Robert
