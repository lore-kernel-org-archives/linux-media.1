Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860523;
	b=RzNaOR8UIvIaQbD4ijxsi4m49uhttPWvYbE8XXAmIqlt8jID8TlsGDIF4EAJ/wUdtVRR
	 FkeduibqojNcqijxLFAhupjQuyDWew4FVLADxgT6VnmS4cnFYdsMHb05wg4ejuC7kKEjv
	 ECAkOlfxqZjNd/JMx2ZADApHY0YUK87JClzTeqyNSgaNqGomCY8FiRXZhfUoXJ2yyKHtG
	 kp+kzIU+oXa7TBZ6yTHGYswgFyVCSa1m0Rlb5T/vaB+UJbzavYr6TmY/IQypyA5jnAYiG
	 wLfzks4FxY0p69BtRpr+nJWv9DZiCogfN4cF9m+fXe9r8xV6d8Xim5cvMAKCMLEcZgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
	b=CuYPHb9l8N3N/eB78uVFchVIEnq91opT3WMn8arA3tKJW3+CaJaxlFhFUKnf7C5X8XSj
	 4iARHkWjQIN6WkfL4FgZ4twEomr+BvCbDnvZg0BJziqW1hs7PkE8tl+xInGvCuvW4+AR7
	 b071HsQgwaZIE/54ehWTbuTcAWQHkc/uZPFA2Ztl0rlgaz+lKec7UE6m09A8pRZU/OB3W
	 qrhmQa900UUgZADPB8Xl4TCSavWq+23DtXQbDISIiv1se/khlAWVzaLBeDbXctKCXTtJr
	 K1Qb7JjSAPKRbgJEb9t87r+NW23iFzv0H0KvuR4EuQrGncC/+siVppsCPLlJr5YZkCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbb4b7Ez;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB78606A333
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 13:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB78606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbb4b7Ez
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c71ef500aso324866685a.2
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 05:42:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860522; cv=none;
        d=google.com; s=arc-20260327;
        b=sqcgQk/tzKem6Bp9U3Wzj2p4OmCQR9SnVd74c5OVMXHR8SnHeB0DYghVYh/ggGtwjY
         LWrUX/gC9gZkcjCxnbGEjWo7IwY0HVu4wHOF10Gr2+zCLYm7ibrIuxofr3wvUm5mlPqY
         cpjd5gkdR/0ZfijYwibhpArcVbe86C07RNJE7KCJqWTHtGciFr6kqmAK3ZagsiaLfU/A
         /aF5oHcHjYEp9GtarJqBtdOgAIPJlRRLX9RYv1vYkTB2zLz2yisS8LRmEyeaQ2IX8gAp
         q1vegXoR0DJe4umSEHOb6UcXoDh3NqaiYCuj2E0bq7hHx3cir9baoMVh/TdyIKh8e3pm
         rzyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
        fh=5szGx4MU1oRTlet19FCQeSVRo1YF/5PgTQc3mmr9H8E=;
        b=a4pPYU7aa1K/7xge0/HAvaJYf64WnjF/HZQPDpTLUncMMPuLXxMfkoqIxWVXrwgNZQ
         q60frBWXI86p6DIBMTSRObaygyWBNRVxZmUfxq4hCTE7wq9N2kdNcpZt/+bXKcoFGkJL
         FQByjFwBm+eKngu7nlpo/0pMHqqtw4EmGRdtdNrHGQYqpKQFqqtcESf10/kNUeE5G9hM
         52Y6jbLDHNlx34MhoHjAE1viotRkYFDlBGv5anNDZwUcgefX7UqIkjr7cAsAfkovD08N
         4zjmB6h6zAqoa5Gtablyz92vha5oeGU7gtPTrjOhAoFoSvnCW4W/5sf2rkpwBkt27rpi
         qGIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860522; x=1798465322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
        b=gbb4b7EzN4m/RAhwZHuxPnxDPLvzjn7tCeOgnf9d8Hh9oeEN6fINSE1AGIftbi+J5+
         kqwehVAlgLojOjyiELGfwXEVjFKKfZgHW+o5CM9iCaddLx8+Isbts8jJdkwx+KYmRkjE
         6oCeUk2QYM0NjWre7Lb6B4XCIC5Q7gK+uy/vDlum4b91so/z8oJBU7zVE1fgU1TuEmly
         yp6gIIYAlofKAxvseUx/0D93D7QCOrVzl8a4D4Hut9mOmHINobCjAO+bBGAXX99dy9Mk
         5KFHmoypt5sol/rbHeQ4fz4sUVN+w6l5DDxq75LXblvmGsYOoaHwEGIJ9er4kGm82hRt
         c9OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860522; x=1798465322;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rBu8clKwYFHOpvGZQk/FmQtFfH13qOPR/lZ43JCmWcg=;
        b=Ep7NggXPkxefYEFEZxw2zNgzrZlg6/5del0dxh5J9WsIf5t1PM30i8NI2bs+mxKEIx
         fWaUzvwPotaKo4Ww3wIRbeWKOI7GEaY7WrhxAkP4KHd5SBuLbmgpAk/ZVl0udnXtdmdS
         NIGRGlpPUR89br+IHmuR79/epvDxUqT/HJQyszwroOKUqq4KhQYV0UbUGelUjICEP+1N
         kQLGFJDV4jTw9re84unJl1MK4NvyfjFcXRPODO3HO4C2g/15x+3vMmd2cxMlhlylh0AB
         QLkTNeGAS3OLml6E5VFJMQxsQYXhlzqU+oMLlkQxkUd99FzMGYE1cmrVgSB1DqHlBmkd
         eH4g==
