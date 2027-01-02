Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888162;
	b=uGWN7HoZlrMyE5ZLVuhMsNd4oqtN9LLDCDXKKnRck1PcHGkx4rrpm9G96YYwzJNY9w32
	 uNgej9xSx2GDq/03e5i/ZjQEuFp5VIJi1u7e3KHxkqLaSV1YRGU3QOKOBoNLW3OEYjRXk
	 OggC9dt2CNJwhyu3ze2G8hw1sLbW3Gz2OYPUI4mDDj1lkRBS55dm1ESyFPFCYBKHefgZO
	 jcijZ27k2WVqyYSSA/Hp/BlEnr+3VP+8y07xEBziVQUIVy2u+r17JkKX5jGtEOecoEUSv
	 Vlzjwi2KrLI9i6zA3h2B0otR/X3A4hyi8fmhj0XvMxblWe9lJknJtjXUu5gn+3wfVWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LlWY+C1VOAo/AbW5tj03WfZjPDWsxnBsqu407udyhIw=;
	b=CaJlXvSXMMiFFrx+4cLdnIj0WTRDtQ/SCShJAGvDv3IoKN9KiaAIdaz/doFwdqg68Vj+
	 9giA6v9ZOQ4vDlX62erPoJHHzDDwL4e+oBFmgC2A2n1NNCWAg3+rEaZMZ9jSQJce+PTQL
	 ODIDxA7qClp/gy+nkrFxnWY93N1CDLHS5FoEkrmtXoNXKLA9no0aCmo54koXUmui4sAKt
	 aFJf7dgAyMAGpXXxDdn3clVP85RDQjHv6ncUnSKNARPofivYYQz/fiUs8Prd3Saezh/9H
	 3aJj7HdTfNsOL1kAXMfQWTOM0juA6y0Au140uI6YkVPjQnA5RCY0GSEs1KNw6gPLrdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4zWBPbK;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431F4606A683
	for <linux-media@vger.kernel.org>; Sat,  2 Jan 2027 11:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431F4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4zWBPbK
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f843a0e381so24010285ad.3
        for <linux-media@vger.kernel.org>; Sat, 02 Jan 2027 03:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888161; x=1799492961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlWY+C1VOAo/AbW5tj03WfZjPDWsxnBsqu407udyhIw=;
        b=G4zWBPbKy3XYatRRlBJ13rnTz37bz62I+iVcXPTGmiCcjVw86l0iNOEZvKZwArFl3S
         E4gKiPgmPaw32ypfxX2mmbyBfbQBgpbHryOc1W8pV8Ywesc1s8sTu86FiDcIF9QuiRAo
         MppBIJ+s9NJTzfVj2rIgFLbMMvm838mzdfxwdrBzKqZAk561c7U66MRPd7EzT4pTZn6i
         /hK2B1UBmhO3IbRSEh8uI4AEPCVWyCiADXFfbqdzkNJF4qCnIBAkEsqRAX+mmF7FjrFC
         iMzsyqjgYr+CLPc1iy5SvaEMMuRm04Ey+HxOBcv0C1Jmq1+XP9s97O82hD2XNj2cxUqG
         eh8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888161; x=1799492961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlWY+C1VOAo/AbW5tj03WfZjPDWsxnBsqu407udyhIw=;
        b=bXXSS4/veWcCvYRVpDbbdZghnizg75ZBjYpJYXmQ5jvRRX+XKydMCcIya9MHMtrTEJ
         ebyKZcsvcMqQqml2Hc4YUMY/JnBum7WI2XaUE/HzTKc0Yyw/uv3nuTViGUFHsRmK4K6A
         +qkBTzqXR8+r4G0ipM7QtPAV/CVLI2UZ7bYHmd4viNeEq5p9O7RNaRhVntdWWb1Ht7af
         vk5MlqXs2dPcpHGxi/4fgRutIUezYckFLJP3Ccpj/uq9U2GbkaeQlnBPdoPYHKRALhYc
         tP4iYoEQMadfftE4V1DIFGkdZrUImLorREOZZN4Rrdmho19HKtnw4GUO2QlZQuZGbYU/
         G0KQ==
X-Forwarded-Encrypted: i=1; AL+hErHI2WlaMhIfPAnfRbrfPtsQF3z1jtLezfbv8wa510BC1qGE+3ck91nrpHNmd1sCLDUsXoX8EU8LVE0wbA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGMUsJHUgyOVJVdDEYJYOwLUKdiFQjHVJLfXPHw0wp0Z0BOnnN
	TPF485u6A9Vk2coXLxekqJvBIjkssIwN0pfXnSmrwc7RMQDmZDju1a8wsyxNsvEn
