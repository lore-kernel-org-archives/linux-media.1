Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040766;
	b=uKt/WWKS83WrDamrEPaGIbMp3G2KO1atX2E06JzQhNRqFg4VXLsWNQ9mn5n7KGC2HbpU
	 /80jRGTep4dXD3cwTCvCqUXg2nMSCoVbau/sD1L8XADKOHIwgHeBJb1GipTLXAx0+YVAQ
	 sxdtSXlkwJAnKn8SZEs2nIXBI8ucFknnKlCWnwvRBFuGIimOY9/eXZDdjDFPTi9L8D2eE
	 MKQ2CWHlKgzVhtsjOp4pjEWDg7Blw/rXrFK03Sb2+QfVXdR5aVQYdEQbgVbmqEIz9zztV
	 LonwxrBJKFRFDwkjCH0egMY60aTRiVno+i+Af73RL75lHquxrpykSHJEXdJgGC8oqMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=06Rkf1q+IiZul0ktW4uE+bamHKHEyjbdkVj3hxmEwwc=;
	b=G3sGV0xyxDB56fw4ZnqqzJSz95aeVUbeQBf4mtDq89vKgwX/b3/neTyRMTsAztTm+f02
	 dtVUS8cVQbNp/5OPldDvbvnjWafLH8sZmg0d+GNXB5ErpO4osQFpKd8fawi7lpzmbq9uL
	 wHymNQP2+QgqBRx/ECYzimjdsxxLKx8q5aPK8rYreLbp8+0rjwwByysCubAE+JM71V1LA
	 MX4CInx1QRUBNM19ZNHL2i1xEQFBSx0F9kjBxp/uvd2/+HXFS1RBLt8Bz/zNJONLZihJL
	 8XTuvGjRGcceP07W8OfZtZBXSNOXbPEXyXIZbvYQpYFWEWQklRYe6Ac9Nlr4knIytpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+g7ts02;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AC0606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 12:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17AC0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+g7ts02
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386cf1041cdso9262235eec.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 04:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040765; x=1796645565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=06Rkf1q+IiZul0ktW4uE+bamHKHEyjbdkVj3hxmEwwc=;
        b=z+g7ts02hVDZ0m56Md2CISrthFs73uj2ESh+jnqpG12cqv2RK7VtbLqhlJ/8kmYCYQ
         TXDbRwW/jGFk/dqbaL5mvloM3ZEP6M5vK+3t05D8EPc7ItrfDaXKjKHXjeHqYbVTH5gP
         ld098jwJaGDKMxc8UWMnwB2YbmrlU9JAKZt7af4A13GhijyUOq7IvdP4RKscPGdDSH2i
         qr+OXXkwvhokqe3Aqz/2T7LWfeSYJvBCV4Li3VYYjH2mfxaCbjSR5PDsFzQxihQx1Bmf
         SJ0wqEwG/2A1DN3W/g6FzW7z7ukGvfgtCatofPJbcupuVlOcqKAFHMsANNHNSoKvaa3j
         Mxsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040765; x=1796645565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=06Rkf1q+IiZul0ktW4uE+bamHKHEyjbdkVj3hxmEwwc=;
        b=27HEy5xgkpgvisbRF5qBHaPqOl/X2TdMcAhcJMKvnYtufzo60I34ofr2tnBnXHSiBz
         RxZ6B29T+JEeocf/vM/nJpFgVxYew8cHF09SRrYnGBrAlRwo+Vjfe1qgtjLbavMm0/Cl
         iGQSrU0clfMBZ81PMOqSvnR+hcTho8zw54JPrgpHXPU0XO8/muiJQQ9yyHCsPr22RRS/
         B+3zvhRIn1Z4kcDEErfir6x0jG2D7/FExHIzR6hGX68rKTyGgMf0NhNphCiy+yEPwBsn
         KEzGsqVEma2VNwuJtBjG7B2+uJNPttw5qXz1OIyg5b8V6SUJvaWFWgf5kuPgv8H/UncN
         sZsQ==
