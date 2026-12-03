Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316485;
	b=MB8ZlYGXtQX6NfGETmnZeIAbgpZSwHxrKEzCnu7fqvSTSx/m0VX+ot+YTgfPyjvpb0PR
	 VYO+8EOoj+JIqDf2zOagiyIOaLwR/34SCpJfx4+mxQ5N4oU/xd94FyfO/JKrt2a/tr1DN
	 C2CH3xS9Ey4pKXJJ1vmXePqxQaG59Mu5oI7r5nvbFJtW8AIrTaexhEGnTycqrpPLKej3j
	 OFKT+E+Qj2oW4RnHFOsrz/3PIxEGzxmzqXRGLhdoEt9lan4EFvoHFknDsRxpehh5ByOuY
	 gNkxH0keNiMPM2a6O8weYgHN0qelr1bg7/KS+QglQu8ykGbipT51Ja/TZ84goYboBGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=MQU7GBwQKwPEZhAHjYEdRF6BWKUDZwSZNBPlG6t+zmQ=;
	b=xWDlMFlN+vo+G+Py5Ay6XOgW5mqEJM/g2mQQ4WhgUlgIz+2gClOe2LHprfMLEfYTFDQU
	 yUJYJolidcBRYS9iSumgz68Qs+yml6sIXxIpEBcsceRZGNRPZk1bTQc1mXD0G1bOJwGV4
	 NllagmhAEJ1AyFvIdf1ypJ5POQ29YVcfQ1ViHTfW48Xcz8j0nGx8e7PcTEImKlfJEZdUq
	 YoLsudhd7FdQPozTvUsSZSUYv20/AESuamKyj2F/dDl7rG8x5uxWXyYijgD1BradBA7Vb
	 g9W+Tz2UF+PwdnmLY0eLeuJa5v+fWABQrgWEPBioZSA93qa/vTleQwOq7X0ydf0+RvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMI49U8v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E664606A32C
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E664606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMI49U8v
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-843b6f8e2c7so93918a34.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:48:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796316484; cv=none;
        d=google.com; s=arc-20260327;
        b=sMJOPN+0GldrI/7SJk+A29Z0jUO7XkuBqyLovS/fdPv3+klPMOqm1ZIIvGIHkemDYN
         0pCa58HLTo7tG87buz7Aw/uUacNb9CSxbqOOoBH+z2X5tamk6X3w1V6zBl1g9Ywljd9A
         AFNdrt2d5rbr/eE8BJoQ8DCcT5OqLecaRdf+jff/uc6ZtfjtMlBdZEtmea4qEu+m3AvY
         esq7K2i+xS4mYTRA6niAWk3LdDjfYtUERPWXeBKpnOmNMn4u1H19FbSTjW8IsLV8ptsE
         rThHKC1HprMxRQxLYpNlcs6ttgW18Bn2wL3WAWyPdA2RwE/3FFSFC+JjHjx8Z/v8wTF3
         9uSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=MQU7GBwQKwPEZhAHjYEdRF6BWKUDZwSZNBPlG6t+zmQ=;
        fh=WpoetKQJPRBOk5Dbl/gAyGGMPpBUy8E3SWkNnXuJ7v4=;
        b=DMW3a2JuMICSVhMj2n2wb6yAXmaXGi6u3APTXGtUripPmeGh87VQfHceIM26+UQ5I3
         4Vubvy1MB7SY9omvdRdSCFo5tDKXKWy8AaCYw4nB4dDUP8cY8Bsg65kKDpSwXUOJvek+
         smep4LcrRKr3ZuS1GMtjOet8ZpSrzf0Dpmqom3roKsKvtG5RcgN/lz3fLMzoQWj9RDBF
         T9B7J/3lpTvJmKeJdAbavdYT1HSJ4Nhz4BRtQqaXRkaWIH4RZ9Fgv7daPqk8ZndVCMnI
         69WZa15IzxuMFAgm1linv1bwI1QS66pfBp32f78AtqSf97XD6Lpr81WgsqVghwpjNGD4
         Zx8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316484; x=1796921284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQU7GBwQKwPEZhAHjYEdRF6BWKUDZwSZNBPlG6t+zmQ=;
        b=yMI49U8v0ZheaOIzMAKRTtPOo4bMt1cPD9QjcXzeeHOPgc+EcwNVWP0qrm8hwAg/rp
         hFQvkNmXY9I1zQ1fdu3Vc7Wtb2UBK+XK0moXfcVeeDiGpffZbWu6BVRRImpo4C7eiu8s
         +EjyAhoU1QNWXcqq6r4VlC3o8y7/kjscmq67s+ffSv2iqj1DH6s8dKEJ7mxR7lkvbiPB
         cTNN9t0eX5mCU2I6D5rjBeZYj2DFcuSlY8Op3w6yIDGFqj5E0iCDXT86qxeuoqv7gIxb
         CyqOCQQUI274nw7jnFNY2ZVLnDJoa5oEeThuR+cYl3fiKT0IrpW3tCt2g2AsZIlGBroa
         CYVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316484; x=1796921284;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MQU7GBwQKwPEZhAHjYEdRF6BWKUDZwSZNBPlG6t+zmQ=;
        b=Wa5cX/mbUeSoD+s0NFyuAPiUQq3XUDgnoywazIYYs33ahIxMURxAbATUJyWKUFYo7e
         MTf3eZOStCeWO72f5h4x1tDWOXi2frKRrnwMYJ+CZehcMXZLFDDHIotvVWIw4TKxU7AS
         aNUVaAtaKKgh6QrRllYP5ff5Z9T275HyRoS2e7OZJEQEixtaE1PbniNjeUQS1nQokhZj
         RIVmc9ehmvyvebP3/wlcgCu5glMYEetUibhxiUbG2ZnogJFpW8VaYd8kaTYH4qcG7yi0
         GgInQ1e/ItffDtPYUYrdEcB5XWjZgLluLfGbuSS+VMDGvXGfGUIEiWPUay5j2LkFVRGA
         4JDQ==
