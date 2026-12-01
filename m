Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095393;
	b=4zAVfrXo3UwJMrnrtJxf3nrY8jvEBZi09eniTykyKDgb4+TIfNzJxuqoQ8eyqPchEJB8
	 tuxA2o9FTl7nMI7Arggon4asKWpIm2l9itmjrw8uQuUgvAHL3UsZP1xdVmNFVDVR7zVOm
	 ZcLAc6CPJd4uL2+aOHYU2fEqenDPbM8F9QLAEffTbA8PSQMfIFSJZY8/MZ8bjCkPp+I04
	 8MoS08ktvkX82rHMgfiqPbwuT9jVvILF0AGTY6b25Z6t5RPWuQRxCw716/d2A3pRunTyd
	 Kq/z4mB5gq5Ew49xYRieT72PDuUBD5oODmgV6ANQzIL4Li6SnkCEx7gQbH6IWyHFIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095393;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=e3onf9E0GUQ4tgpmjGmPs9azeLcoX3bnGbhQ/OUY3fo=;
	b=lzI3p/1Zr10oEgWHLVoSoA0e661pGMQjvS52oVFe1SgPRu75EMa7Rzn7HPc8NBlC1Qj0
	 RY39vexacQRoznkISDEEj2iRUTzA1fjLTDLizina4WOFpFc4QidYig3ucSjhWKFyfprpO
	 RB9ic7Kx2uqIYc+6JUY1jXXcKuSIxIoLVoeKwQ7kvFBQngaxhSHtv8QbFHicXbQCcMz3h
	 d2ZDz511aA2vG3RjsRbAOA5H24G+dLYZhToG0xUvItWD7Iy78YNU4b4y5y6qn8PupHR43
	 5r+n2D5UqHOvaQAqHxKzLxfgm3AoIzrBpDh86WjKlVFzTkLP8ESidoGxHYxpYimfZfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=jOXqBfwZ;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84330606A31A;
	Tue,  1 Dec 2026 03:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84330606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=jOXqBfwZ
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id D375D4B0;
	Tue,  1 Dec 2026 04:20:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796095233;
	bh=9hLLKYnSJm52EilvJ1lBQv7bbHvk6wltlEJ4TlpN228=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jOXqBfwZY4oWdv5qfg89d+ias3cGCUqP93WOfQJ7kLZJqHNXCZN8tAaORFp9oqc6/
	 sKv4+Pdk2acXCYNCtL87R+7AkWyeskCgB/8X3eRRbzQltIuKN4uESPloGCz5AFK4bD
	 a+RINpOc1vJMeAWGAKX7o+wHdnhS7dv8iXhTFMGk=
Date: Tue, 1 Dec 2026 12:23:07 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Ricardo Ribalda <ribalda@chromium.org>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] media: uvcvideo: Sort all the uvc_ids quirks
Message-ID: <20261201032307.GO24781@killaraus.ideasonboard.com>
References: <20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org>
 <20261130-uvc-sorted-v2-3-795f47fbb703@chromium.org>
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
In-Reply-To: <20261130-uvc-sorted-v2-3-795f47fbb703@chromium.org>

On Mon, Nov 30, 2026 at 02:46:57PM +0000, Ricardo Ribalda wrote:
> Create two sections of quirks, one that can use
> USB_DEVICE_AND_INTERFACE_INFO() and the other that cannot.
> 
> We seemed to have some devices out of order. Fix them.
> 
> Also, add keep-sorted comments to help the CI identify what parts
> need to be sorted.
> 
> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>

Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>

