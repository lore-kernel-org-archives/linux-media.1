Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153003;
	b=Uqame37fD4U1XpM6etuJCubEODoL08mLhqoNozmxo4pvZ7RJMmucrDUbVDBDtQMtv+te
	 RaQ1BQciLsMoOGjKVtHfff6SzSHqIoNLFab1RO5l4h/SMNQ7hd6ToE2HaUjSw3XkeR+qi
	 0tcVYvC0SRZinX05kEmqJyrEMNbyomLZcoTN2LD9unF5y8JV+rgz2zyH/Y0H/o0EukS88
	 f1YrtCyj5s1Kv/ed3vLsg97sultOGPiQlHNalAN8Q78kPxeNv/fWRKcHmSvT819nLcVpi
	 4QMX+uhYt1z5BPVJgPmhnFbwbLuCvhutflBcMwAaAZLcN1X07Zx2hcy2HZVdxHhtnBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GRD4/BgZM3kFn/eLTIFUCOxdbzBjXYxUOmMJcCk/D0c=;
	b=0enRQC2zRDgvYXRviTUfrFKvgxr/gJNJQ3OKcIgAjbAWRq63cSmpntPmy5tCCcBWVtV/
	 PHjBuG52HInC1SVs3DORcfR9KrIucz2R8ZuG+m4LXOS+DKvW+aOqEw60PU3bZRH6rK5CA
	 4ommHFIL5+W4HnsWvgEOOYLC+g6m34VGiV+4294Lh0A6D8kDVxkr+gCelIuWjiSLg1DUV
	 S0S0RBbg/fsN1BtWvXEXJTSWsihlLNvWxNwVVTzk1sJdql7rcFZBhnhQf6NaTEyUvns58
	 9NLvzFDuDEHm1tfkWR9E17PwOcmQuNhOwZQ+QJwu8jVBso/+5ajZ+p8CvA+XJjcJVyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbzJtTuX;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E2D606A31A
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 22:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbzJtTuX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so30329615e9.2
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 14:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798153001; x=1798757801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRD4/BgZM3kFn/eLTIFUCOxdbzBjXYxUOmMJcCk/D0c=;
        b=QbzJtTuXlk0rqwCZTfujtatll/f59hMyA5euJuA+LfQ7RppB6DWGF6ARR9/WGuoObq
         PhEwKmkA0EVAlPu93GT3ovHwxKfSZ2O4uyaw0GuETdu5vdbIRWgi98HtOe80+iRQfNin
         MP7/AYpMTuR4DxV8JflTa3HnsaSyYJBQljlqmX1ZcG1sWn4e81UcCjksLvnv04v8PChA
         7k+azE2YaYHELR35dsqHyALPHZTxHq++dJrzRo4btVUy6X8qYwcJsWvQ3T63oWkXcLSh
         UZJvfpXcT3LAOtKdmPxi7qAYX627Qlpl41v+N70SwZpAwu7HXTN/evLj9rBjmdPCI/CZ
         na4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153001; x=1798757801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRD4/BgZM3kFn/eLTIFUCOxdbzBjXYxUOmMJcCk/D0c=;
        b=nUtJcRIhedbokhWGei5EWsIvpuwHoFEdogS0MOD3RqBvtLQHj/VRNDnVnuvK9fXX7P
         fh7AOQ8K/0fx7KlQ5gpVl/w/JJIOqqZNz26grRwk+7JrcAifCE4WVOaYwXgwg0S4NP6x
         SAzrvdxEkXufbFZTE6zhE5oNXPESyiDKgXJ+m4IjopVVVITKOmjfzLbsyJCzwLa5Sw3/
         urtJQErWrrqONhgbOHuzxZSpFsmWGvagNJoUdLIl0HRSg6bt4gZKB1bip7oDlLIzeWlb
         hd/bueZi/nslAkmgwG0QqgxrKeoOOMf1CiBLpjS0o9O6W2258XP8g+yd2iLUG0NlIqd6
         ma/Q==
X-Gm-Message-State: AB4q+uEubfZ0JugstLDe3w7OrRVqgHaUfYFNtcPL6aiUdp/bAWGdCQ0z
	ohdXLJKEZRCDEUFKMWbacXzO24hqCBpePZZdCjb41nDiY+Ew0FZvUhxdft6kekjg
