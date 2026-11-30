Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040762;
	b=dEzURSyz1FRGLfBtNq340DGm5wqy98v/wRaNUz//beOgj6pBd/pP1P2A6HMdX80/7agT
	 lT8Ie+JDYVda0w16ZKJT0IsdI6EwNn4lngdlGz9EFUYOIspaxEcL0Na/EGWfFA1secr6w
	 HA7ra5e0VPV+e19WJCcWCBco0qxtw2e5xCjfRAM70DhgCxmyHPjg/bmHoTrmYdnVpntnl
	 32D9wfLBAmgoK9TTYga0k2TP8oEHnYfbWTRgKrwycZVaV0p/G3HfQaFhsuetCvZPUIheI
	 qCAjK707kDsmbESqEO7wKRUa0Z0wkQEOqAftGJVQH1Awxv8T77h31rwjb/fuLHpQ7Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/md3AZ9I3EZpKiDklZL5D5va60vIKV48o2Z0dA+kWco=;
	b=HkjVhlu/nqmvfnu8soH6nvl8HfqiRZQEcXAtkvhPIu0+LVg+tWMN4QmRzSPpuARVisB/
	 AFhXGIlStWPSPzKgmsGt+RnxSyY+hC6inZWyZbAODoKspRaCpBWyjMsYbwmxtnvnBwvBP
	 bTM9P4EMNy7nhslURbqAK4pWwNnIJZboEpY93zzzrPzCb2UyAm6prVx3g+f9QaisQRpbb
	 BJiPbCUta7zCqioLuXrxhe8kFUsOLvRlazLeI++j7+Osu+3iNv2BBCljQMLPJhddbKDfB
	 RpA35bHLWg1zA+EZqp25gsz4C76tMKMhT51LZ+x+K05mOsXMjF+qnaTbpk/6i+q0ldQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLvW6MOZ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D20E606A320
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 12:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D20E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLvW6MOZ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so15356902eec.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 04:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040761; x=1796645561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/md3AZ9I3EZpKiDklZL5D5va60vIKV48o2Z0dA+kWco=;
        b=PLvW6MOZoS9Fz7xf1qEP+IQEHBBd4WPzEHP7FJNEbmpIsc148QZBoJhG7r2jFbge3e
         NC6Bw+rPLCzeTzZYT2KcCcsC/O8vuqL0noPkbwzTs7z2IW3gb43wlal9uXn7fnJZ8QdH
         xBe6taKXeSx8Nz9B3FbwDCFS8GIk/TdlF5MPAHG22aDYWYw42SSxTFNaeHyS46M+KHeo
         yZXQRdy9TSLdQ+wjA+K2ct+QSIUnYZFz/jcOt4UaI4Q89RD6OhKiGcXcCqFKX7c3nviH
         F4p3bZqk1DXCFS9rEJZVI9IX3gzkcJ66X7KW2Q48nXZF5w75oQL31u4EWDqwi8cZTbSZ
         6kcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040761; x=1796645561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/md3AZ9I3EZpKiDklZL5D5va60vIKV48o2Z0dA+kWco=;
        b=h2J9MOhdKSgXVPXZNcZN8qIJybH/e4p3XW/7WD5eJ0hfe9X7DDfoYh4kUGStUzi7SI
         4NUMwX/4fkIc72ZmVaqyZALONz6sNFDBSzebooLS634deh/+QbyxLiIOam0SCN9pwjEx
         r6S4D36HcN7ZiVNhg9PsfJTFe9z5RmUTAkAJvlGxYIiPlOJ33lQlsUkLDUqPUmw2ItqM
         oo/d3bjwQLBAgU9BEFwfMKDkJvisLi0mrYJcDVs3YAx7VtYv9dKlJQIcyxCi7vlnR0KB
         9yKLmoCYSf5blkIu91iXktgDSkvP3EiDy3tBgxxsS6PeL76bwKj7IHvkmmCUlLS8Tqeh
         BCkA==
