Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111979;
	b=kd4zzmWfjWmiq6EopetvKHSvtn/AEcjXQ35k6ks6+ASN/AscpLJq7c1+eu2rbuyqweBk
	 0FO8R49V5Tg8kSh6HVOdNMp1ogaOvDd+5+IKwzWNipG09JXvA1H1C01g70vvY9eONwrMc
	 mC6G9oVrXLCH2OpLO01mRzEkN2GkECel2lAkNpsYLswqzDj/5tQyDrQJdRAjlmCTFS4VY
	 dIrVGcPom3o1DpMl/xZrymugsMPJsy7KA/Dc9aKSDyYil9Jq/e+P6vMo9guMdY6LlgiCr
	 ZQxBEb5k0Lu90hRMB65dbU/ap4EDYjHWpHRuYKDC8e3aRUKne4oUnNZhv5IriXl3stA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=;
	b=ASjqQjpE6ytlMh5koAaE2FHTiKR+mXOtCViKRW01j7MN878GhYt0j6DST6L+UM6Axt9e
	 XTa9WyaodMHS4+J1GcOLrSBMJu6iFJdiz0Q+leLhhYxGygXFPIuj08nKaBbnJTHrlCdqB
	 I+rSpCGW47+2a9i9CtxF2k8aqFY8qj0p+nfJd0n5MSaB+Ou83oi5XM1BcINPlXHaa4gi1
	 W6x6lKetuazyPlUIc3pY1eyqZmKVn/k/7etwlDBhzaHQ/q+P9flA6MqVlkmNS29wShnLE
	 9BSHJS5OIsLKoSQV2qjbphvzY/PJ+aP9O1HqBfdCoNBtqFXJbmzHU/aq4cFqnUCg3yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQtJaIVq;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DE1606A31A
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 11:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1DE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQtJaIVq
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3024459a12.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 03:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111977; x=1798716777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=;
        b=YQtJaIVq1lt+ajdV/F9fZwNlpBrasOqhFEtUKrXJ5woPyrGk7idBtNrVxJBMJVQd6z
         rT6p/PyCgNclSjtOBxm4mmeQIsMV8q7NWdyOvfICAo4kvEzjC4+9wEl2baD+K/EuvsDA
         80flyIYHutX8WASfOjiOhZdscfj+k32mLGpOm9hyCz5XFAzklkyGS9ZEVk8nF2HIJKim
         TogJxDKOPR496Krs4WVSweMccF0QQPTo3XmavotShNY8OyL/k6IQ8d7YxZz6jSa3mPxX
         lVirTOqqXTmXGE0sqOYcVp3ieYCvhNGvCTOmQ1rnFgQUwox8D0AqD35FQyf4bZQooAtk
         Ia2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111977; x=1798716777;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=;
        b=by4MhL1MhncHmtLUCAtofwFL/pS9SRrPHMsylV3a0X5TyALkMRklb65O7n7BveVx6G
         oF/C7j1kJqfnenCEWJePa6OoeJrn3tkQtlY79HCH+RLCo52mKn1PgPT1BI82N/4r8tjv
         4+YXfAGAj4tp82eRwz0G+ed1lv+pLnrhKGP6Apmpg94VI0jWnGhqPXTDYA6PVMBJqfzJ
         qrOHtiRGh+jrl7dCGdln1JiL4JEXDzC1NH/f30bAusjSCEliCwaqaIdbY182aezauq2N
         vZ7V1y0G+M4lvJy1E2jVM/w0xNP5zZbaLF5Njd8IwIuZZdYcNyMT8+RMALTlhpTz8+56
         O2/w==
X-Gm-Message-State: AB4q+uFq3pMbCsC3EcDeK+kArMjsrbnAykB5uOf60rcYmT9OdlK9l8Md
	UqSkS7tJtYJikM2ZGfa3YRya2sLGeVjnr1F0pAOwBw1dAJZqblEHSm10