X-Gm-Gg: AZFdTZf1SRoE7TaIFOfWWIQIRebS4Dgb/H8cZHuFXdquCZiqeCp/TkLFc1bvODPphrT
	WVqOho7/r+5PyJD5EyX5OLWhpkNfjLGZXyzcxCwWjjVLSqK3Jrd8bQfHsis3/ERyYcXsA+RzDbj
	4J40LCTbPOJdSxXb5k1pOfTl54umu8mBaq+DW+LYbqcVlRy/9a6qaff0KEoCsZX6j8/BmTlBOri
	lk2aJR4hxRJKvtt9ISRe20/gtTb9xs9zT/RLNFVuv7/Ql8aJ+uxXfjBMfDl3IoYr9BSgxxOQkhR
	9iBNDlxWJmgQYCjiAymVNREYWZZhK8HvRdxgRmWTl69MwNh1KQrXofxa3eGuGTjk6IkmVPIRnK4
	T9qgjtOj+nzRVdFF0sw/Q27cvXjyIA+pFN5nEjKfsrX34rthHMnPlBVObmX8WzHGNxjToBR4l+U
	10rPBmyhps2DQnUuBPGv06R2kac1o6GoO3nEyIAGScadeC6f7fL7hgC2wdwOESJuuvWd28YApjb
	sQbM18ZyflW4wx0RKGIavlMHHxy9nnW83tRQ8UHTT4Tfs7TOjs6kjoUf/Guq+G1DMzpmYTxHTic
	nkVTOKhajhDb0Mqv5lyXymg8s4Y5BzL8mo6pz+VU8XqDQtaNF4hJtXJ6RPTsDA==
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr184963835e9.17.1798153000732;
        Thu, 24 Dec 2026 14:56:40 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:d809:df00:be24:11ff:feb8:d61])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm35355887f8f.58.2026.12.24.14.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:56:39 -0800 (PST)
From: Miltiadis Xynopoulos <miltos211@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	linux-kernel@vger.kernel.org,
	Miltiadis Xynopoulos <miltos211@gmail.com>
Subject: [PATCH] media: cx231xx: send the register address with long I2C reads
Date: Fri, 25 Dec 2026 00:56:34 +0200
Message-ID: <20261224225634.86754-1-miltos211@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The bridge can only read 4 bytes at a time over I2C, so
cx231xx_send_vendor_cmd() splits longer reads. Before the first piece it
masks wValue with 0xFFFB. That clears bit 2, which tells the bridge that
there is a one byte register address in wIndex. The address is never
sent, and the read continues wherever the previous one stopped, without
any error. I found this with the EEPROM of an unsupported stick. I don't
know of a supported device where it causes visible trouble.

With a two byte address bit 3 is set instead and stays set for all the
pieces, so the address should be sent again with each of them. I have no
device to test that.

Keep the address length for the first piece, and clear both bits for the
others.

Writes do not change. Only those on bus 2 are split, and they never carry
a register address.

Tested on 6.12.122 with an AVerMedia H830 (07ca:0830) and a minimal board
entry, because the H830 is not supported yet. 5 of 5 EEPROM reads of 5 to
16 bytes were wrong before and are right now. Only build tested on the
media tree.

I found and fixed this together with Claude while working on H830 support.

Fixes: 64fbf4445526 ("[media] cx231xx: Added support for Carraera, Shelby, RDx_253S and VIDEO_GRABBER")
Signed-off-by: Miltiadis Xynopoulos <miltos211@gmail.com>
---
The test script, it only reads the EEPROM:
https://github.com/miltos211/avermedia-h830-linux/blob/f626d8654ab4/tests/kernel-bugs/long-i2c-read.py

The minimal board entry:
https://github.com/miltos211/avermedia-h830-linux/blob/9dc702b7f972/tests/kernel-bugs/h830-entry.patch

They are part of my out-of-tree driver for the H830, with DVB-T and FM radio:
https://github.com/miltos211/avermedia-h830-linux

I would like to send H830 support later. Advice on that is welcome.

 drivers/media/usb/cx231xx/cx231xx-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/usb/cx231xx/cx231xx-core.c b/drivers/media/usb/cx231xx/cx231xx-core.c
index d83122016..b0da233d9 100644
--- a/drivers/media/usb/cx231xx/cx231xx-core.c
+++ b/drivers/media/usb/cx231xx/cx231xx-core.c
@@ -351,8 +351,7 @@ int cx231xx_send_vendor_cmd(struct cx231xx *dev,
 
 		unsend_size = ven_req->wLength;
 
-		/* the first package */
-		ven_req->wValue = ven_req->wValue & 0xFFFB;
+		/* the first package, the only one that sends the sub address */
 		ven_req->wValue = (ven_req->wValue & 0xFFBD) | 0x2;
 		ret = __usb_control_msg(dev, pipe, ven_req->bRequest,
 			ven_req->direction | USB_TYPE_VENDOR | USB_RECIP_DEVICE,
@@ -361,6 +360,7 @@ int cx231xx_send_vendor_cmd(struct cx231xx *dev,
 		unsend_size = unsend_size - 4;
 
 		/* the middle package */
+		ven_req->wValue = ven_req->wValue & 0xFFF3;
 		ven_req->wValue = (ven_req->wValue & 0xFFBD) | 0x42;
 		while (unsend_size - 4 > 0) {
 			pdata = pdata + 4;

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.47.3

