Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050022;
	b=LWBkpHbrfBF02W6Q99/PQYtD5a4Zq04zWmVBojbkoZ2pDZsuu73wcEE7z3MZtO8CF82y
	 ghNe++S0F/AIFyeadkam9XjCcVytCQnQShWzxhJ7Zhb+2FGQg6FayX51aBSNJ5cnMfd5Y
	 tJeBQYSAeQ5yyybM3Jog7ByglF3MHmRLy0XpOWhMT8aZhnsol0vhg7UJcPUg52UESKCVk
	 wA0wOpXwnBybcjjoGZadyhAkYP3IlJtjveLAY/b1dRjQDs8y+CITN+ECeMKugvTi9+uMi
	 /0kdZML7jJK5B51WrTzlIBktWjdv/fh8brvkkTVCfBp406YGRBG7aknxxgnfqzpLnlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=S3HMur2SWOKMUUx8eJ+nL36quG6ONca1hqadQWlMOWU=;
	b=O+poTbvOm8xnv74Bmp10KnGDEKpkZjir8Usbvwjq7QgfsmcBWyKA7Vc17Tv1zyvy+x9D
	 Ter3rU54QkusOYYvXXvqh9fJHXzNk4zPZYvw7aq2d+KkTBz4hfvZ4ZyiXMqkT1XKvxnxi
	 bJkohlTpYQ+m2GdTuuyruGDNDQu0Gf4XwZjEPVImmgqEs4JDHkmXysaykh6/yjiM8D1dd
	 mjXSaTXyv3nop5AGnhM8Fl5f0JELcg1ieX6T2ClGc9sovco6NmarsoUoXPLN8GNVFX+JB
	 HUEleh9cppabZ4Aox4+mZQJO4/PqIuWpVNNqQo5IRjsrUmQQRQzkmsNhEh0FMkZp+2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AMpsEcEG;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9894606A33B
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 14:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9894606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AMpsEcEG
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso98796151fa.2
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 06:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796050020; x=1796654820; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S3HMur2SWOKMUUx8eJ+nL36quG6ONca1hqadQWlMOWU=;
        b=AMpsEcEG6CzfZyeAigzcJt5Dqxw1+9zo8NDQQ72qkj0UJD1GAr6u2vpHy/7bsovJuN
         YT34P3/Nn4HtMh0H4+LKo5LudZe6Zjd1aRJVCbPzwZJ9rLg1sBg+7gsf6ozpzySJxN4I
         NJsEm2Vm93OFNB/w8b+DC4+7G9qcMUEKzHx+4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050020; x=1796654820;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S3HMur2SWOKMUUx8eJ+nL36quG6ONca1hqadQWlMOWU=;
        b=2Gw0ugOl3lnpP8OucmTJD2DF0nybcV81TaCrv3jBQW5CcAYN2sOwggCwsOE/ZMNeA4
         Dm2BXnEDXoUxU2dSWYtj659u2NHvEZgMupGkrMxdNTNmwjgtLyIbrEgj43BSsm3d29ww
         QI0Xj/U9dSlQA/korHQG5qBABBum3B0vochOYfJLWTPJQbxsABO+gnXUFBMSfsl45eix
         PkTowXx5fMOcgRce42WyZLC/Jg1Cwb7eyfL8oFbaJeUpWe7ZcERkoIZRp3VSuryyWw+x
         zgAfzH+7UQpb9gXtqYLCWl7PDRfN/F6Te8EIGmgnEJRWTWNNgkMmNma1ArCmyW4DGTT4
         iFpg==
X-Gm-Message-State: APuU4Z+wK9lUKelqqyDPKecpRDGe5yNN5BP16QT74Akumhnvyq6mMAYY
	QfwAviGpNWEBH/KrkqI96DxvJV5LHesfkeeunCkiGcAeT3NOnuzMyBdp6FRy2a6WAQ==
X-Gm-Gg: AZFdTZe+P7gze8QxrpRYPeOF/O2mvboJdIU5Y/Gu3jLy0Td11S5SwrHYOJvdm8LpLiH
	++1IRnR21tfuQ1xIEq1M5OkgpbdpZAudZppe0vc1+2A0n0yJgjXwedrl0NTde7BMuLUkh3/0Nfc
	QVf7YUt7TsvuWjw5lwZiq+PKm66taLKxjfbWG3v1SYCNeYKGy8cVdmof9vPSBEidy7ooHMM9eIm
	/t3wAiD5K7LF+AmUnmNE60vLKzMSZVHZiVOoZLjX26luYOWSa2NphMaCojw10Q8MW32E/1TGe8A
	ntTC+yhdZcZziGqFrwjR7DLm7t2P23IG071GSdlRWHDPwfAqN29VEg0QR22ADs84JhIgldBpwb0
	hLl76B2EB5XJWnZLH9bihUB68LNYN43FSLDdt0Gx8WiowW8XMy71iVTVDZ2SEKvYT0OUsmn7MhN
	eN96yX9AKBB2fmk9gXIxiWzkMIyC0ngD5ShN24lrTQScSluD3GrPTgbwlaghzr5gfFS1ivu7Rk6
	k0jbWnfISE1XzyY45bZH1MvK5B3tQhK+y1kGf95TJdDp8wXZZD7W4/o6kjQYMEK4bTEplSyNwOh
	CPwHaG+e3rkWDBh+FhQ4uVP59O0BeBTB7X6K0uEZxHWfpcY6B4itHUf9JRzv6loO5e0rbRzaNOM
	8fXB6oSk4lA==
