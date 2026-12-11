Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981923;
	b=xd11NLnOS2crtThpNVhzXAGmkQsSvgXd6B79MmFSCAMJ5YqyAlyS25TVu4VQ0acMZSy/
	 moW2gibp5+opWG69FKvIcjyGF5kc8Ip23TSeD35gUTlCREz/r+WevqsvRcdrd/t76aKyX
	 F1xNf7DX3kpXVwwt67pFEEL/MPf/v0780exS/N9SovO3721rRmmBbxgjr7THmikNFdxZg
	 ulNEmoWhIO6iEd2phROLQfrvO6kLvn0ChxKz7QhlxEA03Pmb6tvOj9iLsVQy8JsMz8VqT
	 5PX7G584jQBUkygy95Ac4Sosdvg3DZNgn9CiCXtoZSWm3u3wtuaHGutuuHEQkh2m9Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=NN3QmMIv68Ga6OyvFOsl5GuosxLf+r0Iendx93l2/94=;
	b=JBR1nDg1TmaapaXlbRbA8sAMtpvfTV/CddS1btaI3QXZtbmfy2onFeN9BhVObfjQBf9+
	 Gvvf1gAhxlgpSbAy172mfLQ23q+icuSM5paAaH+5eoW2sntT51vGtH5lxnKdgddtZfItt
	 XkjtIToQZv8uRNfEdDckquqaSvGdfwbKHFE4XwaADNT3D3jcBFd3q4tNYFTI92WBHosxx
	 PM3yUjGqNyEvm7xF8uuLQf81TYfu8RtaHcapPHiOx6OF28tSvym9C71EI9wrv5mEuIP6X
	 k8tf8/lL4DSzZ+cepQH2zFAg59hvFSg4TgmlZ58OrL//1DkG5gfChssMrDwojMgVgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BsnGWCSU;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF766606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 09:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF766606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BsnGWCSU
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04bea9a93so5753005ad.3
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 01:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796981922; x=1797586722; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NN3QmMIv68Ga6OyvFOsl5GuosxLf+r0Iendx93l2/94=;
        b=BsnGWCSU8EU/3lYnX1UjBEfDQtPGYsOsprMZhIhhXZtqTNbCghoJaoPmmoS5IBAHFr
         VnjAVAlN5IMZYCQgxomxUuR887a1xPTvSK+ve/k1BuOCKp2yDStaf57Y/F9rqMT46Dbp
         1hQni0l1eSbz7UrkqAEhSJ8nU8tUDtcyFMhdY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981922; x=1797586722;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NN3QmMIv68Ga6OyvFOsl5GuosxLf+r0Iendx93l2/94=;
        b=BUJLae0ojLh5h0OFHBjxWDTRbX5lP4ehbiWDMsgX8AN4v3jrKoTHPWZ/reVWRJCbXF
         MMFmBQRgrcZmBeBY/0hzwBBEZiRX08z70KfOdBRPR8nOOoJlAKHPaMCiv41Z4zB51Zdr
         s3Y6D9Xhnc4utMK/Xw4yUFsEx8ZCM+1gxLEkww1tvccUxq2fvGQXTqXVMU6GYA6t1gkD
         HnnMxGxkoRo2Qdl9OAY6OcrZU5MiREBozzeI16p3tRyHk64/SdQVSukiR0uP7YnTYY4o
         Bq37mNW6zfNevoRxjRMfMs/0+HGxZNLDUof2Erha62h78cmNRXCIQTbd1fDcmiQLz9M2
         9n+Q==
X-Gm-Message-State: AB4q+uEXvs6S9xwqKu8Oj4M4OEgM75d8LgrTYk7cOP4LCPn6EVvHpCDb
	1PMOw0HKBT1t4ctQXbTn4mmdOscLFJAU5PmO/g+PPI674JPxRUIsQeGW9pqcdngyXVB1G9qaNQ/
	IYVkUVcrz
