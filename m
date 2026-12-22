Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902294;
	b=lMCED02wS3WMfIl0nCAe4pGqKU/bk0W7tgQtnyQxhY4vQoAZi6q7NZ8DW7lu9T+ABQ/F
	 OBsRUFU0uxhccDKGdz3eLI8eqhJRnYoNPoaBo1usAEUzb5OII+wmxaotbU8GMpUcpjpxY
	 fS0gYHkhofjWEXebJFKr6MdDH14ydaNO60hKsovJvvD/3FaD+mIjlNs0SUf6kaWmYxiNk
	 9pZURBvpS4acAijop/6mdC5nnPcux8/Me13xaNjDEuVCb5H+JQusxoUxR7dwlEf+JHjFz
	 FtsNSkiZ/ZUKqZNKQnAnRYm67Gyi7naCLAlD4PrzKSs49Wu32xrZTB7XaacNTaCYiOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ljWeHtmNhbbfR2NCJDrqPgeDUqWa/86U0M3rZr8dCrE=;
	b=PatrueJek7SBdq5Kj4qyZlRzl2+fBGEOBVo+tTjMQDlZzoCCidtledILYIeOfPhIY7IA
	 J7wziGIPmIJlyOCehy9j2iel17GIKXYGd04ko49MEuRW24W9E+qWhw4YAZ9K6rv5H6j3w
	 avaHviv/31ukFX/O4w6wYJuIeFSCQjHNTiiDNkcaa9/NxN0b1NqmyF9eNg1sjQ6ZYyumC
	 9SyWqFfetIdroBfI9U0MAnUBsqkzk09D/xOWBhLaq4j1ddUTSeHXKwl4SEuEKDwD5EO9/
	 EGk8WO4P2AxyxGx4W/5zeLgscCA5ceJC6knEe+j1DN2EvsDm1s4adgbSXhfKlt0oX2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxAUJ0zI;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0E3606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 01:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxAUJ0zI
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso303816eec.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 17:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797902293; x=1798507093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljWeHtmNhbbfR2NCJDrqPgeDUqWa/86U0M3rZr8dCrE=;
        b=JxAUJ0zI6e1dt3+BqocB8N1/UCyvA4KnVMloxEB/ekZSyhmYpoNIXOrnxdHV6juAvj
         9Upd5FLqOOi1Ye6kXWlxANSV/yP9+75fD27NGLf6Heyz2eq12WEk9zG8UpjZ1jygJnZe
         JvLMgkX2EDy2XkTkGHaXLliqR6GQlCX6KekAV90SEGx66CYIcxuwrLrpxYGh/eI3vfKz
         UqeAYXXd4mj4wXCiXw8B/QOaNfczDoDW/anJECb4V97SckBaK6bPRM5ofB77MyHduz+4
         3BMgnbAp7vUuPhg8imMHksllAKS4rgpuA5if0kXAf4GJJNvSxBjLEIpgqTqEGv4PsNJ6
         9DUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902293; x=1798507093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljWeHtmNhbbfR2NCJDrqPgeDUqWa/86U0M3rZr8dCrE=;
        b=Mb/oblwAoJRHygNxWaiaDG49a6V/gYaHRR67cPA+zDBHDAl2qHe/qLkITj+9VJz1HC
         lcp8eVwQUtvXry0FCZd+0foLeSJxWRrUiv5Dke7FKkN8QsCJBszS7QV7EDTEkkx/NSXv
         uhV/4wIGRyO0n4tX0epYcsW4iwYQbBRk9WZckQfjJhf7Miygu6GY4TTO6EEePiPhMr6o
         o5CXkoS8Fpgb0q6eTM8mczBqqiO+n63U3+gAN8MQPkhB5mFr+uVYg/CFD39ETeUn1l5d
         gBTvrzAxGllCQZmcsy127lMqqOySzZVJmJaD3uuYAHZ0oyrXbTIvJkMIg1ELEKahlqzZ
         KPxw==
X-Gm-Message-State: AB4q+uEG41jKytKW3wb7wvp9S80AMRPSeOi9ITjyrrq3T+nGUY9N3kwg
	C/V2Em0P4C0JQsPhUO0bCAmnusqwYX8ZP1Nqpr7gCt5af/umEaJy6zSWQ/xTCA==
X-Gm-Gg: AZFdTZdHDS0SHTHuV2xo5eap8Xx52HHfgl87QRYjF3F+w+ZHztmUcCTqlTuPTzxQi0P
	n01Qj+pH+vW4mM+shj31lX2kt8KAHbXq6S+NhlLiN1P30Wkhya1qo30VLiRbwy/gGRTEzzB44rN
	YkzWhpsI5rFyfoE6yVSVSxLsrgf5pop5wzoeQ7q8UbuoZFhWAF8zPXgQFAuOPWUCO5bcB76YFKO
	+ZOfaKwv2h/qKAplu/737Sh8zDtRdCG4vl9RIXI2IpRpTcaUY1zhhWqN3RkLO0neLlEhOaY5QP/
	8ZU82iyYYiIVxXLwfVE+ToRIjSbu0pW3mBBOvdHo5z4PhfYAE1Ujqy+1W0BiVTx5upxqLq0oHnm
	47e5QTC1QnveiNroiw9lEIpczGHPJ24VwARIILgkuxR/jVIbX76KZpOorzjf/ysQu/83q/9qMh3
	F5LibOqplaEcwoyE5RTfEMEBhXTREDIHLO+9l/RVCbH3KwIw0bqucVq7sIcvHlk9/raI/d0nFfU
	85dzB4Ui91JtPJNgUK5dPM/+okMU5dGzIp+5nrKm19FVKLZ7maa2Vos4ymLkLaLTjVI8hYgnaxI
	OowiKL06e+mSwgxVUWmsmqG8//7ArR5qiDSOcn1QTAYsELGbLDRhUl83xKaqak9gC4qhUdQ=
