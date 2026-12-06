Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796586006;
	b=wYL7hMNlGd9Vunb5O0TL8iBdDVKitRfVKIcN33lkoRQnNNyS77heb0tRJ+4bRZXVjLRA
	 wE+4nlTpE+qJYrxzbsZxk1LYUn+P37YHpkkyNdPnIxoRt5SP+dd9+3KwvFm/NVcFlm+zT
	 Pgk6LFriUncbiqbOw+lMIjv1BCLoCDv7S5j6HHbW9vHzQhgJ0InKUBXNvMywsqXjzqO4h
	 5LmDnCfv5/myfYkfUY6EVlOyNN0kwV5iGzp5PI9X/oaLTLu3uw1UB2M7Kbz4Dtl/U83Ae
	 7vkd8Yt74vGWSx/XCXreXzSifld/dtmlaALbtraBgMxWkE3t2O/OL/hnhJCkuTTHVNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586006;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qSQROnfrIT1Yxwpp9ISU/a16f2oxcmYG20/pXZZRImc=;
	b=x7jhFqYCn/Z2xKZoHHtkk7WiED7i2DPViTzlxDIRGm8CjKPd+TE4nBgq7Z7mZeRtDqPZ
	 lrEoa2uEIlj4UAsIN91tTlS8d5HCKlbkhtAZEImH4MDcs5dawTzTus1NxCIE1tVgh0msC
	 wzGLzKmNyx1jrfrCuhKZQjuqu/5uYvLtMvapjX+MBEU8PdoixcZSx4byBT13rdrAX5CFC
	 i2K9SAE0g9/9JeQGX7+W6YZKq3YTI70nqjbEhETheHrMDV0wp4WOtCMuAD0/yyPthk66l
	 SXcUZDm8hoiw/CuWEf2sf52lsO38hLl9MqwaJaiC+enza2cwtX4CxWpuXTq0AyqG68Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agproeRl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8748A606A31F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 19:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agproeRl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796586006;
	b=DCe//FHGy8vHDdlX61bcJoQ9RTy/xGZMrNIPes/kZJKzjrhQA22uUQcyM66l5X4G0CgW
	 EX6ADdw7Qe2cgBXXezgMreUq01GeLuYI3KBzPFLdy+3cIdA1nXDw1PyRFOt9+3HxeUCvY
	 ttAEVMPJJtqrvxG6h5ytquFn5S83UWfujYSpOdYRWHj25Z/co5ZxYtoybOv4g9LLAL8dF
	 wSjeUs4mvgCFU6biAkHf46WIg53G5xMYKv6p3JqiyeDaddTaJXtLq1BnyVT28tBoPGK/p
	 9AOvpFgCUVqJmV23tOKWOsntDy2n8Veg0JX3ctczcmbQsw1oBpzw87drtqmJIaumEMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796586006;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qSQROnfrIT1Yxwpp9ISU/a16f2oxcmYG20/pXZZRImc=;
	b=ox04WtHC/DwwgYhujhJDcbo/FdmJ6lyWrQhZtKjHBG4KXUanPjsV0Z3Fl7hkJHFtcOEU
	 bbXUoOGTMSZCM2EcIEfKUTAmHH4oWa2rTc6XrCtTrSPvCVQwC9ivxymX+MWm/449xArfB
	 MrU523As/uhqE4FXEZ+4xHXAfx4y+CHzRuOq3ggAD7Yurod9N3PTmoTp0qyEDlma2cqXa
	 yt/8hv0tw3OP3FGIsh+fkwOnFk6ZngLRSp2qd3pL0yf85tE1CBzc0DbM0vZ+M0Kpesc+M
	 dF1TE6rMTNWUGEEAQ6QQ9P/9lfr4ySj1QdA/sQs7RtghAZle56jzwXs8/90WObJRYNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D7E931F00A07;
	Sun,  6 Dec 2026 19:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586006;
	bh=qSQROnfrIT1Yxwpp9ISU/a16f2oxcmYG20/pXZZRImc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=agproeRlflclKIHePXPHDi3IAk/Gfm/efp2Ei/bARsMeWsmFR2NYF3QFRXpfv3DL1
	 Eod7F1QRjJugWY5vZkquqwXAGGpt4atOJVzQ+gI+adCj4VUJTAryl4Z28MER3PrExU
	 oznDAvQ3ij8CYs4r5Xs1paSTIfp3NRp4KL+LoLY/feaFwXLQ00ku4GMlnjBkPPuoIj
	 NJaKVVYx8rf7olm2QWRMeieKSKU13e5Uu0psv3Z80osO2FQcPeMs/oRGfDW830VpSz
	 Ao4HO3/8oBTRcUXaig1mMreQ48Z94iq0ql3BXIVAEn93Gp4E7crkL3/8OSNQVIMlB8
	 hqhnnh82vmleA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 353EF508E9;
	Sun,  6 Dec 2026 19:40:05 +0000 (UTC)
