Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050023;
	b=N6IuhJ92zhrchGy93kAFU7C64s/+ZnJpVI1bAacgtM/5ce0Q5DGJrv9wTbDQw+jGa8nN
	 jAKGqnJOO4kjVq9QrxakznMcRiAQZ6K04JIKUwmri7A+l64Z6qPIzS0csfCnB+djzERcp
	 ZTKSS+4iMGFa6AegCqW2jEenjBFKRaRZdmtKqYGsoVMEWARc79zThCFJA7pzmCrAkziCX
	 gA+0iEyed0ZIbRnSb6w1+zCNY6B4oiH/AH3/BKrmMa3cKd4O4XnkVgRGea1xvotNJX328
	 8Gc8gy8PwBMRrJju9eFXmwFyycLS0rJcZo2G+R/Klvi/dRBqxsrsqOzAEASWGDeUo6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=nAXhxuF3iuYOj21znzZpaLIZWu1+8LH+o+BUIhvL8lg=;
	b=1mTA/N8PhqHUzGBJK7eDebqfwMoozVW9sHGKsK2VvWc06NXn936izVTFpebYxpZ5JPOg
	 vbLg+km+n47dQXQ4d2nUwIAKGXNnbISquQFIlebcnDDNuKcW2KIajuWtmf6RW+Y8xCape
	 6CrBrjs7v/P+a3xg/u50Ldt+RXWxcyQ9Sdq1SeM47ctazMmbHVZ+5+ENue8CknRzQsjFh
	 iwIMipAhL6+J3Gg/Yq1ais/hg0KW0vgb/V4floEaXkvMZL1TV3tJx/bJ0hnEqIkZEso9y
	 uyAuroD59Vd4/1BW5/svwSnHMew4KScvIMlME5JBXrLRVtGwWtcZRK2pyudFkSa8ElQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Hy86arRN;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2449606A689
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 14:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2449606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Hy86arRN
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afc9b44e9eso15722221fa.3
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 06:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796050021; x=1796654821; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nAXhxuF3iuYOj21znzZpaLIZWu1+8LH+o+BUIhvL8lg=;
        b=Hy86arRN5kvzyM7xVm/7sUaEHaSnfD2EQVT51PsJSQSzXnGVxqBCHzGGTHNz8th0kv
         +26CpFGnrVrRXQySLMvtUam3q/Jdp0wbykmMcqO10+wnmWZhUF8iomy7eX6hbTthijPk
         hGbZWTcc+9J+sUk2EKBy75EWC7Jk597viN/dw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050021; x=1796654821;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nAXhxuF3iuYOj21znzZpaLIZWu1+8LH+o+BUIhvL8lg=;
        b=FDRhYdoOjJkNJwGPanmkVM6DhdhZqDNcwqU0HH4tPlEOVpJMIEfi99OtVKKCs7W8Fm
         +bhXSJgpSHvodi7HAbs/AolFo38sBtaoxTgpljni2uPyoCsdm4M5rK7Lkg7wjrjLQb5M
         7sjaXNl3na8D0NsqyU1rpa/JJTE+2XP/f2QyupxYBZWI0klz26IBiVB+9gJR/pAiEDkg
         /QqkDtwCUK2RvjI2eivuNYdF0ug//zWJXGBWFVEkWQnTtKgMMJfezQg6XVTz3JgUxaEY
         Xqp7ToUHkXMBmTT1O0oWTUj0JmjrjwvjrURk5WwVGYeOQC8u+6RTwgHENv8CU4M45hnX
         F7vw==
X-Gm-Message-State: APuU4Z/zAbMm/nvccJ3uS1/ZPQlynS1L2sqTh4GPlOasDR0LN2mF2ZqS
	EreVtqkAFuxnRk1gY4H5vQlxWoB9HpGrAuMsJezsQqFf1zc5aL580DwZLzQ3hZowXA==
