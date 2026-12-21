Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862619;
	b=oofw5ZWxcJswK18oLKap0Cqsz81awd9PqKCDLq4ALhSMB8wpzLaZ6AOXOrFqChQbk9mA
	 sBQmIRLK51IHXwuNVwfh1Qiz+AocfxHXpcNv/IKZpMvSLzFSFTqQvemfig1e3DibuDGDw
	 PnaRXakd7z6MKZNry2ATiZIoGcfBA+QDfe8RIzauY0hMYDLf9wzWJt3eLj1wRweHFeM7c
	 PttAekIayHUtm5XJegMyJVoOddA0Bp5WzWsV/y50O08afVOJp2DbQYxpyluTbMCFlhJ3b
	 mxlO68Lk63J5oH/ry4z9qwMLEpRSonw7RUNBNecjixPbiFfad/Pj2ZqL5dbSLd4bqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SvrU13rsmE2oQDoes4l3M1JtyM56QsPDFM3tvuT5J7E=;
	b=yPBEX1EbT0D7WTOY5wnT34hmne/bI2hMsAqmY6CHZuqVFhiBQ15tnwxiHKKb77POn79M
	 O/Lt5Zg+35x4ybHD36cdiN3UQORMuEadErYIdYId5xE69oOy0chkSnY/Hd9jl5idSDvcE
	 8f0fBjcX6iVnssjYPdsHcAxaP9k4pfdpokP8PQOX9TIXRXJJmVyMnFuAffI/mUOjZMV2R
	 8syI+HcIPfXmIBDii42JF3WUC4hXVvfPh7KebgjS9iPMGU/s2pnkMc3V50WyUhFU4jKSc
	 /yJuE1WSiO2BxSu4ag22IXm7F/FUd7bOOxtqvNM6OitHPp8PXCafazKdgVefZ5TiCVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwPVNoym;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DAC606A686
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 14:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DAC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwPVNoym
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f24950ad78so826172b3a.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 06:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797862619; x=1798467419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SvrU13rsmE2oQDoes4l3M1JtyM56QsPDFM3tvuT5J7E=;
        b=BwPVNoymh4FRCqgQDToz22z4xGzJ1fPHHrTLCdCpw+mrrmYNWkB6T6ixYeHOBynmDK
         +Y4qhGp1Ekh5KMfbR3IU20bwsSWpN3AxH99+xy8Pu8wUiin6jIwQUz4MOUkXOQHJuprD
         98sMx80Q7hsCVJqHGtHeAMKujAip1D5dOlMXhdynoqAcWo09WiT8OUV40vuSEsYQalAp
         S091BowcofmznwpylwyrmaCGzjwDVxKwpCHH20Bzcbuvrj6sXl1z4NR76TXb5/4b/lv6
         OQiMpvIfWlNBlF/RFeFq74KlyS0Sy1beR0XodEY4e4cFLuwEJSykiS/IqnSE2C0cIlv5
         HnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862619; x=1798467419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SvrU13rsmE2oQDoes4l3M1JtyM56QsPDFM3tvuT5J7E=;
        b=2y7Ga+6V3pMz9fz5U6auMC4Wftnm1v3WwvfRiNwlgYHkWm0jHZHH3rIWIaSXmS+PJw
         WkCiQPGG0C3/QxSw6YJO6rcSvTqXqSraKXVgmsDytGZtaZEro2ij7B3UuwX5GME3wWMF
         lbEip5Om0kvYu6PY0nRDzyVwAPaHwCPrReWqk6C6k9jtOMsMZazrkk19iks9VmeqmfI4
         Bz0iNL7Dw4E8RrbBR+JCCMRvyU58PQJr45OR4SpeR+TYUrkAfRjaZLtjT9iB2NsdrC4P
         fMsQ84s6OcEzGhXf4LN5gKyujIVOcnac0Adkg4U++sTkYJf/INvgAizOYbL1vu13Iqdp
         7qRQ==
X-Forwarded-Encrypted: i=1; AL+hErG99Bxg5doCooixgRQNWVp2yNPdxn6aZj2tgLb8wtbOTUrzaXyJg1XKwvK8vow61q7Rt/YCOe8noxUnYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFg+IQyo15Xrm3n3DE3r2znb/YHTjViTOj90VRy6p4WRB6Mec1
	0IgxHcazuZ57EcvmoMbwENdf2w9fK+QigjqVdslTGFEX+fZXzy0efcM=