X-Gm-Gg: AZFdTZedX23xa+JyGKVjehUS/7W+PlrEbVxPOclBsbs+Dxj7MrGN7/p4UZ/Bl2lLi7j
	OQzRE/EUOr/6EpaRCkvpnkcDFJqO0f4jRFFaIoJb8HnkIwXH/YJmFX/RgMjFxHwa1hKp/NcNmeP
	3pVeQUNDPdlbb4a8G2m0vSBWBpcxdfhKYjZ4YQy9YiFNUNCA9iPL30vHQXu7Lh2wCUMkUr2I3PU
	lh/BsG9YdOBYm/RO5uzIuPPXXodVwqB56Zp13mLufzXiEyL8q8awm2K5wmDTll5ogfG529weEIm
	QavqztLjsT+CRUs6qnHxSzQj5Lj2na8MUU0Amh1tw9pi/3X8PHgn0wcubjSZTOa9cbE4xIJNBb4
	dFNqei30O4fEuZODvNJ83KuIh3r2jDbaJ+QBn95luQiunDUNRmQ16xyBIHh7iFlydhky+g+/4gl
	9sNxXht5mF5KnMOzyP64be7TOpqKi4K8JimfdBVKRaCvvMiBjfkO87kNsmOiTDxLmlNwXd6Zrn6
	MkhStPzjtMhkRXS6DNjiN1iOFBUSve4wFvpJbFBOZ+x414JWZU9m0Ut/DMoBSXhPfJ8PWQChlGl
	YcbKCwSuvmdY2wm4R3bu2mORJoAP2Ktt+hp5Jy/1RQFQFLhcJdRGlWKTqfnsFnCLGg==
X-Received: by 2002:a17:903:2442:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f47b9f8447mr23307805ad.37.1796981922016;
        Fri, 11 Dec 2026 01:38:42 -0800 (PST)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com. [74.125.82.47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b720asm13353305ad.72.2026.12.11.01.38.41
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:38:41 -0800 (PST)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b61b418e97so324195c88.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 01:38:41 -0800 (PST)
X-Received: by 2002:a05:7023:c9c4:10b0:1b5:283:79c8 with SMTP id
 a92af1059eb24-1b614cf9a3emr1724432c88.4.1796981920230; Fri, 11 Dec 2026
 01:38:40 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <91137e13-102b-41a6-8f14-14fb33a3e554@lynne.ee> <20261211064112.926079-1-dev@lynne.ee>
In-Reply-To: <20261211064112.926079-1-dev@lynne.ee>
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Fri, 11 Dec 2026 10:38:26 +0100
X-Gmail-Original-Message-ID: <CANiDSCviMQ0MxGb1wYHewWBRCPexqnnsqRoCxrjdUJ5vFAN7Xw@mail.gmail.com>
X-Gm-Features: Aa3M54qdhJF58xkdXaNQ0Bw7IdLp2THSB78s7BbRiDWIrG9M6NcZdItrhG2x4Ug
Message-ID: <CANiDSCviMQ0MxGb1wYHewWBRCPexqnnsqRoCxrjdUJ5vFAN7Xw@mail.gmail.com>
Subject: Re: [PATCH] media: uvcvideo: Add probe delay quirk for Panasonic DC-S1M2
To: Lynne <dev@lynne.ee>
Cc: linux-media@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Lynne

Thanks for your patch

On Fri, 11 Dec 2026 at 07:41, Lynne <dev@lynne.ee> wrote:
>
> The Panasonic DC-S1M2 (04da:2385) in webcam mode stops responding on its
> default control endpoint if a class request arrives right after the
> configuration has been set. uvcvideo's first request (GET_INFO on a
> standard control, or GET_CUR on the probe control) is sent about 1 ms
> after SET_CONFIGURATION and never completes. Afterwards even standard
> GET_DESCRIPTOR requests time out, then everything fails with -EPROTO, and
> only removing power from the camera recovers it:

Can you send the camera descriptor?

lsusb -v -d 04da:2385

We like to keep a descriptor list for the quirked cameras.

>
>   uvcvideo 3-1:1.0: Failed to query (GET_INFO) UVC control 2 on unit 2: -110 (exp. 1).
>   uvcvideo 3-1:1.0: Failed to query (GET_INFO) UVC control 2 on unit 1: -110 (exp. 1).
>   uvcvideo 3-1:1.1: Failed to query (GET_CUR) UVC probe control : -71 (exp. 34).
>   uvcvideo 3-1:1.0: probe with driver uvcvideo failed with error -71
>
> A usbmon trace confirms the camera answers every request normally once
> it has been given time after configuration. Add a quirk that sleeps
> before talking to the device, and enable it for the DC-S1M2.