From: Zack Eckersley Pallett via B4 Relay <devnull+zackary12389.yahoo.co.uk@kernel.org>
Subject: [PATCH RESEND 0/2] media: mn88472: fix PER counting, add DVB-T BER
Date: Sun, 06 Dec 2026 19:39:44 +0000
Message-Id: <20261206-mn88472-stats-v1-0-e780bef4eaec@yahoo.co.uk>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAC6FWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMz3dw8CwsTcyPd4pLEkmJdg5RE8+RU01SjJFMLJaCegqLUtMwKsHn
 RSkGuwa5+LkqxtbUAKgISb2cAAAA=
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, 
 Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796586004; l=2455;
 i=zackary12389@yahoo.co.uk; s=20261206; h=from:subject:message-id;
 bh=RtWIpCLOfAmSrK4dfGXpmpgiMFojB+fGmNWnZ1OUuEM=;
 b=5ou6NqcLKqKisix4Z7POuGq1soms0GHPLBIj3/6b0H6klDNTKLNe6lyB9q8d+pzAQ2ZfiJMzN
 yR05JHfzd4bCb4j8/wAntSo7nXtERd2hayLRIhvLWk1GB+hRkNO92+U
X-Developer-Key: i=zackary12389@yahoo.co.uk; a=ed25519;
 pk=yRSeMhBHcIKS4OJ9N5oEFPFHnV/c552TaZ1tgN95lzw=
X-Endpoint-Received: by B4 Relay for zackary12389@yahoo.co.uk/20261206 with
 auth_id=1768
X-Original-From: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
Reply-To: zackary12389@yahoo.co.uk

Resend: the patches from the first posting didn't reach the list because
of a problem with my mail provider. No changes.

Two small changes to the MN88472 DVBv5 statistics, found while studying an
Xbox One Digital TV Tuner (045e:02d5: DiB0700 + MN88472 + TDA18250).

Patch 1 fixes block_error growing by 65535 per poll when the demod has
sync but has measured no packets (the PER registers read ff ff 00 00).

Patch 2 reports the DVB-T post-Viterbi bit error counter at 0x9f-0xa3 as
post_bit_error/post_bit_count, the same way mn88473 already does. Benjamin
Larsson found these registers in 2014; his patch used the DVBv3 read_ber()
callback and review asked for DVBv5 statistics.

Testing: Xbox One tuner, Ubuntu kernel 6.8 with the patched module built
out of tree, UK muxes, 10 one-second samples each. Deltas are from the
DVBv5 stats; the raw registers were read over I2C alongside.

  682 MHz DVB-T2, locked, no TS packets (PER regs ff ff 00 00):
    stock:   block_error +1245165, block_count +0 in 10 s
    patched: block counters stay FE_SCALE_NOT_AVAILABLE
  482 MHz DVB-T:  PER 0/9728, BER 0 (0/395639232)
  530 MHz DVB-T2: PER 0/9728, BER not available
  634 MHz DVB-T:  PER 9728/9728, BER 3.92e-2 (15515200/395637600),
                  equal to the BER computed from the raw 0x9f-0xa3 values

Each poll adds the most recent measurement window, and the frontend
thread polls about twice per ~0.9 s window, so the absolute counts are
roughly doubled. The ratios are unaffected. The existing PER code and
mn88473 behave the same way.

Not tested: DVB-C (not available here), and other MN88472 boards such
as the Astrometa DVB-T2 sticks. Both patches only touch code shared by
all boards.

Both patches were drafted with an AI coding assistant (Claude Code) from
register captures taken over I2C on the hardware above. I have reviewed
them and tested them as described.

Signed-off-by: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
---
Zack Eckersley Pallett (2):
      media: mn88472: ignore PER readings with no packets counted
      media: mn88472: implement DVB-T BER statistics

 drivers/media/dvb-frontends/mn88472.c | 39 +++++++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 4 deletions(-)
---
base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
change-id: 20261206-mn88472-stats-0da7ce5e2b58

Best regards,
-- 
Zack Eckersley Pallett <zackary12389@yahoo.co.uk>


