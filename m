Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046337;
	b=QIY9t0WtPABP5bdy+tvXDyl8uRbzc3e51Mg6+5xlKEW02fTVor2wjbrTt9BGk27DNy3B
	 7xeqnAQDMMH8oTVSKuCn9DTPJkzKaLFi8tu0ZU95iI9g5nUazmVzTATUdWfO3ylpGaOrs
	 zGmTKBhedtinKaTwQFFapkE3KE8lms3u1Ja5B2L2EscYqS79DyZif9LzKzioSYuk1azL9
	 sQpzlhSN1ywtFCQ/ueZfAonLhoYHfI1TE4gg5HXVT/9OGoEksuAkMePgCbeFBR/e5gfv5
	 o8POfVAVpNZV+Y2ZTfoGI2TT6kNPRiyzVojbDgdlGb/RlEruro7j4UpyPsja9PjJxPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OwJlq+ETTtwaKtGudHR2KwYewepFowN5etZUzVUTe6M=;
	b=BQ9Ngq7GHoM3rcfNoszffTYLPnX4AjyfdZkA8PAaIUvlx/ERKR3cqerq1A1wu3TsshTB
	 a93D6J9NFsw3atc0GrGO/Ku1E4TZUyPvpswf64MtFtXYagx7mdF9Ubc0U63dBkgsMLMlb
	 ysbGVbbTvBUB/oLAjPrbvzVylbFX6Hd5Mn/Hb8J75UJohCUQh2P7ka347cpclblOtaTkF
	 fy65xhbDEWzwDw7l8fqa1lR+RWht7zSnpiAZ64pnf0xYJEYB7QypstRH+5QLWp0F0fol8
	 /jaLdkryOyt17JERDIVwNFtNb00nivm3iWQrijx1VrfwkF28KU5LzPFi+OpV/LWlCbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STqhrjGF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721E9606A33C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 13:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721E9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STqhrjGF
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5133831027so1450930166b.2
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 05:45:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046336; cv=none;
        d=google.com; s=arc-20260327;
        b=Gwo9rFYCGRTiIVW6fLTL9nBCykYZtkYjVV46Mlp0/UsoF+yh4rxaHGog0k+4pcWKGk
         IZaGIF1KWMPRfxzbSzZ0Srcq+v8KLYN5VOwiKvlxW64golaHSKs22F3Vps785gDvS0DX
         NHLYNLRsGxmoRJo04CKwztIUz+njzmXKT6swLR/35WOKi2KScldPEQ5iZnWSPkcSlcAD
         yxmWGrOd4Ff54yIOnJqjgbozlEc615NsbXfOb3QCHulCkAZPKE2IZ9fJU8an6hLhoXLm
         +iyGZU8qRnthP0zbTu+jA81wZNLgu6QU6+UHp9kn1hu8+q3AJcNr9SFU2pVK7tyDxtw5
         p76g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OwJlq+ETTtwaKtGudHR2KwYewepFowN5etZUzVUTe6M=;
        fh=mQPOxE9oRufN49NXRN2U5QgvBb0sTJ+YcdxmXr2YqRA=;
        b=bDvetMsQkGMXCrPw0sPiiSqppNP04DOlw/21Ptd3R/RFcIEiqlUu4GNEDdg5HflTrG
         rTTZHSHGGqjKeHs6Pvju8wG78/HJeK6406deOLCkCQf1mqpMrEDE7iZBdx19fnukOkIM
         YU874W7OpX5vae48epy+n/5snUBA4idH2T/UD4b+/qI+7JlgeK8AhrSW9aPKxmjZ2Lz7
         GtOxv29IRi81FlGhNLY6gRWtOg/Fe5dtiy3T68T6S6FcEwQbHZhhNxcQT1S85q8048Mh
         QA4weZGtc3HkhwvKWapU5jfjcb4NerS0ssvwQWabxhM5t92KEHtiHq5GXR+JuJAqSLRh
         T0Bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046336; x=1796651136; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OwJlq+ETTtwaKtGudHR2KwYewepFowN5etZUzVUTe6M=;
        b=STqhrjGFbC4sUILxrQHMrUoAAmx7t9Kihunp4hrfiYzuB8Wfcy/AsXr06eQt10dc21
         ZgmYuqw6BjYWgLutfo83N+9LSVIRf56Y53wgtZWy+KpYv7NiLJbtQKY3AEAHPAzFVBOw
         IUM6zOqmFy7lxF0wyN+/ybVRE6LbSuf0J1TBCeMNdeXNa73gp1d+2G8OsqMq6gy8Uxlf
         X7wIugsTt9yI0KMT1v5OaNnO0OAPt8zOQbr1065+BKhRbpTbB4i7fJ2L646UVxXqsmiW
         u2Pblot+fnLqz8nHJEo7WeSAWiCNf8mEeeO4ZMQyMK9sDaPQwV2Edfb6Lo0JtkFQ90sn
         x78A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046336; x=1796651136;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OwJlq+ETTtwaKtGudHR2KwYewepFowN5etZUzVUTe6M=;
        b=YXtqD5Q1uSDNYiLclTjxqh2BAVbmRj39oVI4J1TXhZkC0G5PmY/llUFppQ01+6PHfy
         +KxlBlXv3TBdA6zbkTtMS+b+6X1yMxHORQephEetdFZ8f7qvPcyopkY1QQpCBKSmaZX2
         9NpsVugsskwq5UFsnJiRfwW9mt6TozH4t03amJlnWQXmGVQV6MWpqYsDyqKBfdKwZTcK
         81LlNlLR53zDkaxoVWAn07C5ZjJ6XR7RstmLHUw55ILsz2rw2WRwJKMMdffebrKHyDeL
         QmBxTUvu+JmfkYtGMF7hdK8OlrOObYdXLa7qsk3KD4Y5sK7vvlvh7HfQWKl4k3Z63LHw
         qVrw==