Also if you have the traces from when it fails, that would be nice to have.
Do you happend to have some traces from another OS (likely windows)
where the camera works?

>
> Signed-off-by: Lynne <dev@lynne.ee>
> ---
>  drivers/media/usb/uvc/uvc_driver.c | 13 +++++++++++++
>  drivers/media/usb/uvc/uvcvideo.h   |  1 +
>  2 files changed, 14 insertions(+)
>
> diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> index 9aac7e8..65f4791 100644
> --- a/drivers/media/usb/uvc/uvc_driver.c
> +++ b/drivers/media/usb/uvc/uvc_driver.c
> @@ -8,6 +8,7 @@
>
>  #include <linux/atomic.h>
>  #include <linux/bits.h>
> +#include <linux/delay.h>
>  #include <linux/gpio/consumer.h>
>  #include <linux/kernel.h>
>  #include <linux/list.h>
> @@ -2221,6 +2222,15 @@ static int uvc_probe(struct usb_interface *intf,
>         dev->quirks = uvc_quirks_param == -1
>                     ? dev->info->quirks : uvc_quirks_param;
>
> +       /*
> +        * Some devices (Panasonic DC-S1M2) stop responding on their default
> +        * control endpoint, standard requests included, if a class request
> +        * arrives right after the configuration is set. Only removing power
> +        * recovers them. Give them time to start up.
> +        */
> +       if (dev->quirks & UVC_QUIRK_PROBE_DELAY)
> +               msleep(3000);

3 seconds seems like a lof time :S. Have you tried with a smaller delay?

If this is the only device that has this issue, maybe we can start
with a "usb_match_one_id".
Check this: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/media/usb/uvc/uvc_video.c#n159

Have you tried with
usbcore.quirks=04da:2385:g
or
usbcore.quirks=04da:2385:n

If that solves it... then maybe the right place to fix it would be in
the usbcore.


Thanks again!

> +
>         if (id->idVendor && id->idProduct)
>                 uvc_dbg(dev, PROBE, "Probing known UVC device %s (%04x:%04x)\n",
>                         udev->devpath, id->idVendor, id->idProduct);
> @@ -2624,6 +2634,9 @@ static const struct usb_device_id uvc_ids[] = {
>         /* Logitech Rally Bar Mini */
>         { USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08d3, USB_CLASS_VIDEO, 1, 0),
>           .driver_info          = UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
> +       /* Panasonic DC-S1M2 */
> +       { USB_DEVICE_AND_INTERFACE_INFO(0x04da, 0x2385, USB_CLASS_VIDEO, 1, 0),
> +         .driver_info          = UVC_INFO_QUIRK(UVC_QUIRK_PROBE_DELAY) },
>         /* Chicony CNF7129 (Asus EEE 100HE) */
>         { USB_DEVICE_AND_INTERFACE_INFO(0x04f2, 0xb071, USB_CLASS_VIDEO, 1, 0),
>           .driver_info          = UVC_INFO_QUIRK(UVC_QUIRK_RESTRICT_FRAME_RATE) },
> diff --git a/drivers/media/usb/uvc/uvcvideo.h b/drivers/media/usb/uvc/uvcvideo.h
> index f8b2c58..b8a8daa 100644
> --- a/drivers/media/usb/uvc/uvcvideo.h
> +++ b/drivers/media/usb/uvc/uvcvideo.h
> @@ -81,6 +81,7 @@
>  #define UVC_QUIRK_INVALID_DEVICE_SOF   0x00010000
>  #define UVC_QUIRK_MJPEG_NO_EOF         0x00020000
>  #define UVC_QUIRK_MSXU_META            0x00040000
> +#define UVC_QUIRK_PROBE_DELAY          0x00080000
>
>  /* Format flags */
>  #define UVC_FMT_FLAG_COMPRESSED                0x00000001
> --
> 2.55.0
>


-- 
Ricardo Ribalda
