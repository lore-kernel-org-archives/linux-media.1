Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147664;
	b=r6luNJJ5/atd+NG9U1zjE5lsMbaCW/eddAWXEBUMiFqz3VWvn89j+0Yp99HCDsoyUUrj
	 E+0BtTTSD6Hmhp/R/rPds6V7w+HOBHeO0pFmN6VeD6oXHZ5C8uWowy9O3pa6Vnb4w2w3d
	 gsxNmfilGjLqDto8clHScXNN0JM9O1kzcfbBJYYRmBMr13KZRT6Tu6WJ5SF5+7ULvzagZ
	 On7fx+enzLf1hQNkYqeGEys42/pvMNCF0rpTHbnFiIvYwQw8t2tclq7nOfqrrnrelG2Gw
	 iSI1fdKnha47ldrFLcrX8mIE6CofJ6pXbf6Y5v+i6ooAqxRipFPzLm21x5okzZ0xPQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=f1NuN+vwDl93r9omn1wQx6V49tdqyoafBZgC6vlveSk=;
	b=RxMU2BKWkyocYNR19W4NO7/UXMrzuUY69bNaf2YiZ3R0Up5hv1bpNvrITducPah38Rjz
	 NFEr5x88oOzgZ/NQ4irL7i8GPIER95c8wvS0q+w+YyjXmRnwvE1hegxtV7SedifvqYixo
	 Xw3aQqEWThmaKoFA/eCtUJ9ra/xwDZRStHbmMv/fJ4e9i4AQDSDOdbmr9mot9DwTSAld4
	 sOj/g5jSN/tmAJgfQOl980lWw/8qYukN8dr6cwYs/d0wNEjuHmpMsHJX8/KhPDLe/G2b8
	 5mfMxcRBZ0u9fMQ/zbdUraxgBpXWtRutW8oRJAth63oe0VkwkdVcuhICLX2zXI8vZmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnF1A6VD;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A639E606A327
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 07:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A639E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnF1A6VD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so12000415e9.3
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 23:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797147662; x=1797752462; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f1NuN+vwDl93r9omn1wQx6V49tdqyoafBZgC6vlveSk=;
        b=HnF1A6VDWQmSkaZ0ZBzk2ZjjFm458jfNn8cuCER7wDzE+FojLPmJ0glx5G0wIKF8wV
         Mn+k9ESZm/priHlPNFLPo4fdYU9dWmd7HcHb6oE2XfNQFBQCXW9LYY+8G7ieP/ONeT1d
         KpDbLyAZWOf2uQTPEj0DxG0Pe6GhoSLD7qCZOkvPI0/VgSRY37zZ5iR+8u5rEDYG/bfp
         Wm1mMe3EttZsQDGBbFWs0rTHZrRAlMvgtbNPDdHaIiHh1e0BsEnlE3gG8yFhR4SddAly
         JrBJLLiIxYU7DvbrkSRhioyVNpSK6bo2oUyJREJKUpu8icdyRnx0BsznR9y9n0ZeshS+
         7LGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797147662; x=1797752462;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f1NuN+vwDl93r9omn1wQx6V49tdqyoafBZgC6vlveSk=;
        b=xOnpd4zM4FQdMvRNhyKwjMdiEKrs9IC71tBokT4I+7Gnt/HzqbhMdwRzbp1Y0jYiO5
         d4fw6AMvmvl8vzKuVUTpMA0QsWqESpz18MEDfGD71FOSqSkkM+PfTo9Gz+oR/dlSjvY4
         OfqJHtMrYXzGTKVc3NVsCzQEpaW/KNDfYRQOwXWTZT4i9mnCOeg8rp8IBhRheV524AYm
         JRC+R76ATASod8Iwz9PfoHIeiuKgtlsj6gLe5YF0TP0riJJjR14TWWcVlRmUK/0qe6Iw
         eWto0i8l6NyrJFI3dHuetEr+0OHvf7UwropZE8Vy5XZu0cfDEPgt1I+kIAWpE3I8f0lV
         cOug==
X-Forwarded-Encrypted: i=1; AL+hErFaohmYgx2TATZfWF7iltvt73YRhrXvCOO6OhYtov4m6QKR0+HV8m/7DmNaF9rZYTt+sjkaZH+YQhqL4w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+jbF69C2/yxyWY6VM8f8lK04yANyV79KYWTQ3DHkllfZDHx3Na
	mqqBz4QYfuA2qV9wsRFokV5VvZg1X5TNcexhEfYW+SqPA0ZhvWZsQylg4h402XWz
