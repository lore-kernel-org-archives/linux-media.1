Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044050;
	b=eYzFAFm6NyEoe6Hl73BzO3m6RVB5AnH9G/t3ctIqbmBv32nXggEWVDGROswOylIdPg5A
	 Lx+3gRzVb5aSMRJBbUHAmAHVkVie0vPUxwrmvlw5ustO++M9mPK8wK4tY3CpvswF6cJGF
	 tgDNq68wq32Uc8KocSRlmoQuX4ARQ+yHnpqcfzCcFBRs4PyMq4qu6c7zMwOIJ+0cMz5b5
	 fqYa3pJvaxWWtlNcWkHcsn+hOrW8vLC6MpfCkUMazmP9jUFuoRMm7A5OfHlYxPvUIP+ii
	 FUSbjR7K4OoxlA3mgim0pH3UlC1qQV27R2YSZ4/K6jWjQq9u6KDIur9hsulK53bfiEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044050;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EbW33sA797LECJ4IA0le6oBNrm6YuNQe8cN7ELcvRng=;
	b=04ZLzSigWOZHxvqW3o9AvYxgduOyPZvwdhWf/ZNgwpJ2YkULndv3z9Hzsr3uxPL+1BE9
	 Nk1Pdxc5NAYUG1us9ls+3ZULg3o9ftmYVjskD6+wEUGZ5WNM3s7Z3uviHmqBG8VRPoM5/
	 7KDG0nszVD7Q8FOvJYExH19RES7QqFbHZjcwt3qkHD2cH7EktXkSS3N15qoqNNTpjDGCs
	 rz20eUAfxQHQ8bUT/BMK6iXNPhA1c2unkU7+flekj9LpIEHsXkkwffUxpDqTuPsbNFZwd
	 cFj6TwUGL1XnWictc8dUBUBOMQqY82992VeGEHBPgKLWXl4qV/uc+Zxmnn8Fc/kajgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErvaqKOg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F31606A31C;
	Mon, 30 Nov 2026 13:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErvaqKOg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD321F000C1;
	Mon, 30 Nov 2026 13:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044049;
	bh=EbW33sA797LECJ4IA0le6oBNrm6YuNQe8cN7ELcvRng=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ErvaqKOgwi6JId3/gfkhcWY9g6fl1HOW2rsTrS15R7QPkHTuimiK1WP0EdK5PqrNC
	 nFJ+tytjWUvBoTLJrPJy874L0D78g+lMH8vInRZBaiKMXngzue3gHodmU83iFfiCZD
	 GHoiPVLQWeKszsxBJBRBWd3evgMx6u77cOMY4NYl0koWx2a2s2Fzn26TaQRgqqvHHv
	 qZ2cdhbIDYzH6hP25Pc4bMuXWWRF1chh5OlGmshil3IYiVKPVwXjc4Tb4ogxHxfQkS
	 k2fDfbKxr4s3LXKaouuSSl9QaCceDjL5C3uWx/HHW5OH/VyG4/uJfA4EL2bbJwZww+
	 IKfAB0Wagg55A==
Message-ID: <1594c089-dfb1-416a-8650-b4d1171b8551@kernel.org>
Date: Mon, 30 Nov 2026 14:07:27 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] media: uvcvideo: Convert one quirk to a per_device
 check
To: Ricardo Ribalda <ribalda@chromium.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261002-uvc-sorted-v1-0-65f52e4d7e16@chromium.org>
 <20261002-uvc-sorted-v1-2-65f52e4d7e16@chromium.org>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261002-uvc-sorted-v1-2-65f52e4d7e16@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 2-Oct-26 17:29, Ricardo Ribalda wrote:
> It is the only quirk that does not use USB_DEVICE_AND_INTERFACE_INFO...,
> convert it to a usb_match_one_id in uvc_status.
> 
> We could probably just use normal USB_DEVICE_AND_INTERFACE_INFO and
> ignore the bcdDevice version, because the code already checks that
> interval needs to be > 16, and I would expect that the newer versions
> have fixed that.
> 
> Since I do not have access to the hardware this is the most conservative
> approach.
> 
> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans




> ---
>  drivers/media/usb/uvc/uvc_driver.c | 11 -----------
>  drivers/media/usb/uvc/uvc_status.c |  7 ++++++-
>  2 files changed, 6 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> index b789bc55e02b..049566a4e5f7 100644
> --- a/drivers/media/usb/uvc/uvc_driver.c
> +++ b/drivers/media/usb/uvc/uvc_driver.c
> @@ -2740,17 +2740,6 @@ static const struct usb_device_id uvc_ids[] = {
>  	/* The Imaging Source USB CCD cameras */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC,
>  					1, 0) },
> -	/* Bodelin ProScopeHR */
> -	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
> -				| USB_DEVICE_ID_MATCH_DEV_HI
> -				| USB_DEVICE_ID_MATCH_INT_INFO,
> -	  .idVendor		= 0x19ab,
> -	  .idProduct		= 0x1000,
> -	  .bcdDevice_hi		= 0x0126,
> -	  .bInterfaceClass	= USB_CLASS_VIDEO,
> -	  .bInterfaceSubClass	= 1,
> -	  .bInterfaceProtocol	= 0,
> -	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_STATUS_INTERVAL) },
>  	/* MSI StarCam 370i */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x1b3b, 0x2951, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= (kernel_ulong_t)&uvc_quirk_probe_minmax },
> diff --git a/drivers/media/usb/uvc/uvc_status.c b/drivers/media/usb/uvc/uvc_status.c
> index 97c939206302..6f8eaecad3dc 100644
> --- a/drivers/media/usb/uvc/uvc_status.c
> +++ b/drivers/media/usb/uvc/uvc_status.c
> @@ -254,6 +254,10 @@ static void uvc_status_complete(struct urb *urb)
>  
>  int uvc_status_init(struct uvc_device *dev)
>  {
> +	/* Bodelin ProScopeHR */
> +	static const struct usb_device_id bodelin_proscope = {
> +		USB_DEVICE_VER(0x19ab, 0x1000, 0, 0x0126)
> +	};
>  	struct usb_host_endpoint *ep = dev->int_ep;
>  	unsigned int pipe;
>  	int interval;
> @@ -282,7 +286,8 @@ int uvc_status_init(struct uvc_device *dev)
>  	 */
>  	interval = ep->desc.bInterval;
>  	if (interval > 16 && dev->udev->speed == USB_SPEED_HIGH &&
> -	    (dev->quirks & UVC_QUIRK_STATUS_INTERVAL))
> +	    ((dev->quirks & UVC_QUIRK_STATUS_INTERVAL) ||
> +	      usb_match_one_id(dev->intf, &bodelin_proscope)))
>  		interval = fls(interval) - 1;
>  
>  	usb_fill_int_urb(dev->int_urb, dev->udev, pipe,
> 

