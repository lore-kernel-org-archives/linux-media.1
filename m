Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490312;
	b=otuwWxay7SKArVdiD86BASjrts1sUuckmotc9qDv6EHBtz3hGDi/nm+h4mRtq3u0sEnu
	 w28na0BqlFEQly9oU8BpxnwZmgh7/mBdhigmMTi27uy7Zag3y3u6RV4BQcoakY2EanrZl
	 T5HMvyLhiQY+DtiKSKHfL0oFmsOVCbL80H+rgzPhwljdELQAeLuaX9tmouWAj7XgdYaRV
	 KEBDZX9ILXfSeJ78M1XuczEKs1x+30wDNNkYnF9uRouzJptmAw3MZ1VcWF2c7wmFrhb0r
	 EUu1XvT0Phaltba0EbbhA5UpYb2Nm2PE6V0xD65qvmTahu2M3eyhDD18AURrbS1eavQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490312;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1yzro+MNvDXZEHUujqrr+BwCTjucydxKAKgpzg8P8Ms=;
	b=XOroHE2HnNTUNDixXAAtmcNBvznzMyBj+E0v830mzC3IRu16AyHfxvpqGWWDb/kSBfr4
	 FLdzPCq7GMXs81lJBrFGCsrLwJwl9PVYA28EeSBC03DUIbxF5rtbZGhIcUrpu06CA2C3r
	 PElct8SnkUhpIjMk9X4Lq8IYnnPteoSl5GLg9LU4DgJTQHfAyOoFLXOY1ARziQAxwNZKS
	 E1JWz3hGvJ/75cbfC0RQ0tu43yRxoCVCJX+3DhNNil+QrnC0ZBOYwsYCF0fJhiIIA94fa
	 tR+tdL04nBvYlM+zCXYzJnHFTnEKVO6gZRLe8BE8uJeZx+uBpl7tKud16BQStCOXE4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9VBuin8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15664606A337
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 17:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9VBuin8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796490311;
	b=z+o0uRJCFgPV+Ja4iH595nwtvDpMBvvMiNbutzL09BaVGnVZodtgPThmSJeO9VDN22LO
	 TV3CGk2mmURY93jlI6XSNGzMIyYURTEv4YnfBq7xEkpzg6TvSnK579UA6+8kkfAyte1VH
	 pE95HR2lidGwU4+YbSU7kgGyWk7IGWu3wHNmJtRIHIMkpOx/862dX6PaRSH1VsBfYBcZv
	 FpYK0qSipNjL8sJNE78IUJuxOW82A2J5dF6pDEbL4jnJQNN7q6rBnZv8WIrgSaapbX8Xo
	 gd9r3AEqcoMrMBj2ae6o0Vib/x0+VFjjzljJCdhXfbSqE1z6ULAAxi6tXu/uXbCSlxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796490311;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1yzro+MNvDXZEHUujqrr+BwCTjucydxKAKgpzg8P8Ms=;
	b=PGUkDvbIAuvKOZsKkdTZBcz1zHx8tmV8nfe1K8tEDjbfjPAg8TWlScdRfLf6O/HVrR5L
	 Rg5aR/1ZLp3KmGDN5M38+FhZ1nkuLhAKkeiDeie8aLG4IqvZ1VWSn/JiZ9ZO/r00c0KU0
	 RHiGkv023ivoxGbQUvn6+0ZS3m6iTLV+ReN4Kc9qBu6BWFrJkPkQvyiadOyB8xj40G3M0
	 FHALKrlk6+IEbl4JZdYJ9xJJv0w3GqOaRYN235q9KCuRHSSZO4NBdkab1y3DTXq4jCF02
	 syXM3sKVkPuwNr5WlfPz43Z4Y5hCQh9g5qqbBF0gEZJchAyws1OGvJMoMY7EU/IpRDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2549A1F00A07;
	Sat,  5 Dec 2026 17:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796490311;
	bh=1yzro+MNvDXZEHUujqrr+BwCTjucydxKAKgpzg8P8Ms=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k9VBuin8bBskAjvdqMgN1G1JjqBDxC9KzR5+dOBp5Qiy/FnwM5s4KZ0qAmvsBq1Vf
	 QCYegSEva4DDVbqnrBETXIO7ENNZOF3+2tY/y+Isq4BeRM79HAz3L0sPduXYHN7GAg
	 4ijwdcBpAxPdQKsRiwIFZNhGwJcXLbppYoTVXv9a9F3Bp3GXsST0DFgVLlTtHhlURS
	 ix116A2u8tp+5DZDABvbu3bf1rgktY/1qxjm73PlfZ25lRx90DL2kCjXSfapddfOly
	 v8vzLwlq1nf97u9m7VzldQsgRMFYHDdMgBuJ3FQ2QwZLN3JP8nWNShDNwYkSPwTrL3
	 1jOLBNyBLRyog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1AC0503CF;
	Sat,  5 Dec 2026 17:05:10 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:05:11 +0800