X-Forwarded-Encrypted: i=1; AL+hErGfhGwxQ++FjLoY9isUVGvmer7OUmsyHgA02K0xlsO3n9HYGK8DjKAIOCkl3VLU9fdyMAeJ5LSnC4dViw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9SoHS6e0zLZehzeoKqc+4Gcb8l/Nz0WKGmwRSmFIOcV1LhG/MA
	kZ44gKwejsiyM5YI+j4ndYxbwe2UiwWnqVOmkeqfGasmIqL7QuF/pEsalI7QiA==
X-Gm-Gg: AZFdTZcHU8AEF57poe0hmffLCObGwS3oGcPp370lsgMZZ+SeZ8w/XkbEuyDXL1MN/Nd
	U6nsN4gtGdM2+2Xm5mTxaGl46EdgFweQrQj/6hcrR9vMicm0QTov32IKqXYXBWXKrlpixxevN/T
	DOwhc68yxkyJbqpx1MIuo7a5lB+8UiiGes1YrkU/C+aAPmBYS2Tv5WAg5Z4mIapG+yp7Cm1Nt2X
	+jUMlFmzOCeRfBP5JDssfzyUI0x/9Q1iNLgdwECDG9k4liiTvfN+f1UI7V5OsUuc9itbWZsqf8a
	waGyuic9rgQDBR3s11WHfQUZ9ivf+GcdlsTpL04mcTHpkR5s2YN4nMFuS20Kwe5NITUjnGICl9+
	bnitzYR+7zYgHHorrJVkPtRk9L6YET58/q6KnFvbODsopUomgkNd1GLW5BcrjvcLI1dDQGdTkY8
	iUrA4SLyxuVoN2Ps1rDp/b/ztyhrBUXBbv2SX2VuyMp6heZNx9AkebIozZEXp79y/Wkljh1eeIP
	mahbavHQ7eXqNZnO311WUIXMWbDnWwpDEBbP1T2Y6kUudf7mEON9GucxQ0fvwkiqSSG3XMr7wWB
	LurOwym8+AVQjzbQgjtN36cbhoNzN8ssH4q5J3+DBHWNBQ5gZQW1+Q==
X-Received: by 2002:a05:7301:dd83:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-3865adbb03fmr27836215eec.7.1796040765149;
        Mon, 30 Nov 2026 04:12:45 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm66809154eec.18.2026.11.30.04.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:12:44 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH 3/3] media: mb86a20s: size the interleaving table for the 3-bit index
Date: Mon, 30 Nov 2026 20:12:34 +0800
Message-Id: <20261130121234.2450489-4-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130121234.2450489-1-maoyixie.tju@gmail.com>
References: <20261130121234.2450489-1-maoyixie.tju@gmail.com>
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

mb86a20s_get_interleaving() indexes a table of five entries with a
three-bit field of the TMCC data that the demodulator returns. Codes 5
to 7 read past the table.

Add entries for these codes. They are 0, the default that the DVB core
sets for the time interleaving.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 4247368bf76f ("[media] mb86a20s: Fix Interleaving")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/media/dvb-frontends/mb86a20s.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/dvb-frontends/mb86a20s.c b/drivers/media/dvb-frontends/mb86a20s.c
index 0d9bfc5b3761..94cc3d6a9277 100644
--- a/drivers/media/dvb-frontends/mb86a20s.c
+++ b/drivers/media/dvb-frontends/mb86a20s.c
@@ -445,7 +445,7 @@ static int mb86a20s_get_interleaving(struct mb86a20s_state *state,
 {
 	int rc;
 	static const int interleaving[] = {
-		0, 1, 2, 4, 8
+		0, 1, 2, 4, 8, 0, 0, 0
 	};
 
 	static const unsigned char reg[] = {
-- 
2.34.1

