Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045002;
	b=YfLi+XEXsdC/+sm2zWW0LEeklvWjMXa+B5QAzoKIL0wmHKjl/yBimqEcRcHtw1qD15RY
	 IW4TGiujMzzFxE3PaBX5zKWLBjbEosq+rbUJUb/rq++UndZjVCRZ2iuZ5PEa/T3q4BUSk
	 hNdwbCtk2Jsx+qypujI6pcEpXRR1Wkdt9Hl63tH2obIfLOyLy6srpqHbDsAcjYKpDPb0h
	 OHgq0gnu5tnQz6c+r6cDkRxmfhLIsvUbDxB0NeFO9vkjq7K2bVlQ7CLkOkLibqKw0dNhK
	 KDqnSsP0YtWcQDR+R8Qg+NhBw8CR4UeE1sFm8f8QwgAH8/fK+GR4qkPDSBT1qJFyGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045002;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=MVmEhBzxJ/2Xf0d3Lq3NX8YaYvo6DgpfLM3f+z5T3s4=;
	b=jpY/wlQiK/HXwUeX5xNU5wWL2R6AT29gKgS0nujQi/dn8YPhlrc5KNRC9FoHJPK6AZug
	 HlBgONdmdqEaYq/GNVx0RkSmwLDf+Z9I0el2EKIOKB260/K4hINJ8M9x6syJVgJTWD6Vj
	 TDH/PPsfufbcX62q4YKt2BHtrU/rXAnnCOoFojhoqQHwxO14u/I2GaFqV54YS9dDVOMDD
	 XMap9RO7liD0K8qYpxg029JfqulLTDALIqBwv5ooxNAZZeJ9pVt5ykP1sVIU8tbosAMpn
	 fzYOiZw7nICRlwRAEfU5OS9TRqnFSt2e2vTfZ5lD5GEQ32q7csLoBMn5Vm3eBm/7MKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=aqkQ1LsO;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4889B606A327;
	Mon, 30 Nov 2026 13:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4889B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=aqkQ1LsO
Received: from killaraus.ideasonboard.com (p773008-ipoe.ipoe.ocn.ne.jp [153.242.130.7])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 696D7C31;
	Mon, 30 Nov 2026 14:20:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796044842;
	bh=w8PxCMc0BIw5EMoE9lrtWi2CD9dqFkiATBKEePpp3ko=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=aqkQ1LsOdDUXbjFf7RhdfNu8nwcpDt7/5+D6Zct+BlmkKimD43Jr+zIjaJOluogvs
	 BWDDmZnagaRHIjM9Tmrb2f+qNjEUeLuVh+eYJIkkfgMMXVLFQ8HxNRRBi8fHRnX00G
	 1QMS4kwbVyhbS5Yg7gNrRdJJfhoKF/c2PR9A/pXw=
Date: Mon, 30 Nov 2026 22:23:12 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Ricardo Ribalda <ribalda@chromium.org>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] media: uvcvideo: Convert one quirk to a per_device
 check
Message-ID: <20261130132132.GA91231@killaraus.ideasonboard.com>
References: <20261002-uvc-sorted-v1-0-65f52e4d7e16@chromium.org>
 <20261002-uvc-sorted-v1-2-65f52e4d7e16@chromium.org>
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
In-Reply-To: <20261002-uvc-sorted-v1-2-65f52e4d7e16@chromium.org>

On Fri, Oct 02, 2026 at 03:29:06PM +0000, Ricardo Ribalda wrote:
> It is the only quirk that does not use USB_DEVICE_AND_INTERFACE_INFO...,
> convert it to a usb_match_one_id in uvc_status.

I don't like this much, partly because it's a hack to enable 3/3, but
more importantly because it shows that 3/3 won't work if we later have
to add a device match that depends on bcdDevice. Can we do better ?

> We could probably just use normal USB_DEVICE_AND_INTERFACE_INFO and
> ignore the bcdDevice version, because the code already checks that
> interval needs to be > 16, and I would expect that the newer versions
> have fixed that.
> 
> Since I do not have access to the hardware this is the most conservative
> approach.

I actually have that device, but I won't have access to it before I
return from OSS Japan :/

> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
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

-- 
Regards,

Laurent Pinchart
