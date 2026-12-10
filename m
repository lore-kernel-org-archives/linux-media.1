Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868215;
	b=PV2jZ6NcVyB9iOK94QNpka1zEgjXp+CbI63at90xIX47PCh8r7vUumMYxV+LE7v9Z+iG
	 U6A3uITNaGAi5mvIcnM3sGL3nUXHv0RFgsf1BvniFSlExguNMcb2EGfTwH8yi8GmcE4cV
	 J0IC1/RO6U0M6kkXGc7UkDmUj/+BsSYP75VM2ELPYLB62/QCJSJNNbW6+RV/IoUp6690p
	 OToF/95MfGs4Up6Y8suvkq4N7ciZxbK1uDW38RQfMFbuj2QdKve6B9v9Ia9LAxXYTpX9m
	 OhCgWF2WMWc1+BPR3qZ/b65Q4GFNN4bOuih/wxdRV5ojB99Sh3Z+vEsUx6K5z+Mq6vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c0PULke8G+qAoNOJ1o2JFPB4OqMYS4s4/viU1j4+v7Y=;
	b=CUoEhng8mpmsfMtImJ/W47RVLcznNu3Xr3eJmMm7E+a/x0y3PEGR/ytvPCdVheqSgwqY
	 60KyLrgqXxttgga+wSfO37j6U9xvuFJL8SUysMJazaCNVQOhK7ZYSUOg5oDCCNOGq0ueG
	 J2xddtrgR52+jK0ri0GEFeHG56o+Ga0w5qk0D1PHZzomaPurGUuiB26zCZ9oHgxhWpEAt
	 mUH4gxiidRRK4hdERPJzZRm3PZ4B6S+CIyHufsjPZoo+KrDIJ2ucxNgToSJNGy1RIhAvZ
	 k3lgRzt80H8WxCiVOdkbzOsANKEU/IMcYFXnj6sUkZx723P9hEo1OCNRCZYAU3pwwdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wl+drlj7;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6907E606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 02:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6907E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wl+drlj7
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso41607a91.2
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 18:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796868215; x=1797473015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c0PULke8G+qAoNOJ1o2JFPB4OqMYS4s4/viU1j4+v7Y=;
        b=Wl+drlj7n8linSgNgr3dXNWHxBeGs6glz5DVfzHJ/YrzFlOwSfEzgXygdSJxF1V9DP
         ezMpLoGCdUPCuXmgK5iYQkjl+N8ahB31JWfePf7aJbzFEj9cEUEs55dJWv/4NBx74QGj
         RF9Nj9zAsyHnmrmLRZBdC4TN4/Na6xlAXefhEb2oLK281eScN7M0NXa7twQJCfDRoERS
         it3bxHIhEoKbN4lqZARVJ9SIWOwIpYGQKvrVbfdEWQWv0b0MKkopQ1akZH4Vi/TvZCT1
         WNp9JKvM5PqiRZylqmdo7xh/HaZomTmdnrLMZLAR/1VyhbK9fQwv+lvLIu+xcNTjxNiI
         mHXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868215; x=1797473015;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c0PULke8G+qAoNOJ1o2JFPB4OqMYS4s4/viU1j4+v7Y=;
        b=oJNRsRMa4yFcE1vD3ChhLlqsgQkMDsLZln3nbFOQVUM0RL/Ouzt+BpUYTHdlIjfYCP
         4P6I4yT+yKwz7M+/zQFJmgaacXb1l4SuAhaHSc/QxMH5t19wIgiOdM00Kl95zYn1btyA
         14Aqy1e+ULiSBInRbXf7/JYO1M2Ac+4/z2oezfebO5WsoFj5J9aPN3HQtMGxrIBikeQE
         /3ROInaSPC4AL/fxpBi1k2m3JetZpwB9o0ImablZfgE3dMP5dZYzt1J5daQxPtgOjA59
         bAjllm/B3DLNtRZpx/HGcglI3Sq2uXLd0p0TwNReZZYmrUO0m3FW7mqSBxxHCLuRTHG/
         Ow0A==
X-Gm-Message-State: AB4q+uF+IweTCg3XsHHturNBUOoYexIIHHJve+JyBFM2ZyE7aWESIE0j
	r9klN7tWLrOIWETOjjPAW6B8pMmMUQLwKRTFtRMNqJdbHW5BA0C8HSzgZUGWFCUjyammBOgd
