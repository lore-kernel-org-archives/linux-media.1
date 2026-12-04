Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796357835;
	b=WQjoazxke1nQ7F3sP4iDusdL0dssbw1Wc/qljYDe6qlLgloXAVEwBNmgVwhk5RE7nbv0
	 10gHnXqOmaI/f29GKELmeMr5AN3ENPSLUrRBjPXSLTPCkRCBdPqJmDnI2ImWgcu4tkpY2
	 oJ5htHeEFth5ERUOzKBXl+p7V0L0KZY9RtKEgFXJPSfDOfVgyc7B0QrO/VBbY2njyOlqH
	 PhKBH2RDILylk3hByVT52tqPXjQk5t5AiJl4T4NoBL+UZ5EbemIA/GJIejDmn86cyRY5j
	 3VtdQkHD2NrCh4F9BOw5thshIQBi3DzGzmKuTwk3TKqTkk2jcC5Xs1N6+X6CgHXobDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=QelHhJrN64xJZcoGDwo++g3QDH5dyzIbPv1SA88COms=;
	b=VnFLJMlNvLLLDqcFNp8MPn2qWYoVBaH1RGeWbq2P5Q0NGhKAvAkIsRbOW+APgRssg4tP
	 GMjz6MOeT9tiD9u1dD6nWPnq7gBR/OHAjRODSNrop1sNK3fUWzJFmgF7wC/t2Ic2II6yJ
	 RDmGAcp7i0LYspBJoa7JSjo3l8ZAcx3MwXYu/d0FX8NjjtTmfrdgU0Lv4/bnfcsgZ2w/l
	 BEtKDxa7cP7CPwx2UxaR4q9pxyqLCpivhpW2EmGkIslDnVhWyfuFEksXKkt4z6Eb98KsD
	 9nA0+X0Ja/Mpx+5KRbKalJCZV0W/vlUDl6OZrGzg3q1mjS+CFAryMZxY2prEK1xMIeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dWvWMLqC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4EA606A68D
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 04:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4EA606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dWvWMLqC
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55df91cf1e0so149481cf.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 20:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796357832; cv=none;
        d=google.com; s=arc-20260327;
        b=eOGirdkO625YHqqUZP2eCBKBSkZMIxwK2A2jYHmkGpPex2w0UdzxOhaSFt64cC6++D
         XHJswVj6bxEy5oUraxkKFMJ1nGDlsnFivvVgWWXHJH/c+uqYRDVasbex6Sg+hZJ5LqbV
         cEAysCjknde3l8Wvu0taz+Fk+VyyzTqviZFEkbYFWLGOmkphcDI2ZLU/Z+ryPGMaGF+u
         l0COrf5mmcQBD5rmK4wz3o5Z7XIsPoairg0QQ3WhYn44/OhpMp028Zj1cgjou8OTsUWG
         cAkwfObR2FxTk3OFy9EwD87rXG8xhbc07Qi7gzPjQZNpLwUoUq1S6tiju/GkXfraiuae
         kGTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QelHhJrN64xJZcoGDwo++g3QDH5dyzIbPv1SA88COms=;
        fh=LjjcKrTU9+ePBll2Ki5+PwBiWZvtRrNcA5wIQPNxXN8=;
        b=r466YaxaArp6QAakYVeWVQH7hq9ttcF1hbiynxjSeU6acVMXB2FXoNBo9YNF4ERn8n
         dEWHl2eWVYlPMjkiC0JPdpmh9eqX3uiYzZSJdRq53PUFOcltjQumiflyHEaYtntC5tyE
         TFE1VsCqdi5FILVs4IxOa2toH/xJiqYytzLsgB9qxQ8I0w5Nqth9BqLG7poutpsRmsdr
         Zh4LyIYvi5aOuwV/rvQHi1oAxmPSVcwCE+E/Dg3SvanLkaqEpbg/kJoCZJHpjM/lLsFl
         2+cDZm0ssmjvQpwx2G8uBLoudix88Xt+4YbFP1sa7oJrqj89PWwynUdXwKTRImF0Bmug
         4neQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796357832; x=1796962632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QelHhJrN64xJZcoGDwo++g3QDH5dyzIbPv1SA88COms=;
        b=dWvWMLqCrKYruEBaq57SsdH9uE3OQ3uk4F/pcCtsSqAwgGcJ7tdsMFbN9fItSSRY3m
         SrRneVCUR38+ulqG8WimQNt4lm4tuYb5C7uHcFbvsdl0HjmRnH07Vbx5/2wwtt3ECGvu
         EthVsn4qqt7HtIwdNnIQpdhwLiaOCFM5yOQUG6+bO2ER2oMwcUmc6t2A2yzOmR3C0IwN
         VGFybrS8+XwLurLC+4FCoSAaX91hALDm2B/1j1DhIncMQ+jgx97If3adT2divUim+bi3
         E98zvDrtb2p50ZDRVgOPg7ERwt3q/pAdm+08O85eU79EogN7HMTjGWsWFUlJPrSj0QLG
         y0iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357832; x=1796962632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QelHhJrN64xJZcoGDwo++g3QDH5dyzIbPv1SA88COms=;
        b=cKD9rBfQFcPPpbzlJPSxdnb2vWVU2awm4XPhD3SU2dX7ZuHgQSAi0+xXS54nW0HtCk
         ljdXeK7kAOD+1AMQ3NeRDJdXgOiydbXyCmTpJTczpj+0uKC/yJx0v+Zxfv1gbt42JSBt
         1VeKj2XWVpMV/vRBuUL77UZIYahHwP+12u+0RQMvJqAmUHGLvsw73JqJ8K1fdl2gf0Z6
         sEUBpMHFcYzj9RefjIxVV3f51WO2pkhqpYtowNVu+3ufCMDt09BapkEaJzEY9pfIU3HW
         +RAEN9o5gWexJj5/MBhHPY7Lrsz8Ran5Um0spUjOJ6iwKN5aWX06vMKPvm57Kxsy7EdZ
         jz4A==
