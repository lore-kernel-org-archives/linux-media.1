Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095276;
	b=KzrgB9C52K7t4ganQUEwr4ytA55KlMNRa9v6mr3/UPVTtPq/stKhKZEAKdfr+O4m5ax5
	 LJ7Sl04zGpMlzTmm4iSrPbxlUr0PMyx0VRFS4nkUEpjnp2wk0UA0MJlO7fC0wes78Ew/q
	 KUV5BVE5voS+LqHcF+BzpK9lAXx95J2ZeQCVmrpvJVkSSQMbwXQyS0A8STueYnjV8WZ4m
	 y9DZMEyY/X85dLNfeaPkK1L4z8BbPebJES2cjWTOdbJGUsKIw8RF6Zd5IoZQGOmUuYSm+
	 g6ulJUNrsU0eZVoHxdP1L9PnTPng6UXQl6W1poEnpMBASey2I86FoG0zGoQJHB1OiFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095276;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sKn3f3WLOA4TNk+Ei4pZyHPN0xFsrlBebLcaNihh/7A=;
	b=5i3AJ7zgSOipPSx1vWPxyFg7N2n1YkJwrpUavN3HpXam1pHmXRwfWNgYkGGRL/nJcinq
	 1VhcqafxJUcgXTj+YMeClATxRJKtjCWIwBD/KkOqY3MOqXMuzmAitA3I/V0Lfa7yncsJh
	 qQB/DdSpvEI85SxlubewDWM8BS+jr4gbim6qsPhWFDBDE8aqA4zq9AbwI7D3B90l6YJ7/
	 D7MmRIhxnXXyOTjGdn0X2/0FD2RcKkBZu3sSjbZG3qZHc3Iuj8TE8NcpM1xT3po+5I6o3
	 8/1qyb/8HNbsG1GRquaqDss6A0Nr2+15ohhwmj7h+qM7wI9WQ7jbtgkzUsdJVgDZS+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=wZj40X9c;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93822606A31A;
	Tue,  1 Dec 2026 03:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93822606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=wZj40X9c
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 5A3D44B0;
	Tue,  1 Dec 2026 04:18:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796095116;
	bh=iauY5Exsxf6IO6OQtuTiym/qMeyZ766VJnxpDFm4tFE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=wZj40X9cw1bwD97ukOUAOLu6vL4ZQROuXBHTAab9Q1tBHq1sGRHmLj9sCb2fTcPwc
	 YRdu1Pvb31j7O2qmQhLh9wDLnUiWP+Y8xRh3yfXV8yJG6L/RACVhVl133f1gFDzKR9
	 ZQmQESWXZzYE2vpglaAIloFUAT3UTc6FZpEySaZ0=
Date: Tue, 1 Dec 2026 12:21:08 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Ricardo Ribalda <ribalda@chromium.org>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] media: uvcvideo: Relax the 80 columns rules for
 the quirk db
Message-ID: <20261201032108.GM24781@killaraus.ideasonboard.com>
References: <20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org>
 <20261130-uvc-sorted-v2-2-795f47fbb703@chromium.org>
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
In-Reply-To: <20261130-uvc-sorted-v2-2-795f47fbb703@chromium.org>

On Mon, Nov 30, 2026 at 02:46:56PM +0000, Ricardo Ribalda wrote:
> The listing could be a bit nicer if we relaxed a bit the rule here. This
> patch shows how it would look like.
> 
> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>

That's more readable indeed. A few comments below.

> ---
>  drivers/media/usb/uvc/uvc_driver.c | 48 ++++++++++++++------------------------
>  1 file changed, 17 insertions(+), 31 deletions(-)
> 
> diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> index b789bc55e02b..530fe51522dc 100644
> --- a/drivers/media/usb/uvc/uvc_driver.c
> +++ b/drivers/media/usb/uvc/uvc_driver.c
> @@ -2554,12 +2554,10 @@ static const struct usb_device_id uvc_ids[] = {
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x03f0, 0xe207, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= (kernel_ulong_t)&uvc_quirk_stream_no_fid },
>  	/* Quanta ACER HD User Facing */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4033, USB_CLASS_VIDEO, 1,
> -					UVC_PC_PROTOCOL_15),
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4033, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
>  	  .driver_info		= UVC_INFO_VERSION(0x010a) },
>  	/* Quanta ACER HD User Facing */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4035, USB_CLASS_VIDEO, 1,
> -					UVC_PC_PROTOCOL_15),
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4035, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
>  	  .driver_info		= UVC_INFO_VERSION(0x010a) },
>  	/* LogiLink Wireless Webcam */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x0416, 0xa91a, USB_CLASS_VIDEO, 1, 0),
> @@ -2583,27 +2581,21 @@ static const struct usb_device_id uvc_ids[] = {
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x0823, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_WAKE_AUTOSUSPEND) },
>  	/* Logitech Quickcam Fusion */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC,
> -					1, 0) },
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC, 1, 0) },
>  	/* Logitech Quickcam Orbit MP */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC,
> -					1, 0) },
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC, 1, 0) },
>  	/* Logitech Quickcam Pro for Notebook */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC,
> -					1, 0) },
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC, 1, 0) },
>  	/* Logitech Quickcam Pro 5000 */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC,
> -					1, 0) },
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC, 1, 0) },
>  	/* Logitech Quickcam OEM Dell Notebook */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC,
> -					1, 0) },
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC, 1, 0) },
>  	/* Logitech Quickcam OEM Cisco VT Camera II */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC,
> -					1, 0) },
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC, 1, 0) },
>  	/* Logitech HD Pro Webcam C920 */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x082d, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTORE_CTRLS_ON_INIT
> -					       | UVC_QUIRK_INVALID_DEVICE_SOF) },
> +						| UVC_QUIRK_INVALID_DEVICE_SOF) },