X-Gm-Gg: AZFdTZdAVhdCYlMgjyv9YKaov3vaHEJSBOdsz10I0gZSmfhZENKOuv2/RmAnr8mdXwS
	C3YM5XryOTb0CMl0eE0CNdx6aPetCiJvxujDXkPOtG8BQOumgDMMMzaqzoazRTDSAdJHa8PxG+d
	FKWU6EO3y2vyNqv9UE7C2lDDNaBgnJUGE841h+E6vAR5fl+pk1PvQKKtFQndGQ3+wv3+ecT3yT+
	HvFxa41yF3UBSQfr2SrhR+AkNjVd9hf4xPFu2InXaoeEQvccdRSdvU2wA9ffAsPzmTHaF+88FJv
	DRwSUhhgccKwmiDHOYFy8hZLIgbMJq7LQpn6O5ivlqsDvKsNMNQIx2t8v5dO10rjNXjOr6XAvCK
	3SN9kijxYn5Qnrsa9IHNpC5VMC/04/92OM9iZ3d3FJ9UJILVhpUMzkVgdhkeWgBpE8CBf+gxzUh
	cscVcdDi2Ph4W+z2eYzUpNCfNnw6r6UgblQ7FY1Jwg/Z7XnBY0M9PH8bCt0Ye4ZJy3itdKob7nH
	24CBkgVji5tX3OW4/jVLmYul4nBNyddEyhb3GZHQ4O+5aKIawZ6MLpHgXqKx79oVHEgXPGs2K6l
	EpMZg0YgJNoO3utsQb6hni2KTQtjf29Ut6hYg4cu4CbpdDO88y/fIBXYwkts
X-Received: by 2002:a05:600c:a08e:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bc67b9d2b0mr19932945e9.35.1797147661931;
        Sat, 12 Dec 2026 23:41:01 -0800 (PST)
Received: from [127.0.1.1] ([88.247.33.16])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm183172645e9.1.2026.12.12.23.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:41:01 -0800 (PST)
From: Mehmet Gokcay <mgokcay@gmail.com>
Subject: [PATCH 0/2] media: vicodec: fix warnings on manual request
 completion
Date: Sun, 13 Dec 2026 10:40:31 +0300
Message-Id: <20261213-vicodec-manual-complete-order-v1-0-42e8e1d5f328@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAO9LHmsC/yXMzQrCMAwA4FcZORuwYf6+iuzQplEjWzvSbQhj7
 27V43f5VihiKgWuzQomixbNqcLtGuCnTw9BjdVAezo6coSLco7COPg0+x45D2Mvk2C2KIbBHdo
 LtSd25wD1GE3u+v79t+7vMoeX8PRNYds+gap6tYEAAAA=
X-Change-ID: 20261212-vicodec-manual-complete-order-b1549247c18b
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>
Cc: Farhad Alemi <farhad.alemi@berkeley.edu>, linux-media@vger.kernel.org, 
 stable@vger.kernel.org, Mehmet Gokcay <mgokcay@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2391; i=mgokcay@gmail.com;
 h=from:subject:message-id; bh=V838KAKYWmsTAHxVnE+xgGfV9B+g9awFSXmf4fEwuQ8=;
 b=owGbwMvMwCX28tePZyJFS20ZT6slMWTL+TBcKa06v9Ra4JhD4xveKQL6r1qlD+1ov8D0SEju8
 tv12corOkpZGMS4GGTFFFnWKvo7nRTsOfn4xgYjmDmsTCBDGLg4BWAifFGMDJM5W9YwbNzAuVxg
 duIcdiHJ5CnbheMDNrZYhDPLefi7uDL8s/ds8vfWn3DVJ2hW37zLTfrL/Q4LBrarVKWsUXF2UQr
 gAwA=
X-Developer-Key: i=mgokcay@gmail.com; a=openpgp;
 fpr=AD214F42C9118CC9E3D8B032E9FAF8E61472A53D

Since vicodec uses manual request completion, two paths that give back
a stateless decoder OUTPUT buffer complete the request while the buffer
is still an incomplete object of it, and media_request_manual_complete()
warns. Patch 1 fixes the stop_streaming path from the syzkaller report.
Patch 2 fixes the same warning in the buf_request_complete path, which
is hit when a request is queued while the OUTPUT queue is not streaming.

Patch 2 marks the vb2 buffer's request object complete from the driver,
because vb2 unbinds the buffer only after buf_request_complete()
returns. If you would rather fix this in vb2 or in the request core
(the mediatek stateless decoder has the same pattern), I can rework it.

Tested on arm64 in QEMU (TCG, virtme-ng) on media-committers/next with
KASAN, PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and kmemleak enabled:

- A small reproducer for each path queues one OUTPUT buffer and the
  FWHT params control in a request on the stateless decoder, then
  closes the file, after STREAMON on OUTPUT only (patch 1) or without
  STREAMON (patch 2). Before the series both runs warn; after it
  neither does, and the media device's debugfs "requests" file shows
  no requests or request objects left in both cases. I can send the
  reproducer if it helps.
- test-media vicodec from v4l-utils git (96d6eb4acc5c), including
  v4l2-compliance -m: 550 tests, all passed, before and after.
- W=1, sparse and smatch: no warnings for vicodec before or after.

Not tested: vicodec built as a module, and other architectures.

This series was prepared with Claude Code (Claude Opus 5.5) in an
interactive session: it analysed the report, wrote the reproducer, the
fixes and the changelogs, and ran the tests above, while I directed the
work and reviewed each step. I have gone through the patches line by
line and reproduced the warning and the fix myself.

---
Mehmet Gokcay (2):
      media: vicodec: return the buffer before completing its request
      media: vicodec: complete the buffer object in buf_request_complete

 drivers/media/test-drivers/vicodec/vicodec-core.c | 25 +++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)
---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261212-vicodec-manual-complete-order-b1549247c18b

Best regards,
--  
Mehmet Gokcay <mgokcay@gmail.com>

