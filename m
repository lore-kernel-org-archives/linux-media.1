Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.72.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971305;
	b=yOoWjFL1p12YUJBQGVauiZqzX1V0L4T1iCq+EHmiNeVFOxwgXyNxRpa03KIAwY7eQTJ6
	 L8/V/BS3yo3OkVjG44uzORH12tVbWScby8jkPQoWU4eWEcrxNZ9CJK2oxmo88Yos12XYq
	 nxNynYk2mrl/UDFEmp26y5Cd7WgS9BHdeipGW6e6uXTVevcUfnbh6ryhlALAC8Ja2MUzT
	 TaC5K3EwiTt/D0izcwReI1dgySkS1xfGPHbR2POZGLrSBtb1Pul7fxmSDoPjZJIOekody
	 E1ZQpEi/sYpFxnNHrFHvjkxTWW5VQ45j38jlj7zH1Zvnyb5QMYgEud5D4MmUDfi6TGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971305;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5AnkwqCqhwAUXZh4laHqH1xKlsKw4TRH1KSVT4uHZf0=;
	b=afG9EoiPklvszxS2u5Z+guSmD0fzR+q0mC8Y8Qjp3xtoEVwNr54c8nsGMzG9no3buxLK
	 75s6TUCGnuzta1SVsiHYfYKC9KH7oKZQVKii1abosEMFFyKwCB1Hm+vFSj0qMou9BVWGD
	 DtKez22xOm49Xp2E4HrcfNUz9XZFMbxuZc5O+V05KrPgqlno5aAozTyrR4fUg/mrUnBTd
	 vl+9Ex5ccMFV2D/8g8JVuZZy2uM9x3R37XrZAneXD4ymwzUgZJDm7G/7J8QEWFJIfel1Y
	 dF3jACaXYd5xfJFdE0PNdc5WKGDlH/ibPws5nZTA1OWJNJL8ZLAeG+R3wy+zkYqO+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lynne.ee;
	spf=pass smtp.mailfrom=lynne.ee;
	dkim=pass header.d=lynne.ee header.i=@lynne.ee header.a=rsa-sha256 header.s=202405r header.b=i7Sm2tZb;
	dkim=pass header.d=lynne.ee header.i=@lynne.ee header.a=ed25519-sha256 header.s=202405e header.b="t/hLGaes";
	arc=none smtp.remote-ip=116.203.72.101