X-Gm-Message-State: APuU4Z9U3WbIYGdcu05vPcMXGFP83IMSn+7BLCK2N5ubJ0/AH+aYqbje
	d7HxXRT8yL73UpDbfTrUSaCeMWeRLrt8S+D6i6Qg3+ON4HMmCHINmMKB8/5ynLpUvLCoJqkXOPI
	GvS6rnbBt1j+bK9QVLJuKewrCG9loIIJ9mOCQCfzmwg==
X-Gm-Gg: AZFdTZe1NT9kpk5GI9BcZUoNEIgTl2YACUZz7z/6DSssCdAAnKmpZgg4EZYPlk7VU19
	OP2nZPp+SHNDKwys56lL2m4XRuAdITd6N4AZlIRa0bCYkv2frDZy4Ilv9UDivsIZHKIQQNsy/PZ
	xDorEx4o/DziP+m6wwj+kDGdqpOH+tfx7s0Ktr/4uU7qK03cfrvtje6gw4HCAS4R4WI+IIohgLu
	DJu/hFbS+UfwSDvNZSlqf/EImVuimftlWROkwKtkZ07Q6EkK2rFWN+MqKXlFQKwnv7C0dJeH82Q
	kBu0cvdmWaqUCO4LjQpPdATglgGiE1dvwjrIww3tFZqvZxP5AvV6aT75MP0wLOX0ZQ8rrYr4puG
	ql9IZtFLsKpVFc5VW9IMPWyEJChRRgfsso5NQoZoq0XWDYUr2vWcUWhj7Y9jcmYYTCIbnsS64IZ
	ZZ/kacTd+vA8+wI9dT
X-Received: by 2002:a05:6820:f015:b0:71a:df0d:ea24 with SMTP id
 006d021491bc7-71b394f3a89mr40577942eaf.51.1796316484223; Thu, 03 Dec 2026
 08:48:04 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ol Ul <ulego.mail@gmail.com>
Date: Thu, 3 Dec 2026 19:47:53 +0300
X-Gm-Features: Aa3M54rzCv80rlWY8Pm2IWJtqyV8WJGP5jqPfKWEFV8qgq_F8xUTOxxU3dGZgu0
Message-ID: <CAMBw2hMxPL4L_=g9eTwkD9CCy4f1i4GineJ1xt8E0YxfOkDHSQ@mail.gmail.com>
Subject: [PATCH v2] media: dvb-core: fix race between open and remove in dvb_device_open()
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello!
A race condition in drivers/media/dvb-core/dvbdev.c causes a kernel
slab-use-after-free when a concurrent dvb_remove_device() runs while
dvb_device_open() error handling is in progress.

The bug was introduced by commit a2dd235df435 ("media: dvbdev: drop
refcount on error path in dvb_device_open()", Oct 2023) which added a
missing dvb_device_put(dvbdev) call on the open error path but placed
it AFTER releasing the read lock. This creates a window where any DVB
frontend driver's f_op->open() returning an error can trigger the
following sequence:

  Thread A (open error):                 Thread B (remove/unplug):
  --------------------------------        ---------------------------------
  file->f_op->open() returns ERR
                                         down_write(&minor_rwsem)
  up_read(&minor_rwsem);           =E2=86=92     grants write lock (no read=
ers!)
  mutex_unlock(&dvbdev_mutex);
                                         dvb_minors[minor] =3D NULL;
                                         kfree(dvbdev);
                                         up_write(&minor_rwsem);
  dvb_device_put(dvbdev);            =E2=86=90   UAF! accesses freed dvbdev

The fix moves up_read() and mutex_unlock() after dvb_device_put().
Since dvb_remove_device() requires down_write(&minor_rwsem), it blocks
until all read-lock holders (our thread) finish the refcount decrement,
ensuring the device stays alive during the put() call and eliminating
the race window entirely.

Reported-by: syzkaller fuzzing session (crash via vidtv_bridge)
Fixes: a2dd235df435 ("media: dvbdev: drop refcount on error path in
       dvb_device_open()")
Cc: stable@vger.kernel.org
Signed-off-by: Oleg Ulanov <ulego.mail@gmail.com>
---
 drivers/media/dvb-core/dvbdev.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/dvb-core/dvbdev.c b/drivers/media/dvb-core/dvbde=
v.c
index 48fcf76e4..8f2c5a93e 100644
--- a/drivers/media/dvb-core/dvbdev.c
+++ b/drivers/media/dvb-core/dvbdev.c
@@ -107,10 +107,10 @@ static int dvb_device_open(struct inode *inode,
struct file *file)
  replace_fops(file, new_fops);
  if (file->f_op->open)
  err =3D file->f_op->open(inode, file);
- up_read(&minor_rwsem);
- mutex_unlock(&dvbdev_mutex);
  if (err)
  dvb_device_put(dvbdev);
+ up_read(&minor_rwsem);
+ mutex_unlock(&dvbdev_mutex);
  return err;
  }
 fail:
--=20
2.45.2
