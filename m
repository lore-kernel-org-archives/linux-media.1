Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353370;
	b=Q4a0Xqtp6Wl0Ce1lR3J7n70W7LSu7NVXHtRERrNmKUM9v1H1JtYtT9jQJDBNJ9DKZKKa
	 nKTbWkJqLuBmtQ4yizB4hHw4SW0ZJBde8x9fTiOUR4plGMecsZ6TB9kj8GouTxiMx/Kww
	 3s+NdY4FZ3bdPCL4BVB6XwMR+ox/9LuLcSORaO/a9c1FBtCY/j8nJarKoaAISlwLvs8bI
	 p8tfFQG0EtY8W5yYr2qx/YnmavNYOoi/mBGftPgULjOfq4POVBgSmrzz89nvEoBIbI6wu
	 kmUZmolKkGigs4Vmtqo2O13A+IwVfYWCkPLTNqSk1SJGbODb+LetxDI6lhsBNI2RxyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
	b=UCke9oVcGFjAgUQihDqoGtX0FPyuw/tcC+HS9vyhufm8z0fO9mSUM7LYqOJW+ZmndPTY
	 wrzko3n3V35Io1PaO7wdYgJGyR6D6075yVbwYav+y3bbVBu4syrU8rAMxBfM6ZyhzbNSH
	 q1Yh4R+bTUfz5thJd/sZHtZoisV16I8IHgj7mSm1t+bdAhivxth9Emdr1+JFa6sUvTLBM
	 JwwJSsPAdZtuTtN5iJdU6a2EOrHb2g3qdO+b/ITWA58/c+Bulr3hq/kbqhmOtqHxHKeio
	 928xQHjKqIYcaKT0SCtqp5jJBI5we8P5TRr8TBFQzIgMWB8leyHaKW4PQHS2opn9ZLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dnJxSi4S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EE2606A332
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 03:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EE2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dnJxSi4S
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55c7445cf85so89581cf.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 19:02:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796353369; cv=none;
        d=google.com; s=arc-20260327;
        b=YE/b1QhpSFGvcu73qmbhC3iXpT/a2OtGkcMBX8wduPrCYC32wWMCFqUfge41OvBKNt
         GUUkXzUG2krILmJ/J2bQrp8GqIQfd7S8e2kIALno7kG20xztTk+DzCxfbZNIqXRRCLqo
         GLkmMEHqx1SjmyZzlllMj5CTB/MHWpWdsgHUeOdWgtKsNwkC99iHbPZ+mPUWz4qJzzy/
         bBBh1lpvigxzRYJ146dXAsXHJlmDidhwMuV1xG5SQpF2cV3O1aK2J9whmM2ED/Ug1Niy
         J4OZHYy18vPKQ1zl4la3TgflLRFG3nnuwggafAshwPLvPSFzx103iueZgOLiAMNEhGYe
         rB/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
        fh=s9QU9DqArc68uKlQ1ymDWVnhE+xPTHf1dCk/45dsLt0=;
        b=FSE6GKUjxivVt8QaKtyY5mm1x3G/IJqbPtlbUq8TDMH5S+Pf3fJDKC6AIMYsOlTmzo
         R/aF7oFlPM5keo2hYaMiJm1sZlhWyxtZvZT01aargcLnM8nnh7G8rvjAH7dver/800Sp
         ZUw5D9/xfEBNDzHCNiaBoG8SMFsZbtAEXJmfH+xpXvM9dvfHVaaE01hCwQO7akqdbMo3
         Ks1GsKYtl0Jz/6Ty6jdM1VlR7IktmGi9xkRn2j2pz/H4IjT+ontWjt22vzj37mxYW3dr
         t1yWIXvw6vy4QGxwGmZFGv71eF6CgqL46kvkefRk8aYvNzwJPdHnxtI9YRBp13LbDFev
         AgKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796353369; x=1796958169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
        b=dnJxSi4Symxt0ThU2wA4LN30u1jpVAHccVtrqD085h4PBm4uCMfFdGsaM5BtZI4NBv
         My8Dq12B/+BCUnbCuh1yFLwLZwYFQQB3ebQIHLga/PvMtgKc26l5A1JxJu3JF/1IwH6B
         vDw45SzSASJHF5C2O+YUOdXMGHXyKJd725WlkvKZTvZm99YCh1YLWeEjatexkCDH4E8b
         F7MDsifjy9GthWtKnNfXz72h6vg2XlxCg+icn/rehp7We22MEWPxDVScBUMi6+TFjC/E
         JBd32rq94dcnpg3plkN9tmK2Cx+BBP9SWk9oaJ2HsytGpnWYseYpb+j9Xb4hE8lfJZRn
         4s7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796353369; x=1796958169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
        b=rO+R6Fzk9fxcSJ1v5xfc10ZWTIb4pO2Q2XKTect4qypKWJEU9h1iWlTDWGjh+WBJ+Q
         OpYDfxunU6J9Yy4aq5iQlG3F3ZyjCUDTuZ6/WJsA1/inTACYkrv8d8BVCpingPdSpPBQ
         ydewBYbBOXCTFkVAIbulWGNpeDqvL9PtWYD4RZ/sHePLa4BUPgxEJspfOi16AtQcC+C3
         QoVYlffWJmWqQKO95wtJ0u+EIoZJyJPQ4fFIIKlrr78/enghvh5Bs/Kzs5c6x9+3Nerw
         BMr/kcgF34sW06XmJ0z+7ijbc66XZ2PYz5YqJxZvkGXWqV0Rk85kzAxFpOKA+o2AcaQh
         A2OA==
