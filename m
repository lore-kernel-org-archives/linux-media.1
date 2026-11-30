Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045490;
	b=sQAP0y2kPU7RzsAWAMgMTgJHMHmYcI7Ivg2VSZ7Uwr+RLSKG8xtUTaIZyFyfLqNQMe+T
	 fPThPQjDnzCzwdEpxogSwJJ3lsSsqq+iNxcrL1i2YeNxLCN4sIUlDKuzWODkgYi0k6hQw
	 kncvaczWJ0uD/lSFkRDfneZkbHFDpspjkooSGNlX3fvQbaJLEDWZIhKCs9WWPpz7GhSz8
	 NevDAcOjajwhiCwhb+uw5aUL2xkoq7cVgW23JN7voeCIpLdT89Kly081jZ1U8EfnxDL6V
	 zqTiagCM9hv6Lc9f0pMUhTxDicjnyaI/rXE770RbjVFjTaUrNoq+Zz5iLwunZXOSfNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045490;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gsplKPhnJIKAQ/u5T2KE12b5xZUeLLnEgcD2pys59as=;
	b=2z8jl6dpjIhFAJ3yJLxcgb8MBun9+O4Gxi85YOwdKdb9pl3VUJlu+uRDnDqQmzIfvJu7
	 4yb3bu1iLqM2t4qrG4dfBYTjzoPvNQ+x9pKW21gJPnrBApnsBYpHdoUlm36I7QhCCHBOd
	 3YToPadXda+oAlRM+ENzLktzh+TnH6aOh8uT3hSDAWn7+hlv6QlbirAjO8BMbdTAYcZ8T
	 FpJFvNtm5tjUuORoQJhn6VDEzioBQaFA5RbXzXuHhqV1Hbal9HLpRyuANz+qtfv3n9djX
	 kJAMKz27Sy171MnSE7aHmJ13psq+H2d8LNJNfRYq6nDY+IZ+PcJ3VblAlR1dkIxvwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4NYhTsq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E039606A336;
	Mon, 30 Nov 2026 13:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4NYhTsq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4EE1F0089A;
	Mon, 30 Nov 2026 13:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796045489;
	bh=gsplKPhnJIKAQ/u5T2KE12b5xZUeLLnEgcD2pys59as=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=l4NYhTsqnijYS83Y/mh/SRYJsDjDHRp25aZPMJH+7xR/vDzC102kymvoLG8FiaY0+
	 D3Vfcnz6eBny/icAFWkhykiI6CDkv4zKREexGa6onKcRzfVPE1KVrsnnRqRI1bJwaK
	 JM4FIIvje6p8TPfIbybqJUDk0tX5Ir1/ArLpBwytoYJeHQh3LWRPGB9fiFcACIWVzq
	 XMcE9M/PB7GfFKGXwc0XlP5WD6p2w5OKUgDovmbKSpFUpdXrRxv2Iv6ZxN76iOS9UZ
	 Pp4lGaTiC+0oSEESDawGGqLZi/D+gi8zIySpbyajWW64FrCPAxhS3GYYlODe6MQLT9
	 7yV+B5jX5qCyg==
Message-ID: <b1edb704-4185-4ca5-9519-dde3db860f78@kernel.org>
Date: Mon, 30 Nov 2026 14:31:26 +0100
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
Subject: Re: [PATCH 3/3] media: uvcvideo: Sort all the uvc_ids quirks
To: Ricardo Ribalda <ribalda@chromium.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261002-uvc-sorted-v1-0-65f52e4d7e16@chromium.org>
 <20261002-uvc-sorted-v1-3-65f52e4d7e16@chromium.org>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261002-uvc-sorted-v1-3-65f52e4d7e16@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 2-Oct-26 17:29, Ricardo Ribalda wrote:
> We seemed to have some devices out of order. Fix them.
> 
> Also, add a couple of auto comments to help the CI identify what parts
> needs to be sorted.
> 
> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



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
> 

