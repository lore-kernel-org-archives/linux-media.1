Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046653;
	b=zRfacB3ShoTDsiQFHehUYGteW+7fKxd615TWudvyLQcHD3Nb72UeRZQ/CLzxmTbJB9yM
	 cPCZboFFO4BJdsiGHfE/DO+bxXo5EPJ+vaBh+Y05EvjsGU7q1hyAfVflLdIXxIUBdH5uL
	 +Os1J/9rQer4sx0Ai3/SdMubDgOhL+ad2/67WzX96wq/VruRYS3LV42X8N6qBm/9+UEAN
	 SQj/8kfy23uBnv2ycCryuh2JwCYzKkiwZ35IkHVSFM0fzADOuJ2MPXPr8g8hBWEPE8mjT
	 Dk2uaaVYzh1F9tt/dQcMABqthnHoVTut5HRtQ4sir1nkRhQVLkdFRSxwNKRsSf4J3ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bwdEVy3w6h64P3SEVAQpjKpClMiBwjwNJmRRCHbvm0A=;
	b=a3JCUFXnNHYVuDahRPX1cD1w7FYvnLq7Tk6hha8thfiGjDfvlyBfnQcz7cAgP20vzomQ
	 Bjh5RX/Az1HGVMOBWB8GjnNJRVETUsZ+urDcweagzB9ChUWYRl0FTH3o1PjObuNdf793D
	 Iw6v22CKvMcQsdw7mqMKJs8mdYU5yKGixzdywKrNYFZ62GrWXUJc9biArBIZOOLvBkUcM
	 c0u/1yEz2DvjlJBJxX1v9gJN8htIHNQUCG2YgIh319A4Us+lGm7HcDctfNSN7S2s/LjY8
	 ihSYeX36cCe5ymu2xbxYzN/f5EK4Zh1QI/aQdtqy4FSR95zw95Y5lliCSxGe5crRpsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=he3B2US2;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A755F606A32E
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 13:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A755F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=he3B2US2
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04244c3d0so81684315ad.3
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 05:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796046652; x=1796651452; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bwdEVy3w6h64P3SEVAQpjKpClMiBwjwNJmRRCHbvm0A=;
        b=he3B2US2u3XzlaBMF1FZfTAxKusG9oUUEVmsgpvDwzFru5QZFawNSHUbIh/Q7EwKsN
         dGiEO0CH/QsBKDkhaX4znl/+twMAzeqBnywC54KQjQNhnPMv/cOKeVghLm/byHHiRz2Y
         vqcAuvhFzD9dysd8F3Uy8HyfOZ62ChwBGV3HY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046652; x=1796651452;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bwdEVy3w6h64P3SEVAQpjKpClMiBwjwNJmRRCHbvm0A=;
        b=RkgHsI/QJGrVtlEf3cWysDlw39bnJcIOPrWYoFT5yn/5Tmifjnbzav9aOpY7Vw2aBN
         SnSfRU1L4vf+KebEekaxwDY3u9PFfSzZLmnHdu2E3JtY9QMv2Dx6SZBqWq7hckg/r14K
         y/MhNTNE1uunuIrEDfrhwGXQlxxl6UtGfdVPhd+YD3VamOOt4yuYqOLfK6bcwClHH5Fp
         pwi4AdLQjyPZ63+FfFN2UbxbVKsdHwF/LXYYbm/oDNQrNHEc8Z1R9WTXEHy/ukTqxgz9
         rYn1ne0mWj9sONFgSua8saj+uoEI1npDnE/qYlVP0tpHjqqz/VF+VUIjPwdSYEFo1EIZ
         8rDg==
X-Forwarded-Encrypted: i=1; AL+hErEUO72iH66M9EsEUAcHwRGi1hUAGSagd45RHU7fr9AmM78AUgNk1wu9iviDAEOXIi887gHz+G5QMw4Vmw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9+glSdocn1U2Uf7mm3z2f2Wtx0/iXWahhprQxrhXktSi53IjHW
	hNuwEpdspwC2lkvB/BF6qL/r+cBcgX+RZ855IMm7eWdPlpq73Ucyh9uNJ2Bul1QdIaOsDNRoj1/
	aVJ8=
X-Gm-Gg: AZFdTZe6da3Z1ymLYDoLxzV5HYfpb9W4ajXU8GWZm1/rGyw2R0B1911akscCW9z/+2u
	LXGfJ3REdQJ+wNwE25nv5qRRsuY+Bpv92iMGqseu8zEpa1cjD44w0zsHnDCw1j+3bNoeg9xdU4C
	FAK/E8dnw4E1BKTW/tfXYoW5fdn9lRT55xa0B95GhmjDgUQ242E4SqojSU6tGrvAyxmph+DPrKt
	1+8R4yWYQAH5bIcEHo7Xx/8MRPi3VZl/DVffmeMOzJBbuuOfnzFmIzHLwEzdv3kafBVWv5ULxOM
	jN/ulBV7RsU+hATwawmVIK1vIl5p2ZI/RZm/FDICLpbY7sIyoMnJGlAU7T9L0xzsHx1aPyYerox
	VZQTAyZBEm+lPdpeLEKUrRrYZTpkyeQkdeTkg4cOhxrb/VCm5inJvQq9a5o4x25Ih4O9LTWPFCh
	cd13zU9polL4rlw4moo5aglCfEJqz++un5Bwlz0aYvDryU+KgpCajyuOGIVoeC+UsBABmqU9KDY
	rhHJK3RsqQNsUus7EhwmkljVTf9Qlwkl3msEn90evB9j0AchN8fYFxDo8bgDo5C7t4/pjaWxTDA
	fdFdGWeyKPnecQS9eVjwqsbUP5vs7wlni6boHNtjLnnU168yUpStmHFY8MLlx4b0ds2uBA==