X-Received: by 2002:a05:651c:41c6:b0:3ae:262f:2fa2 with SMTP id 38308e7fff4ca-3ae7fa699efmr94400781fa.27.1796050020196;
        Mon, 30 Nov 2026 06:47:00 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8056b207sm87121081fa.37.2026.11.30.06.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:46:59 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Mon, 30 Nov 2026 14:46:56 +0000
Subject: [PATCH v2 2/3] media: uvcvideo: Relax the 80 columns rules for the
 quirk db
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-uvc-sorted-v2-2-795f47fbb703@chromium.org>
References: <20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org>
In-Reply-To: <20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ricardo Ribalda <ribalda@chromium.org>
X-Mailer: b4 0.14.3

The listing could be a bit nicer if we relaxed a bit the rule here. This
patch shows how it would look like.

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 drivers/media/usb/uvc/uvc_driver.c | 48 ++++++++++++++------------------------
 1 file changed, 17 insertions(+), 31 deletions(-)

diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
index b789bc55e02b..530fe51522dc 100644
--- a/drivers/media/usb/uvc/uvc_driver.c
+++ b/drivers/media/usb/uvc/uvc_driver.c
@@ -2554,12 +2554,10 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x03f0, 0xe207, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_stream_no_fid },
 	/* Quanta ACER HD User Facing */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4033, USB_CLASS_VIDEO, 1,
-					UVC_PC_PROTOCOL_15),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4033, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
 	  .driver_info		= UVC_INFO_VERSION(0x010a) },
 	/* Quanta ACER HD User Facing */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4035, USB_CLASS_VIDEO, 1,
-					UVC_PC_PROTOCOL_15),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x0408, 0x4035, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
 	  .driver_info		= UVC_INFO_VERSION(0x010a) },
 	/* LogiLink Wireless Webcam */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x0416, 0xa91a, USB_CLASS_VIDEO, 1, 0),
@@ -2583,27 +2581,21 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x0823, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_WAKE_AUTOSUSPEND) },
 	/* Logitech Quickcam Fusion */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Quickcam Orbit MP */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Quickcam Pro for Notebook */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Quickcam Pro 5000 */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Quickcam OEM Dell Notebook */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Quickcam OEM Cisco VT Camera II */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech HD Pro Webcam C920 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x082d, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTORE_CTRLS_ON_INIT
-					       | UVC_QUIRK_INVALID_DEVICE_SOF) },
+						| UVC_QUIRK_INVALID_DEVICE_SOF) },
 	/* Logitech HD Pro Webcam C925e */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x085b, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_INVALID_DEVICE_SOF) },
@@ -2660,8 +2652,7 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x06f8, 0x300c, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_fix_bandwidth },
 	/* Avermedia GC515 */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x07ca, 0x1515, USB_CLASS_VIDEO, 1,
-					UVC_PC_PROTOCOL_15),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x07ca, 0x1515, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
 	  .driver_info		= UVC_INFO_VERSION(0x0110) },
 	/* AVerMedia Live Gamer HD 2 capture card */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x07ca, 0x1570, USB_CLASS_VIDEO, 1, 0),
@@ -2721,10 +2712,9 @@ static const struct usb_device_id uvc_ids[] = {
 	/* Aveo Technology USB 2.0 Camera */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x1871, 0x0306, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_MINMAX
-					| UVC_QUIRK_PROBE_EXTRAFIELDS) },
+						| UVC_QUIRK_PROBE_EXTRAFIELDS) },
 	/* Aveo Technology USB 2.0 Camera (Tasco USB Microscope) */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x1871, 0x0516, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x1871, 0x0516, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Ecamm Pico iMage */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x18cd, 0xcafe, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_EXTRAFIELDS) },
@@ -2738,8 +2728,7 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x18ec, 0x3290, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_probe_def },
 	/* The Imaging Source USB CCD cameras */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC,
-					1, 0) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Bodelin ProScopeHR */
 	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
 				| USB_DEVICE_ID_MATCH_DEV_HI
@@ -2763,7 +2752,7 @@ static const struct usb_device_id uvc_ids[] = {
 	/* SiGma Micro USB Web Camera */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x1c4f, 0x3000, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_MINMAX
-					| UVC_QUIRK_IGNORE_SELECTOR_UNIT) },
+						| UVC_QUIRK_IGNORE_SELECTOR_UNIT) },
 	/* Actions Microelectronics Co. Display capture-UVC05 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x1de1, 0xf105, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_DISABLE_AUTOSUSPEND) },
@@ -2774,8 +2763,7 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x2833, 0x0201, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_force_y8 },
 	/* Oculus VR Rift Sensor */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x2833, 0x0211, USB_CLASS_VENDOR_SPEC,
-					1, 0),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x2833, 0x0211, USB_CLASS_VENDOR_SPEC, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_force_y8 },
 	/* GEO Semiconductor GC6500 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x29fe, 0x4d53, USB_CLASS_VIDEO, 1, 0),
@@ -2805,8 +2793,7 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b3a, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
 	/* Intel Realsense D555 Depth Camera */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b56, USB_CLASS_VIDEO, 1,
-					UVC_PC_PROTOCOL_15),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b56, USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15),
 	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
 	/* Intel Realsense D405 Depth Camera */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x0b5b, USB_CLASS_VIDEO, 1, 0),
@@ -2818,8 +2805,7 @@ static const struct usb_device_id uvc_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1155, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
 	/* Intel Realsense D436 Camera */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1156, USB_CLASS_VIDEO, 1,
-					UVC_PC_PROTOCOL_UNDEFINED),
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1156, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
 	/* Generic USB Video Class */
 	{ USB_INTERFACE_INFO(USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_UNDEFINED) },

-- 
2.56.1.839.g22a8290db9-goog

