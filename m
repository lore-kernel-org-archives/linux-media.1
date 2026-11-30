Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040760;
	b=F718Zc4oHm9QQOi9kit/TVeUKvZqJ0IwujkLHGor5mFwbqLttC+bfjVcHU00H7uUA2fR
	 yEZduurVnJJA7x4MPl10g2atmc7luJoAlhm1Xgxon7XLuUzz2h7/vaRTl/jPykhIAk8VD
	 CGc4LFGJyfaCgq9pnb5tuaoBsKfMj+YxuiMqsVt/eSwgbnlKaqi9EnlWGi4Kxpv1ieqOk
	 2d1EKqFPMoTtUjhlRGwjyuwg9luuuOhdb43u+jHaHwon8shAcJ9J8UeQZvaN13RzDGXGv
	 7uabfVIs+Qyv8xKL4vmgox4IhHGq+6qAfy6R5Dx//ltwa4Iq4o/58t0LsHlbQ1qy4tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c/kRv45uTNa8uNfHISKJjhXXR7wEGW9XupxyStcCAfo=;
	b=hnioah7oRHgxL8D9dxbAhlnOWuAq4/TNRWrDedML/5Mku6nZSuM02qkBdSvTTJjsC5Ru
	 F3cYxS3pjCJVrUQL5loQGQW4EFeINmr8DY04CbDGQhL9dV8EExOdPzc7U5PIs23T7uNGn
	 yGd9d0HJxjSeWz1XGHxpuGfrnDi+jtY25W6N4bSIF/UrdX5N6UhZhI6ceEJHsGFjbDxNc
	 lsZUp/NtNwfk7aNu6pCZA8BkA1vJ6jcrtoUVg0MnHhmY9lJ9LORY8QHlamGzRYV3jStWV
	 XgtykmmdjZ9MZgnsdz8ACJ0+38rCEu7DiZtBggSaemyihvhnhxU2DpqoWLgTIDDwcLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MHeQnpMc;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67638606A320
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 12:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67638606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MHeQnpMc
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386cf1041cdso9262089eec.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 04:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040759; x=1796645559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c/kRv45uTNa8uNfHISKJjhXXR7wEGW9XupxyStcCAfo=;
        b=MHeQnpMcmOuJkssZcvwiekjJ1CKmrAzHeBQwAXzSupqU6ALy+CSuIx6iLzks16R/dS
         5yamVmHFL9PVtOdXUMzh2iq1rB/rj8wG/BrftrddZVipqT48dC5iN8JilroUVx5pArSy
         3TKjveA4ydf4li9FmtjTSYFiE6AgePkGql+jMr2lZ+xo7KB4laDtZtqcJ5dsABK6wFbp
         4NQX9G6uH+OZifP+aNVHVRdQbhso0IHAtFlCo+t/1dq74DzdFixM39rLuHgXrc8z985G
         oIa1SYBcqm85iIKmLTDsIigCYSy13mgXW7McQ9DuioIxQEES9w3z4AymX8na44R9eKoR
         2BiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040759; x=1796645559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/kRv45uTNa8uNfHISKJjhXXR7wEGW9XupxyStcCAfo=;
        b=O/75LZGXTPTiSnaGEUlUVTIfLOjVdRoCMAvhG2LlX0Qr2ARpSb2X6FZBcBFxQ5TsM7
         v3qDHQ6UCFBBtjHHZjX2xiGHyBph2Jv0bwg1kJ/u/i9ozb/rsQIWrEoL7SOz1t5gXrUe
         Ot+Z+PzWku7sVyt5EtTtiLCI2D4WhHO5txcK+ratEwIvG0e8EJKP0ge0rJyj83N7y3Ki
         6SvZ4IcCrQSKdBSevjwDbGy92eJ7qqhsK0lxvJ38+L2vJ5no+hX1ghqp+ke9VQkmp2Oa
         aA+pUng61fXZQpw8v5qMcW8up239BlOEimylnDV8R+wZaNx8jFpu8cYsaqqkb8sVzTV5
         dw5A==
X-Forwarded-Encrypted: i=1; AL+hErGu70gCeYEmvkNOK2gYtuUvALDaIPFKc1DEOj5HuycddnfMCti3ssqJwhLtycsH6p7jEXvL1eny1UX+XQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Fhiiz+x8PRG9WMAjz5eXyx9B6aDBVRtP1OSGBFoZA0wnUtFPt
	UWYMgtKYxQlNQDRnhFkvCUnz/0u5mC5liSHpHhr1vw95mVIC81IZeBVoj6Y10g==
X-Gm-Gg: AZFdTZd/u7C+wpeYQK9vKTqHgkln9Ifz8BpOZCHkGgJlSb6DkPArATCXV5G3TjztEDI
	MDU98BFP5lEi3j77MJadZCOjzIXfqogBvEBxkO2/qGNn1Jln+mAvBj3if5gH+vdM57VwGaVo9bI
	HVdAojQ0fbveRslUFfPaPzCj+vVHRZR6fYxK/HuIb+7Q1pFE81A45gquOfQlHQ/PCdJVnleDbD+
	pmGFGso8qYRSRRFTBV1QDN4dqr9w4RgxuVoZZrZ+XKHRWAsMrxqMxbwcGAWEtaFkhKCraTCtryj
	aQMDsvcEgKCTtt0LLJrMmqckRysjMgsWm8yaaZbzydKnJNLxT3Zb7xad0FqmdMwwfmN5+uMWKDU
	KY7Tdf4aW7oyuUesdj8XPWEg6HYCPid6e4vehfdUE0vzbJtehT/B3/00koFdmYCgm6q2nkEp8yH
	1NI0JmAGhTLfU/9zB93xJ6ugYaYq6TP6Auu7qvkBo5KrJFHgKiMdXryCHpyXVw7E2CIrtFXhhBV
	T98gqOLwkzfKcjA4tUg6nU1dw6MkEnyCgxrxuottaqyujoH4rYoALE/F/KiBRZ6UkL9aJU9S8nr
	8acageK7IdnHrcf3MF/uuDloTROPwZcbasvMk1GuASMLJTViETdM5w==
X-Received: by 2002:a05:7300:ce11:b0:361:167c:2364 with SMTP id 5a478bee46e88-3856f148c9emr34822207eec.8.1796040759382;
        Mon, 30 Nov 2026 04:12:39 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm66809154eec.18.2026.11.30.04.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:12:38 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH 0/3] media: dvb-frontends: fix three out-of-bounds table reads
Date: Mon, 30 Nov 2026 20:12:31 +0800
Message-Id: <20261130121234.2450489-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In three demodulator drivers a value from the device registers can
index a table out of bounds. The patches are independent.

I left dib7000p_get_adc_power() alone. It does the same calculation as
dib8000_get_adc_power(), but nothing reaches it, because
dib0090_gain_control() runs only for DiB8096 boards. I can send a patch
to remove it if you prefer.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on next-20261116.

I used an LLM to help write the harness and these patches.

Maoyi Xie (3):
  media: dib8000: clamp the LUT index in dib8000_get_adc_power()
  media: ds3000: cap the DVB-S2 SNR quotient before truncating it
  media: mb86a20s: size the interleaving table for the 3-bit index

 drivers/media/dvb-frontends/dib8000.c  | 2 ++
 drivers/media/dvb-frontends/ds3000.c   | 8 ++------
 drivers/media/dvb-frontends/mb86a20s.c | 2 +-
 3 files changed, 5 insertions(+), 7 deletions(-)

-- 
2.34.1

