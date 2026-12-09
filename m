Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780918;
	b=nrAXM9hnyPFopBrzzS/WzBPMlSvE6x20ua8CkuTfkyK2apCwqHoCYORis3t+W0rOQOAA
	 gmh9ehu4E4olg4yajY0C+jKoTW/nzB/N7lFajn58PZo6xPgqR0BrHBGVo/lPCpqm7/eMP
	 BTDd0vNjvEPKfLdPlvOy700CM2hV3UCLubL22vLbMv7A+uUSg47uq3TvB+j37O6eRVcrI
	 UVeIYPStgXMJBvfY63vx4+Qb96oIijKq/jNcsLTUV9tvIZ+PfkVCevh3AEJ1NaKxsFbx1
	 zpuZOag1ZgRKsKymFygmdInYPK0iTIGbJ/4ShygMtDyMi2FiG2Jh94k79SCOakkufxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Kht/KH1D7XQZWQb6KoB18Sz/IgrAELz4FM9dTV9fPoI=;
	b=mQGzL1r9+EhPLoIny+zEGRd7KGfn81ilePMxJ4cBCsesWpJBKJMOb60gdOD45Sq26v12
	 z7s6vsvbyE5iCbP56Ydotc57lvQ6u3TJPe7Zp/FuX12aEd61Hs8P0P+j8R9rNDQjK1HKW
	 QRV//uKMctL+YnP3Mb2erUsjvw/jGWSoY1kG+LwNQjMQxD7OWZUkCIUQDZR7EGo9j+i5+
	 ksgcgx72DQDol/CoQnxrUBsng0ilYQ6TgdN40w4VHd/a/32hqjyEPizpyvWyOizd60hus
	 ul/o1vE5onxJYhHl6ZgwHS8/8bUTdzLvyKZHId9gNwmG6zclx8kkHD0zVptvcO9MY9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSHMeGhU;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CF6606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 01:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSHMeGhU
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so145914eec.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 17:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780917; x=1797385717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kht/KH1D7XQZWQb6KoB18Sz/IgrAELz4FM9dTV9fPoI=;
        b=kSHMeGhUa9mvRh6Tm3xvI/VcTM/FNtjil6hitNhOVZywko3ExcuwWES80LGNX8HOlW
         azSbkELFRGA81LSBf7RlI7Y7XcLNG+PIfmR2l5aHT5QTcaJOfpbbGybkVQWTL5Xxw75X
         PmVgpD3XW2kUzQezXZ7nwzDSxZdx71RyrNHda5kbPiL6sCSwMnhoD+Po7aBtUCdeNf6M
         y75JUZB3uhMZNfUObP2R5WmkQwbRr6tkhlop5PCeE5+s/sOPgq5kxYkLx4xQz0j88LLy
         dJfXvMf1us471dqqxu1nrR8UrkH4/d/Yn/xtfA60NW/1B+RvoUqrew8mfekaXF6T32ls
         ZzeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780917; x=1797385717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kht/KH1D7XQZWQb6KoB18Sz/IgrAELz4FM9dTV9fPoI=;
        b=k+RhiKAKXL4tBKLAJcatK9EZ/TYGVWxXCp0TjGtuIVbZOqc/hbHjOLZLBj+vjzPpbm
         tfCN6HzlOkdy6qz+3I+7bzrgcMf5ki8jqpEGKoqjFZlMUOF0eGgQOvxiOR3h/haNdHG3
         5Uh2iCd74H3J1nA90bM8YsCY+fH8VOaGvvUaOZl+XTKw/Jf4S/gTJ1YBEej4po+xl0y9
         1wM/0C1kA2DzVTOEfNikHZEw0gLJOFIQe6cCcaBZ3iM0YjHHQvshG9BllinhcCDGYlc9
         IldWH9R/uyw2X+o2k6Ct9yWw/PEjgkij9YgSLArFqV6zABqIJtKFIbIMlzieOedhjB/i
         0YgQ==
X-Gm-Message-State: AB4q+uES5uRTNSbYJeg91wr23ncTDBkMtGb9iyWePEyIoRWbvk3ANCs/
	w0P3QYfEQ2M5vB+CvhgPWUu3+tMqBGwqgDRlMs688sa/rwmWvkUkfoxQ