X-Forwarded-Encrypted: i=1; AL+hErERlHgNhZtb1l5up9vsn0DMKPUY7UN9DBPh3d5VNsrYdkQ8/g6GvnsisRbVoAMj/ctlXTCwn1hXoir0DQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHi9VLlRDT4Pj1wlgQ7/G+lOkrfEhZX82T+2GT1KPpriV6wcoTk
	Yb811+EBf07HIoA1jgMGc2FFiKQU65iCgmSkYjs/1YqZcd6g14Djj5f32fZmXHH5oIq693n7RuK
	zUbVWjGEQDyrkYnGL8A1Xuzy71JE7EHU=
X-Gm-Gg: AZFdTZfoHbfxH9rzo7ije0o7rUd9DD/gZ+MRMMkYT3B41RF/7B4BpxbB8aB9633fly0
	XuFPHv/aoiLf2q5NmB6Kb3M0Y8f3097T/zLxh6JJl5iOT2MckJmufLRv56YB2I6MMb+JazETH0F
	9VmtnNCYQk/hD7XObK/R3Z73PS7vhZMEvxiE/r0eNrZioqZM0oiHnnNNwBNZT2TpUf3abLQDu+0
	IyyImucOiZQVVgLtiuMiiqUsLhh9sR2CYwmT0LISpxyTpuJdq/RhTs5aqXgObgZC0/RCDuDRLSU
	Uj7i3r0eWI00rVU5Lnm1Fa6mI/hKAAh5Hc8fT0AN251M8bX2pi72V9DnFWQslApuy7TNPfgE4HS
	ju7Duq3WBMGSL7QrMPf9dub+b90H5cfrn4boSKzP6Wqt9MWKmM2Yl/QeX7Fa2Fkf2aEjgLJmJgo
	vaN1Z21HcidDKdFQ==
X-Received: by 2002:a05:620a:44d6:b0:94a:7baf:a2cd with SMTP id
 af79cd13be357-951d9cb373amr1270125785a.8.1797860521785; Mon, 21 Dec 2026
 05:42:01 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-kernel-fix-atomisp-remove-redumdamt-return-v1-1-a9c9fa1d67bf@gmail.com>
 <aykb7183Iea3GYBf@ashevche-desk.local>
In-Reply-To: <aykb7183Iea3GYBf@ashevche-desk.local>
From: "Jessica H." <thedirtypanda001@gmail.com>
Date: Mon, 21 Dec 2026 14:41:48 +0100
X-Gm-Features: Aa3M54pR4r4EVfGatzEapKnI9nxe86id_UvG4F06crdUaY8s_oNaSYq6lqDnHeg
Message-ID: <CACm3iL27Zf5A5JtoJ4Pu-GLeuHD-aBk-NwEv6NQMy5TGU9VL4A@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: remove unnecessary return statements
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review!

No, it does not cover the entire driver yet. I kept the first patch
smaller to make it easier to review.

I can drop the file list from the commit message and send a v2 covering
the rest of the driver (or send it as a follow-up patch), whichever you
prefer.

On Mon, 21 Dec 2026 at 13:30, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Mon, Dec 21, 2026 at 01:06:03PM +0100, Jessica H=C3=B6ck via B4 Relay =
wrote:
> >
> > Remove redundant return statements at the end of void functions in
> > frame.c, event_fifo_private.h and pci/hive_isp_css_common/host/.
>
> No need to list the files. Does this patch cover the entire driver?
> If not, why not?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