X-Forwarded-Encrypted: i=1; AL+hErG8b4V24DyRWOqNoeEIFpOEg0m63JzpEiXxugmArvMmBWFWhCeYc9uzq4MtarLs+YYudW8oy2dV7LGMMg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+BMsN1N/hqQpIv0GYDrk+4/8/TfVx2INks5xWo+Xh0Cq3I2pU1
	hK9GBF7MFVKHJNUd09zrasNNxz7JoEJWkDgQEB0N/zPKqW4sa7A4sAhiwTQ+2oluj2PVIn0NGEu
	QyXzdqY7+Rwqyk6tEdBm2DmhVtroCd9A=
X-Gm-Gg: AZFdTZc82bHMT+APTtNxRZ60jLd9wqSV+fSy1hCtPNv6tENwKD0budopdXbVfrZ9oV3
	gtKxWPZb4zYX8S5Py3WrmhA015a2vKrimcGhJQLJwr5H528vIIky92SSLPkJA/30XTwJUQLhXfz
	AUDHI/5AfQY/Fg/pbR8SjAPA/TeMRIyIAeclvd6XSw8dnaYiW7/k3DH1a2lLbziUtrUT7tfCf8R
	en66kXmvdFdgPqioOuBCge3tV1QjuSjAf7E/w4dL6ONVlf1KwoVjWTS5V9///I6cCvzqIKtth6H
	ABQzLTneZVitZXkFnCICfaPgheaYnosiWQojLin3MgH46l85fyVQxgr0qvN4qPJih2yKM/pp/jD
	zmh1YftiCgTvXx54UWU5Q2ZR6i8wYqiC/eS3iL8Jy1xGQ87aluOhu9yWTWyfzX7y3ef4l
X-Received: by 2002:a17:906:c114:b0:c51:baf0:f9a with SMTP id
 a640c23a62f3a-c51baf010eemr1200846566b.15.1796046335553; Mon, 30 Nov 2026
 05:45:35 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129101955.939-1-rohithmatham@gmail.com>
In-Reply-To: <20261129101955.939-1-rohithmatham@gmail.com>
From: hyeonjun hong <hyeonjunhong330@gmail.com>
Date: Mon, 30 Nov 2026 22:45:23 +0900
X-Gm-Features: Aa3M54oHpktybik951vfQU2rTxmoSuePAhQnSAYYeESmbNux1IZNZ8aINao7vD8
Message-ID: <CAJSoZ=YRO+RaCRxQN=47eEPB_n1asFdqanmkMqQfuEQ2+GWhBA@mail.gmail.com>
Subject: Re: [PATCH v7] media: siano: fix URB work teardown
To: Rohithmatham12 <rohithmatham@gmail.com>
Cc: mchehab@kernel.org, hverkuil+cisco@kernel.org, duoming@zju.edu.cn, 
	akpm@linux-foundation.org, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+0d6ef2b7ceb6014d756c@syzkaller.appspotmail.com, 
	syzbot+9fe09db3795456e0b442@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 02:19:55AM -0800, Rohith Matam wrote:
> Fixes: ebad8e731c1c ("media: usb: siano: Fix use after free bugs caused by do_submit_urb")

The URB_FREE_BUFFER line removed here was added by 564246fd3ff4
("media: siano: Fix coherent memory allocation failure on arm64"),
which is in v4.17, so that part is older than ebad8e731c1c. It is
also the part the 9fe09db3795456e0b442 reproducer hits (see below).
Should the patch carry a second Fixes tag for it?

> -     wake_up_interruptible(&coredev->buffer_mng_waitq);
>       list_add_locked(&cb->entry, &coredev->buffers, &coredev->bufferslock);
> +     wake_up(&coredev->buffer_mng_waitq);

The v3 and v4 changelogs explained this change, v7 no longer mentions
it. Since it also affects smssdio, a sentence in the commit message
would help.

I tested this with the syz reproducer from the 9fe09db3795456e0b442
report, converted with syz-prog2c (procs=1), 90 seconds under QEMU with
dummy_hcd, raw-gadget, KASAN and DEBUG_OBJECTS_WORK.

On the base commit b4e3c4b6a36f:

  WARNING: mm/slub.c:6855 at free_large_kmalloc+0x10a/0x160
   kfree
   usb_free_urb
   smsusb_term_device
   smsusb_init_device

  WARNING: kernel/workqueue.c:4691 at enable_work+0x242/0x2a0
   __cancel_work_sync
   cancel_work_sync
   smsusb_stop_streaming
   smsusb_term_device
   smsusb_init_device

  ODEBUG: free active (active state 0) object type: work_struct
  hint: do_submit_urb+0x0/0x60

  BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave
   smsusb_submit_urb
   do_submit_urb
   process_one_work

With this patch applied, the same run shows none of these (76 probes).

The reproducer only reaches the probe failure path
(smscore_start_device() fails), so a disconnect while streaming and
the abortable wait were not exercised.

Tested-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
