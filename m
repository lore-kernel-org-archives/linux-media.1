Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490311;
	b=KNiVY1GkFCtF5kWPQjZNdmtocJDdJx+XuMdkCoEDbrgvaEZrFvCKzbLVC1k429cGPDyp
	 M531dsAtphrf1cI4Rlx+Y/P4Ep2+mUWGuu1IMzteMXLtDALULURibDxKYmbYT5NLt6ako
	 3Le8k3sWFURzUd6ZZ/ZgeFLqfr9gaF8REugtMVGSF43wls8exVucTgZD4ey9GmoWXUcYt
	 p+R/RBm5hUoCUwsBCQqk61Z5qzmDTxFFrPc4x12yeY1jiv1+/q/Pt9Kd9vYU2wLeHOA3w
	 24KSZLuQKviT1iHPewYyIqyMBcftbLb9bgmSJdrdAE+kDdZEhoqI/XgManbpegyDfMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490311;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hMemwCXwyP8RMjl5TUhlqifYZxlY2xz4H4zZYs5g3/g=;
	b=Mg7ezx5bjLUYH2BWD01bo+2hopxDIPy5XleF/my75oqFfHGhMshdQByJDFauACgHm5Q1
	 q5NaV4ZQK6+2rXBCLv/GlNCW00KVDpcqiQL0tawEIHT30CA1Cc3LkAThxnawxjA23fdfK
	 /H10yFoMvKI4sSJcnMnA5D91urcHLgHwjICfmd4B7DbV3CUl7kU5x3ZgfAtC/YLWk5s9X
	 /jQc4xW3427CVn7L6mr/ZkhPjvV8jB8CvaIpDqALZrHOOcETOR658ey6SmEZjUwNzieWR
	 WxJUmtC+gU7HcWJYslE0/vUT2M4dATpqCAMgFq3PUp2h+mPNP8H5Qw3Q4ggPEatoGqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4kWqq+k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E984606A322
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 17:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4kWqq+k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796490311;
	b=OIRVWLwuM+3G+RYhBFum+gXDfVsrL0BfJ1phH6zsDnX6BkiubUvhgfxgtM64GuKZrEsh
	 FHGNl+snpbzMjcHqEiunlWvXyppKC9gh84frCYLj40azEgyZ5lRP9NIsE2yuiwiTSOEMZ
	 IVY05Xz9zexGd/agCC7eVeTpLkIRBnpT8KkIO7jPB5g2Gp4MgDEOaFM0bEGyeJPwcz0EG
	 H5ar+bHFPuNfUA6jZaQUUxuMICweNTpPapZVa+9VAVloL45dVILGxr35r4CwdcD+h5dEl
	 yn1YxAd4DU9hNi+98peGZFEkZSbV6fcwbNUvjSseNL0xrDzeJljF7Tza98p8MQ5fzSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796490311;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hMemwCXwyP8RMjl5TUhlqifYZxlY2xz4H4zZYs5g3/g=;
	b=AB023w4FlEPypeMbjhprcaZu6P/csfTQT9nQ9CqRImlCgL/e2SzAbb0dmmOh33T4EjkG
	 kH6NGpr2x+UGeiuFBRjSBrmza6spw6CqtbU7yzyp7gq5lXbFTjxymTLpZiKR5wUnjNpQe
	 /mUlQqzfd9l7RmbY25DXzZS74fTt+HQABQfv4LZFsslYjU/7LFUuHeZXgRiyeMcQi1crJ
	 MkUMY8p8Xx11BV0MFkntPA+EIYSfOPrg91K0+5wwWYCm+U1RLnnyoVULu3q5AVBC9lZr/
	 2nKnaZdQJMXql4A8wnOP+YJRaxWB5Fe3u+uzTs/3Lw+6kkcnW8yjcPVLcspzF/T8Aqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F02DF1F0092B;
	Sat,  5 Dec 2026 17:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796490311;
	bh=hMemwCXwyP8RMjl5TUhlqifYZxlY2xz4H4zZYs5g3/g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T4kWqq+kqcPlydwTjYg+f4C5f0zTYcB/m17fXdCggfziQEPJX/KGUjUnzHBMPqMQO
	 VpekuA47kMZvIZY/bpB4dqVnwacCTEh5snVtnbEJ9JMMb7eP/a4A29+qaRQBm0TxRA
	 wn4Vp0Qwxkohk33/88VXun2NX4+tKFqq/V/bnrFqbxv+bIwsj7CSg9QOogtGca2gqf
	 uk5YgMZopgCak7x+knuCDNY/GaWQip5j4/KU8+3C/ptpncJ9TCHz2KuqurF+xZD0I9
	 mJxwkgWqyehvApmgxmD/FLlcPXliHm/xptSfrNsZmJsL77pgvtwg25y+kxthxhJoKi
	 S8jm02SBaS4KA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7694E503CB;
	Sat,  5 Dec 2026 17:05:10 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:05:10 +0800
