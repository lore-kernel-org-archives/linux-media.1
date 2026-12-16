Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416759;
	b=DPdrKwGG3WwgZoER2DtfgVNbCbUl3A8k1K0Pih8XY7ZeD4eTcr9z6rKlPb6L7kE1Om74
	 2FbCp3h3qac3qEYuK8ZcJCEBH0PCJhyIEAf+jDrPQ1c4QVKvgCW4WO1WclIACwKbjJ3au
	 omJ0A30HURN3E4wGzkiGJ0QM5L5r+Jy8C3cXbe9mU5+TM2k58XRIy2Rp+GWhC0TBaMKkd
	 uwRfFl2NKuNoLpNMKmGZmMJzKPkK57pGGVhaMCS3i6+rqFERW5m/KS0AR/4hZoQWXFSZr
	 cQWgPNxBWkb+0rDyI13QPNLZl7dfXYx/ZFC0r9LKSU+0MxiQMQnPUt/bxfGODFNlTZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RR6vuUGDSzT2YkKtndrwnaHuWHnWza8e4fID3SpsNkw=;
	b=WTLBZemjTytxf7xlJVCJgfL0IYiwUeF25xOrwFHYm2HekqWHN+idSe02S20GcgYK+Qw6
	 OfoQTa3RhiG1PomoJVMS+flEi9q5ja0O8sSlDutaKVA6X5d7jRTuorZQJAyQWsOnXJ9WN
	 CxUVagYEbgssPLo5k9uehOyXKYzRon6Wlj7RGx6VyIWzVtsgZWQV/mk1U8W93r2VOACPx
	 A3olj+MMsI9TELlYvOEZL1TMdqOn447wqevrPok5iD7Fs1xW67inZjw5MP0O2P5x6DP+f
	 GMK2BATtombDHw3/cdFUhMHdaBNelicnSyOl1QcnJronEluBqSkkzNdZwpDYIhNPLCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1chl0mE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B392606A6B9
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 10:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B392606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1chl0mE
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4234056eec.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 02:25:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797416758; cv=none;
        d=google.com; s=arc-20260327;
        b=Rt8tUZFOi1ajuEfRQRl6UqM7QLWnKTs12muw2XdExk56yjctFs2B0RZoP7YmQYGZSc
         0O+AIvhx8k1byS+VQsj147MfI3rfpKLFlmGExpN6EmJVwGRvZIVZSps/HO7PRZT7WcEl
         LzND6b/Ztr2ojNJlNpMSL5gUZ0caEbtO2CYCMXLSGBugKzFK9YwrxC9Q/AXElX0YGAkU
         ORPVAkimoDL7SebdbQUiBmQ0GcNVazmYAdsUU4YhG2yTMU0s8910/vglPijVKBUttwZ+
         j9/ejC7KV5X68ZuzLoLBVExrU6IJYJz1ma4JxwHYT4ZpMpOSltFo0jy2y1zEs0XvWepC
         rhUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RR6vuUGDSzT2YkKtndrwnaHuWHnWza8e4fID3SpsNkw=;
        fh=fq/72fUVRlcFUmdbeB1CM8IkZpXXF/aUsrmjcNz0aEs=;
        b=T4X2aUSP9h3jJQ1WIAdf6ry07l97ApAELAzF1TbRwAL04iH8/mJOkw329F9c4Hlt/z
         1ivP9KD98SXvGMYwP8I8Y+bhpSe4NttfR3XjyyBrTqglZ4jm9lYpVKkBDv8NX8Un3+4V
         cBpyMG2pHEud79A8p8BAJal4/w1Z5kC4XDNZB2f8JD2sT506dqEm4qBhRnSOO1veP8sj
         6GTCGtESOjvRmHo+Ex2MOt0I+dI61qNfrYidJuY3TuyHzBMNyp+ISMZnAfIo4jbl3UQO
         AU+usz4Oy3EYSwM3OF4YROWo/WwDqrC10Ik/Svlkcu8XH7ssY+traL1AlDz6SVUp4eWX
         Q04A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416758; x=1798021558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RR6vuUGDSzT2YkKtndrwnaHuWHnWza8e4fID3SpsNkw=;
        b=u1chl0mEMf68j+bGeKF9qVZT8Pz3zKfS7GToPE608MWI/v+fHHoB+KIlMUAzZXiwvm
         XBRJMYApqgAfz0z5IptXN/uXRRqSmcbbEL1gnodGTEvZFpge77i8kz7c9avhIwUKuQGS
         wKn0zNPaEVjFbwMOKu1XX8ugoFd7q1w0G6cuADrc83YdkXken7oBBQXPn2fhNvT3r0BL
         V8CO3UAVv5keRKu+JgLT7K2fnTF7QVqFgp770BUXFfgFlOeCoSbKYkVEqlYGmbEczs7j
         MqIA/Cy8h+NYlagHKRZish9WZQvV688LgYbo/NejtFO3LLxn6Q03qPzpzh4swqgkBpIM
         5E5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416758; x=1798021558;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RR6vuUGDSzT2YkKtndrwnaHuWHnWza8e4fID3SpsNkw=;
        b=DJy0XDB+kMbeT5t4nWZj/7+SP7sKKkn977lvIqa6z+uufjATeqCpj7ZTltt9L+9Z8n
         tDYHl5H3p0mUPwwM3xBjSNJaTCq0/ZKp072/9GxX53aVq1EFBzRtIgjRQ/LSeqvQjvI/
         SauAP6KwnylNXq0f2740boiWa2/9CnkbxLptEyV5rSxUvgRZwAPe0VH4dpFkyuD6b5R8
         rbp0OoxvxMN+s//fmIgdLTXK2becf0Dz3D+SM5uAVFLulRC6shhmd4Zfvd7ZDFujB+Fa
         4GuHA83twgUxZ2ibLMnhnXcycQeklPfr/rtCFyXUV12/dJwp4UsPuXJaxLaqA3UL0t85
         5ahA==