X-Forwarded-Encrypted: i=1; AL+hErH4J+OFEcN1Jn14phurPbj8xS8EXvlUJCxj5w55jJwE28/3Wz04uHAk/8ld4e1QDwPilXT6uA4HcNZjeQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+UTEnPrGGJbcN3U0+SLf6lPoNz6Uk237hAcrF0AgXpufeD9/XV
	uAS/WihVuuCXlewgvX1qWLvcB6kEdie8OPWbLbUdy6SRu5XoEhUTTOintDk7T1SXTgsycDCxC6Z
	AjVPkNO51H2GHzEtuib7UXQ56PXqWPmtMRhQ0wj8W
X-Gm-Gg: AZFdTZeb0pBcBzJzak02ILIP3mhTbpNmu5xlcDNLHVtVUHFkkp4ywEvLo+URXdi9SE/
	MoMIOJDFSs/xWchPtslWmGjIUiUX+A0P+6rG33fY53TPDXYNywXIxrMXsvDX98ltCNPrLcu4bHh
	ophAlV//JnsOknUpoAOOd+eciZTgiWkX/GGs4qA9hdxN6XmFVaejYfLwaCd/U1vzxnh9Mg1pIgv
	wdUAeI3q9hhwbUcAotXt4cnebSe8Vtobvilfx6zOXBVUiBU9rjE8HuvoCjyyaYXcd7ngeD+kJjx
	WWbvBs3/aW5Utg+1yo/YhtHvvPQlgwNQlb0rTg1NXYelM36UbCaPgaZ6TU4kl3ouaQZianUKsyz
	hCwItUdBu91Z9GeZuSLMisbewLgWQky6W85uylsGdEKR1aAXWxS6NTyg3jQ==
X-Received: by 2002:a05:622a:4a89:b0:55e:36eb:dfb2 with SMTP id
 d75a77b69052e-55e36ebe3fcmr1814811cf.28.1796353368180; Thu, 03 Dec 2026
 19:02:48 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203171549.438355-1-irogers@google.com> <20261203171549.438355-2-irogers@google.com>
 <20261204015723.GA613470@killaraus.ideasonboard.com>
