Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796467901;
	b=u2txne3Qr0ndDMOwl/p5RKePTRGu+vWY7no3d7mxQgXtVY9x4A/h6IMCE16qcBTq4vnj
	 UZ41n4cXbk0Fe3dRi5r/6o3efQCRSPHxOVvhwpRQ0O2qfSX3GddxmVH27suRukgc0FN1p
	 TWv6gabhkdtEQPLe4EcwQJv4PIL2OuJCH9WVKNIGJJ048ygSBPF6FfdP92Eqq9hRXNddh
	 zCLGEDByjMAZZvh9AQCwyi+bh9gLk9isBYC8y/1koZIrWVEHeSQOT5Cg+nf7Tu7dEBMWr
	 hFhHH1LrNZfVOjtZbmiWZSJj+h/zKkVJVcu3l+1Rxarc3yrVs2wn9YcsSnO0zEiTR2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
	b=Vu5mnGDLkr0nepxk3O30Rw4Q3MPP+LtliyEv/OiaQ0ki13MI+90NRfLw2/iE8GAe/bi/
	 AIEkItZdUGUTI9E44kNPRqWjXZE6u7u/4Jy1lA4jFQfG9tae/edp1IzN2FhDLOu1aY8RX
	 Jmff+0KM+JsG6AM4zcVza4wUQNTcd0Nn2b7TPZFKXn7w4PWEvp22iaydPS6Inwjh5/ToZ
	 GCRZl8bPZbT0zNRHCvLu7NgLxk/3eFwkzqq/f4x+WEtJqsSybH20dILktldsH6sh6xmo6
	 zTt3o7Fz0p0aE2L4LZI7mE5uvLgYd3BlWAORV7L+pFFBfM1QKIvLL6Z0fw5C1JcvRTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bDaeT/NP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B270A606A32F
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 10:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B270A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDaeT/NP
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67c58f18765so1154928d50.1
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 02:51:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796467900; cv=none;
        d=google.com; s=arc-20260327;
        b=s+vuLwkltcKtsMi3k6X/DeqxUk2l1rlNds25irh6Ppqr6/kjfBrle7spVdF8/FHTux
         CW1tK5EpDgVqkv5IYqQL9b5STN5CS+2c31e+esr7leZTC1+/8Y4Ewq+r309A3en8/zzp
         NkeJFiC/Gs3CuJE4ARUrW+BbHp8GUpS08LH+5g/bAEqSnk/5Cip2bB8C0J2iVDwR9vt2
         +DhMhEUCl3nA6H909wOlEZm2eFezUVlaZrxk0QdjyXCU58uLE2lSAgdn10gffXXgJrw+
         ftWlC0ZtiwYZ70ARWrL6fBukBYUjc6BICJp5UDCtzV5WhePIdRoXqHc6ppKcB/MBv+8M
         Ywew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
        fh=qcfBqgvB5wz0ACf1/KS0Nq9plzu3EmLmWYJpkdI/m80=;
        b=GK1I/wo2SEfv22O6nb+n4NUaqpNv2pIRMuQLMi9yMjRs28nQpIPN67Ci9Oi8Jzp2ow
         BcS89FVWSq3pWst/XFM/FMsHcNrUrfGd5hXAFLpeLydNsBY2aMI6xeg4LLCfW8gL95mC
         bvEJPVz0AnzqxHk/tzJatZkXXGeWMH4NZWllvs5uG+JlefzcnjFui3IpXOlb/DUVSbbT
         s9wIuzWotL1xlSnfZifQ26k4VtgmERvrHPk1JnmHQGXffoVlhg0s3J2MlEg+LdCUZinv
         xwdN4px88V0/pZ3xci0tzhON1wKM8qZI9iN0KcsbGzd02zz9/ZwfKZZohHde3yqsuGCB
         ZtnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467900; x=1797072700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
        b=bDaeT/NP8hFf8CIZx5I5uB+RzXdtQDgPLOWS0kCtfaBLo5LKWmwT7y8H7GiegRiP/5
         Utc2vZ0wkkLH5MM0P9teXfQ7FrYOLHzhiuvSEiFE0C7pBGEz7IJ4mSz9rMCRMF3TZj7+
         Ot7+xq5WiKbencqkrQomNnKeavBYjT277k/kVFrTSnJNHG3I5uLwgApvjcRjmGpom5O9
         DJhxu3DnglWBOkPy7FwodmVPs2w5qtnFPxvJ+bhGs4yczb1cXCyNZM52kY3ZkM3mytJr
         b/LgEt3TacmAE8uLMnlfJ92zp97ZrCEz8nE80zEJr2eMNQYqIeKD8GPCqYjOE8DRCG79
         sYMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467900; x=1797072700;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
        b=ikKMaYzCvn1C0ELqMvsCh1NgRbFKxwKeXVeiJT6TX+uhtE22L75kRpF/ah/K2q/vY/
         8YdcSVnhlNk+9m3vSlpjh6wD1nrjXQFDKUR4KEVrS21AutqodsIKiK720NtKE6TENuPw
         4etB9RfIJL7TcyTNlC3s1/co+8MdLwpT0G9Uf4iZQZXrNEkd+5Cb/jE+5OZz9uuyhisC
         5Ax6Y/g83cfo6Fl6wXRqYd0du1Kq65sve5AD8LJP+my21q+WwQXYDo7//bCnSq5U3YR1
         0h0vnXf9wk/HP/0jZJSiPOFiGCUEna8qKX/6oSofxWEXvr7VI72DJu+WcI7E2bPatssv
         ip5Q==
