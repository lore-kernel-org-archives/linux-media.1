Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045196;
	b=omUSSN+dVdX/fp+rG4q4jLT++PuQtUq3bgrgKcSjI2HoVorAS3MtF3LPwVRGyP4FSfFr
	 6hH3VucwlrmQS4qVcCNZCE4tRur0gaT9cJbupuEwBByhbjIcVPQeQrXaqs25dlRVXOArF
	 2RScVZh9Z2Yitwbw4bs5EM1Hpbb6jK/6h19O/4SoN5Oc5/w8K+Fq7Bwpr7pAO2tX7E7Wn
	 SdwNRvJAQIQh6PNfHqhSMzJGJjtsKxenbbnDhPtaJoe4b2TDEfs9N5M2cZd5VPWhN0fnl
	 E/mKhBBXaULZI4WJKBNNgXW75kD8yV/Brq3HmCblFkhFmumd5N+zLOxCNyKrY5JpI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=d0H3dK4oz+eZjdibr8yHB6NTlkNwsp99v8r+SuWsYuc=;
	b=vi7Z4m90cU85sPK/GXyUAFt98mS/HF9I5Ksxf/YYvUwGNy6pcAQz08ifYtrSg+SW4I5g
	 d5J6U+vhPwwbVRiAGH7CR4EeYtwwDdB8aOpwkphd8cJYOxYkdIzzzQ7fvH7RJVgVPHe8u
	 8YKu7134MzkkP5miIbuoLnjijvhfRx+YEmpN2fjaZ2PvLS4+eQ8Nto3SV7NnMNvyX6E/I
	 AkSP2lDaEfY3YOIWgzrv0fmiNazSm18RIfoKNOPzB9+PnAdyx8IZ05OMKM6xVSXoEPOSx
	 w5Ue6ZqeO9dl6vlD4xedmo3jDZ5fLiZYn0ya4Wb8EHXJ1YPUAQdOl1PrvMIIwl5kYyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=idoh+42G;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EB1606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 13:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4EB1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=idoh+42G
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so2065027a12.2
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 05:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796045195; x=1796649995; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0H3dK4oz+eZjdibr8yHB6NTlkNwsp99v8r+SuWsYuc=;
        b=idoh+42GVvi3HkzOleZ6aButWqRrtifxTVMH4OYHtwIxRUUULKJAb92/VcWvmsG8pa
         OCsknlU/OuOF3dwZdRW+cc8JMwhP6tZiJUfS0uh/juLEcULdsjWWnjYPk9NbdGzlMdiR
         9p9Lwj0ww/MXOlCCVYeA/8PxZgwpA6owhD/ps=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045195; x=1796649995;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d0H3dK4oz+eZjdibr8yHB6NTlkNwsp99v8r+SuWsYuc=;
        b=HlqIsiIQb3bn5VVV5fNJi5p1g0A1DzbhUr5agBigjHAKDKPCqsQdy4dtSSyQnp7gfV
         cmOPMZGWjICPGcWhMbqAJ07Ftdk0n4rz/+Q9doYCUpCKOBLTH7ZIkxUmey6LPr5csH/b
         IWzS0Y60k2uk02yulk99G6MO03SRlO4Tm5r1rEDL7087cwgEKFgZcLtMCJp3Ymc1x9wQ
         Or6s1aS1DPDCNRIls+UQCWIkquVsNs0F9PETxH8pGkd2Y0ZX0QfMFe4k3+2OwuTtiJC2
         F1iawlwFLslv2zDg1hEIV6KUylnsHW9pQ/NDhwqAKE98M1oZtd4N6cp6vcS6/Da4XQyy
         hFyA==
X-Forwarded-Encrypted: i=1; AL+hErHGrEq82bmGYTNGJMOnOVDTI6lCEFsR4LrdvEpFRj9GhotcG5jrN+4nUi0M/hBTsWh1ziaAcaDGDUFF9g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/5F0ImCL9+4e0V4da3SZJ9Y8GfoI3TZ3wP//ppKXbDneVaVI06
	d3fV3J09DMNaHT8zN+mRHd/AHpEMqlDJ1CYM4QaAV4gydSTRW40tM+S7zgAv9ilh0W1qFsEgtrH
	AAMdL+Q==