X-Gm-Gg: AZFdTZdjgDIkL953EXMA+Pv7hkL4Mjx2XAU46TiNpLKE6sGVzxVXo6sKsF54AmLCmuu
	yr/yiYjh8M4A4xVxI6XPgVyl9exGM5fKWDWnJLfL2Vc4pYDicsXAH+a4rkoW5oactlVmufjsIiD
	T0o8+8yavUfDJXwx9LW3CQ6jLHRIB6TwpO/O4rQZST459mhb2PCC82RMJQ2pfTiFyeh6LfSRF7/
	+l+EHBJn4ECVRSs1AEehdveyOaaEkTdo5sUhX4ycJybt9XZiLkHSWvDkWJzxJGQt7PEbnmjhcKu
	k+x542cSWDp74qC/Qje5BRv9b/OlD0j/uk9Y8oojZNbQkDbEuplk38BrZvUOfxaYSshPEuuFZSj
	wPC8zb1e/juB7WxG6j48/2FeIL4THEQzujI8FS/penOmrdN6EM9u+8WFED9ieB3+mHVzAGGtiWO
	KSyCc67YRWzP34tm4Qs9VgHLqb+vJkwb2+yCDNV3foFmsr0xqecVAfFgjmZgfO/SDkybpOSVlJm
	ieNZj0rOHTrA5MWxIY8hiFlhPs73+HrTJheFmCNLQo8cdYH4Bf9g/gzGdqpLAf83Zs7bvOInZWw
	cOzEKIamTQ6EEILpxu9SbCiAbF/mfJR/OK4+0ccdxPBD7yhoQG1cjajz3P3YcBLi/M9Gx93yLlf
	F+yCHrznUdQ==
X-Received: by 2002:a2e:a815:0:b0:3ac:e25f:3082 with SMTP id 38308e7fff4ca-3ae7fa41d39mr90333431fa.23.1796050021091;
        Mon, 30 Nov 2026 06:47:01 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8056b207sm87121081fa.37.2026.11.30.06.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:47:00 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Mon, 30 Nov 2026 14:46:57 +0000
Subject: [PATCH v2 3/3] media: uvcvideo: Sort all the uvc_ids quirks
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
Message-Id: <20261130-uvc-sorted-v2-3-795f47fbb703@chromium.org>
References: <20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org>
In-Reply-To: <20261130-uvc-sorted-v2-0-795f47fbb703@chromium.org>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ricardo Ribalda <ribalda@chromium.org>
X-Mailer: b4 0.14.3

Create two sections of quirks, one that can use
USB_DEVICE_AND_INTERFACE_INFO() and the other that cannot.

We seemed to have some devices out of order. Fix them.

Also, add keep-sorted comments to help the CI identify what parts
need to be sorted.

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 drivers/media/usb/uvc/uvc_driver.c | 59 ++++++++++++++++++++++----------------
 1 file changed, 35 insertions(+), 24 deletions(-)

diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
index 530fe51522dc..5ae56da7388e 100644
--- a/drivers/media/usb/uvc/uvc_driver.c
+++ b/drivers/media/usb/uvc/uvc_driver.c
@@ -2547,9 +2547,14 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
  * VENDOR_SPEC because they don't announce themselves as UVC devices, even
  * though they are compliant.
  *