X-Gm-Gg: AZFdTZdCi2MF9WLWcfVB4nAo+jVBUmcG94tKEa7qVpkSny2EwkxHktJQNuF6ILAtQU9
	iCD0Z1OHYSGhFGFIpnvYGL2l6ukM9kUzXudaCMOPCfxCmuVPyvRL9t91ZjS3k21kztEO4CCrh8a
	Ub50mN4XNEOIjSUOT9j+TEHnjA/A782bQQqTBI7BFBrms7J43mvD36jmHhMSWCqcV0ISyZvGNwN
	T+ii8GtCVY2742YKhreHZwHAr1com2ON6abphOZq3MHjjJunbQNk8jEAUNdJFb7fsAc2YQT7BfP
	QNa+TfglGb4mne8GvrXEktiDy+n/6m7QP9TdIG0APXKWl3rNhMn5lFL+hzTHvCQlMcX0I2Ozcqf
	8yKwPDtSEszxL2ck17O/GqCiZzmev1RuASt4W+sDOpyGSpE8RR1OU8J5E5ntxfDYSKqIKoxyfTl
	xVEmS9hCeIz3xLAMa2asTMl5QDzgyKstVDWK0ZiLdjzWt176Jx4NLFgNORhw0VPZRblG9JKpqdu
	PpPGN3IK4yQ1uNom6dMyhdegZOD3c9fCiFikor2VQRVTiYz3tKnNjAHoUBBfW4Y2aCv
X-Received: by 2002:a17:90b:5185:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b86f38bb3emr4732779a91.2.1796868214718;
        Wed, 09 Dec 2026 18:03:34 -0800 (PST)
Received: from debian.ryo.com ([2400:4050:9bc2:9200:8183:fc44:eda5:a92f])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f7455d8sm546912a91.1.2026.12.09.18.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:03:34 -0800 (PST)
Message-ID: <6b1a0876.65776ffc.e1524.ecf3@mx.google.com>
Date: Wed, 09 Dec 2026 18:03:34 -0800 (PST)
From: Ryo Akita <ryo0221outlook@gmail.com>
To: aospan@amazon.com
Cc: linux-media@vger.kernel.org
Subject: [PATCH v3] media: helene: fix ISDB-S LPF cutoff value
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

The ISDB-S branch of helene_set_params_s() sets the baseband LPF
cutoff register (0x0F) to 0x22, next to a comment saying "22MHz".

The register takes the cutoff frequency in MHz as a plain integer:
the DVB-S/S2 branch of the same function computes it arithmetically
from the symbol rate and clamps the result to the valid range of
5 to 36. 0x22 is 34 in decimal, so ISDB-S has been tuned with a
34 MHz cutoff instead of the intended 22 MHz ever since the driver
was introduced.

Use 22, matching the comment and the value used by other CXD2858ER
implementations.

Fixes: 2dc1ed4edbac1d08e5bb73ae4a00a592011bde64 ("[media] Add support Sony HELENE Sat/Ter Tuner")
Cc: stable@vger.kernel.org
Signed-off-by: Ryo Akita <ryo0221outlook@gmail.com>
---
v3: Resend with git send-email over SMTP. v1 and v2 were sent
through the Gmail API/web path, which line-wraps plain text at
78 columns; the "diff --git" header was split in transit and the
patch was unapplicable (reported by the Media CI robot). No
change to the patch itself.
 drivers/media/dvb-frontends/helene.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/dvb-frontends/helene.c b/drivers/media/dvb-frontends/helene.c
index 6aa04ba..821d954 100644
--- a/drivers/media/dvb-frontends/helene.c
+++ b/drivers/media/dvb-frontends/helene.c
@@ -598,7 +598,7 @@ static int helene_set_params_s(struct dvb_frontend *fe)
 	/* Setting for LPF cutoff frequency (0x0F) */
 	switch (tv_system) {
 	case SONY_HELENE_STV_ISDBS:
-		data[11] = 0x22; /* 22MHz */
+		data[11] = 22; /* 22MHz */
 		break;
 	case SONY_HELENE_STV_DVBS:
 		if (symbol_rate <= 4000)
-- 
2.43.0