X-Gm-Message-State: AB4q+uEetlCF+czzuhLJ9vrJirgxdWO3II9fGmmdZfpAlx3A9tRPQMgL
	VNhEvzrXQj1/NhkOpRh5a0/aoLe0jKAKoQFFC3QKhyA5b2D6N0AZ+i+VPueaWbLoQnOd76znmTy
	zWbPGyZgDP3xHhG0qn2SLVCBCt8BEJ4K6QSs8
X-Gm-Gg: AZFdTZeXARq+zewE+PM1OOIl/4l2JP+h7VmYnXPe/gx6BJ2VLsyWH+5Xvg0bumwvfu8
	+YJplFcKV5bCgeX/8mchfwLx/utQb0H1iAcRKhxV6uYpvqhN4sr70YzDxPkxm81+TvR+XaNSxE4
	DrcW2Qcgbdzr9Seya7ZzTnm65svYYcHJRSdJ2siyWmxV4JZgxuIYfu+AguP/YTumKF3rXJrriwC
	tbbKm/u0G449raAnriUtq6Ly6Ltm+43H4lQRT24ymMf4v3lcRHD494n5yeZMDPQMDZbhG64C867
	FvxUHrV53nnhzqTxMo6bik9gW3C9BkXZVPNj5ubPza+fxb2G0m4A9HvPuUs6CzDmo++4MWgy1ze
	hTschHCIHyo2CXlXvJnaRsKphfrmKT0A0CN2zJVIjOhmz+FSmuiwOUvlpc4nhhhhEQLzy+qIJYi
	V4D404AOKlUGN9sOr2yRTPiYSeOCi0e3UQRxMq2BXZeqx+c4evNjWYdOLdAhdwEPfzfVQL4S7x
