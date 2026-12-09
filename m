Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829974;
	b=PJWKvc2J5/OpWssjQ2VE4nBB7C7q79tt9mToWU9OJxTRQ1Tu4V7kdMF+xUqCeKBE2ku9
	 k88/hBjucLa4LCZFTw4drI+TsZl3anW3McDCS8uT3p/o16jrir8BYasmdN4jvnCXK+kBL
	 lNADlfJ1XBLAQEfPOF8Aj2iLGVFYAtv02PAQToaINDjtFjWCLLmoY5qSxKg4cqEL3wM1M
	 suOwoymnAUKlx69nDoacpp50VogqmEj8eYep5Q/Mr1ymL2W20OdBhw96HcovYLZTC1vcc
	 SKZysR0JBXdBhZsQ5V1yr3+WRejDbgh3TEg5NkRF2A26mI3vO6QQFdOzdsSbegyTHYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NSFGefCV3Dkb4COQ7SRzdGzjdOcYxALMM3yCcfLa0ms=;
	b=lUftDcl2JSGLpLiQw/roon6VUQQsX/3FbB239RsMojN4ZTgEks71Tiv/MveYFYhCpDu5
	 GR1ztDXd1bOIKZPdPBXZTUeEH29MhxwTApAyCpxubzca4JGulOaSUckci5+6zMJ+KIeIN
	 Ruk4xmZkqjwqFPv1Lk7yKxs/DO+x3Ucl1VfYE0HkVVzN99h3s//7ItWTi/4wuu1DiJgLU
	 0/0Fnsqc/FoLXHJxOwHBL2N5WW9wEC50PVwV4gSuK3Q1JUOIawhMGdvFX/yUm74pviR0H
	 ru5H3xLSv3ocAwexp68kL1dGEOpC2oIZIe7A9WGcHpAKH5lA5e5bk8/1Q2bCFTpaVSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aRh4j+pp;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8475D606A32D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 15:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8475D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aRh4j+pp
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso1075232a12.3
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 07:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796829972; x=1797434772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NSFGefCV3Dkb4COQ7SRzdGzjdOcYxALMM3yCcfLa0ms=;
        b=aRh4j+ppMK4YkBJ6qrYMBtNjI85ajdF4wKpkH4MmyJjb8TXZf2sv/S/atHYVvaJMCG
         88TnmWJOWXzrLwhSyOQCHvD3dhrMnUMNlqsuatahmaErflW6XONN2IObCDyT22sOPo9c
         EMJ4RrjvgCmGzZJqK2yyfLNTNLlH9I8tSkwAk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829972; x=1797434772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSFGefCV3Dkb4COQ7SRzdGzjdOcYxALMM3yCcfLa0ms=;
        b=1G6dG5rPZDsbMXq34lnqmRsncEHyCTRwEV1Fn8jWQdTi+qyoXnF6hwwKnF+gv2J2uQ
         cgWTjDmmG7y2aJvQDxCr729UgbRkbrb/zXiS2+b18MfrD8Ty96dZjcw7p64U6+7QQ1wy
         SGtdS/PtaLylZTx0mDVT98Cl9bP/TpPPDNri1P271t/onwJaMjJq23ysICQQKH1C3yv6
         NLgY3k5VbKYQSfo9SWCsPeowy+md5WmvDQuFcT9tqYmwuZ+ZbZdRkKQpCGMPnzdUdBgf
         A24NXUhzyiVVkX2NsaSFjZaEbWq4lAaaoVZivuaJaz7UoSVRpOg3ckNOLAMSNtiRupCP
         4aQA==
X-Forwarded-Encrypted: i=1; AL+hErEyKbUk4WznHm+xcQ4IZgMjzdnJPQg7IGbTYhP6biqCtLXYhUyxaGfpzaW1w6hOZAr/F6uqbI19+WHUKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2mc6VBATY7kJu0oy0f4sNJlo02pJBSuEaGY4vXZQvmAMMCJcd
	kY8UbJfeF2P7tehoN61uPInv38OiI6iP3XYj+OW3cqUEqbmwoASIDPW21aSIRlBDx2a07lysoAD
	EWy4m+w==