- * Sort these by vendor/product ID.
+ * Use USB_DEVICE_AND_INTERFACE_INFO() instead of open-coded matching whenever
+ * possible. Sort the entries by vendor/product ID, grouped into:
+ * - Devices matched with USB_DEVICE_AND_INTERFACE_INFO()
+ * - Devices that require open-coded matching
+ * - Generic USB Video Class entries
  */
 static const struct usb_device_id uvc_ids[] = {
+	/* keep-sorted start block=yes */
 	/* HP Webcam HD 2300 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x03f0, 0xe207, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_stream_no_fid },
@@ -2580,18 +2585,6 @@ static const struct usb_device_id uvc_ids[] = {
 	/* Logitech, Webcam B910 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x0823, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_WAKE_AUTOSUSPEND) },
-	/* Logitech Quickcam Fusion */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Logitech Quickcam Orbit MP */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Logitech Quickcam Pro for Notebook */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Logitech Quickcam Pro 5000 */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Logitech Quickcam OEM Dell Notebook */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Logitech Quickcam OEM Cisco VT Camera II */
-	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech HD Pro Webcam C920 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x082d, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTORE_CTRLS_ON_INIT
@@ -2608,6 +2601,18 @@ static const struct usb_device_id uvc_ids[] = {
 	/* Logitech Rally Bar */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x089b, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
+	/* Logitech Quickcam Fusion */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c1, USB_CLASS_VENDOR_SPEC, 1, 0) },
+	/* Logitech Quickcam Orbit MP */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c2, USB_CLASS_VENDOR_SPEC, 1, 0) },
+	/* Logitech Quickcam Pro for Notebook */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c3, USB_CLASS_VENDOR_SPEC, 1, 0) },
+	/* Logitech Quickcam Pro 5000 */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c5, USB_CLASS_VENDOR_SPEC, 1, 0) },
+	/* Logitech Quickcam OEM Dell Notebook */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c6, USB_CLASS_VENDOR_SPEC, 1, 0) },
+	/* Logitech Quickcam OEM Cisco VT Camera II */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08c7, USB_CLASS_VENDOR_SPEC, 1, 0) },
 	/* Logitech Rally Bar Mini */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08d3, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
@@ -2729,17 +2734,6 @@ static const struct usb_device_id uvc_ids[] = {
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_probe_def },
 	/* The Imaging Source USB CCD cameras */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC, 1, 0) },
-	/* Bodelin ProScopeHR */
-	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
-				| USB_DEVICE_ID_MATCH_DEV_HI
-				| USB_DEVICE_ID_MATCH_INT_INFO,
-	  .idVendor		= 0x19ab,
-	  .idProduct		= 0x1000,
-	  .bcdDevice_hi		= 0x0126,
-	  .bInterfaceClass	= USB_CLASS_VIDEO,
-	  .bInterfaceSubClass	= 1,
-	  .bInterfaceProtocol	= 0,
-	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_STATUS_INTERVAL) },
 	/* MSI StarCam 370i */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x1b3b, 0x2951, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= (kernel_ulong_t)&uvc_quirk_probe_minmax },
@@ -2807,6 +2801,23 @@ static const struct usb_device_id uvc_ids[] = {
 	/* Intel Realsense D436 Camera */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x8086, 0x1156, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_META(V4L2_META_FMT_D4XX) },
+	/* keep-sorted end */
+
+	/* Devices that cannot use USB_DEVICE_AND_INTERFACE_INFO() */
+	/* keep-sorted start block=yes by_regex=\.idVendor\s*=\s*(\w+),\.idProduct\s*=\s*(\w+) */
+	/* Bodelin ProScopeHR */
+	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
+				| USB_DEVICE_ID_MATCH_DEV_HI
+				| USB_DEVICE_ID_MATCH_INT_INFO,
+	  .idVendor		= 0x19ab,
+	  .idProduct		= 0x1000,
+	  .bcdDevice_hi		= 0x0126,
+	  .bInterfaceClass	= USB_CLASS_VIDEO,
+	  .bInterfaceSubClass	= 1,
+	  .bInterfaceProtocol	= 0,
+	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_STATUS_INTERVAL) },
+	/* keep-sorted end */
+
 	/* Generic USB Video Class */
 	{ USB_INTERFACE_INFO(USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_UNDEFINED) },
 	{ USB_INTERFACE_INFO(USB_CLASS_VIDEO, 1, UVC_PC_PROTOCOL_15) },

-- 
2.56.1.839.g22a8290db9-goog

