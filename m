Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659154;
	b=ja1FCeHONgujVR0r11JsdlnHR/RX7vm1He8SV876CuCTMgUAZX5PXMH18wTbLPnx2N5O
	 lyS/7G/fd5xcQxxuEjRyc/l8kwPiP0ZD7D1HKHA3D54NzD5pKfATWgSrRTU3qP6Y+++/p
	 SuzCeF6vL442yHQ6fJ6ceLpDD+xHhQPt81SySnCTxDB7dsrneo3QHUIrUceqNGII9oRLi
	 lMtXz8bj6ygmCtnwmwp5xm7tBWqZDp/K3VDOkPX1PuwH0k9RymoTZ3tNI10CJxwHcu4x0
	 D5ZNimYJ6zRvrLqPoLcOai8uqUr+nv06C2+Ien5sB9tV7nqhkYmtTMFS72sOj22CCGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zOuUR9SlKKCu001r3FHorZUWJisRBqMHbdFWjbd/QTU=;
	b=AqvBKPOT5XrdyRoknuEVOwdz7RDP/P9aH2lQveuP5mbJnqUsw2Jo5SrimVwxWFQIdOfN
	 JfQHlAlNNqJfIoFqou5K9rjhn3JdXP1Fov/ALy5BQEyGaL9gSFQ1tSptI6KxEjoKT0Fbz
	 aey5ARtGsA9R+TUe5aO0fYDnL+2Tdf76xuyhFIMrKU9VWVHspl6piLwZYIZFnrVK7em7V
	 k8sVuuvPI2yEbvWyiKaQnDuFFq8NQxcMqZywiwFq8F7mbwd3cRVabwCc7Rt5t5hKZRlhW
	 PI7UKPgMMKMeG7p+N1/OxPkvjknJ8Qu95Ets4H4cDxRm1W4mtCDLhNGiGyqviTd1SIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfPpCOcW;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACB9606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 19:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CACB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfPpCOcW
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f59c999af7so51798705ad.2
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659153; x=1799263953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zOuUR9SlKKCu001r3FHorZUWJisRBqMHbdFWjbd/QTU=;
        b=gfPpCOcW4MONbrsFnXFFXHkXjKHLfb6n4cZylYWGN1EU5SaVkXQbBiEyNL1CAS/6Jk
         GNrt7gP8kZnkmBkSAQkeb2WB2Q+johe8PTlORMbvgy5v4POMbkFXs6CHE4f90Qy/i+QO
         +TGnMYaNQiLeeNegASHsjnknOlVodflZA8wr3jLARdEs45iZnpkppR9/d4FcpnEVHicu
         2ZCLx1AGkVErBtxSsESqrlK2tbuTx7a5Gbas4j/EyVWso7t2kCK9mBPH4Ftx0Clpe9xH
         IMx2HvuGXv0JPsCGsjxKw9P0gxuaZWeKoyfSv0ULkkNILeNWE1rYBrHJXqXO0XRnMiZ2
         rHog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659153; x=1799263953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zOuUR9SlKKCu001r3FHorZUWJisRBqMHbdFWjbd/QTU=;
        b=UyHbMMkR5c+cgyF90HJO67npVEHO6zg2jlo8rw5BPuBjKot7aPKppDIupF0uCuN0fJ
         nYaPW8Emf7SwHOuJAdmiuKQJDGTey+pP0oobyKzudsOQtoqj1hrqDCEe5kAU2qmGB/aS
         5bqCee7xSUM2P8qHqUGE83mwpCoEaUsFYzBRbvXwOpXR/4nHACc584WZOuBdCoicV+Ch
         +eLuNXmwheKPxDE02ExrH2FrFSR7r7JLB0n8ceUqIK6skUE6ZBGnEv70/qEDxE52I4CD
         hY1y9oOUiF2wwI8qFKW+nvzJD2SwSaX5moCfPIuZ+Kuurd7N3VVherrtBguV8oazyat7
         pMmQ==
X-Gm-Message-State: AB4q+uHTfgNkAsf54XjCA4GtrRy0jWYiIWnWwwOTy2PU5LV8pjaIOCGF
	u8N3N1LlU+Wjp4SpXfNbaHp97xU1vQ97rnX6eTDXWdYx0g7az2gBREb7hv8BCMex
