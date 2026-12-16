Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438445;
	b=QgkIH/w0MK+8MdI4XZdc0QuIYzQ+MGMZwEw83ODKHDtLySAZhLWSI6fr9hIFT9AHK6Yx
	 PncRHpp3W+nnmkT2MVVA82hzNntcbA5AFtjo1nGfAlvw7Sw6BSj4Qt8sEWxiJy2UG2jgO
	 UYOX5MVMuIZBd6PiFeA1sVXSOhuqXdc9rrFPrHgyg6CeXD6FUipBpUaH/BENxfBi9b6J9
	 JizdvhZv4VX/xHpbUW+azT7CGb5TxFxFfhf75GYi+Gz8XBQyWVzSHkqyEdsPZkyvQYk9r
	 WNVMKTDIswMdxE6yWIZYRGJ0PGimYaOvt9JxFhKP0oGGWV+anLlk6M/fNT5K3uKbeZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438445;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=csr5Mu39YjjMo7mMwsbEme52MNhewTPJVQdUNctIPvU=;
	b=J2hUZ2Np1N9h42P0LEEOuwqMfJSkBdXvNG/UCPsxK2KtbNfdP5sjDbOyfrlldXvkVimW
	 /lYKt1HnQZPIuD0FuBAIChJZdVxVCdX3zn0t/tWmgS60FjHgCmaO0X9PnZzjYjONHymEO
	 oaCWY2KKjEg8MumYNlI7E5TyZIGYxPnDHJlowGFLY2Jp0hZtZGoC2Q0Ho7RZf7LjyJvcY
	 6qExaL1ObqGcDTqd7duMDbGyegI1X76Vm/+OUMOd/aU6ZmbZdM+tHe7wWRqL0A5rulBYM
	 aLIWSH+1pjZywuTznh9Q1K0PSACO1u1+kQY37z4CliFIafcaQiB0Z1exUWioo/WBRcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yasunobu.dev;
	spf=pass smtp.mailfrom=yasunobu.dev;
	dkim=pass header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=R5QDngng;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.172
Received: from mail-200172.simplelogin.co (mail-200172.simplelogin.co [176.119.200.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1524606A321
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 16:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1524606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=R5QDngng
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797438443;
	cv=none; b=reApQN2/TVBDix0Z3+R6qgRR0ywCLywzkj9a+HGf5KT1xnCTKnGn53kcP1bBNlHtS8SeqfntVpaNrh3lv1GiHFnIHrI/3b8lSI0SmOdIH5/X78LC0GVUoE8pC/+GBp4Jnrydhxorj0idHg80e+M5ItVilqowS4wbo2AYpWPMZe02mHEis40MlTSwLo6AaHX+fgcQUJMT2Qn2odAxMu7B4TV3QlbVWzY1+r7Vob4bm2GA5JaokvLiZd9Zgive0fVW6RfbDjBlBhuMuxzzPY+S0pLznZj7s5F4tjiW2we3TPhwYpJYbW069Rbj7izfmBjKdKOJ/d9ZK5iCDv5Tr428tw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797438443; c=relaxed/simple;
	bh=csr5Mu39YjjMo7mMwsbEme52MNhewTPJVQdUNctIPvU=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=02bld9jrNXQdB4Y1Dqqxb8bPnYVcOPbr3EI6ocNqS4+fRGj6BezW7q8weVWDUEKn+kRRuOcO3VcpGrYAs/9iSPHG69touE/ZKFNO8R4AYs77PM1PVXkLznUCo0PzvaiaGAv/oCseu87BUH+Xdjy8AFExnzlMd8cTDN+qzgCev04lMoeItgb9LhgraEgdnlM7f4XaE07Hg33sKEeyAtFnRKzvAp+WNqnvTAEg459bX13x1yFlupo0ssZMixXzZniiojGn5LSrH5Spy67dBAhSp1sVEkl6WLHVLgJ8PJy9tyN4TmcIjEj9cCXIkrPBrRL8r7J2hH6jWQOU1jocrjjreQ==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yasunobu.dev;
	s=dkim; t=1797438442;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=csr5Mu39YjjMo7mMwsbEme52MNhewTPJVQdUNctIPvU=;
	b=R5QDngngZCC+J0vjT1uo6yXRYtj4wE5/ttaVj7Q3sKFUvaY44atcD2pALKk6FXWEPlb4qP
	9TezOsjnnwgvOMu/unzJxcMO3H/lnVrE7HyKcO6/qXTdVbLMAwLKgkANfSAASfiviHNJoX
	kF4Na23YMOcB4gQz+NhGBYA3xdoF5mE=
Date: Wed, 16 Dec 2026 16:27:02 +0000
Subject: Re: [PATCH] media: uvcvideo: Batch StreamCam unlinks on ASUS ASM2142
In-Reply-To: <20261122235325.3526f7bb.michal.pecio@gmail.com>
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
From: hi@yasunobu.dev
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Ricardo Ribalda <ribalda@chromium.org>,linux-media@vger.kernel.org,Laurent
 Pinchart <laurent.pinchart@ideasonboard.com>,Hans de Goede
 <hansg@kernel.org>,Mauro Carvalho Chehab <mchehab@kernel.org>,Mathias Nyman
 <mathias.nyman@intel.com>,linux-usb@vger.kernel.org
Message-ID: <179743844206.7.17114872811555218692.1866939845@yasunobu.dev>
References: <20261119-streamcam-batched-unlink-v1-1-076bc02866c1@yasunobu.dev>
 <CANiDSCsdaokL_2u_74b3ADT+U8TXskK53+k+hVA8D+PtttYEZQ@mail.gmail.com>
 <20261119141956.2f320b1e.michal.pecio@gmail.com>
 <8OGwIX2InBIZLL0RsWH226msVLPVT_WeZX97FkNQlcT6-tIFRIfbaRk3oz3T6HL94zMzJN8SPqRaL7tlQdpunveTxdM32YD1sNjzena0cO4=@proton.me>
 <20261122235325.3526f7bb.michal.pecio@gmail.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1866939881
X-SimpleLogin-Want-Signing: yes

Hi Michal,

Sorry, I replied off-list by mistake.
I'm resending with the original Cc list.

> Maybe it depends on burst size?

Yes, I saw stalls when a TD ended in a data TRB longer than one burst.
My StreamCam on the ASM2142 uses 3 KiB bursts on alt 7.
Splitting a 6 KiB TD as 4 + 2 KiB worked, but 2 + 4 KiB stalled.

Splitting off the last burst fixed the stall on next-20261215.
Event Data TRBs worked too.
Batching URB unlinks as you suggested also avoided the hang on stop.

Are you already working on an isochronous fix for the ASM3142?
If so, I'd be happy to test it here.
If not, would it help if I posted the last-burst split as an RFC?

Regards,
Yasunobu