In-Reply-To: <20261204015723.GA613470@killaraus.ideasonboard.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 3 Dec 2026 19:02:37 -0800
X-Gm-Features: Aa3M54oFGve8r3yAjjGIjszp6svKH3Z-WIySIkwl5YoXxU7yk7v7V304mur9GhI
Message-ID: <CAP-5=fVxTLHUk-DTkWZUH9nz7x85AZLS8PcbdzDzUY-M99Fsxw@mail.gmail.com>
Subject: Re: [PATCH 1/5] media: amlogic: c3-isp: Set .owner = THIS_MODULE in v4l2_file_operations
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Nathan Chancellor <nathan@kernel.org>, 
	linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Keke Li <keke.li@amlogic.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:57=E2=80=AFPM Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Thu, Dec 03, 2026 at 09:15:43AM -0800, Ian Rogers wrote:
> > video_register_device() passes vdev->fops->owner to
> > __video_register_device(), which sets vdev->cdev->owner =3D owner so
> > chrdev_open() pins the V4L2 driver module while the device node is open=
.
> > When .owner is omitted in a const struct v4l2_file_operations,
> > vdev->cdev->owner is NULL and the driver module is not reference counte=
d
> > on open().
> >
> > Set .owner =3D THIS_MODULE in isp_cap_v4l2_fops, isp_params_v4l2_fops, =
and
> > isp_stats_v4l2_fops, found with Clang's require_explicit_initialization
> > attribute.
>
> This sounds like a game of whack-a-mole. A better solution would be to
> improve the API to make this error impossible in the first place. I'll
> send an RFC.

So the intent is to use __must_init an attribute that will cause
compilation with clang to fail if the given variable isn't initialized
when the struct is created. This should make the error impossible, but
before I can add the attribute I need to fix the places where
initialization is missing.

For context, I gave this presentation at LPC:
https://lpc.events/event/20/contributions/2392/
And the series adding the attribute is here, with the first user being
kobject::release:
https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.com/

Thanks,
Ian

>
> > Fixes: fb2e135208f3 ("media: platform: Add C3 ISP driver")
> > Signed-off-by: Ian Rogers <irogers@google.com>
> > ---
> >  drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c | 1 +
> >  drivers/media/platform/amlogic/c3/isp/c3-isp-params.c  | 1 +
> >  drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c   | 1 +
> >  3 files changed, 3 insertions(+)
> >
> > diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c b/d=
rivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> > index 11d85f5342f0..da0506548d34 100644
> > --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> > +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> > @@ -502,6 +502,7 @@ static const struct v4l2_file_operations isp_cap_v4=
l2_fops =3D {
> >       .poll =3D vb2_fop_poll,
> >       .unlocked_ioctl =3D video_ioctl2,
> >       .mmap =3D vb2_fop_mmap,
> > +     .owner =3D THIS_MODULE,
> >  };
> >
> >  static int c3_isp_cap_link_validate(struct media_link *link)
> > diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/dr=
ivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> > index ae0777a20bda..686f22c99d69 100644
> > --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> > +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> > @@ -764,6 +764,7 @@ static const struct v4l2_file_operations isp_params=
_v4l2_fops =3D {
> >       .poll =3D vb2_fop_poll,
> >       .unlocked_ioctl =3D video_ioctl2,
> >       .mmap =3D vb2_fop_mmap,
> > +     .owner =3D THIS_MODULE,
> >  };
> >
> >  static int c3_isp_params_vb2_queue_setup(struct vb2_queue *q,
> > diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c b/dri=
vers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> > index 8a5d7e1a30c9..888a4a6434e8 100644
> > --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> > +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> > @@ -140,6 +140,7 @@ static const struct v4l2_file_operations isp_stats_=
v4l2_fops =3D {
> >       .poll =3D vb2_fop_poll,
> >       .unlocked_ioctl =3D video_ioctl2,
> >       .mmap =3D vb2_fop_mmap,
> > +     .owner =3D THIS_MODULE,
> >  };
> >
> >  static int c3_isp_stats_vb2_queue_setup(struct vb2_queue *q,
>
> --
> Regards,
>
> Laurent Pinchart