X-Received: by 2002:a17:903:19cb:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f03f0fcd4dmr336227055ad.11.1796046651819;
        Mon, 30 Nov 2026 05:50:51 -0800 (PST)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com. [74.125.82.170])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f146b84sm165446125ad.71.2026.11.30.05.50.51
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:50:51 -0800 (PST)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385d8a00598so18109004eec.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 05:50:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH+cqNK/BSIOS5fkbq0nrrMmu5G39+bWn5PO4LmD5h4UZbJvKJYPe9oPhEPes2aKdIXDDCN0SU6bFpz9g==@vger.kernel.org
X-Received: by 2002:a05:701b:280c:b0:1b5:6441:a323 with SMTP id
 a92af1059eb24-1b56441a60fmr22134102c88.9.1796046647742; Mon, 30 Nov 2026
 05:50:47 -0800 (PST)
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
 <20261002-uvc-sorted-v1-1-65f52e4d7e16@chromium.org> <20261130133458.GC91231@killaraus.ideasonboard.com>
In-Reply-To: <20261130133458.GC91231@killaraus.ideasonboard.com>
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Mon, 30 Nov 2026 14:50:34 +0100
X-Gmail-Original-Message-ID: <CANiDSCtadrjWaoB=z3DnUmKb=bgdGbB6L-x9+nM3N-fK2eMOGQ@mail.gmail.com>
X-Gm-Features: Aa3M54og54UjL8NthLDPpO-hEjmYD0J8ZWEfxHB-OQ-clqbWOdaI093RmOFuXDQ
Message-ID: <CANiDSCtadrjWaoB=z3DnUmKb=bgdGbB6L-x9+nM3N-fK2eMOGQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] media: uvcvideo: Use USB_DEVICE_AND_INTERFACE_INFO macro
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent


On Mon, 30 Nov 2026 at 14:35, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Fri, Oct 02, 2026 at 03:29:05PM +0000, Ricardo Ribalda wrote:
> > It makes the code arguably nicer and also add some structure that we can
> > later use to automate checking for the quirks ordering.
> >
> > It also introduces a new macro UVC_INFO_VERSION to make the code even
> > nicer.
> >
> > This does not introduce any change in the code:
> > $ diff <(objdump -S drivers/media/usb/uvc/uvc_driver.o) \
> >        <(objdump -S drivers/media/usb/uvc/uvc_driver.o.patched)
>
> Wow, I didn't know anyone still used non-unified diffs :-)
>
> > 2c2
> > < drivers/media/usb/uvc/uvc_driver.o:     file format elf64-x86-64
> > ---
> > > drivers/media/usb/uvc/uvc_driver.o.patched:     file format elf64-x86-64
> > $
> >
> > Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
> > ---
> >  drivers/media/usb/uvc/uvc_driver.c | 704 ++++++-------------------------------
> >  1 file changed, 107 insertions(+), 597 deletions(-)
> >
> > diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> > index cbc14569716b..b789bc55e02b 100644
> > --- a/drivers/media/usb/uvc/uvc_driver.c
> > +++ b/drivers/media/usb/uvc/uvc_driver.c
> > @@ -2539,6 +2539,8 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
> >  #define UVC_INFO_QUIRK(q) (kernel_ulong_t)&(struct uvc_device_info){.quirks = q}
> >  #define UVC_INFO_META(m) (kernel_ulong_t)&(struct uvc_device_info) \
> >       {.meta_format = m}
> > +#define UVC_INFO_VERSION(v) (kernel_ulong_t)&(const struct uvc_device_info) \
> > +     {.uvc_version = v}
> >
> >  /*
> >   * The Logitech cameras listed below have their interface class set to
> > @@ -2549,556 +2551,195 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
> >   */
> >  static const struct usb_device_id uvc_ids[] = {
> >       /* HP Webcam HD 2300 */
> > -     { .match_flags          = USB_DEVICE_ID_MATCH_DEVICE
> > -                             | USB_DEVICE_ID_MATCH_INT_INFO,
> > -       .idVendor             = 0x03f0,
> > -       .idProduct            = 0xe207,
> > -       .bInterfaceClass      = USB_CLASS_VIDEO,
> > -       .bInterfaceSubClass   = 1,
> > -       .bInterfaceProtocol   = 0,
> > +     { USB_DEVICE_AND_INTERFACE_INFO(0x03f0, 0xe207, USB_CLASS_VIDEO, 1, 0),
>
> We could introduce a UVC_DEVICE_AND_INTERFACE_INFO() macro:
>
> #define UVC_DEVICE_AND_INTERFACE_INFO(vend, prod, pr) \
>         USB_DEVICE_AND_INTERFACE_INFO(vend, prod, USB_CLASS_VIDEO, 1, pr)
>
> to further shorten the lines. However, there are 9 entries that use
> USB_CLASS_VENDOR_SPEC. Would keeping USB_DEVICE_AND_INTERFACE_INFO()
> foor those break your sorting tool ?

Yeah, I think it will break the nice sorting rule as is, or it will
require that we use an obscure regex
https://github.com/google/keep-sorted#regular-expressions

I'd rather relax the 80 column rule for the quirks... but you probably
won't like that.

>
> >         .driver_info          = (kernel_ulong_t)&uvc_quirk_stream_no_fid },
>
> [snip]
>
> --
> Regards,
>
> Laurent Pinchart



-- 
Ricardo Ribalda