X-Forwarded-Encrypted: i=1; AL+hErGmlNHTJWx4q1UNSS+zLAa/M7y7kk2FP05zkoETgZxGywKT9nUgk7Pm6dh+69l0mZxEAcQr2HGT0D7jxQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+hc0p+mIUJV0mGTr53Leyr8HdVZa7amPOW3HvN47SrEqss5S39
	64nJlmGhNrYrJzZdRmQ4ylVfkiUQ3UN4Kje1E/EO+NEMqh4XTUKIVYdp
X-Gm-Gg: AZFdTZfEdj9aOfK3O24XK/x3wbHFj/D0TLmSCuCwqAndpAepgv22XThAGm46XwRI6vP
	h3+mQZOleshrbR7DyduKYgGh9ZzU/aubBdJTUNjPpfJ2IL54yagchJGwumv33uTPEKJnnOK0cAt
	EjxEApAVRl/1REaNyk6ZKHEWRIOmhyhW9IgWK5PAefMPAmFIrJmHm4Zf6edTBWc/4HTKSYIkuR3
	pRs4v4LB5PXJXy2yZ8raazDEIYVfGMjyIQT4ACsH6EqPb9i6/CGgJIFveP1aKzZXZ4LjVljnn2A
	dnShZU7sK3NbJ7zc9ljFOydNTwL2RZWg4HIx7SEniwGb5q1xKfEdHbXG4S9RxypzTUSnRPS2VV0
	E3XMCqlJv4UuuadoUMBByWQeIjHXiiPIlDDmkTXYbvOInTtYYXb8f3N1O0O7/PA6Wo9IhFH95ZN
	Yb1xa3XlFdz4JpQfBlYuY9Ry+fA1M4Mti8y1IwYo9uCvVTVG/vUgEvNxr/NT1k3I04U+fxaD3AO
	PvPCSf1z0oDeqcIiyC0p0g0FSydm9DkZ7vXwNNBtyfI8PRn4T4WeOpsAW8aPPIMQerdWcdJR9DD
	/RvSbwAg9sn6x6VzyAPR4OQzXX7bYRjijKtsRLU1CY3yk5CFYTlLOw==
X-Received: by 2002:a05:693c:8957:10b0:386:b089:3520 with SMTP id 5a478bee46e88-386b0893ad4mr24142237eec.19.1796040761323;
        Mon, 30 Nov 2026 04:12:41 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm66809154eec.18.2026.11.30.04.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:12:40 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH 1/3] media: dib8000: clamp the LUT index in dib8000_get_adc_power()
Date: Mon, 30 Nov 2026 20:12:32 +0800
Message-Id: <20261130121234.2450489-2-maoyixie.tju@gmail.com>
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

dib8000_get_adc_power() turns the ADC power in registers 384 and 385
into an index into lut_1000ln_mant[], which has 11 entries. A reading
of 0, or a reading above INT_MAX / 1000, gives an index past the table.
A failed I2C read can give such a reading, because
__dib8000_read_word() then returns the old content of its buffer.

Clamp the index to the last entry.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 03245a5ee69a ("V4L/DVB (13583): DiB8090: Add the DiB0090 tuner driver and STK8096GP-board")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/media/dvb-frontends/dib8000.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/dvb-frontends/dib8000.c b/drivers/media/dvb-frontends/dib8000.c
index d291113291e0..1683e0eb12d1 100644
--- a/drivers/media/dvb-frontends/dib8000.c
+++ b/drivers/media/dvb-frontends/dib8000.c
@@ -1932,6 +1932,8 @@ static s32 dib8000_get_adc_power(struct dvb_frontend *fe, u8 mode)
 			exp++;
 		mant = (val * 1000 / (1<<exp));
 		ix = (u8)((mant-1000)/100); /* index of the LUT */
+		if (ix >= ARRAY_SIZE(lut_1000ln_mant))
+			ix = ARRAY_SIZE(lut_1000ln_mant) - 1;
 		val = (lut_1000ln_mant[ix] + 693*(exp-20) - 6908);
 		val = (val*256)/1000;
 	}
-- 
2.34.1

