Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537722;
	b=Plkb5DmzyqQ9Bf4JJf2fWh9yHm56yBkoPQorXefQnUEWwhWGi7SHA1K7hCjqcup5eRJg
	 bEtUHmBOQUPpPTJHETfi29Y22wVoZMZprFOGBRGY7kaLJDUMFhX+NDI6XDmTLjlmkTo/L
	 srTYdzGs3f9TaPFoDlEep/Hb+ovXawuv3kpijQp/nKUe+ok+jurrxxzSoHIglS/tAv3c/
	 NnJdv4FRuEgXEm5E/OBWHo0cTs3fQTXpUzMPI8LivC12eNT/VwGWRwrWGnyqBLB0ddcco
	 /dqGJ7qPomY3oGMtgnr7lOl8j5lUt6wbsuapL+prOBJ3bJZPdWFOdLygHSVFKWSWv3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537722;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m8hyRq/q8xLqEIUbyitE4kHROuNx7SV4kDjT7fVjC9M=;
	b=SyoADV7k1cloS8L18TICDtMMHGo+RB1xIYGHWnPv6dSofBWpIIhjQtRnsG642OSgUZwE
	 /GsvpaUT8X5IIjpxNlpUWyyJ3CcjfT5TO1C4tEziaEBNta6JAU70rQ1ygtu0epfBjliBK
	 i0wa4ws+7Ymj2I+xYbc1xXxlp+C5NmqTes3WUHMjKlDaMMzI2FQTsiQVjeBfnUAN2FgC/
	 rrE2x7s6dXXHgWXRPbWZzaItssaGQTVJCdP/qOdrYWMKHSHCzTRiJZ2SZDvFyryFFJfwV
	 cwfwR65bCfn3cD0LaECDuhH8lZ6lpDONtZBpL0C0C5J1Q/nReMzta4D7aU4KesW/5VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b="CdTjZyC/";
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bh3um6as;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C182606A321
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 06:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C182606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=CdTjZyC/;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bh3um6as
DKIM2-Signature: i=1; m=1; t=1796537721; d=talkjune.com; mf=PGIxYXVqem5w
	emhwaXNrbmcycnFwdTNpNjRsZXV6M3dhNXRoYmpieW11enZsbHpuNm13bGFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=; s=
	cf-bounce:rsa-sha256:Onmp5OzGXOByALN1WBo6wNolGuSXFYVortlVtlXGdY7qgZXt1wor
	Qm7gnyUTQuz/0gv03dMMxWi5ezvCkXa/UN3F/JybsddK+EpxRnq4IlutkiT5k385xx6bQzdI
	xy1gProorhNpr0aK9A5cN0XI960ao8nBKp5lYmW3BRQNaE2fizfRav5d7MBzuus0UQyhMf7w
	h4NSxnNhtwXyLDTFMGaCaiN/9gbz3Nr8yVKhM+GIjltoii7ywh7jv3pcwmgcaSmjdACAJjsZ
	eqH4p5wseoyNLKRnwu+nRWNQKROSAIXKKsaGCRe1pv73/MfTfxEkPJLkGBJzq6RUiNa9h3Oh
	sg==;
