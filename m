Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045165;
	b=JwoRIci22tFzr67Bp9hMWwuMfeVKgJcieWdQBxgjELkMmq/SJXt4npBKrP/5/MfjpYbQ
	 g/3FkBbtvvs0rh/8lTPX6ljDnmNhhqU3HZH0guXX2HDARw69iCa9jQml8lddMz9cCFl3t
	 CzBUHWSLeLk4ko6+OGoqFYYwDG9tBJfm+UGnUFhHBUHi8FLxNcDv05t6bO0/oIgNQtejc
	 nwHAIUw8WI2qi1OSn8hQggPerdQeu+w+Rzw8RLY47xn5x9cMZ3khEYuA3kGG/AUq5atk6
	 chAxj0FMpKz5QwaaXfY/uXOTl+jkft9LmkGeJn0CbLNSVFUiAmFvLx0nthO4vA/ryLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045165;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=e6pMyyYxiHb/R/M0xl3sHp2CIuK6/Om5dCm5USqlbmo=;
	b=J7xH8Wx1a6IgO4fM/AD8heP5Pk6WfG8H+9Lkch1mkVDFVCw3MTiF3DSvjB91469ha53b
	 oLgHkmtwXh6FMndPxbax3Opm9qESlZ4355Zk8NEokjsKnGvRQrBsdelcsH+8h18ua/tre
	 7oqUhU1IfzL3aZoTrCiynNfj2pHbVuZWcoPOaasBDrnf4ZO4rw9Spw9obKgU5lsjq0YnA
	 PdwU0+mVRq0fuNgegNMA9HMqELLxgK8PQwSF5EIc3v8ypbVWMAhFpxKB/XKvWKEuOICP0
	 uYuhbIRIJPozrjLL1o+4jAOSp2JN8Gw2J1oS534fO/3Va0QhCtDI2YZx24cCOFywh9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=pJKj3EZM;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BE6606A320;
	Mon, 30 Nov 2026 13:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39BE6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=pJKj3EZM
Received: from killaraus.ideasonboard.com (p773008-ipoe.ipoe.ocn.ne.jp [153.242.130.7])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 806704B0;
	Mon, 30 Nov 2026 14:23:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796045006;
	bh=W7pf3OBkc6q0KPuSWMd6NlK2hjdyV5RC48aD7mRpIJA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=pJKj3EZMrDTX1o92aHApZQjBQ8IQpL9lyzjjsGkFmvbuybKv6rYLeb1s1haNEx++R
	 sZYcFcyhkVprp38euS3sMPqEB+qLg836UxgjHjBrVg7aLQSStSrKPVTTlKczdqFsTU
	 7D7tev6+WMsmGNyRYxdYwZOCDoVv1z8j8tkc7jLA=
Date: Mon, 30 Nov 2026 22:25:58 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Ricardo Ribalda <ribalda@chromium.org>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] media: uvcvideo: Sort all the uvc_ids quirks
Message-ID: <20261130132558.GB91231@killaraus.ideasonboard.com>
References: <20261002-uvc-sorted-v1-0-65f52e4d7e16@chromium.org>
 <20261002-uvc-sorted-v1-3-65f52e4d7e16@chromium.org>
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
In-Reply-To: <20261002-uvc-sorted-v1-3-65f52e4d7e16@chromium.org>

On Fri, Oct 02, 2026 at 03:29:07PM +0000, Ricardo Ribalda wrote:
> We seemed to have some devices out of order. Fix them.
> 
> Also, add a couple of auto comments to help the CI identify what parts
> needs to be sorted.
> 
> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
> ---
>  drivers/media/usb/uvc/uvc_driver.c | 35 +++++++++++++++++++----------------
>  1 file changed, 19 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> index 049566a4e5f7..45267a59003a 100644
> --- a/drivers/media/usb/uvc/uvc_driver.c
> +++ b/drivers/media/usb/uvc/uvc_driver.c
> @@ -2550,6 +2550,7 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
>   * Sort these by vendor/product ID.
>   */
>  static const struct usb_device_id uvc_ids[] = {
> +	/* keep-sorted start block=yes */

I'm really not a fan of this, but I won't oppose it either.

Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>

>  	/* HP Webcam HD 2300 */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x03f0, 0xe207, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= (kernel_ulong_t)&uvc_quirk_stream_no_fid },
> @@ -2582,6 +2583,22 @@ static const struct usb_device_id uvc_ids[] = {
>  	/* Logitech, Webcam B910 */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x0823, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_WAKE_AUTOSUSPEND) },
> +	/* Logitech HD Pro Webcam C920 */
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x082d, USB_CLASS_VIDEO, 1, 0),
> +	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTORE_CTRLS_ON_INIT
> +					       | UVC_QUIRK_INVALID_DEVICE_SOF) },
> +	/* Logitech HD Pro Webcam C925e */
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x085b, USB_CLASS_VIDEO, 1, 0),
> +	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_INVALID_DEVICE_SOF) },
> +	/* Logitech HD Pro Webcam C922 */
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x085c, USB_CLASS_VIDEO, 1, 0),
> +	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_INVALID_DEVICE_SOF) },
> +	/* Logitech Rally Bar Huddle */
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x087c, USB_CLASS_VIDEO, 1, 0),
> +	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
> +	/* Logitech Rally Bar */
> +	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x089b, USB_CLASS_VIDEO, 1, 0),
> +	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
>  	/* Logitech Quickcam Fusion */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC,
>  					1, 0) },
> @@ -2600,22 +2617,6 @@ static const struct usb_device_id uvc_ids[] = {
>  	/* Logitech Quickcam OEM Cisco VT Camera II */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC,
>  					1, 0) },
> -	/* Logitech HD Pro Webcam C920 */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x082d, USB_CLASS_VIDEO, 1, 0),
> -	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTORE_CTRLS_ON_INIT
> -					       | UVC_QUIRK_INVALID_DEVICE_SOF) },
> -	/* Logitech HD Pro Webcam C925e */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x085b, USB_CLASS_VIDEO, 1, 0),
> -	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_INVALID_DEVICE_SOF) },
> -	/* Logitech HD Pro Webcam C922 */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x085c, USB_CLASS_VIDEO, 1, 0),
> -	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_INVALID_DEVICE_SOF) },
> -	/* Logitech Rally Bar Huddle */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x087c, USB_CLASS_VIDEO, 1, 0),
> -	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
> -	/* Logitech Rally Bar */
> -	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x089b, USB_CLASS_VIDEO, 1, 0),
> -	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
>  	/* Logitech Rally Bar Mini */
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08d3, USB_CLASS_VIDEO, 1, 0),
>  	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
> @@ -2810,6 +2811,8 @@ static const struct usb_device_id uvc_ids[] = {
>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1156, USB_CLASS_VIDEO, 1,
>  					UVC_PC_PROTOCOL_UNDEFINED),
>  	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
> +	/* keep-sorted end */
> +
>  	/* Generic USB Video Class */
>  	{ USB_INTERFACE_INFO(USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_UNDEFINED) },
>  	{ USB_INTERFACE_INFO(USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15) },

-- 
Regards,

Laurent Pinchart