X-Gm-Gg: AZFdTZcb4Rf2hU6TW5zLbYi67agbwEjghmce3q4NVrO8X9qLJ0jCjXpWPmcVnPEVEgF
	phFd2pwVtmcyy+6fX1cCYTokT9rTPzijXVIVzeVVM6MTWNeSC7DPjWLMsgWGFwIA51lKhGIG18A
	cUfbStxyZMzs7evGc6LUhf+GPHyF5hcrEedD9YVVgToIMluLl2cF7gVHmJzdCuQqIMvTqPuNdYh
	0A+0EqB9INM3C2NDSczQPQr/YCkU3gjMJ7jpJ40SRXjxeVX4AaVKTgGsW3VrEh80bPMRx1/eU3u
	r4ay9oz08sl0gehDc5w+Y1h/otgCx/gKFw47sM0qawN3YwYznBKuNtVtecA9MJT3NuSVg+esBPQ
	6DbZNkgUnGgxeQBtzijQP5WgE04OB4UK1uKd0ML6tgZ9jEeDopPCMqDciA3avWLzF3cJUf+m2xy
	1uJNc+zk7Cn8ghXaxnqYm536kWO0OMOyJQiA20324W0Htqpd7hepu7NuiVqQB09/z11A4xvb/Xo
	+EEKGnKruOMFoY+eznZOXLYW5Wf8jNZjujaB1duJ+k2K3fdAR4KeT145awQDxwlKiuI4s+e4IEo
	N8mNEUTLkBWHj4SGPN231A4PpZW9GCujsXWblbCyx+j9ujKJV4SIqDPW/ws=
X-Received: by 2002:a17:903:4b24:b0:2f8:2a9f:c28a with SMTP id d9443c01a7336-2f82a9fd624mr70731055ad.43.1798659152880;
        Wed, 30 Dec 2026 11:32:32 -0800 (PST)
Received: from Arvin-PC.lan ([2001:56a:7f05:d500:970f:9522:a715:8755])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm221637325ad.39.2026.12.30.11.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:32:32 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/4] media: cx25840: Improve CX23888 analog capture
Date: Wed, 30 Dec 2026 13:32:17 -0600
Message-ID: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Attempting to record old game consoles and digitize my old Video8 tapes
with my Hauppauge WinTV-HVR-1255 (model 22111) got me digging into the
driver after observing how much softer S-Video looked under Linux than
under Windows.

Using a set of test patterns generated on a game console, I found four
issues with the CX23888:

  1. Changing saturation and returning it to its default value
     reduces color gain.
  2. Fine horizontal lines lose detail near the bottom of NTSC-M
     frames.
  3. Vertical edges appear soft even at the native capture width.
  4. Color transitions appear about one sample ahead of brightness
     transitions on both S-Video and composite.

This series addresses each issue separately.

I tested NTSC-M and PAL-B on both inputs, including reduced capture
sizes and switching between standards. With the patches applied,
all 448 individually numbered rows of the NTSC-M test pattern were
captured in order at 720x480.

I tested on Linux 7.3.11 using my separately submitted cx23885
patch [1] to enable the composite input on model 22111.

As noted in [1], v4l2-compliance stopped at the TV input before
it could check S-Video or composite. The stock cx23885 driver
lists a TV input but reports no tuner. My final test kernel
included local cx23885 fixes for this issue, which I plan to
submit separately.

Neither change is required to apply this decoder series.

I'd particularly welcome feedback on patch 4. It also affects boards
that feed baseband TV to the decoder without using DIF. The HVR-1255
uses DIF for its tuner, so I couldn't test that route.

I ran the hardware tests. I used ChatGPT and Codex extensively, e.g.,
to compare captures, Linux register dumps and Linux I2C write traces
and to help write the patches, tests and messages.

[1] https://lore.kernel.org/linux-media/20261227051630.8301-1-arvin.sonuhi@gmail.com/

 drivers/media/i2c/cx25840/cx25840-core.c | 44 ++++++++++++++++++++++++++------
 drivers/media/i2c/cx25840/cx25840-core.h |  2 ++
 2 files changed, 38 insertions(+), 8 deletions(-)

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
