Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934748;
	b=G6eAgSP27wc0Wwra7tdWxFga16SdBevE/rwYmTdGPgYQnVWqz3+EQ7ZMVTcfYJvFDGHI
	 qRujq8HVZwFpVSSbQRyM2qynzCA7RTtIRE9eKPd9T13EFrkJbxgxc/O43uu0TVKtORhjN
	 SqnqkRQiw1EteRBTxnpnYha7ImMRVLagNO7jmuOhN/2DJi2kh+wJ7hzAU3HjRGYAaCM0Q
	 R2NQeqCbx8Gj5nuB4fSE1Wjp4SctqFO2a95yxkgQtvyfqOU91ft0/xO+41hylGMwXV2xI
	 UxsD01F4xKrGqU4X18Us6gV8qA34ljFUpIVV9qvrT9O26+Sc2vRbbd/rwtFlzlJyplg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=dfSg/iHOJ4KvCxL7Yl/gV2qglMNwpZjpXNl3dM49JVM=;
	b=dFMtRjsvan2w6xQQ32B8j6xhbTUfo0aKridLsYppYKTMwKePqjnPqxuSejsKhLAiSHax
	 NKeb7LpzcDo9APEuRjDSbEwtqPH3QQnc0jPH9xJiEfzuzFQtstV/XsJ36IV/nZ1kcy3tB
	 VXW7Y9SgnSUOWIyIMdWz/ablZJFIj7aHH4ir59O02DV+zaLh6L/4YIdJf3GoMyJEMjf5d
	 WO0HZlexTt2l4dmWPIY/etLaUCG+Tvpvvy+Ebaum8BIgAhi5jDQ8ImbLpFm5siYoZ/X2i
	 DWpRCxaqmfn2khXhghSWo+3P56NjztOaLTjK3FD4BioHsSD0mDNvbvls7jiaTIBrQfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFTfI1hH;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2304C606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 20:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2304C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFTfI1hH
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so39932466b.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 12:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934746; x=1797539546; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dfSg/iHOJ4KvCxL7Yl/gV2qglMNwpZjpXNl3dM49JVM=;
        b=mFTfI1hHbMKiq6/93WxcYz/bzcN/Q0lXxSQSUPfwJhHA8Rk0rKOrW4RzSzrx3I0pjn
         +x62I3mlHgWBQe2QyJ4LT43niygZThir3HetYevfa8z/L8h988pvMZTr+S/S6ZLZk07q
         SfNXnqZrN1hBFOrtY7La3eEvEVIEgziXHDOat/gQGv8qwjYHVjnjq77aWvrciJA2hhUb
         9hw2GPmx4uSBQcO6vhvD9hq5fdvJPurf5dBwZS3W2/N8eFFZMKF2h6H08UETwZ7FfLE3
         hnJGC5BQvrn8EoMsCnmVekQ2/6CBx4DGRCFn+bWZxoHcEh3TLkIz+NrmvAsK61WZV799
         Xt0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934746; x=1797539546;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfSg/iHOJ4KvCxL7Yl/gV2qglMNwpZjpXNl3dM49JVM=;
        b=rEdWjnTtvApfcWWziy/vPMMNv2xOPH/ppcCbye8ec9PPnWNoj4i6KYHrEu1DrAO6ls
         G82q3DTt7zVJFtQkxqrC5IMJVLgd+NEdPRbJdZ8MvYtcsgnRLj8LuhhxVfUIUzQakfWv
         QdXNEf82f4y3VilZ1cNFO/WnI3AzkWOHF238em4RqU6ht9NddOmepp+rG7158Kv8Ejf+
         duQnVdE0wQDZp05v6ZknvzTEbZ3675Qn3I8vXOJIGpAFJgkpMqXsMXPPAo0ZEx8QgQLj
         BQjwgHu3wqmneyEnGShtdjhNY4DBrdFm19JPJwY/WMmYSkn920qg0LALCevWGL9vk7+a
         HnDA==
X-Gm-Message-State: AB4q+uGvqHXA13ReX5cv4UH7eTn5itRM+ylUuTWP5pOdotHyqwjXcCYE
	mUACu/RITEOr7gtshfF3/b8WpGVkmM3DCf2VFotDqgxgGQJ0XFkxYUbxAPTsxSVN