X-Gm-Message-State: APuU4Z+KHpHfW/EygF0PUe5eRi+5e43hRp5Bra0EAoOTiXRcpOMcOPWa
	bdcoq5crsPcP1p8mp/ATpihNfDZcmFkZ+5gHPMuVcKTVuypeBizz96vwL0S9j/0d1v+GWG4Lth1
	u/RuokxHe0bAOrxp7jQOw47elNIPjSjd3iLme18Lv8LmUOdopOEqctz3dnSA=
X-Gm-Gg: AZFdTZeUScORvaOxXrku9g+7Hwwe69ABJMgC6/j3TwW1xYdNsYgOkTpvlznSDk3QQpy
	OLz67JGIsuwcZWRxXetaheR2HQ7A+YMYobNogvyPDpH/nYHylCl6cQubuzVP9p7Vxc7okCJG34N
	Ksy8+xkarQYU5+Y2kgz4NCstW1HiVjT0GROjALfIJWBhdfLEh8IBzNn508vu+qfCPpuZps23NKL
	4xV/rMXgOv4xMYCvd87JPXbQ9WetCY3GSsXKU46CWgWt1YG8GkBVlULoFIgotFjg/YfxhV1pc0e
	DXnlZKFm4XIXnPhc2+hwuAUJRbquytF7P28btu9Y4EJ9dIjwzCTnCly2BA4PMHShN7MaYpg/2rH
	rnF22qEDLa8sTAtN307ot4DnFNgus95vEXKyJ
X-Received: by 2002:a05:622a:4d92:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e33dea74bmr2193251cf.5.1796357831589; Thu, 03 Dec 2026
 20:17:11 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204021830.639597-1-laurent.pinchart@ideasonboard.com>
In-Reply-To: <20261204021830.639597-1-laurent.pinchart@ideasonboard.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 3 Dec 2026 20:17:00 -0800
X-Gm-Features: Aa3M54ok8c2w_JS-vBJSWFtzZxRCD0ctX9GA37RVc9NlL2_E90ecsQIQbRTF2GA
Message-ID: <CAP-5=fVZz0Cdb-_AyhPtLzTX-XNPtROcZ+5E0v3OM230unjE3g@mail.gmail.com>
Subject: Re: [PATCH] [RFC] media: Drop v4l2_file_operations owner field
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-media@vger.kernel.org, Hans Verkuil <hans@jjverkuil.nl>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@iki.fi>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:18=E2=80=AFPM Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> The owner field of the v4l2_file_operations structure is used only by
> the video_register_device() and video_register_device_no_warn() wrappers
> to pass the owning module to the __video_register_device() function. It
> has to be set by drivers to THIS_MODULE, in order to properly refcount
> modules an open() and release() time.
>
> The V4L2 core silently accepts a NULL owner, making this very
> error-prone. Multiple driver forgot to set the owner field, resulting in
> refcounting issues that have been unnoticed for years.
>
> We could fix those individual drivers, but the problem would be likely
> to occur again in the future. Fix it by making the error impossible
> instead: remove the owner field, and pass THIS_MODULE to
> __video_register_device() from the wrapper functions.
>
> The changes to drivers was generated with the following Coccinelle
> semantic patch:
>
> @@
> identifier fops;
> @@
> struct v4l2_file_operations fops =3D {
>         ...,
> -       .owner =3D THIS_MODULE,
>         ...
> };
>
> The only other change in this commit is the removal of the owner field
> and the changes to the wrapper functions in include/media/v4l2-dev.h.
>
> Reported-by: Ian Rogers <irogers@google.com>
> Signed-off-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>

Hi Laurent,

Sorry =E2=80=94 I replied to your earlier message before seeing this RFC!

Removing v4l2_file_operations::owner altogether and passing
THIS_MODULE directly from video_register_device() is even cleaner than
annotating .owner with __must_init, since it eliminates the bug class
at the API level (and works for GCC too).

Two quick things I spotted while checking the tree:

1. drivers/media/radio/tea575x.c:532 (tea->fops.owner =3D owner;) and
drivers/media/radio/radio-tea5777.c:556 (tea->fops.owner =3D owner;)
weren't caught by the Coccinelle rule because they assign .owner at
runtime from the caller's struct module *owner. Since both are helper
modules registering on behalf of a parent driver, they'll need
__video_register_device(..., 1, owner) directly instead of
video_register_device() (which also lets them drop copying
tea575x_fops into mutable tea->fops).
2. For my 5-patch series: patches 1=E2=80=934 may still be useful for stabl=
e
backports (since this tree-wide refactor won't backport), and patch 5
(media: sunxi: a83t-mipi-csi2) fixes struct phy_ops::owner rather than
v4l2_file_operations, so it's independent of this RFC.

Thanks for putting this together!
Ian