Message-Instance: m=1; h=sha256:ILrf4IDeGiwoMJ3JiO7UTZM10C7R7zePT58+gqF0
	+dY=:EJ0J3Pn0yhjazc4/ApKfqj0blUzd516wD1unqraVSSc=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796537721; x=1797142521; bh=
	m8hyRq/q8xLqEIUbyitE4kHROuNx7SV4kDjT7fVjC9M=; b=CdTjZyC/T0IpIF0Np66F1VMBUGj
	Ly3lvQnJzgdRGPS5y/pdCv+mkM0fvd+2CNtDkjAoTSH4eWwDC5oZh02oIbLZpfGwcD4RG4eYYpq
	meiQzyvkR134eXLJ/F0QSd5WBUVHyxQK6a3/lzEGjHZcwSJgVViJybWYYWwlvU29AGV06yLD3iL
	EZxiNpWjQUdA6oV9fjcRc1AZ9NzmMX2OK2zdmSj1lN51ETMBeiPdv0w2ySsAkyXPNpiV1Q6en/R
	2RPfjHf3yrfZcLenoQNxk8g3O4OXIRow/xcNjdVVX9fMdlSxkkqyMZPlPNhrp+OiP9cHk/qVpLz
	nrXPAJjmG0xG+5w==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796537721; x=1797142521; bh=
	m8hyRq/q8xLqEIUbyitE4kHROuNx7SV4kDjT7fVjC9M=; b=bh3um6asTJ0/992YLUHe/GQWGAR
	V6H6arGPXF+g8vEY7QsItvEuFn69ANTNKS/JrIqiRG7Zon/H7rUo/YPlsE0DgaAyXjgzYpRW1+8
	jQ4nEXyWYGm2WhMsZ2R/W6wT0e/uC1uVP/DQx/6/KflQDsl8ImcNphOrNU1BlqIne4lsnjMxc13
	ZmHSySY0Pcxs63nsW6abEzRy4FB/tAu0z+yemeZUItePhgRzcIqA0POXrK19P7f9jGY18x5RsTs
	EtSjoIs2Qu0KuTev29Ukfrgb/S/PF7Xq1vABsGEXzmQdOT3sBs4NhJDgYSH2ZAyIPKl4tRUY8bI
	HJgDn8yd4jJGw8Q==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <i3B8xTdekHh0mfbRalS9jmTJiU7bXv3BUN9Y@talkjune.com>
Date: Sun, 06 Dec 2026 06:15:18 +0000
Subject: [PATCH 1/2] media: dvb-core: dvb_vb2: forget the partly filled
 buffer on stream off
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>, linux-media@vger.kernel.org
References: <SnsgmEMRyCBIt1g1CUY61JacjXO4DgN6DMOP@talkjune.com>
In-Reply-To: <SnsgmEMRyCBIt1g1CUY61JacjXO4DgN6DMOP@talkjune.com>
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
Content-Transfer-Encoding: quoted-printable

dvb_vb2_fill_buffer() keeps the buffer it is filling in ctx->buf, with
the fill position in ctx->offset and ctx->remain, until the buffer is
full or flushed. The buffer stays on ctx->dvb_q meanwhile, so
_stop_streaming() hands it back to vb2 with the rest of the queue, but
ctx->buf keeps pointing at it.

When the context streams again without dvb_vb2_init() clearing it, the
next packet is copied into that buffer at the old offset. If the queue
was released in between, the buffer and its vmalloc plane are already
freed. A callback that saw dvb_vb2_is_streaming() just before
dvb_vb2_stream_off() ran also finds the stale ctx->buf and calls
vb2_buffer_done() and list_del() on a buffer that is no longer queued.

Clear ctx->buf, ctx->offset and ctx->remain in _stop_streaming() under
ctx->slock, so the next fill takes a buffer from the queue again.

Found and written with an LLM coding assistant.

Fixes: 57868acc369a ("media: videobuf2: Add new uAPI for DVB streaming I/O")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/media/dvb-core/dvb_vb2.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/dvb-core/dvb_vb2.c b/drivers/media/dvb-core/dvb_=
vb2.c
index 672b0efdca..e2330f7a73 100644
--- a/drivers/media/dvb-core/dvb_vb2.c
+++ b/drivers/media/dvb-core/dvb_vb2.c
@@ -100,6 +100,10 @@ static void _stop_streaming(struct vb2_queue *vq)
 		vb2_buffer_done(&buf->vb, VB2_BUF_STATE_ERROR);
 		list_del(&buf->list);
 	}
+	/* ctx->buf was on dvb_q, so it has just been returned to vb2 too */
+	ctx->buf =3D NULL;
+	ctx->offset =3D 0;
+	ctx->remain =3D 0;
 	spin_unlock_irqrestore(&ctx->slock, flags);
 }
=20
--=20
2.53.0