X-Gm-Gg: AZFdTZfJAMW++MeWgKUBUqOjMMEuAVOKG8ekKzaoeTgi2KrhEq9RM9GOHS6qxukT7zr
	Q9/1Z78MRXy/oDz1ulMn9XZxqiacu3iQMMawAVC5l9M5CbAv9dV6v7w/teXwV2KDLj6WP/t3ySz
	v/WtbYwwG5mn/SWjgbiIwNDfq9TvqVBclBVOYVZp2N4O7fgYyyrHlN0hI2pe1eUw7ujz5yvoNLV
	/+4H13FbKR9i5XuOgBm5iW835PjG4nZF1J9owNc1S21S3UoIYHVm1+Lgdc7R08fyBTHmic8DZNK
	K1gy+oO7LQh7auj+MKjBi5mFbf6xIhgIod28pfXWBSAa3RT+Q3DmlATKg1ydHhEDSX1z4qipKPq
	oeQqApdGvfPsIZ9mAM3npDw9eBW2e+2tIetZZodFO14YmsZoiIH5BIIzFTailn9GbDPKsZ8+iiu
	VG2EKHv5U2UU00vzsn858Qex5UNj7a9Fl6jrUFlXEkXGuJt/M8ygVXp+/qQqFbsbCP+HCAsbVWF
	8VRLElJc2/SegmoLbx306frMt4LsgEAxw9n2QarfEqxIL0VjwksXZz6aL4ZsJbAwH62G92Rl58Q
	mxzz6/hmuFreACju+zDk3uCMWJ/R/0R6oezs4U5UUurx3z05f1fclmMYcdYIhxCkrHVD4Ppr3WY
	aFs56lDQgGxG3kA==
X-Received: by 2002:a17:903:252:b0:2f7:649d:2aab with SMTP id d9443c01a7336-2f7649d494emr2826735ad.12.1797862618441;
        Mon, 21 Dec 2026 06:16:58 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:896f:a0a7:24c0:52b7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm46897415ad.21.2026.12.21.06.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:16:58 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/3] media: microchip-isc: register the media device only once
Date: Mon, 21 Dec 2026 22:16:51 +0800
Message-ID: <20261215-vc-418-f9d2712d804225-2@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215-vc-418-f9d2712d804225-0@gmail.com>
References: <20261215-vc-418-f9d2712d804225-0@gmail.com>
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

isc_async_unbind() removes the video node but leaves the media device
registered. When the sensor binds again, v4l2-async calls
isc_async_complete() for the same notifier, and media_device_register()
allocates a second devnode and overwrites mdev->devnode. The first
/dev/mediaN stays registered with nothing left to unregister it, so
after the ISC is removed it still points to the freed isc_device.

Keep the media device registered across sensor unbinds and register it
only if it is not registered yet. ISC remove unregisters it.

Unregistering it in .unbind() instead would break the rebind:
media_device_unregister() also removes the scaler entity and its
subdev interface, which are created only in probe and in the first
.complete(). isc_scaler_link() would then link the sensor to a scaler
entity whose graph_obj.mdev is NULL, and media_gobj_create() BUG()s on
that.

With the media device kept, the graph is complete again after the
rebind. v4l2-async re-adds the sensor entity when it registers the
subdev, video_register_device() re-adds the video entity and its
interface, the scaler entity and its interface were never removed, and
isc_scaler_link() recreates both data links.

The rebind itself is still not safe: isc_async_complete() registers
isc->video_dev again after .unbind has unregistered and released it, so
the embedded struct device is reused with a freed name and a freed
device_private. That is a separate problem and is not addressed here.

All .complete() calls run under the v4l2-async list_lock, and the media
device is unregistered only after the notifiers, so the check does not
race with registration or unregistration.

Found by our LLM-integrated static analysis tool under development.

Fixes: 920b2665f392 ("media: microchip: microchip-isc: prepare for media controller support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_MEDIA_CONTROLLER=y, CONFIG_VIDEO_MICROCHIP_ISC=m, CONFIG_VIDEO_MICROCHIP_XISC=m (objects only, no new warnings).
Tested in QEMU with a fake sensor under KASAN and lock debugging, as described in the cover letter; not tested on SAMA5D2 or SAMA7G5 hardware.
Trigger: root unbinds and rebinds the subdev bound to the ISC notifier (the parallel sensor on sama5d2, the CSI2DC on sama7g5), then unbinds the ISC; the first /dev/mediaN is left behind and reaches freed memory. The rebind step also hits the video_device reuse described above, with or without this patch.

 .../media/platform/microchip/microchip-isc-base.c    | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/drivers/media/platform/microchip/microchip-isc-base.c
index 963d5fd53b58..335b364f652e 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -1851,9 +1851,15 @@ static int isc_async_complete(struct v4l2_async_notifier *notifier)
 	if (ret < 0)
 		goto isc_async_complete_unregister_device;
 
-	ret = media_device_register(&isc->mdev);
-	if (ret < 0)
-		goto isc_async_complete_unregister_device;
+	/*
+	 * The media device stays registered when the sensor unbinds, and
+	 * .complete() runs again when it binds back.
+	 */
+	if (!media_devnode_is_registered(isc->mdev.devnode)) {
+		ret = media_device_register(&isc->mdev);
+		if (ret < 0)
+			goto isc_async_complete_unregister_device;
+	}
 
 	return 0;
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