X-Gm-Gg: AZFdTZeNCyI/Qx5JF39kfqrO38x1dBaLJKfIwvOOfvUKYzRwzy+wP+cdYAYM8mI8NG7
	vByzMzONhG1GV3U0AlnuQ444ieubVMLCsHA2xyWSIS/yJpZOfMaIXNXtm7aYXJ1kDJEcDXIVJEu
	SH67PtOgyo+N3BqeowY/fmxnrX8n3ZKh4Tl+iQVUfYws9PpKOCXuY6Dyc4a2nHVF8YoYZUmWfxt
	j5HHI13BBmkfDWA0KyM6oOm3RP5/+cxYE9Mm7KvCc6TA43CSnWWEXxFwZgibua8W6tjunoH3Enm
	uUpt1oSCUgNaqhfQgnx9GapjxtYhQ19MIBgKAp+gDl0H/VcsQVeKPVAMgN8SBtYfyG/RLtyhwbx
	5F/2Cq2YHqWMZIFBjLzo76DFNIdg13WC+9UUlUkn0Qeoa0ZBBUacJbAa4gpuQmz4gy8goIBp5nc
	AP7aAHBQSRhNwpMM9D4UJcH5eAKcFyM/DkNkDAOJMOVCl1pjuJws6ot0Lmm8q6kKx2BzPxm+fut
	GbwMkgSg+BmmPKLlPbgesyz3MqHuN66clHCQZU0UNZTz3x47S37rkXsYgEpHoE0iz468xTBbvmG
	Dgn2DQzppd0KPWYgBFzDWsGE76bkN75Q2+mL1RzvmziKV5SzeKg72rSDGer9Pibg
X-Received: by 2002:a05:6402:2794:b0:6b6:ef7f:600d with SMTP id 4fb4d7f45d1cf-6be65f9e57amr2023154a12.21.1796829971807;
        Wed, 09 Dec 2026 07:26:11 -0800 (PST)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com. [209.85.208.43])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be666408e2sm781759a12.15.2026.12.09.07.26.10
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:26:10 -0800 (PST)
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so10489a12.1
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 07:26:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEuYw1FGlYI7gd4nQ+swrxKAkWe5mOfhlM+cqW0ICOjyJzUSe4MZSx5JTKrZBodOR4h5x1/sXuFxie+gQ==@vger.kernel.org
X-Received: by 2002:a05:6402:a545:10b0:6bc:c257:ea5d with SMTP id
 4fb4d7f45d1cf-6beed171622mr46205a12.26.1796829969728; Wed, 09 Dec 2026
 07:26:09 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261208051059eucas1p12ed2027e89d98fe69bea42582a902ef3@eucas1p1.samsung.com>
 <20261208051046.18219-1-yigejiang86@gmail.com> <9cb71f10-d7bf-4a12-8258-07990273d3a4@samsung.com>
In-Reply-To: <9cb71f10-d7bf-4a12-8258-07990273d3a4@samsung.com>
From: Tomasz Figa <tfiga@chromium.org>
Date: Thu, 10 Dec 2026 00:25:52 +0900
X-Gmail-Original-Message-ID: <CAAFQd5D-4Qu2m05k99hNuKVuuqPgWjZnf8iWsZByUKYu_H+rtQ@mail.gmail.com>
X-Gm-Features: Aa3M54pQN9-ccjtB40Bqtbnt3fWaJu8TJ1DCrcaNUZpg7iTaYVCvMIyIo6xgkKM
Message-ID: <CAAFQd5D-4Qu2m05k99hNuKVuuqPgWjZnf8iWsZByUKYu_H+rtQ@mail.gmail.com>
Subject: Re: [PATCH] media: videobuf2-core: fix dma-buf leak on
 __prepare_dmabuf() failure
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Yige Jiang <yigejiang86@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, Xuanzhe Yu <xuanzheyu6@gmail.com>, stable@vger.kernel.org, 
	Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:39=E2=80=AFPM Marek Szyprowski
