Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106049;
	b=RUXfEeQtfEDmkgSDKOLB9i8INO/IE/fcZqlqPsfFgYCkM2b1wEs0x1ABbHDkBnAJQeEL
	 Di6PFA8VbElsjhgsrV64CJY7RKBciLNV0/4TFFmKteWSAQ6jTFTHeAQyb8YaAM4RKDVlI
	 NSnkrKod0XcJeNbBIvbfjbd3nMYCTJddjE7b4UBSZyscPpGa2l5FkOrOSfkBR4itfNLkR
	 TgAg2/O9CmAbl2dUIbBX+AVw890x3XhG1RZNopZKkO+xPJ2FoP47LTW917oOcPNdirU/U
	 XwrxhyjX3AOEzrogOev4llX4sWdFS02a99oSV6S0VXym56gNVewbth3P1K0EugT09rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=aD3NUj6t3FPd5o/A96s17axoAyoWdySQyi70pLBRWhI=;
	b=aBQFyf8l2YBgveQrlOzsECxfBPj6HFjqEQG4Iggbm2NwFgNArUsz1Y5Rdr8sY2uU4Pp4
	 NdwpO7UF6jmV41n9ME2BJbzxc1qSKKFfi3rbM1BvKCAzk3YO89XtHYdkhgPF05GTRLyqX
	 9iVIatav1SSUVfq+H3jJzwrBl5JiIu1zWrTBSBJO7K2L39rtab5wZYetUNuObG565hENQ
	 1WpDUxM6oLToJCStON0bHzdXBrkCbPpxzCZLjmJ7EElwwwahoRZJbAUB8UIO1wYJbpJ3b
	 Ph9hNFwrSqg91JLK1gsmyQoKWqJRG8aDV1N4XH1V5m98+tqKe4mwcifOETa4f+w8bYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=g8q4wuJc;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEF4606A336
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 06:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEEF4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=g8q4wuJc
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be4fea434bso10603010e87.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 22:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796106047; x=1796710847; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aD3NUj6t3FPd5o/A96s17axoAyoWdySQyi70pLBRWhI=;
        b=g8q4wuJcGb2bm318BMh0wi6Yo3nfyFH/SKoovL+WMWRzxsNKBOlYHOP1Ti21ZZMAs3
         HOH8c9Uz/EP1397ErDTgC2lM1H8rnEisqJr2Zhdu9oVtBhnVxXFgsuDcDVTguUNeXTDV
         o96wyujRLCtCsTmS/Jd+ys4xZQH6WOhQV471A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106047; x=1796710847;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aD3NUj6t3FPd5o/A96s17axoAyoWdySQyi70pLBRWhI=;
        b=mMhgcD7yn2pea+llijgn2xTduGQ5PCAKCt8JxL08poFoi+8rQC06/MUetJcUraPhPC
         eABVLR1oKtPC1+rTm7H3W2CaMb/iI11NEAsLaNAe58eXpDZtnxxynth6+eLrZQDuIBXp
         j4UwdQBkF9svfOrdFDuLzgQ4ci3zpR2Xbjf+O4JIQzMzBdeeim66B8pDU4WK87FHOaKE
         FwwIKFaRaQoYv8SJd5aMSQGnyGtR0lWERvJrZLBrMPE7G/cguqs43haGgNhq0+oaV0DM
         qAkcuHfVnjM6j3LBAWUGramXfmnQQt+ZIxSNvjf+6GS0bl98oACquxbx8lY91jrBgnp4
         aowQ==
X-Gm-Message-State: APuU4Z+fihraynPRD2+h6POmnqS9cwBAWVhABsFS59VR1MfUTHxSKgT4
	sSAzvh2918ruUDzoihVSWf32/8/grjqEPw/8b3cu6ol2MyqkDYbP1UFTztqHTw81cQ==
X-Gm-Gg: AZFdTZfrgLERBJiP23DOWiyPL9mNi5OpQGP3k6RQk9yhBr19YyRNW9yKtL584YX0136
	GTsPhg+aI0SfwOL0RvME4R+ax7WxgxA3N4uIuYLDrYen3sO0bABWeLldXjcdfuXmtX3DlpvDbIA
	R3AyT3eQxypTfr8+WEu/ZDwlg3w7EuOVCBosa7e4whnJhSln6a0ijhOv/o2KxW7+INvrspJjGqP
	RZmHC2+jF29poNv1wao3ZaYVKP18cxDVXlfUzESBnDlgY8D6svkJKFc0f0rjXXzDWwhC7VAiUaH
	8hnoL7GciOxe3m2/SwlY/D2fx8PgIzDOn4VlKrzpHc37Ku5ygW1yYC7FNOoUGCbGTbZkNFEJ+TA
	7JRvyfYbcs4XSXZqzNwoum/ge+v2ah1frDoCfDxVpBLqSxXdGjOA67GhefYOj+dqPMebN3wX1Z3
	pe9DabUxKj6K1AjfXZqIoY/jcICFth468geoLT8v5YXpeUHEs0hg+LRF3+hC6DLYFUKBAj9twMz
	bZ0+I2LkQm3B/2zTFeWRYzCG8wLU4rA+s6c08VYotRucNGxdKqZqRJWrxvfK9ee+YevA3AANeo0
	SfbA4w6jh2tbNBq3YXrornDnxA0QeCNcHCjwA6HYcTCwkTMsJOAWNxCGvWMd0RpFTHVqwbS4wTe
	//G4LKVSpBQ==
X-Received: by 2002:a05:6512:8391:b0:5c3:17b7:62cb with SMTP id 2adb3069b0e04-5c317b76356mr4244146e87.34.1796106047258;
        Mon, 30 Nov 2026 22:20:47 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0176fcsm8663364e87.34.2026.11.30.22.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:20:46 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Tue, 01 Dec 2026 06:20:44 +0000
Subject: [PATCH v3 2/3] media: uvcvideo: Sort all the uvc_ids quirks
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
Message-Id: <20261201-uvc-sorted-v3-2-a68b2f3afb08@chromium.org>
References: <20261201-uvc-sorted-v3-0-a68b2f3afb08@chromium.org>
In-Reply-To: <20261201-uvc-sorted-v3-0-a68b2f3afb08@chromium.org>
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

Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 drivers/media/usb/uvc/uvc_driver.c | 59 ++++++++++++++++++++++----------------
 1 file changed, 35 insertions(+), 24 deletions(-)

diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
index 8963c9f452f6..81373cafad2c 100644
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
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTORE_CTRLS_ON_INIT |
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

