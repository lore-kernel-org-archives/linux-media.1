Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490312;
	b=HFlRL/E/iisheOs/13BZy3Zz3/JraAUqIdWCAeLqS1S7PX29IyMItD9QfPvLN0VN8ngq
	 gxIHstjaekHEPzuxR2/geqmDQYcGqv8PHxxUhZ8mE2J+7gDpGVYNydvWaelZZa4ySoD3g
	 3xDyLkOQaSzbce5FpWdIcPggL+8HBK1ivBlfulhNdn7nlptBiS42QeALxaB6z28n+Aboc
	 qHqMLM1NhHrXwSYrTTuioa5NPn0YLuskVsKGUjCjhe+gyzXaLbrW4QOoAXwwprt4MCAym
	 rJgYWPVzXet60ADXzVs/3uGq+V9jCiFbX05nKO2V98aggM3/7Q4mJ/z4v3Xuuj7D+UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490312;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=11eFlIlu8szGNT8CIRASjNiHAdO/eG+eKmlL17BhLf0=;
	b=v+56cHF/vqKnK5U34vPGYd4Sqe/mCI6vM6z7dnJ36IcV6foUj3tMoYFfrTVdQKT3ECFf
	 w9jcl88w5icLEuMupeOhbMrdwNCoZ8ZAd43XpHLvDvEUM/boSe33Ccs3s1GaTnsk7aMIe
	 2ZYctXlgIX82gzuwXqhKZ95rSJyqNZPvl8LXIehas4zR90AzsoCrl3lkFWiqHce0qQCWW
	 k9wf5Ya+5XsAihglaW+yrLSjdPTmaYj9hdFeqp4V3qC/uGar4yJ5GE7NWIO+M0CHBqfcR
	 4+wD0L52Y7etlUvnehkC4eRTgr1i9jbDlY1wscpCBOx33JsXcuVEc/DtZTEJiEHXlng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksSye8nh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B14606A335
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 17:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksSye8nh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796490311;
	b=ii2gh8w3Oc1Y4zNpwASUDXemChFEwZH1Eo2Y65tXWedPV8X99B5+CLtGKqtVkiI6VMlN
	 RYzrk4GDq77ymWJ5YgbVckGW4JRyRg7ca3wFRKZD03JJyd2R/IDW7p6YIqHWeibjmISaH
	 xLQs7pHETUQlWTJE0IjkyHpf/gIln9HqEYTSPY8rlpjL1kcGVckxSUUa1OwNO1/BvKIIu
	 DkgneMLU3sv8s0jncLJwgM7/YFyUw+xG9o0gtBqRttl74DdbIDH+rjL3bSCtG6S2Ef57h
	 XaWmQiNSrG9flwHMHb79S9t6OdGxdM2xTkIhn1t+lyaXxk+FGhshsks+gEZMr6WZ95g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796490311;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=11eFlIlu8szGNT8CIRASjNiHAdO/eG+eKmlL17BhLf0=;
	b=HKuIijW54UQ4s08GMPAXEsz590m6epbullc/qYmNejQZHy98YFIi/slQ5GC114n43HOx
	 /C0wtvUQaspY0DJUbL5DA74yXF7zSYC/+Y5ZXZFoHj3b3pKbzxoaIpEsgU8nJFcIk7WC+
	 ku31CahDXJa3zTuT/XzXaaPYg0QHemsjf0AUmXBPd7szC0fMwFM/pP0+XU8h+vj8sGPtG
	 K8PJnFXD+7k+1VxrPItPN1rVkunPOSLkXU1UHuvynU56z1Dn8k6/20wG4XxtRkMvd9KPJ
	 74/ANP+7W6bwqXwgD6/0g5YK/OMgTbMEpyAgElgdmweflQyZvZY/pFUxnyp2U+CEjmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4DEC51F00A10;
	Sat,  5 Dec 2026 17:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796490311;
	bh=11eFlIlu8szGNT8CIRASjNiHAdO/eG+eKmlL17BhLf0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ksSye8nhUDCCY9xAPDdUy9PPDpULKkagwbhLJpT4BhtxjMw/PPn6pft6VH8vNy6l5
	 p6A3qmN2XCnsYWGlhfHz/t5vr9ZvL1m9ezfKkBWg0iJMqbcgCCJXJQ1uN58MiBRuUQ
	 4IMn77RaSgIsnYmPp0p7PS4Nd2GGaOMQLaIP/vo3xd5KHsOSDEk5p6PhMABYAhIix1
	 6jJPN24e1Q6fCUiNJrz0dPWqdtJ9GWrkjP0fO4T+8I+kWHytYK83eq32lXXEGEqEXx
	 aoYFhBS5WsPsh+Sr3PfoVEApfEpHJs/ZcCJkAX6c0CNi9S2gteLTA3DEM32+2rTLjV
	 C5P7wQvMMge3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CADEC503D3;
	Sat,  5 Dec 2026 17:05:10 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:05:12 +0800
Subject: [PATCH 3/4] media: cx18: keep the pack header check inside the
 buffer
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
Message-Id: <20261206-cx18-ivtv-bounds-v1-3-8d451af5ec19@gmail.com>
References: <20261206-cx18-ivtv-bounds-v1-0-8d451af5ec19@gmail.com>
In-Reply-To: <20261206-cx18-ivtv-bounds-v1-0-8d451af5ec19@gmail.com>
To: Andy Walls <awalls@md.metrocast.net>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Hans Verkuil <hverkuil@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796490309; l=1383;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=zBKnC96h3YfkOlvLHjp2HJmt3JQm7oLBElIJ2IW3G/w=;
 b=0t8TclC7gQPoicgrdOy0hJo4YynsgSGL+Set6P+tO6yfIau3f8JiaxDdltmHXBZ4YffcFBsas
 jVdMzmG34W+A+4GXUERphYh2BDjdFJ+AmSwu1TR+5e/dkwjTtN9wX6e
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

cx18_copy_buf_to_user() tests for a pack header only if at least 16
bytes are left. The test reads up to q[16 + stuffing]. With a full
buffer, that is up to 8 bytes past the end of the allocation.

Skip a pack header that does not fit in the buffer.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 1c1e45d17b66 ("V4L/DVB (7786): cx18: new driver for the Conexant CX23418 MPEG encoder chip")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/media/pci/cx18/cx18-fileops.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/pci/cx18/cx18-fileops.c b/drivers/media/pci/cx18/cx18-fileops.c
index 445afcd3092b..0236934cfce9 100644
--- a/drivers/media/pci/cx18/cx18-fileops.c
+++ b/drivers/media/pci/cx18/cx18-fileops.c
@@ -329,6 +329,10 @@ static size_t cx18_copy_buf_to_user(struct cx18_stream *s,
 
 			/* Get the count of stuffing bytes & verify them */
 			stuffing = q[13] & 7;
+			/* The checks below read up to q[16 + stuffing] */
+			if ((char *)q + 16 + stuffing >=
+			    buf->buf + buf->bytesused)
+				continue;
 			/* all stuffing bytes must be 0xff */
 			for (i = 0; i < stuffing; i++)
 				if (q[14 + i] != 0xff)

-- 
2.34.1