X-Gm-Gg: AZFdTZdRvDjc3bFBxwoN4fO/X73ZegQOfHPywC23rl6DWppkdV5kJe7+cXS9aPg0o8L
	zUt0jlcYnve13wxFUhK8PStFc9tSq+TNmjypTIpx7OBI8bDMqpg0+z5kNnVIvqzHnEDc/R1mF3a
	tjMWRoRH0BC5gWRZoo0K2NCLdIGXCFURennk4iRKkwmqa62+R5cMJeGP7oDCmtMBXAQQuty1bcY
	pMDDnH4CYuifaYyijTHP8lB37TJBVhx1u1V5Ey5U8SCfY1z/e+OqM4l8lOkdg1fBmdQ5GM0RG0d
	Zw+qBMXmL9/bU1clCqyRxiX1UX+jO6xRqBLZQLChE1I7duF6kiSGQD+kcdg31kc1S/6lGcIjqSL
	K0kN7u2n5xOPoBqkN9ZRnD3yKJw5wZ7qnZ5cIRXofyGRw/yNFlk0hrZ5hbXD+kTRDH80wg2pR3C
	PNx5HiS0olZHK5Lgabec1I4Miv+F7cKCNI5itmphqovgEKcK7pqFNFsHl51FZQqP0Gy1E7AAP/a
	vZvmE5uSFUEakW3NdG1L32WuXn2lNe0+LmRI3JllqT0ceeNFVHWjaMy5fjKtQo0n0bNtV2O0bBK
	dcmEXcHDM7dR2eDdxwuRB8GB9Hmx+nqG99R9rFic29Yx0mNl8FU76JIMYVRYghy9Nw==