Subject: [PATCH 2/4] media: ivtv: keep the ALSA PCM copy inside the buffer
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
Message-Id: <20261206-cx18-ivtv-bounds-v1-2-8d451af5ec19@gmail.com>
References: <20261206-cx18-ivtv-bounds-v1-0-8d451af5ec19@gmail.com>
In-Reply-To: <20261206-cx18-ivtv-bounds-v1-0-8d451af5ec19@gmail.com>
To: Andy Walls <awalls@md.metrocast.net>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Hans Verkuil <hverkuil@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796490309; l=2285;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=h+5thp4M10TGoIwvOhgF9e5UzUV6Edd42yVda8Blp44=;
 b=D8g07quCvB4mcQs6lmXSM1gf3NoT6ONGsOmpbi71AX9gudG6hoeaUEMeTIwfae1T1PP2DQnmD
 7wqrPab/AxFDHRaLXh7XYcljNLNzTnRKUyD09zNgxqR08LathZo5LgX
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

If an application sets an ALSA buffer smaller than one stream buffer,
ivtv_alsa_announce_pcm_data() writes past the ALSA buffer and leaves
the position outside it. A second hw_params that shrinks the buffer can
also leave the position outside until prepare. The next memcpy() is
then almost 4 GiB long.

Require two stream buffers at open, as commit 648e614751db ("media:
cx231xx: Reject audio buffers smaller than two packets") does. Drop
data that does not fit. While the position is outside, drop all data.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 269c11fbac4f ("[media] ivtv, ivtv-alsa: Add initial ivtv-alsa interface driver for ivtv")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/media/pci/ivtv/ivtv-alsa-pcm.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/pci/ivtv/ivtv-alsa-pcm.c b/drivers/media/pci/ivtv/ivtv-alsa-pcm.c
index 269a799ec046..7942a40bcc9b 100644
--- a/drivers/media/pci/ivtv/ivtv-alsa-pcm.c
+++ b/drivers/media/pci/ivtv/ivtv-alsa-pcm.c
@@ -95,6 +95,16 @@ static void ivtv_alsa_announce_pcm_data(struct snd_ivtv_card *itvsc,
 	}
 
 	oldptr = itvsc->hwptr_done_capture;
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
@@ -168,6 +178,9 @@ static int snd_ivtv_pcm_capture_open(struct snd_pcm_substream *substream)
 
 	runtime->hw = snd_ivtv_hw_capture;
 	snd_pcm_hw_constraint_integer(runtime, SNDRV_PCM_HW_PARAM_PERIODS);
+	/* The copy wraps at most once, so require two stream buffers */
+	snd_pcm_hw_constraint_minmax(runtime, SNDRV_PCM_HW_PARAM_BUFFER_BYTES,
+				     2 * s->buf_size, UINT_MAX);
 	itvsc->capture_pcm_substream = substream;
 	runtime->private_data = itv;
 

-- 
2.34.1


