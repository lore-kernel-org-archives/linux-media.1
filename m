Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045706;
	b=5sf7TXFupAovRN03gHStfVxjCsMCZ1Q3Y1JHN5mGXI0YLodWBWX69Z1YntTef8qsahqx
	 n+VcIYky8A2FKs7ylXPGjl0Kd1alad+PXC2gQ3z7varhjtjRLDPi/hMcLQDRyE1HV8wWK
	 HPLNx4GTayMPnUXrN5v/RCAcnbdRhCXBG/WXPg1XokOpQtDC4BvkBt3Fq7PjBgV9pI/u0
	 o5mBg6iJSqMYjAjTiUPP1We+kLhxdlims7JP2e8sbTuibeVK7Dgik7dEkSWm0ceeUIz1j
	 jExo9z20gmmaQhvYfmaBd1Y3si9+rcUnA3MvR/KbtGKoSrwYvzPCgBROXL9U5l3eJ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045706;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=MmAOXRfuwx5PHnuiWYv4q4PZFJRghlHEdX+XwjFaoFc=;
	b=N7yJw58Uav2qyde2PIPJnQG6Dg1e++bM9n3/DjU0+bnq+NHxa6xYJ8Ol+3EaSc2eFaJI
	 eDXSt66E5Ivfbez9VQStqD9AA5AdQuCRcVKyBhA0sYknt8ABi1eX/EbLMg5L/tBg7Q5gR
	 BedEKmMfu+/9wtn+V0z+x6IZqn6o2+VDXFEYVZpFMd9Q+rLs3Qw1xrdUSu6BtDcS4nI1B
	 MsQHAN2nm5hm/yMgBomaA9vsAT+PrJty0x8HyeApOvTc9Cz1ACUPZ5L0o+SOf+/k6Iw99
	 DMr5Rk1yF4nV8uuDKm+m9eCSOPG1RxnaT3JdvwVsC4mHBwmJ7YnojKrFIZe1JckgjHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=gJbraTlp;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215A0606A320;
	Mon, 30 Nov 2026 13:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215A0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=gJbraTlp
Received: from killaraus.ideasonboard.com (p773008-ipoe.ipoe.ocn.ne.jp [153.242.130.7])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 0287D4B0;
	Mon, 30 Nov 2026 14:32:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796045546;
	bh=aDeNmLXns9CodhnZ7qqeQp3RN67NJ9ICqnByoVPhh8M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=gJbraTlpeAdl90o3/sqigDyD5ugzUQxxdz3Xd4IowLJC3gfGZNtodE/LT3JirnDdc
	 szzAEIDPaio5jMAGAE2yRtSnIzFWroW5kwyO+6UvtM1RDhSWMsNOPoaarvwgFF5cuv
	 +gGBPHyc/WxYGfZ7gd8E9TPcn6QKaQZtFslbT8fU=
Date: Mon, 30 Nov 2026 22:34:58 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Ricardo Ribalda <ribalda@chromium.org>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] media: uvcvideo: Use USB_DEVICE_AND_INTERFACE_INFO
 macro
Message-ID: <20261130133458.GC91231@killaraus.ideasonboard.com>
References: <20261002-uvc-sorted-v1-0-65f52e4d7e16@chromium.org>
 <20261002-uvc-sorted-v1-1-65f52e4d7e16@chromium.org>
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
In-Reply-To: <20261002-uvc-sorted-v1-1-65f52e4d7e16@chromium.org>

On Fri, Oct 02, 2026 at 03:29:05PM +0000, Ricardo Ribalda wrote:
> It makes the code arguably nicer and also add some structure that we can
> later use to automate checking for the quirks ordering.
> 
> It also introduces a new macro UVC_INFO_VERSION to make the code even
> nicer.
> 
> This does not introduce any change in the code:
> $ diff <(objdump -S drivers/media/usb/uvc/uvc_driver.o) \
>        <(objdump -S drivers/media/usb/uvc/uvc_driver.o.patched)

Wow, I didn't know anyone still used non-unified diffs :-)

> 2c2
> < drivers/media/usb/uvc/uvc_driver.o:     file format elf64-x86-64
> ---
> > drivers/media/usb/uvc/uvc_driver.o.patched:     file format elf64-x86-64
> $
> 
> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
> ---
>  drivers/media/usb/uvc/uvc_driver.c | 704 ++++++-------------------------------
>  1 file changed, 107 insertions(+), 597 deletions(-)
> 
> diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> index cbc14569716b..b789bc55e02b 100644
> --- a/drivers/media/usb/uvc/uvc_driver.c
> +++ b/drivers/media/usb/uvc/uvc_driver.c
> @@ -2539,6 +2539,8 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
>  #define UVC_INFO_QUIRK(q) (kernel_ulong_t)&(struct uvc_device_info){.quirks = q}
>  #define UVC_INFO_META(m) (kernel_ulong_t)&(struct uvc_device_info) \
>  	{.meta_format = m}
> +#define UVC_INFO_VERSION(v) (kernel_ulong_t)&(const struct uvc_device_info) \
> +	{.uvc_version = v}
>  
>  /*
>   * The Logitech cameras listed below have their interface class set to
> @@ -2549,556 +2551,195 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
>   */
>  static const struct usb_device_id uvc_ids[] = {
>  	/* HP Webcam HD 2300 */
> -	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
> -				| USB_DEVICE_ID_MATCH_INT_INFO,
> -	  .idVendor		= 0x03f0,
> -	  .idProduct		= 0xe207,
> -	  .bInterfaceClass	= USB_CLASS_VIDEO,
> -	  .bInterfaceSubClass	= 1,
> -	  .bInterfaceProtocol	= 0,
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x03f0, 0xe207, USB_CLASS_VIDEO, 1, 0),

We could introduce a UVC_DEVICE_AND_INTERFACE_INFO() macro:

#define UVC_DEVICE_AND_INTERFACE_INFO(vend, prod, pr) \
	USB_DEVICE_AND_INTERFACE_INFO(vend, prod, USB_CLASS_VIDEO, 1, pr)

to further shorten the lines. However, there are 9 entries that use
USB_CLASS_VENDOR_SPEC. Would keeping USB_DEVICE_AND_INTERFACE_INFO()
foor those break your sorting tool ?

>  	  .driver_info		= (kernel_ulong_t)&uvc_quirk_stream_no_fid },

[snip]

-- 
Regards,

Laurent Pinchart