X-Forwarded-Encrypted: i=1; AL+hErHUncBy90EfYIvZA+b9NNB6TipRXM9uGpVhURpSoxTNp3KHz/F3ritA6uwb1xhq1bRQzYgtPfrk12Icsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4cn/uIFnnFm8EoCEAq0P7IAspC9j/AEu2/bPZMqflE3pbifZl
	1x3XmbOQ8qwYs8brvHVffgCDU0NyuHm6YwnYar8fQAhLRLwPwEtF8BLGbrEKSuDcIZHL4POGU/8
	i9pq7POelqAzULHiZpgapxksc+K3Gbns=
X-Gm-Gg: AZFdTZdwd8ajJrJ+bIs5B+vCkOFTVC54vvdCKjaIZq1JRWfEMtbWsgv4B/ERebEBuOk
	hHPTEmmjNtCN15mlFIgp5n3mmnK9YLTt4B1Ml3YRhlkRbG7KpNJ8icNm2S8fBYXjuFoBl/1ltYI
	sytMw2KayWnZiSRNbvyizZDu7i453xZUoAFsGzlj3ZyPcZTN9dKBWdYFKP/yjZgiIkDrV1WZYTs
	KQPTnpkT6FRHVMH5HRQkwhT+FZt1qkcFca0JSAT10DtnOsWJfXHDZ4VIuqfaDMSj8srDzOD2s3G
	tTJrwICW6fKinLTLnQQ8KKMZ8QbUPjM0NlIh/gMQ/8nCq98ClP0gHeUf7BDZNaMixZEBfdOv2SW
	+mtE+XZh0shEwBzZyddL+ZVYuBvtIwoXq3IeVYl60cRUzDKO1rvV5HeNTFSHd3Yp7CvIAQw9f+6
	UvCF3dxhjVBR+Pq0ka1KEdvJp1jIRJQvVqo2lt842rWUWaNmy2xoEQAcq+siPXoJQ4siS3LJJmh
	BwU9N3eAd3xmD40T/foOe1lt3sGiqE8EekAaiiKDcXGqIYVJCobuz1IwhGfoQ==
X-Received: by 2002:a05:690e:1248:b0:67e:9d74:7fdd with SMTP id
 956f58d0204a3-67f6a3b8b0amr2393881d50.1.1796467899910; Sat, 05 Dec 2026
 02:51:39 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205065735.382138-1-shaunakkdatar@gmail.com>
In-Reply-To: <20261205065735.382138-1-shaunakkdatar@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Sat, 5 Dec 2026 12:51:03 +0200
X-Gm-Features: Aa3M54o9ue1MegFU1C0qhJvhhtRbvOSf81No_bjIbMmFG79ntpuBnDUbL6vVmF8
Message-ID: <CAHp75Vd1=vMJYyatavye4WMVO03e+g=nd4iHpWE5qh1Q=6BYJA@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: use kvcalloc() in ia_css_refcount_init()
To: Shaunak Datar <shaunakkdatar@gmail.com>, Kees Cook <kees@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 8:58=E2=80=AFAM Shaunak Datar <shaunakkdatar@gmail.c=
om> wrote:
>
> ia_css_refcount_init() was using kvmalloc() and memset(), update that to
> use kvcalloc() which returns zeroed memory.

Hmm... So far we don't have kvcalloc_objs() or alike.
Hence this patch is good as it is for now.
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