X-Received: by 2002:a17:90b:3a45:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b41cb0ca88mr29907189a91.53.1796045194900;
        Mon, 30 Nov 2026 05:26:34 -0800 (PST)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com. [74.125.82.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b21e19fsm20636084a91.0.2026.11.30.05.26.34
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:26:34 -0800 (PST)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5b910c838so197428c88.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 05:26:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZ/RcokVr6aledFmVhvEwvVi+ZZkRQuLA+uiA2Z4Dw9Ih1tMehhb05zKnFSo/DRhRS0pMTzOqNyBBGlQ==@vger.kernel.org
X-Received: by 2002:a05:7022:ea8d:b0:1ae:59d6:91d7 with SMTP id
 a92af1059eb24-1b5568eebafmr29735798c88.40.1796045192990; Mon, 30 Nov 2026
 05:26:32 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261002-uvc-sorted-v1-0-65f52e4d7e16@chromium.org>
 <20261002-uvc-sorted-v1-2-65f52e4d7e16@chromium.org> <20261130132132.GA91231@killaraus.ideasonboard.com>
In-Reply-To: <20261130132132.GA91231@killaraus.ideasonboard.com>
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Mon, 30 Nov 2026 14:26:17 +0100
X-Gmail-Original-Message-ID: <CANiDSCtD8Z4a90KvWPph90g-E67M+vFt91paetF93H-Qevvjsw@mail.gmail.com>
X-Gm-Features: Aa3M54qTgcNXdSaaX3jDPc9xd0chobtcitnALY1r0eDG2iSHehW5umkslD30IaM
Message-ID: <CANiDSCtD8Z4a90KvWPph90g-E67M+vFt91paetF93H-Qevvjsw@mail.gmail.com>
Subject: Re: [PATCH 2/3] media: uvcvideo: Convert one quirk to a per_device check
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent

On Mon, 30 Nov 2026 at 14:23, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Fri, Oct 02, 2026 at 03:29:06PM +0000, Ricardo Ribalda wrote:
> > It is the only quirk that does not use USB_DEVICE_AND_INTERFACE_INFO...,
> > convert it to a usb_match_one_id in uvc_status.
>
> I don't like this much, partly because it's a hack to enable 3/3, but
> more importantly because it shows that 3/3 won't work if we later have
> to add a device match that depends on bcdDevice. Can we do better ?

Do not worry too much about 3/3. We can add a couple more tags.

>
> > We could probably just use normal USB_DEVICE_AND_INTERFACE_INFO and
> > ignore the bcdDevice version, because the code already checks that
> > interval needs to be > 16, and I would expect that the newer versions
> > have fixed that.
> >
> > Since I do not have access to the hardware this is the most conservative
> > approach.
>
> I actually have that device, but I won't have access to it before I
> return from OSS Japan :/

We can reintroduce the quirk after you test it with real hardware if needed.

>
> > Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
> > ---
> >  drivers/media/usb/uvc/uvc_driver.c | 11 -----------
> >  drivers/media/usb/uvc/uvc_status.c |  7 ++++++-
> >  2 files changed, 6 insertions(+), 12 deletions(-)
> >
> > diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> > index b789bc55e02b..049566a4e5f7 100644
> > --- a/drivers/media/usb/uvc/uvc_driver.c
> > +++ b/drivers/media/usb/uvc/uvc_driver.c
> > @@ -2740,17 +2740,6 @@ static const struct usb_device_id uvc_ids[] = {
> >       /* The Imaging Source USB CCD cameras */
> >       { USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC,
> >                                       1, 0) },
> > -     /* Bodelin ProScopeHR */
> > -     { .match_flags          = USB_DEVICE_ID_MATCH_DEVICE
> > -                             | USB_DEVICE_ID_MATCH_DEV_HI
> > -                             | USB_DEVICE_ID_MATCH_INT_INFO,
> > -       .idVendor             = 0x19ab,
> > -       .idProduct            = 0x1000,
> > -       .bcdDevice_hi         = 0x0126,
> > -       .bInterfaceClass      = USB_CLASS_VIDEO,
> > -       .bInterfaceSubClass   = 1,
> > -       .bInterfaceProtocol   = 0,
> > -       .driver_info          = UVC_INFO_QUIRK(UVC_QUIRK_STATUS_INTERVAL) },
> >       /* MSI StarCam 370i */
> >       { USB_DEVICE_AND_INTERFACE_INFO(0x1b3b, 0x2951, USB_CLASS_VIDEO, 1, 0),
> >         .driver_info          = (kernel_ulong_t)&uvc_quirk_probe_minmax },
> > diff --git a/drivers/media/usb/uvc/uvc_status.c b/drivers/media/usb/uvc/uvc_status.c
> > index 97c939206302..6f8eaecad3dc 100644
> > --- a/drivers/media/usb/uvc/uvc_status.c
> > +++ b/drivers/media/usb/uvc/uvc_status.c
> > @@ -254,6 +254,10 @@ static void uvc_status_complete(struct urb *urb)
> >
> >  int uvc_status_init(struct uvc_device *dev)
> >  {
> > +     /* Bodelin ProScopeHR */
> > +     static const struct usb_device_id bodelin_proscope = {
> > +             USB_DEVICE_VER(0x19ab, 0x1000, 0, 0x0126)
> > +     };
> >       struct usb_host_endpoint *ep = dev->int_ep;
> >       unsigned int pipe;
> >       int interval;
> > @@ -282,7 +286,8 @@ int uvc_status_init(struct uvc_device *dev)
> >        */
> >       interval = ep->desc.bInterval;
> >       if (interval > 16 && dev->udev->speed == USB_SPEED_HIGH &&
> > -         (dev->quirks & UVC_QUIRK_STATUS_INTERVAL))
> > +         ((dev->quirks & UVC_QUIRK_STATUS_INTERVAL) ||
> > +           usb_match_one_id(dev->intf, &bodelin_proscope)))
> >               interval = fls(interval) - 1;
> >
> >       usb_fill_int_urb(dev->int_urb, dev->udev, pipe,
>
> --
> Regards,
>
> Laurent Pinchart



-- 
Ricardo Ribalda