X-Gm-Gg: AZFdTZfSce0WT2kJg6fsq0qwcYxJ4B1G+uHmrwqbsehU8wksXFHmomhovX9OibfQvYQ
	hXPzeM18L+lBwasxG/3t2k7BOv0ulcNNf6aR1GeA6z61IVDCj88032De+fK/aet5TMAxjbZmFJv
	fRDYvW6rrUkY4tcp1qUqm8i+ADd4Hq8OidOYjSD29sG2e/z7Vd8gzWGUMKIMAZmLBc+j1WcGwhD
	TyqXKVt1//ZyzWdfk9shD1wL24BkVJF7QmQKw0rpCcWAwXBj5DNgr2zdTZdKo9D2/1PMP9l2raw
	fw/nj6cOdA0RpR1nb492bW/jZuRT3BOOz6KQWDCusmHoyGZnkMw57zx+RW5duJ0KiMyO78YtCvJ
	y2mMVQCQctrQbtSraw2SGGn/U76Py+GN/8PWW6zhax4AJqzEGqhG58ozhkLtMu1Jh7QmYtkWHTw
	4uLpG7JvtomEa+iQPam1bVgijTS+m9o1NWd2qOsYhe+vEQMvytp7ue5ZrmcdoGeCSMCjWZJRbZh
	kRzH9w/Dkkptdm6W7GzHaiwL9KKgcI1oL2Q0biaADObQ0kG9wlYul1Hlpfx2fv6dicLa6d8gv5D
	ik15JPHIZOdnuiB51cY5Wf5c92uY2cXCtmwtCLKFbUbjQMhOKnq4sKeuXj3lVX7PIl6O25WerVO
	L1lvxxVil5xqS
X-Received: by 2002:a05:7301:1602:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-389bc5fcb22mr1214216eec.23.1796780916790;
        Tue, 08 Dec 2026 17:48:36 -0800 (PST)
Received: from Stonking ([2401:4900:ca93:75cb:d7fa:f02a:4c73:f9b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm1999131eec.23.2026.12.08.17.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:48:36 -0800 (PST)
From: Rohinthan P <rokinthanp03@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: zd1301_demod: validate lower bounds of I2C message lengths
Date: Wed,  9 Dec 2026 07:18:29 +0530
Message-ID: <20261209014829.14068-1-rokinthanp03@gmail.com>
X-Mailer: git-send-email 2.55.0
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

zd1301_demod_i2c_master_xfer() checks upper bounds on msg[].len before
transferring data, but does not ensure that zero-length messages are
rejected.

A zero-length msg[0] in either the combined write-read path or the write
path causes an out-of-bounds read at msg[0].buf[0] when writing the
register byte, and additionally underflows (u8)(msg[0].len - 1) to 0xff
in the write path. Similarly, reject msg[1].len == 0 in write-read.

Validate lower bounds for msg[0].len and msg[1].len and return
-EOPNOTSUPP when out of range.

Signed-off-by: Rohinthan P <rokinthanp03@gmail.com>
---
 drivers/media/dvb-frontends/zd1301_demod.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/dvb-frontends/zd1301_demod.c b/drivers/media/dvb-frontends/zd1301_demod.c
index 13936a3..71b16dd 100644
--- a/drivers/media/dvb-frontends/zd1301_demod.c
+++ b/drivers/media/dvb-frontends/zd1301_demod.c
@@ -325,7 +325,7 @@ static int zd1301_demod_i2c_master_xfer(struct i2c_adapter *adapter,
 	if (ZD1301_IS_I2C_XFER_WRITE_READ(msg, num)) {
 		dev_dbg(&pdev->dev, "write&read msg[0].len=%u msg[1].len=%u\n",
 			msg[0].len, msg[1].len);
-		if (msg[0].len > 1 || msg[1].len > 8) {
+		if (msg[0].len != 1 || !msg[1].len || msg[1].len > 8) {
 			ret = -EOPNOTSUPP;
 			goto err;
 		}
@@ -372,7 +372,7 @@ static int zd1301_demod_i2c_master_xfer(struct i2c_adapter *adapter,
 		}
 	} else if (ZD1301_IS_I2C_XFER_WRITE(msg, num)) {
 		dev_dbg(&pdev->dev, "write msg[0].len=%u\n", msg[0].len);
-		if (msg[0].len > 1 + 8) {
+		if (!msg[0].len || msg[0].len > 1 + 8) {
 			ret = -EOPNOTSUPP;
 			goto err;
 		}
-- 
2.55.0