X-Gm-Gg: AZFdTZf3ihIlydpI0ByohGlhN9c96e3bnTVR0ZX1A2hkIQ2NjDnXRINHZngwOav6i6I
	Od0ulYyeyOqz05YEzLKhy+g5Pd3xNAwV33I2gYs5C7HDTdbWUt0j56j+whZrFDhBjMpY7wZxYKI
	EO9QsBgh23qhhGsjRRGdqWLs+pYP6FNM5BaYr4vEsJLev6UFXOravMTlxF/hK3o3VGXiDpS1idw
	eLB2/RzWoTamL99xEYN3dnDBrRY2/zvZBA4PGGU1QnVbXnRkNzUKjw9yiE3XsYBS4LZiVXM4q1u
	BXEGkzKxVxnW6WkIwioG/cvlGN0wTycT06rPj3Z3SNsEUpoeZc6k0An7V26A9e1SZXekw/8OPLU
	dHuNac8O1Pyv1yrXFizvVILBkouSpX4sqdgFc4K4Eb4Mz9yZQAxnBIv1bKWtUOst1DgV666A+rI
	3udyVR/sqgvQB8XuP8IKk/s5mydBewWm3hHCbaxiklETlpbSbTMaDG/LnBnj9DNaUU0FncdAzuT
	RLcpfVU20ZaDCPrK5EjOSUAQwg/zufkOLuP83O01Rs2Cbu+tQPr7wI4141PZvUh/7GMp97qIB8R
	eY547ZSraJNarlketCiBB8aPnMPbAa6kGFscx6qS9yXhykMMySLSuswbGKhbmAsuAonGgSNNj3J
	Cmh2yag==
X-Received: by 2002:a17:907:961c:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c55d1184a1dmr22183266b.42.1796934746348;
        Thu, 10 Dec 2026 12:32:26 -0800 (PST)
Received: from localhost ([188.146.170.161])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc66desm11156566b.71.2026.12.10.12.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:32:26 -0800 (PST)
Date: Thu, 10 Dec 2026 21:32:22 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: linux-media@vger.kernel.org, mchehab@kernel.org, liplianin@me.by
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	syzbot+d99f3a288cc7d8ef60fb@syzkaller.appspotmail.com
Subject: [PATCH v2] media: dvb-usb: reject short SU3000 control messages
Message-ID: <2le45gf4qacdaroyawu7brot4mp4gid4ivcqniyq3yfkpojklp@25whc6ohmtpb>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The I2C character-device path accepts zero-length messages. For those
messages, memdup_user() returns ZERO_SIZE_PTR. su3000_i2c_transfer()
then reads msg[j].buf[0] for SU3000_STREAM_CTRL without checking the
length, which can trigger a general protection fault.

The DW2102_RC_QUERY branch also writes a two-byte response to the
message buffer without checking that it is large enough.

Reject stream-control messages shorter than one byte and RC-query
messages shorter than two bytes before accessing their buffers. Valid
messages keep their existing behavior.

Fixes: d2ffc447cabb ("[media] dw2102: add support for Geniatech SU3000 USB DVB-S2 card")
Reported-by: syzbot <syzbot+d99f3a288cc7d8ef60fb@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=d99f3a288cc7d8ef60fb
Link: https://lore.kernel.org/r/7bb4083a-73d4-444f-a15b-25b936126de0@mail.kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
---
Changes in v2:
- Add stable@vger.kernel.org to the mail Cc and commit trailer.
- Remove the non-standard Assisted-by trailer rejected by Media CI.
- Keep the code unchanged from v1.

v1: https://lore.kernel.org/r/7bb4083a-73d4-444f-a15b-25b936126de0@mail.kernel.org

 drivers/media/usb/dvb-usb/dw2102.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/media/usb/dvb-usb/dw2102.c b/drivers/media/usb/dvb-usb/dw2102.c
index 4fecf2f965e9..ad9c0374b4cb 100644
--- a/drivers/media/usb/dvb-usb/dw2102.c
+++ b/drivers/media/usb/dvb-usb/dw2102.c
@@ -737,6 +737,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 	while (j < num) {
 		switch (msg[j].addr) {
 		case SU3000_STREAM_CTRL:
+			if (msg[j].len < 1) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			state->data[0] = msg[j].buf[0] + 0x36;
 			state->data[1] = 3;
 			state->data[2] = 0;
@@ -745,6 +749,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 				err("i2c transfer failed.");
 			break;
 		case DW2102_RC_QUERY:
+			if (msg[j].len < 2) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			state->data[0] = 0x10;
 			if (dvb_usb_generic_rw(d, state->data, 1,
 					       state->data, 2, 0) < 0)

base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
2.43.0