X-Received: by 2002:a05:7301:3f18:b0:38a:cad0:620 with SMTP id 5a478bee46e88-38b18358b21mr611172eec.17.1797902292621;
        Mon, 21 Dec 2026 17:18:12 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.232.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm21270268eec.4.2026.12.21.17.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:18:12 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: "Daniel W. S. Almeida" <dwlsalmeida@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [PATCH 2/2] media: vidtv: compare the satellite frequency shift in Hz
Date: Tue, 22 Dec 2026 01:17:54 +0000
Message-ID: <20261222011754.48503-3-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222011754.48503-1-prpatra1782@gmail.com>
References: <20261222011754.48503-1-prpatra1782@gmail.com>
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

For DVB-S and DVB-S2, the DVB API gives frequencies in kHz, and vidtv
also keeps its valid satellite frequencies in kHz after the LNBf
downconversion. vidtv_tuner_check_frequency_shift() then compares that
kHz difference directly against max_frequency_shift_hz, so on satellite
the allowed shift is 1000 times larger than requested.

Convert the satellite difference to Hz before the comparison. Also fix
the bridge comment that says the converted frequencies are in Hz.

Tested in virtme-ng with dvb_vidtv_bridge.max_frequency_shift_hz=100000
on top of the previous patch, tuning DVB-S around the default
1612000 kHz. Before, it still locked 101 MHz away. After, it locks at
a 99 kHz offset but not at 101 kHz.

Fixes: 24fb190e92e0 ("media: vidtv: implement a tuner driver")
Signed-off-by: Prapti Patra <prpatra1782@gmail.com>
---
 drivers/media/test-drivers/vidtv/vidtv_bridge.c | 4 ++--
 drivers/media/test-drivers/vidtv/vidtv_tuner.c  | 6 +++++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/media/test-drivers/vidtv/vidtv_bridge.c b/drivers/media/test-drivers/vidtv/vidtv_bridge.c
index 4c98dfbd406f..cd2aca8b4789 100644
--- a/drivers/media/test-drivers/vidtv/vidtv_bridge.c
+++ b/drivers/media/test-drivers/vidtv/vidtv_bridge.c
@@ -457,8 +457,8 @@ static int vidtv_bridge_probe_tuner(struct vidtv_dvb *dvb, u32 n)
 	       sizeof(vidtv_valid_dvb_c_freqs));
 
 	/*
-	 * Convert Satellite frequencies from Ku-band in kHZ into S-band
-	 * frequencies in Hz.
+	 * Convert Satellite frequencies from Ku-band in kHz into S-band
+	 * frequencies, also in kHz, as the DVB API uses for satellite.
 	 */
 	for (i = 0; i < ARRAY_SIZE(vidtv_valid_dvb_s_freqs); i++) {
 		freq = vidtv_valid_dvb_s_freqs[i];
diff --git a/drivers/media/test-drivers/vidtv/vidtv_tuner.c b/drivers/media/test-drivers/vidtv/vidtv_tuner.c
index 8e760e14c934..8f3d4cf08f5d 100644
--- a/drivers/media/test-drivers/vidtv/vidtv_tuner.c
+++ b/drivers/media/test-drivers/vidtv/vidtv_tuner.c
@@ -18,6 +18,7 @@
 #include <linux/ratelimit.h>
 #include <linux/slab.h>
 #include <linux/types.h>
+#include <linux/units.h>
 
 #include <media/dvb_frontend.h>
 
@@ -129,6 +130,7 @@ static int vidtv_tuner_check_frequency_shift(struct dvb_frontend *fe)
 	struct vidtv_tuner_config config  = tuner_dev->config;
 	u32 *valid_freqs = NULL;
 	u32 array_sz = 0;
+	u32 hz_per_unit = 1;
 	u32 i;
 	u64 shift;
 
@@ -142,6 +144,8 @@ static int vidtv_tuner_check_frequency_shift(struct dvb_frontend *fe)
 	case SYS_DVBS2:
 		valid_freqs = config.vidtv_valid_dvb_s_freqs;
 		array_sz    = ARRAY_SIZE(config.vidtv_valid_dvb_s_freqs);
+		/* satellite frequencies are in kHz */
+		hz_per_unit = HZ_PER_KHZ;
 		break;
 	case SYS_DVBC_ANNEX_A:
 		valid_freqs = config.vidtv_valid_dvb_c_freqs;
@@ -160,7 +164,7 @@ static int vidtv_tuner_check_frequency_shift(struct dvb_frontend *fe)
 	for (i = 0; i < array_sz; i++) {
 		if (!valid_freqs[i])
 			break;
-		shift = abs(c->frequency - valid_freqs[i]);
+		shift = (u64)abs(c->frequency - valid_freqs[i]) * hz_per_unit;
 
 		if (!shift)
 			return 0;
-- 
2.43.0

