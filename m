Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906413;
	b=lA3iUPReRbLd5Jwtco+PwOfup2F5DzCbLlIk9Z8TpoYJR+7kdWUWrvV7kxwziIz0jnqp
	 +BjMN0ZIkAp+n6XltxeKglU0czxQd8nrOixPFz0pQYEqAzZV8vugYdH/t9FfyiRx3xlzr
	 ZEIos+e5LCXpvAQm2kKlViPjv78b4VfQ9vAPw6ASpsYk4WCPO7/xukYnO/jPh74Et6fFE
	 EhD4TQsQvhYVxVHIvT+Y/x8NqSVN52pwwq+ImftCdEQFvDAcdiavJk5yNvj/bKq/HpTVx
	 FgrpHkRuCyL/lEXJdvgcTQlcey4A4lsSFbdcEEDpwAs4LAmlYo5SsKcu0Etn/YrKVfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KfHrH0mydE/MOOSYGsUg6tlINVqJCLBacJhyW+Pe+cY=;
	b=AqHgLw7O8JUHGrcRAiXpZAGP8uPyqtnmXH6fmBkXEIUzWO0pMsjI3ov6xIoqwpRkTNqk
	 0LqqlxJ7oFa2Z3FBPy8fYIQ6mrhuNo0oVThgjco75Da/ps4bey/4Pq5s8EIUAMIwWC8tN
	 rEcxpdxshp0hJ461mH34xRmazBMQeSxeuJ0+R/kji1Q/wSfXoguSeZMvSyw/2ZutoKdSz
	 E7VB0CJ9uCG64WLfIFDjTwXMQXoZMZa/i2d05BwvHNNs26C0/VK9nouTuSVtyYFx7XkrW
	 CR16FAZLg+TbNFmzfgWt2YEuFJJLkUTDqnhlzQP9sGrfdhIHCv6YX1dWX+KjxCLyMTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtEckwjO;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6A1606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 02:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D6A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtEckwjO
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so143549a12.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 18:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906413; x=1798511213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KfHrH0mydE/MOOSYGsUg6tlINVqJCLBacJhyW+Pe+cY=;
        b=QtEckwjOWicczs6rHlIg0LVXdzRbLXMaj0mxPJ67wA5boB0JUN8lWWaOoV1aBsHljL
         1nrZJE+nDWTwFnPVns3qD1tlseYluCydNXVdEfFeHE15VQ9VEtHIcmSsavX8q3r7+Jwj
         94U3mKK4jNHAHBioCfeYtEgdVz/57IAgyb0FEvK21t4wMfECg8vAtcp3DwEzirAOWFkY
         PJpyeaMGhGcT1N++qBd+YAClIAeDSqALbmQI7qaZN1Gy5XqVaH/681cvYhx6dWM06FF6
         9/1u3R8ErZlP3/r5ZrUeoUEzZCOEpDCWKZzkfVYT+il7wSEh0a5rbRji5w1GUUXeOn7E
         +fDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906413; x=1798511213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KfHrH0mydE/MOOSYGsUg6tlINVqJCLBacJhyW+Pe+cY=;
        b=hbK4zGOZeWw51fUPR8TNoUxkMlKC28IDLO8lOWSbY18ZjTuEbYfYncJ7ioAZBz4gWO
         846eldLrI3E43VKZoy1OL2n8WcoeCsPpSx4xEZtxPpS+RqyxW9oaHZzdcpVpFGzKQQoB
         TfTj+yJMyRIHWYQPYm1xsyoU7gJrK8oJX478plPxAYvyGpcS1cz9WWiDulbl86ZSK48v
         hcWtz+bDSI+LCd1MWAYlCQa+2Dpwr7MZv25HHvdQrdzx15V9GbGrY3q1kWzprHZJfbW5
         1DoPiFO2sv8KzNUjrqsqC68Ghootl3mw+tMqHX0+zlGw2bcWCA3jZWZ1XiOlxWwIZBcK
         4rbg==
X-Forwarded-Encrypted: i=1; AL+hErE9nTnSqdSN6+yTfVukLgiGzFyUbabGO0zfBaZX/2LDLU5nGs3NUFj/0ebXZtaRl5TnFChQuFGRLmptqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0i55QCC3Yil0e5xD+ppGrNqlklPKW523n/RM8h5LxAA/FUAn7
	uzK7oc7NxU/VBQuvVDo3OKJhmOcIySNmKWz/YQM4gqB50FriyluH+qWP