X-Gm-Gg: AZFdTZft3HS17g8dkeix7YWD5vEgCLgRSIqvAweGqvC44h9gesKt4m84lFZV1O/U2u3
	/lHJnu74d5qAue2o0IMKt+LdsilGYU0R3UNcVzHHpG6GmFzpvRGrSUUWRvpwZRbXY4tds74dRHg
	IgaKa0tyjLox/apVSswhEBY4OUwou14VXiVRjaXrTPBRLHsQbj9iQ5+YbOlq2tCWT4fo9v+ypVu
	O+4tEI0K+aJhdQ2sucwOx9ZbVjg6O5ly0pOF9F62tpIkpfrrqTnUPhPRqHpQBT0bnNG+3aDzhNT
	9pK118JYKGx11p1folSq5xBr50gtgJxRu9aqxcJzHwXZ+Zw6vi8O7q6KH2Crqd4TM5XIUnVxGg5
	mpaK85jj30AENSYfYzqlJhCM/0Xc8GWWqZZ92ubtCw85AyPqwp1vOF4fZwjWD3tzn9EACmlgmnZ
	YfPhZFFqKZqU/jJizxhczTaemRRwLZEsNtUwWfKvtIIse/BFz+kjr29I5yE7O14NTN4cdppLsW/
	XSe9b7mEkFkvv2+hXFNNOV6kT4MBLhTypmbdnmLLGEkn/Z/Tu4Ds6Z9nXOjts8+ZJFmc+Rb+gYm
	tZ8T/VQ1tdt1cwxZSO3QWc8laSMYx7/OhS7SFlxUy+SbyCYgOox+jjwEZHzdzy9QGwMcwgMLTZi
	zR8NUmIsKboPitG8f0sVwLXE3lvJFqgTT8N5nvtxzXY4mCZIo
X-Received: by 2002:a17:902:f685:b0:2f7:395c:56e4 with SMTP id d9443c01a7336-2f772126fd7mr292679245ad.25.1798888160572;
        Sat, 02 Jan 2027 03:09:20 -0800 (PST)
Received: from iris.localdomain (sangam.nsit.ac.in. [14.139.226.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm284199785ad.60.2027.01.02.03.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:09:19 -0800 (PST)
From: kaseravanshnsut@gmail.com
To: sean@mess.org
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>,
	stable@vger.kernel.org
Subject: [PATCH] media: rc: ir-xmp-decoder: fix divider left in nanoseconds
Date: Sat,  2 Jan 2027 11:08:50 +0000
Message-ID: <20270102110851.1436-1-kaseravanshnsut@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>

The XMP decoder rejects every frame, so no key is ever reported. Infrared durations were changed from nanoseconds to microseconds, but the 2000 that is subtracted from the divider was not converted. This makes the divider negative, and the decoder drops any frame with a divider below 50.

Subtract 2 instead, which is the same 2 us as before. Tested with rc-loopback on the Raspberry Pi 6.18.71 kernel: 0 of 30 XMP signals were decoded before this change and 30 of 30 after it. It has not been tested with a real XMP remote.

Fixes: 528222d853f9 ("media: rc: harmonize infrared durations to microseconds")
Cc: stable@vger.kernel.org
Signed-off-by: Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>
---
 drivers/media/rc/ir-xmp-decoder.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/rc/ir-xmp-decoder.c b/drivers/media/rc/ir-xmp-decoder.c
index dc36b68..69ab688 100644
--- a/drivers/media/rc/ir-xmp-decoder.c
+++ b/drivers/media/rc/ir-xmp-decoder.c
@@ -87,10 +87,10 @@ static int ir_xmp_decode(struct rc_dev *dev, struct ir_raw_event ev)
 			n = data->durations;
 			/*
 			 * the 4th nibble should be 15 so base the divider on this
-			 * to transform durations into nibbles. Subtract 2000 from
+			 * to transform durations into nibbles. Subtract 2 from
 			 * the divider to compensate for fluctuations in the signal
 			 */
-			divider = (n[3] - XMP_NIBBLE_PREFIX) / 15 - 2000;
+			divider = (n[3] - XMP_NIBBLE_PREFIX) / 15 - 2;
 			if (divider < 50) {
 				dev_dbg(&dev->dev, "divider to small %d.\n",
 					divider);
-- 
2.53.0