X-Gm-Gg: AZFdTZfYLJgU4Q1kn99QinytGcY3QFpSbvU+cuZSR8zS6XRpV6QODmG3tmQBIq4qZ5Z
	UFCadEQNR188ZGHeiqaBVElaWi1V0dHcmWpteqfuHBFGFb2CIVhYbuuQP01ZZ3/lubQdCUfwJI7
	Hi4gqnczFEg8y+VEa/dodA16HtSXA4KEpf7+67nh3wddVhN5BqmGjx3UYjZEksfWF3szpZpF6Kc
	/sCuk8NoUf+oujz/MIv44Ma6mOKSb+Su0fYvKbLZDMfyh6X/rPgsR8/gLBqutWCOSHU4X3PCvLr
	/XC+ZPgbTgCuFp7BLe95xb1kKBuwE1pmJZy95pvNFKOvNGFTzmFW9gkuTnd2GxbIPm3jSvF5Q4a
	14fT+Krlhg0rhPp5NXxkz/qWHeoYw0WrJ1tAo9lQEeCOVu9ei9pVMhXbRD13FWJh1qXz6g89aAb
	MTMnJxoVaenA8SK7+tFO0S6mjc6Qw4YfSW7DCDYF2ovqpjJebBOrnXAvYnlzQo6EXCJvEwqFZs1
	2ZY5kI7/sk7nf6PqqnTk5VGRDaRH4jre0egXdIA5iBFZm1oFEgPuUT0B5XBKT/VY6fojVHjFeBW
	8zkygA+1/V++doQBGRosPT6zCgWm9lLB6drSDn6UFjl05C+gr0AeEaj4HGEKhg==
X-Received: by 2002:a05:6402:2809:b0:6c8:4b60:c848 with SMTP id 4fb4d7f45d1cf-6d2ff30023bmr4785422a12.9.1798111977014;
        Thu, 24 Dec 2026 03:32:57 -0800 (PST)
Received: from [192.168.0.193] ([194.183.54.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e686sm2580624a12.9.2026.12.24.03.32.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 03:32:55 -0800 (PST)
Message-ID: <d7552450-b92f-4cc1-b16e-bc91a879d7da@gmail.com>
Date: Thu, 24 Dec 2026 12:32:54 +0100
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
Subject: Re: [PATCH] media: s5p-jpeg: Do not read past the source buffer when
 parsing tables
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>,
 Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221054945.67284-1-hyeonjunhong330@gmail.com>
Content-Language: en-US
From: Jacek Anaszewski <jacek.anaszewski@gmail.com>
In-Reply-To: <20261221054945.67284-1-hyeonjunhong330@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Hyeonjun,

On 12/21/26 6:49 AM, Hyeonjun Hong wrote:
> On Exynos5433 the decoder reads the Huffman and quantisation tables and
> the SOF0 and SOS headers from the source buffer again in device_run(),
> at the positions that s5p_jpeg_parse_hdr() stored when the buffer was
> queued. Nothing limits these reads to the buffer:
> 
> - s5p_jpeg_parse_hdr() stops as soon as it has seen the SOS marker. If
>    the marker is in the last two bytes of the buffer,
>    exynos4_jpeg_parse_decode_h_tbl() reads the SOS header length, and
>    then up to that many bytes, from behind the buffer.
> - The SOF0 length is stored without checking that the segment fits in
>    the buffer, and exynos4_jpeg_parse_decode_q_tbl() takes the number of
>    components from the buffer again. The buffer is shared with
>    userspace, so that number can differ from the one that was checked
>    in s5p_jpeg_parse_hdr().
> 
> Add a helper that sets up the reader for a part of the source buffer
> and limits it to the payload, and use it in the four functions.
> 
> Fixes: 6c96dbbc2aa9 ("[media] s5p-jpeg: add support for 5433")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
> ---
> I do not have an Exynos5433 board, so this is not tested on a device.
> 
> What I did check:
> - A userspace model built from the unchanged function bodies with ASan.
>    With the SOS marker in the last two bytes of a 4096 byte buffer, and
>    with an SOF0 segment at the end of the buffer whose component count
>    is changed after s5p_jpeg_parse_hdr(), it reports a read behind the
>    buffer before this patch and none with it. A well-formed header gives
>    the same register writes before and after.
> - Compile-tested on arm64 with COMPILE_TEST and W=1.
> 
> Found and fixed with the help of an LLM (Claude) while reading how media
> drivers use the OUTPUT buffers they get from userspace. I went through
> the code and the results myself before sending.

I assume that this change wasn't tested on the target device.
I'd rather not merge this change until it is tested.
I will be able to test it no sooner than in a few weeks, though.

-- 
Best regards,
Jacek Anaszewski
