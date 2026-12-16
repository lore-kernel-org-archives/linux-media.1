Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386286;
	b=eaXunBY6iKsYYXs25g87Y16xdulMujmVnqt/JKGPOg3u6lBZCNPPOcmSEDE+JMcNKzQn
	 +xK+CkKI1Mosnci7+JQBE7RXked+yz9cw5kXRSb6V1ernAD2jIW+ZrkGm9XwKs98Qwwih
	 w2nc3SwvWpay73z6DNMRRW9dxQhz1OoJd44AXPmSMAW57heBVGx6whKKd6rePO3ByUY0e
	 rAT/EZVWn63fINmTthY2h6Duv5hl5EmsNf38PsKj/0gDtoX1tL6QCfMNKBmMpFnl5RutP
	 iZ14qaZbzTZLcmvx9Zt398RPWjwI4f4/0AF1QBqH0JPfiE3agg+6s2UClOIOZ6/GLtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
	b=ekLqeHZD2+pEhtNZkIQVnW6ximZeHkiW0wDBY5nNIEEYO4p9VyDyJ5IhU+cw5CKyXhzA
	 wdsZaUGwl91GsBOqWcHdAt7lDFpuXGvSuGoYGpF8wJKlN+sPXpT4lF0ub6+HPXdXbOxfL
	 Fy5Y2nzAKrIkZWRPdw74VDK4IPesf1hCHzIRivSBiQOWTgK5gRCqWxhTpzcxLgS/7viqd
	 kTA7plkvRKLJ7TznjRFYL2FYChc8y1i1WBpcytYWJ3xOGAqkKKUaCc9hCFC1VHYii/eYO
	 yvThpGAZq0+DNcHNfbffSC6z1PD3XMHPKHkWVnaaekrQlnkRLzwkqPcMjVV3ptOshkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQJbX8F0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407F3606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 01:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQJbX8F0
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d2f3d65dso12738666d6.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 17:58:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797386285; cv=none;
        d=google.com; s=arc-20260327;
        b=SqGIuBCsQZ1NcSnLHSFulWHq8hAmOBxJi1LfIjTg0KGYV4Cq+qcjVZjYoLUsz/xPWK
         GMrByetjQTPGPaaAnvMSPum2xERAPATLzMH4FgMXKvlmxkGSdPQ6OeN+GAd3B2BdgIb/
         qo5AoQTZ7j/wMXDjYkUOCuLcnk16hsvgN49lTW7+/PMQfkHCHC1B/xAVHcTVE+oBSNZO
         LehpiNH73GhoUW2mum3gDrrgK1fFVeMdiRWXKyb875/HU9Jcp+yS2P3vmAzqClIYdvrY
         GtNoayzqg3hTPw0iWKMW4/lgyB0Ni1MJu4S0yKx4Pye011ZFTiXV1O+pLs+6TK38UscT
         4ntQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
        fh=vIZcrsye4Wf2cMC4+IXyvsa3wUPE2vC1bgWEbwTq1zI=;
        b=GH+6VRa8t8wy2gL2Pr7oBgTFz30usEFJunZmJ7muGIKJmnQZXSNT5LIyuA2ijh7mcO
         P4hJuGjXJ7q4EYfe3wv8jTMoH2PGi4ghPrdgKTYMCxn+VpqNZSpLLItgacBVVwsC7ebp
         QS9IsmeTl3vmfjF7ipgyjygzh8H9z3spWHkJ3HnsnkjXLaqBdW8P7jTE5oOBHO+0Oj35
         z2VSxlDDTRAEyH6/R5J87TSvLYZzHbXtYXL2zdTcaoqxLiiWGiQWjyRyAKyWgH7t4qtY
         uAaL7tFfF217i9j0GnAv+vW7nveqx9CN5zbA1L7lO8UcGBH3sOy94E2LBlKchFUDx7nk
         T5BA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386285; x=1797991085; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
        b=nQJbX8F09pdHzVGCbAa36+dlnoWsc3utbOMXquYTLO7NQbGFmp2SGO3NiOUAaqSONy
         iNLec2dXLBC8zN7+dlhl0bAFOY0pno7ON/fJdD1U4flBS39476kFhELBSWGvmwx3N5JB
         GRVAcdpxg0RL3r3Sc8Qw4UCIRkJUCjRH684z9b1gOLNVrDu9X2S8LJzE0h6vI6RSx+yp
         RtR2i8KLFdpSLEY8Et0GgeoS2lTkJxbr2qpBsv15/ReL5XGuhZVfuaREAX3R0fUd242w
         6STUiyz0PxNiy98qp1QCTJasIeJYn+lkFysZcJc73CEY6HoqNpaOO768q737sXR4aEQE
         9CHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386285; x=1797991085;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
        b=wuNvh2wYnJWOly29kw7v5qU0QKVtvNLH/6YNtdWGaRGI0yK8xMRs9QgcJLyhONQeWR
         6K1tmHABuk55rEX/uK6Vx0EBvd4CuAFDnCj+GE2mEfuR5+I1QrN+CXrIzgVF4CWFum3c
         adSXnJsuZ8eN6p5Ykrtig0DKOoZblqAwmthkDa/8vG+zeoLqtpTXRERUVrV61OYvTsCe
         dKhShc0jM+P6d4IWVyXUbTfhefGzp8ufRNSmSAuXQNhIQerzZL53Gf0+CWosl76fr2Pc
         0xdB3pB5qluROrjJ2TNGKc6P4F3Rzx/s3LQP+lYH4RlgI/0GhikNvbfINEK5NDGX9/ea
         awzg==
