Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490312;
	b=TsUiJoys0HHx7YOm/kkS4ZdFpe1OmUWJU3B5isfk3K2OcUcVZA7EZtks1hf65DdLUMIy
	 et4R4nAAawhIFfcngwNrIIz3LD5qRbrtgom4TNZTbcmJO/RqLdlttWJ+ibIA/5UZRjBYd
	 O+zpYjPlmWlW4DZ81rhzc5aIpMlSr3BALi4brNiqsaLmFnuiCzLSOd/x8vEpFuC0vlcDM
	 exK0aYwcINkMe+fmsrnzuycD3K6+PT3bQ/sKk+o92Q5hLd5+pm7MqyTk6xNmOjc0wWBFK
	 qZtn8iwk34tRx+QVpaK3oT3Tqd9hSIVGFkAu1CiBYrYXGV/LTFtVRClwp9FWN3ijIrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490312;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=he8BrGxdi7/WJbYpVoa3nv/+fHXZzoVDStiCqStlTks=;
	b=C/Tan5VLzByjbBKAZ5fiJK31jbMcbugOP2o7nc+z3ntKLUrzHAWby++ewEbH40zdRbse
	 AkYp5tHTubC5wABEPgDisk3UScQhU5AMxicuV1bmP++3oitmlQmjE7XUhdECITkmnoXUo
	 GTPCurmqpcNaMd/BHsfRGEi0b/1+VcaxoiyeY0pMfsR9XgUJ8UUIxEhZTvoIh5BrBSmJ1
	 0UQmBro6lp87/CLktAL5zIkdkVyTfFySMejnsOm9/Vu97xEb5mSZgMHbFnliUMeWCpwjx
	 mdK/r/GzOXehMQSlcu167l/xfztig1evBfN+oEehsAgC3kdNbuHSjVwaS0xU4kzralQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2vX4NRK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210F9606A33A
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 17:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2vX4NRK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796490312;
	b=yiUHeTqM9Z0lUYiTU+8qkWvmVKrjw4vPXLOg2uA2AnW9Ukn9rI60/XD3h53C3suuxi39
	 vHPoCZ/tv+4zsfDk6o4RsY4Zg28jpwMn1vbgLDnFSlQSLBGvoS1yAtGHko/vYZebiIXJD
	 4ybNBkqJGRFOA+Z5TvFitrX12ZjddggcSLYBJqRB9FR/6J6LeuLFy2gK24ljzk0sG77SS
	 rIkemtgiEh2G4v3WRos0D385FxD1/57ec1qbUpSMO8ClBZiNNpgkVIVoUOkvzqeA95jYy
	 sdR20Kh2Nt59At4/NgwivhzhFET1Kmls6xlWs2gQL9o/J8tg47WXsCv0kiqRMCbEZsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796490312;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=he8BrGxdi7/WJbYpVoa3nv/+fHXZzoVDStiCqStlTks=;
	b=tcCxS39IDrWvvzTVltHpeQnkJg/xogaspiX+cAqhOHeaiYGSOCGhbhXrich44AitAcLo
	 /qHenAosROpeV11Yc1Gjmi5txeOV2cYFzNDbYrSWLah9uLr39OrOBRF21fP1rW1mKrmd4
	 jHh80xwMr8LWzecWu3QS+Syf1I5KDbsHDwae2Z2yAvk41GlAUhh86wmcx2L3FoFmn/j1V
	 vexDuP6dkMKTMrR7fgcc/kMRtVqMXvnhjKOgdmg2tcZi7UHqxNQp6ICs8Ief8QWHZ/GDB
	 GvqvFM05fyUeW35gZM5rEC3K6eNa6DDRTXRQlWc+x5/r3hu8Bd5019/w452DQiyyYPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7701A1F00A13;
	Sat,  5 Dec 2026 17:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796490311;
	bh=he8BrGxdi7/WJbYpVoa3nv/+fHXZzoVDStiCqStlTks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E2vX4NRKoe00VzKASHdDTUU4o2GFf+v9sXcUQNk8HkipwFb4ykCaQuGbV6f9DVwos
	 C5tWs2WteO6iUOR5pXrXwqo3oRj12suzSpSGylDcKQCigYPq/wr/KTtjVoBI7IYlqo
	 L009JZdG0Pni8vQKlSzAwFIT44FnISZFAe+AsbtrzxIsGVXH2bQINp8wGkn9GFibZ/
	 NkK6q93I9Xx94ciYS8gqadAAfM6NgM1pKedU2wvlvkGzZgZwzzYQIaNaIZw3wQ9d9h
	 rmB3wIeCGzYY0PP6ZzWbQ4cRZ9oRzOQfHgdjlPPJXAeuxm+e4pMgiK7d4OuSjEHoxH
	 nCjsfSyUid5SA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00128503D7;
	Sat,  5 Dec 2026 17:05:10 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:05:13 +0800
Subject: [PATCH 4/4] media: ivtv: keep the pack header check inside the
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
Message-Id: <20261206-cx18-ivtv-bounds-v1-4-8d451af5ec19@gmail.com>
References: <20261206-cx18-ivtv-bounds-v1-0-8d451af5ec19@gmail.com>
In-Reply-To: <20261206-cx18-ivtv-bounds-v1-0-8d451af5ec19@gmail.com>
To: Andy Walls <awalls@md.metrocast.net>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Hans Verkuil <hverkuil@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796490309; l=1348;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=p+sTzS9OLJ5gcMNU3p3JemyVoL7x+SaDpja3C27DH00=;
 b=lu0PHjCKuEx1HXTzm23SjXotuf1Vw2kU4MG487ztO3eMsqcFymYZtRnb/Wpl9EBkaUnczJNYU
 DzVHTcuQIRICT4G2RmsBRyyGZRfsuJS9VbRE9rt+osQvAf4z3R5tGak
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

ivtv_copy_buf_to_user() tests for a pack header only if at least 16
bytes are left. The test reads up to q[16 + stuffing]. That is up to 8
bytes past the data in the buffer. Those bytes then decide if a pack
header is found.

Skip a pack header that does not fit in the buffer.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness. Not tested on hardware.

Fixes: 1a0adaf37c30 ("V4L/DVB (5345): ivtv driver for Conexant cx23416/cx23415 MPEG encoder/decoder")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/media/pci/ivtv/ivtv-fileops.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/pci/ivtv/ivtv-fileops.c b/drivers/media/pci/ivtv/ivtv-fileops.c
index e7fed9698758..20273abce9d2 100644
--- a/drivers/media/pci/ivtv/ivtv-fileops.c
+++ b/drivers/media/pci/ivtv/ivtv-fileops.c
@@ -326,6 +326,10 @@ static size_t ivtv_copy_buf_to_user(struct ivtv_stream *s, struct ivtv_buffer *b
 				continue;
 			}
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


