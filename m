Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796782855;
	b=UT+Q0fzH0ZymbLt3WFB8KrfAPJClYatXJJP5pmRCnE9Z1fbGluY1FCG/05XiJHGAVwZ3
	 T3o+I3nL7/kLS/e2huxZT0ghWDTA0zK9d0/DmeBd4vJp69+xRThNhHVgul/6dPHbr2rNU
	 +jQ6sV2PVKqx1BXqsw9Qqq+nS8Bfz1Ra5HREoYAvsPZiGGdVD9oJuorJb+L4Pr5yVieqw
	 jHkqB2Zlzpu1MedNe+SgJ2QshZk+d2Yi4hY6VBU91wM9XUm7Lwhgf+grCUhy2zdt40rNA
	 LS0bocT0PdJrNwmenFaVbJiRSRvWGB6y2QwzFV0G88I79Ni8d//j+qP64v5bc7pZ7ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dsqyr/IJtN/1oameKzVqH7xr7A5f8/217Mr4eyUHhK0=;
	b=U4m+QPWMkyFDyZThTXjA+acUGPj03kK6m+dTGJa3PLtTMJI4op0lAWdIn3nJ3vxtWO6N
	 lFf1Q9hkWNq1yCBy7I9wTzN4ZkEcvaeb3bSVEb9TkwCdt9Tzzs6bm/npB7mSnttXpt8JP
	 KtNTp3TP724IvYtxtmzzJ02RBt9CXmeZv7IDVI8jYgG0zyTo5eTY1wZUrTo33e7hAePHz
	 FlL/oLtmHE8UmBxke1lvxWlwee5xe/O3u/o5rath9h8wLzUumqVcsPSxjUkJnq3ey5qiL
	 waRqSFoL2VfkSurlsyOKXU/OHGy7GOFlfqyfMxnu1HnDRawIPpPaZbSemER1v7usTuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LefhjOR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93181606A320
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 02:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93181606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LefhjOR4
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5336a723adso45392266b.2
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 18:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796782854; cv=none;
        d=google.com; s=arc-20260327;
        b=H9hIK7SElfA5ADRVbQnT+xgi5Uc8Lov9keldXos6zVkszgvGm/SbySJwGqunxZs66C
         9odgTtNQuo9Rd8vTRlqGb1XQ7Dl5TsbowG+lhaVDCx3ZgdhsV+2K63Nvgx6p69kwf+23
         xmO6UAhXmTAu3mlHrdPnvmzW6VAANBf1FIsblqK4zVazVVcgFSQrMncRoNfm5tD/D7GJ
         fqqZ9Ki0+d0NO7KajY0kfrPfUHuY1DKRrsFORDdnxOXaKSIr89cX01zpmFZ2+Ijj94D2
         oupAiiI1t+B65yHOcAtESlFnebALXuMk2Ai+p2eOsaV7E9YZGx0x56NWQ+K961FShkii
         KPvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dsqyr/IJtN/1oameKzVqH7xr7A5f8/217Mr4eyUHhK0=;
        fh=buKsoOe1A59G9h0uQi1v/YtpIG1jw2+jkZALkrBJRwo=;
        b=pGslgcJUFf9A1/t7Z0t/7j0fYz6j1iDbjEEtkZMQGcY8JpC5fpu/0qvlCUSMntvg2F
         NIOnWYl8bGh4U/WXamOLv0UaJGwQAZOh5Q2F0VRBEx29bmfamG9xS7MKa5moaYgyk02r
         DKTluskq8PKfqxKUKadH93J8cjYZ00tep66Y9jcU33En+7b1ap/D7YZk++71fGeLxjhq
         7lkoNcAO5b8EVaZKLkrVOUQ5AcN1YeQE74k/VpwTb8Qc+FhbZ1J+REKz3TTdvqDwE7rr
         /dKjqUxhS1RVlafQ+M7X1W6w0W07CpAjtGp4fJr6/qfIZKUUUUKAndbILI4Yo/mI2roF
         iVSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782854; x=1797387654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dsqyr/IJtN/1oameKzVqH7xr7A5f8/217Mr4eyUHhK0=;
        b=LefhjOR4UYH4g+J5a+719kNItbhEp/WlX1mYBZps/wbXNjVIyjIGWnuC96u/sbw5eH
         aRjAQbo9WbwDlMUNmkSrhl9rG59jTwt3LssAgS2sz1QegqxY4xBOaVMMsnpmN1tZuz10
         X34t9baK4N6Wnir+v3H4b7/dJWYO3RB06l/To1dqvjmMGnKiO8arU9slfiCTI4YiTE8U
         Q4HEXrsyg5PswKBfub7FVHblw37H421kS+kvewC4Vd7RlSiomWTzCKs8kDZ63vnxB621
         ykNMbx2Vlsy4OJSDA+OC9vH9JotNXrOl8jPD/vyANFLHG8Py8scvutAHzCHDY2klluuy
         2RUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782854; x=1797387654;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dsqyr/IJtN/1oameKzVqH7xr7A5f8/217Mr4eyUHhK0=;
        b=NgY/OZMtoWjB8ZWECXfeA4RCTbZjFymGkTT0jcRHZwSajw5HDUcFrAlv66wzFo3kwj
         s+WUZTcZFRWhS9B2/nDZ38UJO9Ie1QSXrEU6rrtNgdZs6mrVaLvVRmCe9KSXbxiZ6JsB
         I6ORfQY5cFdLyogvF0+u31HATjTm6a0QWxbQgj3j3kBUoCXygf8FFGSs9ha7kXvAmE7P
         jz/c5q+H5OjUdoEg3Ed2pQzW1pXeLiamSvNHtgc0Lsra/a0bm0/ci2NOjQDVY0J2kfq7
         eb7JASSbMSfZVLYDucTwUJzBu8lUZXZBUBvECMueC75dHl95ve65R2KSNQqooKVoRiMc
         B1mg==