X-Gm-Message-State: AB4q+uHnpfGUZv49tIghdN/gtdhF/xzw5aSY6IckMSBXQnLFwuR6fZyX
	fPFROaY/a1YeL6UBc6sdYIW/qMovt40r4GLC3edgMS3CxU4nhC5uuBSMfSEwXic1oUQAt0EFpdX
	21UO+8A9hg4Nv5mlKvqUGHWoZ1sSCRTI=
X-Gm-Gg: AZFdTZdBv7hgxThPWSAf8aZHhdH4BCR41XzMiB9kJKhiqtyBbaJEn3CEvZTHUlE4V1g
	00SfKjj6UbpG+gI5WpFJD7uZ9Cnm7eZFIhMnscm/HjXh7zI4dBsjBt+odSKrEt/sHvWlXKOCEZY
	F5+TH6DCNy6DNwHFxmzC0+ss6aU8mo3NfUHhw9AsFKm6rW1KAl5MlQvhDGUu0EAAqBFiY6krAqy
	OdNIHJbwvOKuGhlB6i1i135h+d0rWW+1YfiiT/tjqehzRdYuJxVZwAkgFiTWP3qbPDg26lrD7C5
	J1nYJcWW2tmuYPhTYZvartNScxg3fd1WSjcq8FUgAs6GLjw00PzREyYe7/jb9OAxjMzbKSy7ZMX
	9UM/R8JHhPX1UbWRRTsXPpxPhPcFCZsjKASrYP5ujAvVQQuZKExiWwKdrtf3z7eAYs6PSFJcYUH
	8ZKnYio9AdSjuW1zwFJKM=
X-Received: by 2002:ad4:5d42:0:b0:924:258d:2158 with SMTP id
 6a1803df08f44-924366e182dmr18133016d6.26.1797386285221; Tue, 15 Dec 2026
 17:58:05 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:58:04 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:57:48 -0800
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
In-Reply-To: <7608bcf9-5328-4205-90e7-cab94c899394@linaro.org>
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com> <7608bcf9-5328-4205-90e7-cab94c899394@linaro.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:58:04 -0800
X-Gm-Features: Aa3M54qU05H4u_mGxRMtgOFV-rMEhIzVWl2x2UBfEIhWrhvk0TzGyMUHImCJxiA
Message-ID: <CALemegGcHFC0CEqbKvZ0nYogZ7yf8w81x_qfrHOY3X8V+O3gaQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: qcom: camss: Roll back interconnect votes on
 resume failure
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 02:47:50PM +0000, Bryan O'Donoghue wrote:
> On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> > Fixes: 5ba38efb2622 ("media: camss: Add SM8250 bandwdith configuration support")
>
> That's not the correct fixes tag.

Hi Bryan,

Thanks for the review.

5ba38efb2622 added the four SM8250 ICC paths and the early return on
icc_set_bw() failure, leaving earlier votes active. The leak also
reproduces without the CPU latency QoS change (b2aa42597d06).

Which commit did you have in mind for Fixes: here?

Regards,
Lorenzo