Subject: [PATCH 1/4] media: cx18: keep the ALSA PCM copy inside the buffer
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
Message-Id: <20261206-cx18-ivtv-bounds-v1-1-8d451af5ec19@gmail.com>
References: <20261206-cx18-ivtv-bounds-v1-0-8d451af5ec19@gmail.com>
In-Reply-To: <20261206-cx18-ivtv-bounds-v1-0-8d451af5ec19@gmail.com>
To: Andy Walls <awalls@md.metrocast.net>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Hans Verkuil <hverkuil@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796490309; l=2276;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=P04kckkjbn2HgzgTWpa821I6fSX6In5tJsZuWP4ZPbA=;
 b=ITNL1Fh+F0z99tV+TYDnEph+4iG2CxtHwBvznuZAx44bpuQJHdxErJkxeFyYXa3VDiKjFHNhH
 3VHxbxUZcqSCCV/TTIxGO8yJxJsS8Q68yunOC8lA5krT6srZ5io5eMM
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

If an application sets an ALSA buffer smaller than one stream buffer,
cx18_alsa_announce_pcm_data() writes past the ALSA buffer and leaves
the position outside it. A second hw_params that shrinks the buffer can
also leave the position outside until prepare. The next memcpy() is
then almost 4 GiB long.

Require two stream buffers at open, as commit 648e614751db ("media:
cx231xx: Reject audio buffers smaller than two packets") does. Drop
data that does not fit. While the position is outside, drop all data.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 9972de904216 ("V4L/DVB: cx18: overhaul ALSA PCM device handling so it works")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/media/pci/cx18/cx18-alsa-pcm.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/pci/cx18/cx18-alsa-pcm.c b/drivers/media/pci/cx18/cx18-alsa-pcm.c
index bed28b4b41f7..0b7471ea5d97 100644
--- a/drivers/media/pci/cx18/cx18-alsa-pcm.c
+++ b/drivers/media/pci/cx18/cx18-alsa-pcm.c
@@ -98,6 +98,16 @@ void cx18_alsa_announce_pcm_data(struct snd_cx18_card *cxsc, u8 *pcm_data,
 	}
 
 	oldptr = cxsc->hwptr_done_capture;
+	/*
+	 * The copy below wraps at most once. A second hw_params with a
+	 * smaller buffer can also leave the position outside the buffer
+	 * until prepare resets it.
+	 */
+	if (length > runtime->buffer_size || oldptr >= runtime->buffer_size) {
+		dprintk("data does not fit in the buffer - ignoring\n");
+		return;
+	}
+
 	if (oldptr + length >= runtime->buffer_size) {
 		unsigned int cnt =
 			runtime->buffer_size - oldptr;
@@ -166,6 +176,9 @@ static int snd_cx18_pcm_capture_open(struct snd_pcm_substream *substream)
 
 	runtime->hw = snd_cx18_hw_capture;
 	snd_pcm_hw_constraint_integer(runtime, SNDRV_PCM_HW_PARAM_PERIODS);
+	/* The copy wraps at most once, so require two stream buffers */
+	snd_pcm_hw_constraint_minmax(runtime, SNDRV_PCM_HW_PARAM_BUFFER_BYTES,
+				     2 * s->buf_size, UINT_MAX);
 	cxsc->capture_pcm_substream = substream;
 	runtime->private_data = cx;
 

-- 
2.34.1