X-Forwarded-Encrypted: i=1; AL+hErFZEbkq9Ae5bD+T7PGtLO+xWj1546BmHt3xpGCUPfbkCFVmyvFwiKX+id5s3zsQhDXInu5y2WFoJHn3PQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z84M998jvOQdrxJiq7kmt3Ul0JZ/gCsdfA8j0MydPj1lR+y8a3a
	dCNrgt2mSriMj1LzeRMH7Fm/nSRJZQFwmxFggHD9kax71dc+T5cy+M5xHICGYVPH3A0/iQP1ii/
	n8NoxHXB/XYHPo5n09UdrqgZMAASs/bPlGud1Sg==
X-Gm-Gg: AZFdTZdrTEgRUXSTjdWdMChN0QwXEPd7Wks8K8blL3LN5j84ViDspqr+2xwiL6UyqY5
	b/OuESecn9LkV3Tv5aMu6/Al2Ay2og4AyGFMb89Jc4OaMaTn7Au/PmJ7lF5gj97HuJRJbF7AwRf
	Sa11LaAcZ+xHVyJJJTffWNZJwfvCC5b+FI/wzLujax+dXbKNDR7oB7CeaXkxu9lUFckj9QYH5ia
	8xCWH6d2vNjAPVptGepOULq77oj/uiemjAukk9loWSDmbtM17DasaKw6iaacHNvA8WsgGmonwP4
	fklrzgpDOAlJOeeG6PLsgb7ejgu9o90pcnU2Grwz8IKarTFGlA32LIvrwypstG65WPEdrnD6uhE
	3Q6M2sUzHpGhmVh3e6rDCGxxmiLzogk8XE0CxMMwu7m6JWUlLJr92HBs4fZEc5THHdA==
X-Received: by 2002:a17:907:c22:b0:c51:9ab1:d1e8 with SMTP id
 a640c23a62f3a-c559661e13bmr91831866b.47.1796782853916; Tue, 08 Dec 2026
 18:20:53 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125194951.19072-1-matthew.laux@gmail.com>
 <20261125194951.19072-10-matthew.laux@gmail.com> <axgdS0p-KFKxq3xT@mdjait-mobl>
In-Reply-To: <axgdS0p-KFKxq3xT@mdjait-mobl>
From: Matthew Laux <matthew.laux@gmail.com>
Date: Tue, 8 Dec 2026 20:20:42 -0600
X-Gm-Features: Aa3M54pYJVmPUsMa7nHQ629SmoF6AeTiyMVW4mf-72j80dJnoWgoYXlyAb9659g
Message-ID: <CANkyri_QrYR62ksq9kuFa+Zz7SpZSL1s7cYHvg1nKYDvxOnnTw@mail.gmail.com>
Subject: Re: [PATCH v8 09/12] media: tw9900: allow board-specific register
 tables via platform data
To: Mehdi Djait <mehdi.djait@linux.intel.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mehdi,

On Tue, Dec 8, 2026 at 9:10=E2=80=AFAM Mehdi Djait <mehdi.djait@linux.intel=
.com> wrote:
> If you will keep having access to the tw9900 hw, would you like to
> co-maintain this driver ? Help with testing, reviewing is greatly
> appreciated.

Yes, I own two devices with the tw9900 so I'll continue to have access to i=
t. I
have some additional improvements in the works and would also be happy to h=
elp
test and review. I'll send a separate patch adding myself.

> If yes, please send a separate patch to add yourself as a second
> maintainer for this driver.
>
> --
> Kind Regards
> Mehdi Djait

Thanks,
Matthew