X-Received: by 2002:a05:693c:69c3:b0:386:da66:671f with SMTP id
 5a478bee46e88-38a577f2cd5mr1687452eec.28.1797416758032; Wed, 16 Dec 2026
 02:25:58 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261006153619.304520-1-clamor95@gmail.com> <20261006153619.304520-2-clamor95@gmail.com>
 <20261120213147.GA2510168@killaraus.ideasonboard.com> <CAPVz0n3-+m6ke=RmjWtTtDChBi6n695ndYsyQ7XN4WwNQtQUtw@mail.gmail.com>
In-Reply-To: <CAPVz0n3-+m6ke=RmjWtTtDChBi6n695ndYsyQ7XN4WwNQtQUtw@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 16 Dec 2026 12:25:46 +0200
X-Gm-Features: Aa3M54oaC1cqRFcewmq7nu7-oQjMAm0ugN9Xu2LIf66IA2eBMRZVsJexQtZyoYo
Message-ID: <CAPVz0n3OaCKzgkARyE8GnC5eMCu4BohWhsePhFKQc2LX9JWwJQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/1] media: i2c: mt9m114: Add get_fwnode_pad operation
 for IFP
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D0=B1, 21 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 08:0=
1 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D0=BF=D1=82, 20 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 23=
:31 Laurent Pinchart
> <laurent.pinchart@ideasonboard.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > On Tue, Oct 06, 2026 at 06:36:19PM +0300, Svyatoslav Ryhel wrote:
> > > Currently, the driver's binding exposes only one endpoint, which maps=
 to