X-Gm-Gg: AZFdTZfYaWM3VDmMB13V7rDnObNV+ZoeDu1WRYAIO97TVfmDcIRLZmFZgb/eCJocacM
	QeKGWpn/uhf4guxeu9IVvVFuMOIRg2tc9hdd3m5r0xES6idEvx2tbT5iW+tcRiVd2YbJXJGnTwe
	Tr61JleDULmMjVwROKt98ZzFVYTGCEqSOF4Ky5MIFTqHzKC6JzfzRO8yli4cR+iQfvlJhL5Xs4W
	xCtHCLGOk+zometwwvDA/wTehOtvU4N92F08j2ti2LUY5Ol2r78wA0IyZ/jTzkAXI2yNkgqPygf
	0wq6do7dvu+NThT6XVYdTtr6Wkxkanf9YWsz03K5Kxnl6s3dtpjETY57WbYJA5BLDo0ewkZYtOZ
	bNZIvN5ePbf2iF04Mx8ocg38jqISTsC8x9HK0p3mNgSm0mD6ue/pkjbW38RSkssgo1ikfxOU64M
	Ltw1OGzUccZ9zxGeP83/alDaY/8VqPg1q6HfoFqXdvl/mSqO7/zAWmRprHIARaLmjo4s0hxrdn8
	klY2Rt3zaY73wIvLJOP80Ty1hwCEizjkt0iH+xUMm6I92U8cDc1KeRKRdzw193EScWUIRetIpD/
	r0TJPXsfxymU00CFLsDN3osq+0ACM2FiXkmeG20x2QOkYestNqHM6bui3HKWw2OQGtZsHhAgcfX
	2f/8ATWlcOghU6aLaCMBrnUElSqHmA55eyetGhelifv3bGA==
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr484910a91.62.1797906412736;
        Mon, 21 Dec 2026 18:26:52 -0800 (PST)
Received: from kic-machine.localdomain (122-117-151-175.hinet-ip.hinet.net. [122.117.151.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm6835814b3a.34.2026.12.21.18.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:26:52 -0800 (PST)
From: Kuangyi Chiang <ki.chiang65@gmail.com>
To: laurent.pinchart@ideasonboard.com,
	hansg@kernel.org
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	michal.pecio@gmail.com,
	ki.chiang65@gmail.com
Subject: [PATCH v2] media: uvcvideo: Add probe quirks for HIK 1080P Camera
Date: Tue, 22 Dec 2026 10:26:20 +0800
Message-Id: <20261222022620.4786-1-ki.chiang65@gmail.com>
X-Mailer: git-send-email 2.25.1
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

UVC probe control requests sometimes time out on the HIK 1080P
Camera (2bdf:0280), preventing device initialization or video
streaming.

[  545.382845] uvcvideo 5-3:1.1: Failed to set UVC probe control : -110 (exp. 26).
[  545.383192] uvcvideo 5-3:1.1: Failed to query (GET_CUR) UVC probe control : 2 (exp. 26).
[  545.383205] uvcvideo 5-3:1.1: Failed to initialize the device (-5).
[  545.383248] uvcvideo 5-3:1.0: probe with driver uvcvideo failed with error -5

uvc_video_init() sends GET_DEF for the probe control and, if it
succeeds, writes the result back with SET_CUR. On this device, the
SET_CUR times out, as shown above.

UVC_QUIRK_PROBE_DEF makes GET_DEF fail locally, which skips the
SET_CUR.

When video streaming is set up, the GET_MAX request issued by
uvc_probe_video() also times out. UVC_QUIRK_PROBE_MINMAX skips it.

Enabling both quirks lets the device initialize and stream video
without any extra delay between control messages.

Signed-off-by: Kuangyi Chiang <ki.chiang65@gmail.com>
---
Changes in v2:
- Replace the control message delay quirk with the existing
  UVC_QUIRK_PROBE_MINMAX and UVC_QUIRK_PROBE_DEF quirks.
- Update the commit subject and message, including failure analysis.
- Verify video streaming with both quirks enabled (5/5 runs passed).
- Rebase on Linux 7.4.
- Link to v1: https://lore.kernel.org/all/20261029033106.7374-1-ki.chiang65@gmail.com/

 drivers/media/usb/uvc/uvc_driver.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
index cbc1456..5168b7f 100644
--- a/drivers/media/usb/uvc/uvc_driver.c
+++ b/drivers/media/usb/uvc/uvc_driver.c
@@ -3194,6 +3194,16 @@ static const struct usb_device_id uvc_ids[] = {
 	  .bInterfaceSubClass	= 1,
 	  .bInterfaceProtocol	= 0,
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_FORCE_BPP) },
+	/* HIK 1080P Camera */
+	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
+				| USB_DEVICE_ID_MATCH_INT_INFO,
+	  .idVendor		= 0x2bdf,
+	  .idProduct		= 0x0280,
+	  .bInterfaceClass	= USB_CLASS_VIDEO,
+	  .bInterfaceSubClass	= 1,
+	  .bInterfaceProtocol	= 0,
+	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_PROBE_MINMAX
+					| UVC_QUIRK_PROBE_DEF) },
 	/* Insta360 Link */
 	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
 				| USB_DEVICE_ID_MATCH_INT_INFO,
-- 
2.25.1