That looks weird. I think this would be better:

	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTORE_CTRLS_ON_INIT |
						 UVC_QUIRK_INVALID_DEVICE_SOF) },

>  	/* Logitech HD Pro Webcam C925e */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x085b, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_INVALID_DEVICE_SOF) },
> @@ -2660,8 +2652,7 @@ static const struct usb_device_id uvc_ids[] = {
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x06f8, 0x300c, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= (kernel_ulong_t)&uvc_quirk_fix_bandwidth },
>  	/* Avermedia GC515 */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x07ca, 0x1515, USB_CLASS_VIDEO, 1,
> -					UVC_PC_PROTOCOL_15),
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x07ca, 0x1515, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
>  	  .driver_info		= UVC_INFO_VERSION(0x0110) },
>  	/* AVerMedia Live Gamer HD 2 capture card */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x07ca, 0x1570, USB_CLASS_VIDEO, 1, 0),
> @@ -2721,10 +2712,9 @@ static const struct usb_device_id uvc_ids[] = {
>  	/* Aveo Technology USB 2.0 Camera */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x1871, 0x0306, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_MINMAX
> -					| UVC_QUIRK_PROBE_EXTRAFIELDS) },
> +						| UVC_QUIRK_PROBE_EXTRAFIELDS) },

Same here.

>  	/* Aveo Technology USB 2.0 Camera (Tasco USB Microscope) */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x1871, 0x0516, USB_CLASS_VENDOR_SPEC,
> -					1, 0) },
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x1871, 0x0516, USB_CLASS_VENDOR_SPEC, 1, 0) },
>  	/* Ecamm Pico iMage */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x18cd, 0xcafe, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_EXTRAFIELDS) },
> @@ -2738,8 +2728,7 @@ static const struct usb_device_id uvc_ids[] = {
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x18ec, 0x3290, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= (kernel_ulong_t)&uvc_quirk_probe_def },
>  	/* The Imaging Source USB CCD cameras */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC,
> -					1, 0) },
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC, 1, 0) },
>  	/* Bodelin ProScopeHR */
>  	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
>  				| USB_DEVICE_ID_MATCH_DEV_HI
> @@ -2763,7 +2752,7 @@ static const struct usb_device_id uvc_ids[] = {
>  	/* SiGma Micro USB Web Camera */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x1c4f, 0x3000, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_MINMAX
> -					| UVC_QUIRK_IGNORE_SELECTOR_UNIT) },
> +						| UVC_QUIRK_IGNORE_SELECTOR_UNIT) },

And here.

With that,

Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>

>  	/* Actions Microelectronics Co. Display capture-UVC05 */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x1de1, 0xf105, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_DISABLE_AUTOSUSPEND) },
> @@ -2774,8 +2763,7 @@ static const struct usb_device_id uvc_ids[] = {
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x2833, 0x0201, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= (kernel_ulong_t)&uvc_quirk_force_y8 },
>  	/* Oculus VR Rift Sensor */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x2833, 0x0211, USB_CLASS_VENDOR_SPEC,
> -					1, 0),
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x2833, 0x0211, USB_CLASS_VENDOR_SPEC, 1, 0),
>  	  .driver_info		= (kernel_ulong_t)&uvc_quirk_force_y8 },
>  	/* GEO Semiconductor GC6500 */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x29fe, 0x4d53, USB_CLASS_VIDEO, 1, 0),
> @@ -2805,8 +2793,7 @@ static const struct usb_device_id uvc_ids[] = {
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b3a, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
>  	/* Intel Realsense D555 Depth Camera */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b56, USB_CLASS_VIDEO, 1,
> -					UVC_PC_PROTOCOL_15),
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b56, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
>  	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
>  	/* Intel Realsense D405 Depth Camera */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b5b, USB_CLASS_VIDEO, 1, 0),
> @@ -2818,8 +2805,7 @@ static const struct usb_device_id uvc_ids[] = {
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1155, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
>  	/* Intel Realsense D436 Camera */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1156, USB_CLASS_VIDEO, 1,
> -					UVC_PC_PROTOCOL_UNDEFINED),
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1156, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
>  	/* Generic USB Video Class */
>  	{ USB_INTERFACE_INFO(USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_UNDEFINED) },

-- 
Regards,

Laurent Pinchart