> > > the IFP subdevice's SOURCE pad. This configuration causes failures fo=
r
> > > many devices using this camera because both the DT binding and the
> > > one-to-one pad mapping logic map the endpoint to the wrong pad. Fix t=
his
> > > by implementing the get_fwnode_pad operation for the IFP, which corre=
ctly
> > > matches the endpoint to the corresponding IFP pad.
> >
> > The discussion in the review of v1 died out after my last reply. Let's
> > continue it there.
> >
> > https://lore.kernel.org/linux-media/20260721103845.GJ50424@killaraus.id=
easonboard.com/
> >
>
> Yes, sure. Mt9m114 has only one fw endpoint which co-responds to pad 0
> of IFP, pad 0 of IFP is sink. Implementing get_fwnode_pad() allows to
> map endpoint to source pad (pad 1), the sink pad is linked to PA
> internally.
>
> > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > ---
> > >  drivers/media/i2c/mt9m114.c | 39 +++++++++++++++++++++++++++--------=
--
> > >  1 file changed, 29 insertions(+), 10 deletions(-)
> > >
> > > diff --git a/drivers/media/i2c/mt9m114.c b/drivers/media/i2c/mt9m114.=
c
> > > index c6c950d5c8f3d..583cf47aa652e 100644
> > > --- a/drivers/media/i2c/mt9m114.c
> > > +++ b/drivers/media/i2c/mt9m114.c
> > > @@ -9,6 +9,7 @@
> > >   * itself based on work from Andrew Chew <achew@nvidia.com>.
> > >   */
> > >
> > > +#include <linux/cleanup.h>
> > >  #include <linux/clk.h>
> > >  #include <linux/delay.h>
> > >  #include <linux/errno.h>
> > > @@ -1019,14 +1020,6 @@ static int mt9m114_stop_streaming(struct mt9m1=
14 *sensor)
> > >       return ret;
> > >  }
> > >
> > > -/* -----------------------------------------------------------------=
------------
> > > - * Common Subdev Operations
> > > - */
> > > -
> > > -static const struct media_entity_operations mt9m114_entity_ops =3D {
> > > -     .link_validate =3D v4l2_subdev_link_validate,
> > > -};
> > > -
> > >  /* -----------------------------------------------------------------=
------------
> > >   * Pixel Array Control Operations
> > >   */
> > > @@ -1383,6 +1376,10 @@ static const struct v4l2_subdev_internal_ops m=
t9m114_pa_internal_ops =3D {
> > >       .init_state =3D mt9m114_pa_init_state,
> > >  };
> > >
> > > +static const struct media_entity_operations mt9m114_pa_entity_ops =
=3D {
> > > +     .link_validate =3D v4l2_subdev_link_validate,
> > > +};
> > > +
> > >  static int mt9m114_pa_init(struct mt9m114 *sensor)
> > >  {
> > >       struct v4l2_ctrl_handler *hdl =3D &sensor->pa.hdl;
> > > @@ -1405,7 +1402,7 @@ static int mt9m114_pa_init(struct mt9m114 *sens=
or)
> > >
> > >       /* Initialize the media entity. */
> > >       sd->entity.function =3D MEDIA_ENT_F_CAM_SENSOR;
> > > -     sd->entity.ops =3D &mt9m114_entity_ops;
> > > +     sd->entity.ops =3D &mt9m114_pa_entity_ops;
> > >       pads[0].flags =3D MEDIA_PAD_FL_SOURCE;
> > >       ret =3D media_entity_pads_init(&sd->entity, 1, pads);
> > >       if (ret < 0)
> > > @@ -2097,6 +2094,23 @@ static int mt9m114_ifp_registered(struct v4l2_=
subdev *sd)
> > >       return 0;
> > >  }
> > >
> > > +/*
> > > + * The IFP has only one fwnode endpoint, which corresponds to the pa=
d
> > > + * linked to the PA (PA SINK), while it should be the SOURCE for the
> > > + * next media device in the pipe.
> > > + */
> > > +static int mt9m114_ifp_get_fwnode_pad(struct media_entity *entity,
> > > +                                   struct fwnode_endpoint *endpoint)
> > > +{
> > > +     struct v4l2_subdev *sd =3D media_entity_to_v4l2_subdev(entity);
> > > +     struct mt9m114 *sensor =3D ifp_to_mt9m114(sd);
> > > +     struct fwnode_handle *fwnode =3D dev_fwnode(&sensor->client->de=
v);
> > > +     struct fwnode_handle *ifp_ep __free(fwnode_handle) =3D
> > > +             fwnode_graph_get_next_endpoint(fwnode, NULL);
> > > +
> > > +     return endpoint->local_fwnode =3D=3D ifp_ep ? 1 : -ENXIO;
> > > +}
> > > +
> > >  static const struct v4l2_subdev_video_ops mt9m114_ifp_video_ops =3D =
{
> > >       .s_stream =3D mt9m114_ifp_s_stream,
> > >  };
> > > @@ -2124,6 +2138,11 @@ static const struct v4l2_subdev_internal_ops m=
t9m114_ifp_internal_ops =3D {
> > >       .unregistered =3D mt9m114_ifp_unregistered,
> > >  };
> > >
> > > +static const struct media_entity_operations mt9m114_ifp_entity_ops =
=3D {
> > > +     .link_validate =3D v4l2_subdev_link_validate,
> > > +     .get_fwnode_pad =3D mt9m114_ifp_get_fwnode_pad,
> > > +};
> > > +
> > >  static int mt9m114_ifp_init(struct mt9m114 *sensor)
> > >  {
> > >       struct v4l2_subdev *sd =3D &sensor->ifp.sd;
> > > @@ -2141,7 +2160,7 @@ static int mt9m114_ifp_init(struct mt9m114 *sen=
sor)
> > >
> > >       /* Initialize the media entity. */
> > >       sd->entity.function =3D MEDIA_ENT_F_PROC_VIDEO_ISP;
> > > -     sd->entity.ops =3D &mt9m114_entity_ops;
> > > +     sd->entity.ops =3D &mt9m114_ifp_entity_ops;
> > >       pads[0].flags =3D MEDIA_PAD_FL_SINK;
> > >       pads[1].flags =3D MEDIA_PAD_FL_SOURCE;
> > >       ret =3D media_entity_pads_init(&sd->entity, 2, pads);
> > > --
> > > 2.53.0
> > >
> >
> > --
> > Regards,
> >
> > Laurent Pinchart

Hello there!

If everyone is fine with this change and has no comments, may it be
applied? Thank you!