> ---
>  drivers/media/usb/uvc/uvc_driver.c | 59 ++++++++++++++++++++++----------------
>  1 file changed, 35 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> index 530fe51522dc..5ae56da7388e 100644
> --- a/drivers/media/usb/uvc/uvc_driver.c
> +++ b/drivers/media/usb/uvc/uvc_driver.c
> @@ -2547,9 +2547,14 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
>   * VENDOR_SPEC because they don't announce themselves as UVC devices, even
>   * though they are compliant.
>   *
> - * Sort these by vendor/product ID.
> + * Use USB_DEVICE_AND_INTERFACE_INFO() instead of open-coded matching whenever
> + * possible. Sort the entries by vendor/product ID, grouped into:
> + * - Devices matched with USB_DEVICE_AND_INTERFACE_INFO()
> + * - Devices that require open-coded matching
> + * - Generic USB Video Class entries
>   */
>  static const struct usb_device_id uvc_ids[] = {
> +	/* keep-sorted start block=yes */
>  	/* HP Webcam HD 2300 */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x03f0, 0xe207, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= (kernel_ulong_t)&uvc_quirk_stream_no_fid },
> @@ -2580,18 +2585,6 @@ static const struct usb_device_id uvc_ids[] = {
>  	/* Logitech, Webcam B910 */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x0823, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_WAKE_AUTOSUSPEND) },
> -	/* Logitech Quickcam Fusion */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC, 1, 0) },
> -	/* Logitech Quickcam Orbit MP */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC, 1, 0) },
> -	/* Logitech Quickcam Pro for Notebook */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC, 1, 0) },
> -	/* Logitech Quickcam Pro 5000 */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC, 1, 0) },
> -	/* Logitech Quickcam OEM Dell Notebook */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC, 1, 0) },
> -	/* Logitech Quickcam OEM Cisco VT Camera II */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC, 1, 0) },
>  	/* Logitech HD Pro Webcam C920 */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x082d, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTORE_CTRLS_ON_INIT
> @@ -2608,6 +2601,18 @@ static const struct usb_device_id uvc_ids[] = {
>  	/* Logitech Rally Bar */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x089b, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
> +	/* Logitech Quickcam Fusion */
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC, 1, 0) },
> +	/* Logitech Quickcam Orbit MP */
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC, 1, 0) },
> +	/* Logitech Quickcam Pro for Notebook */
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC, 1, 0) },
> +	/* Logitech Quickcam Pro 5000 */
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC, 1, 0) },
> +	/* Logitech Quickcam OEM Dell Notebook */
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC, 1, 0) },
> +	/* Logitech Quickcam OEM Cisco VT Camera II */
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC, 1, 0) },
>  	/* Logitech Rally Bar Mini */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08d3, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
> @@ -2729,17 +2734,6 @@ static const struct usb_device_id uvc_ids[] = {
>  	  .driver_info		= (kernel_ulong_t)&uvc_quirk_probe_def },
>  	/* The Imaging Source USB CCD cameras */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC, 1, 0) },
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
> @@ -2807,6 +2801,23 @@ static const struct usb_device_id uvc_ids[] = {
>  	/* Intel Realsense D436 Camera */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1156, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
> +	/* keep-sorted end */
> +
> +	/* Devices that cannot use USB_DEVICE_AND_INTERFACE_INFO() */
> +	/* keep-sorted start block=yes by_regex=\.idVendor\s*=\s*(\w+),\.idProduct\s*=\s*(\w+) */
> +	/* Bodelin ProScopeHR */
> +	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
> +				| USB_DEVICE_ID_MATCH_DEV_HI
> +				| USB_DEVICE_ID_MATCH_INT_INFO,
> +	  .idVendor		= 0x19ab,
> +	  .idProduct		= 0x1000,
> +	  .bcdDevice_hi		= 0x0126,
> +	  .bInterfaceClass	= USB_CLASS_VIDEO,
> +	  .bInterfaceSubClass	= 1,
> +	  .bInterfaceProtocol	= 0,
> +	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_STATUS_INTERVAL) },
> +	/* keep-sorted end */
> +
>  	/* Generic USB Video Class */
>  	{ USB_INTERFACE_INFO(USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_UNDEFINED) },
>  	{ USB_INTERFACE_INFO(USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15) },

-- 
Regards,

Laurent Pinchart
