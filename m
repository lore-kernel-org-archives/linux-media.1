Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093638;
	b=wOxn5BOFxEZew7ioRQK/b6P/udX03gTzM+YDHolSQUz7/UrqOEQrAwmZQZ+/6PnHMj/V
	 kzasHWeHS17yM+FtNFLWn/flKb5PN+BPljbrCdCFg5nLZ06Y2NrwjOs3hxWaLla64bk2V
	 3ntluAY02n2s5L4oBK5fovSGw2YnQuTWkY5/JCTmjwiY6ORJA+JJUlPqw22x6jukh0F43
	 tp2VgtYFofquvSNIP+C9OUcebaNMe/Pzz9Nb56FUWNoO0MldnDy2NctxyVIwpBmNeM+WL
	 MmF9bXk/M4qQYpS7P5CpDrR9wvO+IkSkLvpjuTYGDK9kvCYzTDACL5gmWTiFLl1sXYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093638;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ApGBVwNSYbiDJPuYsMh6ZaHVIs77CPt1jHiC3Jomjls=;
	b=WTyW8WOJTqFEYLRGB1ddXLWX1M18fd5r4cD+tpgqNOa+B82bksp4wH6WFGLRsaJONe8O
	 C7yBqBXPwFOM9ceZ/lOvMVyhfgBL6Nf/xE1ok4HQMVqAPZI0CK+Z+CMQ5dSLCYNtRpOSl
	 36rH5GdIQGpZfa20F3cApJJgbFSX/icSAZ1Y4RWm/cCq8QBU60RU2QFVacKGj0NVDrlPi
	 KHNyxirMiZDaVvnRfqlk38r1P68EXuswZO3A44Uw4uLK0aCuxYg30bmu1rgN33kGu14oC
	 tQD9EL06QFAesxQNK1YER+L4DaxRkmZs5f0IovhkS90HILyjNcITvbZvTWpF3MGHTbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=IvEIVmmM;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1759606A31A;
	Tue,  1 Dec 2026 02:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1759606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=IvEIVmmM
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E89BBD0;
	Tue,  1 Dec 2026 03:51:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796093472;
	bh=E3nLAYf74O9bFb4YoT7qhRDMkp0IgD46pq++TllDdyg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=IvEIVmmMFqPWltvECYs1XgSKoVfZRpnNvz3Cl4eMWGFlvhclAGyPuN1PL+xN1ircn
	 S07f8BcxaW1qJmMk8HtAG9bW/0V16WQ9UvJtFlaMbViWz4EpGgsNFo38mspJdHzKkO
	 4PyXlt1o8aOX2KAorsc3woKUse5kRgVfqR6bh2XI=
Date: Tue, 1 Dec 2026 11:53:43 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Ricardo Ribalda <ribalda@chromium.org>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] media: uvcvideo: Use USB_DEVICE_AND_INTERFACE_INFO
 macro
Message-ID: <20261201025343.GL24781@killaraus.ideasonboard.com>
References: <20261002-uvc-sorted-v1-0-65f52e4d7e16@chromium.org>
 <20261002-uvc-sorted-v1-1-65f52e4d7e16@chromium.org>
 <20261130133458.GC91231@killaraus.ideasonboard.com>
 <CANiDSCtadrjWaoB=z3DnUmKb=bgdGbB6L-x9+nM3N-fK2eMOGQ@mail.gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CANiDSCtadrjWaoB=z3DnUmKb=bgdGbB6L-x9+nM3N-fK2eMOGQ@mail.gmail.com>

On Mon, Nov 30, 2026 at 02:50:34PM +0100, Ricardo Ribalda wrote:
> On Mon, 30 Nov 2026 at 14:35, Laurent Pinchart wrote:
> > On Fri, Oct 02, 2026 at 03:29:05PM +0000, Ricardo Ribalda wrote:
> > > It makes the code arguably nicer and also add some structure that we can
> > > later use to automate checking for the quirks ordering.
> > >
> > > It also introduces a new macro UVC_INFO_VERSION to make the code even
> > > nicer.
> > >
> > > This does not introduce any change in the code:
> > > $ diff <(objdump -S drivers/media/usb/uvc/uvc_driver.o) \
> > >        <(objdump -S drivers/media/usb/uvc/uvc_driver.o.patched)
> >
> > Wow, I didn't know anyone still used non-unified diffs :-)
> >
> > > 2c2
> > > < drivers/media/usb/uvc/uvc_driver.o:     file format elf64-x86-64
> > > ---
> > > > drivers/media/usb/uvc/uvc_driver.o.patched:     file format elf64-x86-64
> > > $
> > >
> > > Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
> > > ---
> > >  drivers/media/usb/uvc/uvc_driver.c | 704 ++++++-------------------------------
> > >  1 file changed, 107 insertions(+), 597 deletions(-)
> > >
> > > diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> > > index cbc14569716b..b789bc55e02b 100644
> > > --- a/drivers/media/usb/uvc/uvc_driver.c
> > > +++ b/drivers/media/usb/uvc/uvc_driver.c
> > > @@ -2539,6 +2539,8 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
> > >  #define UVC_INFO_QUIRK(q) (kernel_ulong_t)&(struct uvc_device_info){.quirks = q}
> > >  #define UVC_INFO_META(m) (kernel_ulong_t)&(struct uvc_device_info) \
> > >       {.meta_format = m}
> > > +#define UVC_INFO_VERSION(v) (kernel_ulong_t)&(const struct uvc_device_info) \
> > > +     {.uvc_version = v}
> > >
> > >  /*
> > >   * The Logitech cameras listed below have their interface class set to
> > > @@ -2549,556 +2551,195 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
> > >   */
> > >  static const struct usb_device_id uvc_ids[] = {
> > >       /* HP Webcam HD 2300 */
> > > -     { .match_flags          = USB_DEVICE_ID_MATCH_DEVICE
> > > -                             | USB_DEVICE_ID_MATCH_INT_INFO,
> > > -       .idVendor             = 0x03f0,
> > > -       .idProduct            = 0xe207,
> > > -       .bInterfaceClass      = USB_CLASS_VIDEO,
> > > -       .bInterfaceSubClass   = 1,
> > > -       .bInterfaceProtocol   = 0,
> > > +     { USB_DEVICE_AND_INTERFACE_INFO(0x03f0, 0xe207, USB_CLASS_VIDEO, 1, 0),
> >
> > We could introduce a UVC_DEVICE_AND_INTERFACE_INFO() macro:
> >
> > #define UVC_DEVICE_AND_INTERFACE_INFO(vend, prod, pr) \
> >         USB_DEVICE_AND_INTERFACE_INFO(vend, prod, USB_CLASS_VIDEO, 1, pr)
> >
> > to further shorten the lines. However, there are 9 entries that use
> > USB_CLASS_VENDOR_SPEC. Would keeping USB_DEVICE_AND_INTERFACE_INFO()
> > foor those break your sorting tool ?
> 
> Yeah, I think it will break the nice sorting rule as is, or it will
> require that we use an obscure regex
> https://github.com/google/keep-sorted#regular-expressions
> 
> I'd rather relax the 80 column rule for the quirks... but you probably
> won't like that.

I do actually :-) Assuming you mean USB_DEVICE_AND_INTERFACE_INFO() on
one line followed by .driver_info on a second line.

> > >         .driver_info          = (kernel_ulong_t)&uvc_quirk_stream_no_fid },
> >
> > [snip]

-- 
Regards,

Laurent Pinchart