<m.szyprowski@samsung.com> wrote:
>
> On 08.12.2026 06:10, Yige Jiang wrote:
> > __prepare_dmabuf() takes a reference on the dma-buf of each plane with
> > dma_buf_get() and keeps it in the local planes[] array until the plane
> > is attached and stored in vb->planes[].
> >
> > Commit 95af7c00f35b ("media: videobuf2-core: release all planes first i=
n
> > __prepare_dmabuf()") made a failure of attach_dmabuf or map_dmabuf jump
> > to err_put_vb2_buf, which only releases the planes already stored in
> > vb->planes[]. The references still held in planes[] (for the plane whos=
e
> > attach failed and the planes after it, or for the planes after the one
> > whose map failed) are never dropped, so those dma-bufs, and the memory
> > behind them, can no longer be freed.
> >
> > attach_dmabuf can fail for arguments under userspace control, so a
> > process with access to a video device can repeat this at will.
> >
> > Clear the local pointer once a plane's reference has been handed over t=
o
> > vb->planes[] (including the dbuf_duplicated case, where only the
> > attachment is shared), and go through err_put_planes on these failures,
> > so that the remaining references are dropped before the acquired planes
> > are released.
> >
> > This was found by an LLM-assisted static analysis tool under
> > development. A reproducer using the vim2m test driver under QEMU, with
> > no kernel change, confirmed that each failed VIDIOC_QBUF left a dma-buf
> > alive after all file descriptors were closed, and that none is left wit=
h
> > this patch.
> >
> > Fixes: 95af7c00f35b ("media: videobuf2-core: release all planes first i=
n __prepare_dmabuf()")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>
> Reviewed-by: Marek Szyprowski <m.szyprowski@samsung.com>
>

Isn't this the same as the "media: videobuf2: Fix dma_buf reference
leak on __prepare_dmabuf() error path" that is supposed to be already
queued for fixes (together with my other fix)?

>
> > ---
> >
> > Notes:
> >     How this was made: the bug was found by an LLM-assisted static anal=
ysis
> >     tool under development; the patch and changelog were drafted with a=
n AI
> >     coding assistant, and I have reviewed and tested them.
> >
> >     A reproducer is available and will be sent to the maintainers
> >     privately, per Documentation/process/security-bugs.rst; it is not
> >     posted here.
> >
> >     Testing (arm64, QEMU virt, v7.4-rc6 292ac9b693fa, vim2m, 256 failin=
g
> >     VIDIOC_QBUF calls from an unprivileged process):
> >       without this patch: 256 dma-bufs still alive after every fd is
> >         closed, VmallocUsed +153616 kB
> >       with this patch: no dma-buf left, VmallocUsed +16 kB
> >       control run (same buffers exported and freed, no failing QBUF): n=
o
> >         dma-buf left on either kernel
> >     W=3D1 build of videobuf2-core.c: no new warnings.
> >
> >  drivers/media/common/videobuf2/videobuf2-core.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/=
media/common/videobuf2/videobuf2-core.c
> > index 66d5cf1e1aea..40a23b70f090 100644
> > --- a/drivers/media/common/videobuf2/videobuf2-core.c
> > +++ b/drivers/media/common/videobuf2/videobuf2-core.c
> > @@ -1487,6 +1487,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb=
)
> >                                       vb->planes[plane].dbuf_duplicated=
 =3D true;
> >                                       vb->planes[plane].dbuf =3D vb->pl=
anes[i].dbuf;
> >                                       vb->planes[plane].mem_priv =3D vb=
->planes[i].mem_priv;
> > +                                     planes[plane].dbuf =3D NULL;
> >                                       break;
> >                               }
> >                       }
> > @@ -1503,11 +1504,12 @@ static int __prepare_dmabuf(struct vb2_buffer *=
vb)
> >                       if (IS_ERR(mem_priv)) {
> >                               dprintk(q, 1, "failed to attach dmabuf\n"=
);
> >                               ret =3D PTR_ERR(mem_priv);
> > -                             goto err_put_vb2_buf;
> > +                             goto err_put_planes;
> >                       }
> >
> >                       vb->planes[plane].dbuf =3D planes[plane].dbuf;
> >                       vb->planes[plane].mem_priv =3D mem_priv;
> > +                     planes[plane].dbuf =3D NULL;
> >
> >                       /*
> >                        * This pins the buffer(s) with dma_buf_map_attac=
hment()). It's done
> > @@ -1518,7 +1520,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb=
)
> >                       if (ret) {
> >                               dprintk(q, 1, "failed to map dmabuf for p=
lane %d\n",
> >                                       plane);
> > -                             goto err_put_vb2_buf;
> > +                             goto err_put_planes;
> >                       }
> >                       vb->planes[plane].dbuf_mapped =3D 1;
> >               }
> >
> > base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
>
> Best regards
> --
> Marek Szyprowski, PhD
> Samsung R&D Institute Poland
>