Received: from vidala.pars.ee (vidala.pars.ee [116.203.72.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D9A606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 06:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lynne.ee
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lynne.ee
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lynne.ee header.i=@lynne.ee header.a=rsa-sha256 header.s=202405r header.b=i7Sm2tZb;
	dkim=pass header.d=lynne.ee header.i=@lynne.ee header.a=ed25519-sha256 header.s=202405e header.b=t/hLGaes
DKIM-Signature: v=1; a=rsa-sha256; s=202405r; d=lynne.ee; c=relaxed/relaxed;
	h=Message-ID:Date:Subject:To:From; t=1796971282; bh=5AnkwqCqhwAUXZh4laHqH1x
	KlsKw4TRH1KSVT4uHZf0=; b=i7Sm2tZbNXbp3KRvdiCgWEm4PGEwZPE33hwxbNb+zBQrD+OXDi
	1iKtPu5ZIMyfLYQWpIwiyhiSyg4mfIHO658y9hSoaDKu4WopK+cOfu9VKpgbLehWoythAQxqQP3
	1UGarsEhnhJCX4Q8uoPq9FK0JjAH3hlW/HZbZaHJZ5CAZl7Xx7cZmtuU5mTs/HJ0ZmoW16WGjeI
	TOAZ+WvOQ4a/yF8P0vKl11zTV4xtr22U+RjxStFuAp9KfU8GwwDl4Nya8mBKYjtb9XG70FU9ryS
	arLUWh7Mteb0pbYdoFTrz+IcFicJGlOGnYhASVA7BA4pEMUZLMCu135BuUqx7f+4J6g==;
DKIM-Signature: v=1; a=ed25519-sha256; s=202405e; d=lynne.ee; c=relaxed/relaxed;
	h=Message-ID:Date:Subject:To:From; t=1796971282; bh=5AnkwqCqhwAUXZh4laHqH1x
	KlsKw4TRH1KSVT4uHZf0=; b=t/hLGaesPY/3iPGh1pe2miWqeKXDzAdPwLOIoEDazCRVXeLK4G
	i+5o5DtvYCiPDqyBQfii1q2lObLajyk5ieAw==;
From: Lynne <dev@lynne.ee>
To: linux-media@vger.kernel.org
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Lynne <dev@lynne.ee>
Subject: [PATCH] media: uvcvideo: Add probe delay quirk for Panasonic DC-S1M2
Date: Fri, 11 Dec 2026 14:41:12 +0800
Message-ID: <20261211064112.926079-1-dev@lynne.ee>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <91137e13-102b-41a6-8f14-14fb33a3e554@lynne.ee>
References: <91137e13-102b-41a6-8f14-14fb33a3e554@lynne.ee>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Panasonic DC-S1M2 (04da:2385) in webcam mode stops responding on its
default control endpoint if a class request arrives right after the
configuration has been set. uvcvideo's first request (GET_INFO on a
standard control, or GET_CUR on the probe control) is sent about 1 ms
after SET_CONFIGURATION and never completes. Afterwards even standard
GET_DESCRIPTOR requests time out, then everything fails with -EPROTO, and
only removing power from the camera recovers it:

  uvcvideo 3-1:1.0: Failed to query (GET_INFO) UVC control 2 on unit 2: -110 (exp. 1).
  uvcvideo 3-1:1.0: Failed to query (GET_INFO) UVC control 2 on unit 1: -110 (exp. 1).
  uvcvideo 3-1:1.1: Failed to query (GET_CUR) UVC probe control : -71 (exp. 34).
  uvcvideo 3-1:1.0: probe with driver uvcvideo failed with error -71

A usbmon trace confirms the camera answers every request normally once
it has been given time after configuration. Add a quirk that sleeps
before talking to the device, and enable it for the DC-S1M2.

Signed-off-by: Lynne <dev@lynne.ee>
---
 drivers/media/usb/uvc/uvc_driver.c | 13 +++++++++++++
 drivers/media/usb/uvc/uvcvideo.h   |  1 +
 2 files changed, 14 insertions(+)

diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
index 9aac7e8..65f4791 100644
--- a/drivers/media/usb/uvc/uvc_driver.c
+++ b/drivers/media/usb/uvc/uvc_driver.c
@@ -8,6 +8,7 @@
 
 #include <linux/atomic.h>
 #include <linux/bits.h>
+#include <linux/delay.h>
 #include <linux/gpio/consumer.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
@@ -2221,6 +2222,15 @@ static int uvc_probe(struct usb_interface *intf,
 	dev->quirks = uvc_quirks_param == -1
 		    ? dev->info->quirks : uvc_quirks_param;
 
+	/*
+	 * Some devices (Panasonic DC-S1M2) stop responding on their default
+	 * control endpoint, standard requests included, if a class request
+	 * arrives right after the configuration is set. Only removing power
+	 * recovers them. Give them time to start up.
+	 */
+	if (dev->quirks & UVC_QUIRK_PROBE_DELAY)
+		msleep(3000);
+
 	if (id->idVendor && id->idProduct)
 		uvc_dbg(dev, PROBE, "Probing known UVC device %s (%04x:%04x)\n",
 			udev->devpath, id->idVendor, id->idProduct);
@@ -2624,6 +2634,9 @@ static const struct usb_device_id uvc_ids[] = {
 	/* Logitech Rally Bar Mini */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x046d, 0x08d3, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_NO_RESET_RESUME) },
+	/* Panasonic DC-S1M2 */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x04da, 0x2385, USB_CLASS_VIDEO, 1, 0),
+	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_DELAY) },
 	/* Chicony CNF7129 (Asus EEE 100HE) */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x04f2, 0xb071, USB_CLASS_VIDEO, 1, 0),
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTRICT_FRAME_RATE) },
diff --git a/drivers/media/usb/uvc/uvcvideo.h b/drivers/media/usb/uvc/uvcvideo.h
index f8b2c58..b8a8daa 100644
--- a/drivers/media/usb/uvc/uvcvideo.h
+++ b/drivers/media/usb/uvc/uvcvideo.h
@@ -81,6 +81,7 @@
 #define UVC_QUIRK_INVALID_DEVICE_SOF	0x00010000
 #define UVC_QUIRK_MJPEG_NO_EOF		0x00020000
 #define UVC_QUIRK_MSXU_META		0x00040000
+#define UVC_QUIRK_PROBE_DELAY		0x00080000
 
 /* Format flags */
 #define UVC_FMT_FLAG_COMPRESSED		0x00000001
-- 
2.55.0
