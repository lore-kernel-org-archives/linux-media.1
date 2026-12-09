Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804738;
	b=KWoo29S1kvaHKfj2z5FO/FFg8ddyYUd+/54Uz1C6t1v4W8+yl7V6pRqdl73Y2WDhkUek
	 Y86Q5hIubwqEHI/IFPdYldvtqwOrSEC5NvBEMpv7DBhwNoPJW2vIooqnikDGtoAejoUrT
	 xhZjOWeTvQUoD/2ajLccgkcj7ENTwyqTndPlNF6UmotfT9bXvrUHKYOhgMhR4fo8Xw805
	 cVFGLD/SwbmMCVyUA4KTFy95VT0TB0rmo/fbjQkl+UejEPXuSTJIjny28hepWIRTm7Ajz
	 /yRn6olwpnVt4/gGIZ+wJRs/zJjWod1Qn8QgU2fRjU1mIJqxlQx4A38yxhLNTYj8ljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804738;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rjHV6AczGcZGl/tB3FWD9rlJEkWtIkWGO6KhXAGfIfw=;
	b=nDj0CJ4P8o7TWLPo3dn8Eg7X0j+wRxylDyinAiohcLKBb2eCz/fBrx58HizBWp6uSA/z
	 V9sBCBqVPd+nj+fDiXC2DUP0TrLuJI8RVsAjN/8kRZINKcW+ySMelSUzw7BF46xcYIIY7
	 vEmra5XdAhNqlRdiKoMja3xSjGLfcknNDeZVsr10+N+95Gj7f/c2FICxAdcXXgQL6WiiW
	 s2n0mPXmWwhnvUw8fHTyQHgKmtWb8e+fJwnucVtyTO0779U5qRNIuQhjuJ6S42crOjMsS
	 3MpRSdIfSxF37hxEH3qTRfDohsMPAseeRxBuvzp/pn44zsB/Jr9NGm5wL0Fm5uG/yWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=HTAK8+L9;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F178C606A32F
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 08:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F178C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=HTAK8+L9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796804734; x=1797063934;
	bh=rjHV6AczGcZGl/tB3FWD9rlJEkWtIkWGO6KhXAGfIfw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=HTAK8+L9l7c7+WCTZYJ5AhfnsE0GYWmCjLBXjlaDsOYE9yzKEhdhTTP/Hp9k2O8xO
	 wxiZkTv9cXyswf0gXVYKCmiMS4L9TOge+6jfEKubOJ3ynSUxgtlIsQyMpzTv3O/tPV
	 dJ/Sf1OD6Vz6ICqAFPZbB2lG3U+6U4fjHBhYvTPIpZ0xNo7b+Xfg7bYZaBdRO2ixly
	 z6DKxHnXf7o/nvTl2bml3R4UqGXaCHEI6Lxakz7t08g6lEFww/LbCAMqYwqMkTEdp4
	 1fddtyxYAPtJMquOxl2P5St9oK1Yv4T5Qx7c+aCNAsjSVGcKcEm5+pFjn+G3v0vxJW
	 A4s0s9DXa4y6Q==
Date: Wed, 09 Dec 2026 08:25:28 +0000
To: George Neacsu <geocausa@gmail.com>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: linux-media@vger.kernel.org
Subject: Re: [PATCH] fixup! media: i2c: Add ST VD55G0 global shutter sensor driver
Message-ID: <20261209082524.64968-1-lsa.uz@pm.me>
In-Reply-To: <CA+7HbhLkUC4t6TEWRoXc8c5=Ljy_RGb4bvuFO1U+Rt3_m4oEHQ@mail.gmail.com>
References: <20261114095815.74012-1-lsa.uz@pm.me> <20261114095815.74012-3-lsa.uz@pm.me> <awAyiCEXYnf2TJpC@kekkonen.localdomain> <20261120152501.82411-1-lsa.uz@pm.me> <CA+7HbhLkUC4t6TEWRoXc8c5=Ljy_RGb4bvuFO1U+Rt3_m4oEHQ@mail.gmail.com>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: 96b8743037b73a8b7272bc3d7c16128b0d2f8348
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

Hi George,

On 08/12/2026 13:52, George Neacsu wrote:
> Have you seen this one-frame behaviour with v5, or is there a newer
> sensor revision you'd prefer me to test?

No, not on IPU7: v5 with this fixup captured 30/30 frames here at
59.14 fps. And there is no newer revision; v5 plus this fixup is
current.

Your v1 build streamed 120/120 at 403.2 MHz on 20 October. The same
build on today's route and kernel would show whether the route or the
driver changed. The frame counter is FRAME_COUNTER (0x0050, UM2829
19.1); SYSTEM_FSM (0x002c) reads 3 while streaming.

"sensor reset failed" comes before any stream setup: after power-on the
driver waits up to 500 ms for SYSTEM_FSM to read READY_TO_BOOT. With the
CCI timeout beside it, the sensor was not answering then, which points
at power-up on that boot (supplies, clock, reset) rather than the
stream.

Sergey

