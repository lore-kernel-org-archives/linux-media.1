Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.161
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506442;
	b=r6Okyyq3FlL2fF8KzfL5H4mE7UyPtGS7YNfDoQ0Rh0xGhL9GU3qFcf68Y7I6R+QAhEFF
	 G2supjiKQ5gMtZwuMWCMgbTZPWOaBf2nOU3iAXIhXLRdeQBtdLIFfD/vnYHqUVA6uAJE7
	 ve6MhVmWo/WnVXyBzrVFuMDjPG0y39RhscKQglcBnbp92R8xVCIwnflmvLP/Hdhjv4duj
	 ivZvzD13QkrzB2EHBkUHRMU+75w4dWQuN/B3JNIkRYy1tgtJlcK+NWA4bJEdkbPDYXTSf
	 3kn5JlkHvG5P6RPJUAE0X/9I+KmEAut9qcGDDBrFsXinMPN3zemYevFp3klKUpRNoYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506442;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=LpZHtVyakQX80Fo+F1dBeBt1wFfV6UrWPkfTiahvYkk=;
	b=OdvJgHDi0mAJD8HYPWwueNkwONZvnVtyW74YOuYoo7Uidfs2m/qPN33Xvm0kul9f43uc
	 bAHHxF6Cg3VC4Eqh71hTi1dhAkR2rVSPaFrnjmfxVWcYv6Rrfq0fFGlcKQoKbLaq2mOBK
	 bwVptNDWxLkzcARnMXsbV3NJGxIUuaEPAmmWDYxij2D+kHYHZvIc2H31zFYazVDg3UOcf
	 SAClQd7U+dkwVyMc6PrcAbyps2P69Bhtz1vUOMa8HTLjF61r75O9MfZtXp0w4YDmDRD1h
	 yrxgc9KAmqGwaj7xk3bcHbqnMIIe15Kyzq2VUZhyU1PHh2j2JHzz39v8+CDz0HIpBQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yasunobu.dev;
	spf=pass smtp.mailfrom=yasunobu.dev;
	dkim=pass header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=TYC6PzUK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.161
Received: from mail-200161.simplelogin.co (mail-200161.simplelogin.co [176.119.200.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0244606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 11:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0244606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=TYC6PzUK
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797506440;
	cv=none; b=zSqzKSpdXUeFxvebjwaA7WuzIam2RS1mPw1DYWD4IME4R8/qg9+GRzlcKFH8fAmBk7alsb7r4ADzzSepkcXFetdtf7aiHvODjPDxt9eTXJXKJ/6MK7R3CF5VfI7hqIC+2QN2N6ZopKRMRkk7Hf2ykPJNl+k1Yla2D96d4Z9P0pAmXz0tkaupzb8NhWp6wWqd+JnrxVQ5oFp8hpDIZdbtuQIXNjdNQB+eto2iGxeJ/ke4SEh0fjdAb8aTfw56zkPFEXAk1tiEnbC0ZhVLuPt1WiyxsB0SO/+WlO/juOQnmE9iHyLPBWKI4OgYGk4N9uQqBek3+tARLFF6KjCBL0PnLw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797506440; c=relaxed/simple;
	bh=LpZHtVyakQX80Fo+F1dBeBt1wFfV6UrWPkfTiahvYkk=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=yiB/AM3heoT1ySAiYajU2J6I4FW4AfvQ8Hb2nJcCYbuui6V11CvymLEQOeXWFf+jHlE+FDYCrddrMP8nLogavB+9zmfMa+7UhZU0HNXx5bHQ+JsmsEV+8PpmCqY/N9QBGZWEAZB+R7pspLugrGqdADKdLHmEnHhDg4U0ugE/wT+Rc2BjoECjXQanOUQFgfSCzEXh5QX5ZxJxTkb9NcKZtTuVi6PJoMosr2+vGeG57y3o1l/c60bqMAJgoGslUX5YxKhzeTbGXRtuOMXUYKzVZeYs4d+XynzaR2pTk0XW9tHX7pZ4jrGtvlDdNwChjXQmneL90aPD1Bju7ycCWDPnJg==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yasunobu.dev;
	s=dkim; t=1797506440;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LpZHtVyakQX80Fo+F1dBeBt1wFfV6UrWPkfTiahvYkk=;
	b=TYC6PzUKF6ZqBkmBIbEsgbYbAAXgg/TwGDo/K0/bj2WfVtBoyYJ14n0snK9L+P7J+z0Xx7
	rGzDC2oCmZeBy4Ft+AwDYx+3ZbGQfnJ0Xk/NYFlm2qfr++EvHKpN1hABLDg0YZLeCiq183
	4Kbmn7KzzjnqSG3fdvZeTyiuw17jn0g=
Date: Thu, 17 Dec 2026 11:20:34 +0000
Subject: Re: [PATCH] media: uvcvideo: Batch StreamCam unlinks on ASUS ASM2142
In-Reply-To: <20261217105429.0507d8b1.michal.pecio@gmail.com>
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
Message-ID: <179750643983.7.12888382025470596695.1869163977@yasunobu.dev>
References: <20261119-streamcam-batched-unlink-v1-1-076bc02866c1@yasunobu.dev>
 <CANiDSCsdaokL_2u_74b3ADT+U8TXskK53+k+hVA8D+PtttYEZQ@mail.gmail.com>
 <20261119141956.2f320b1e.michal.pecio@gmail.com>
 <8OGwIX2InBIZLL0RsWH226msVLPVT_WeZX97FkNQlcT6-tIFRIfbaRk3oz3T6HL94zMzJN8SPqRaL7tlQdpunveTxdM32YD1sNjzena0cO4=@proton.me>
 <20261122235325.3526f7bb.michal.pecio@gmail.com>
 <179743844206.7.17114872811555218692.1866939845@yasunobu.dev>
 <20261217105429.0507d8b1.michal.pecio@gmail.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1869163983
X-SimpleLogin-Want-Signing: yes

Hi Michal,

The hang still occurs on Linux 7.3.5.
My November test did not reach the affected stop path: 720p30 MJPEG worked,=
 but the 1080p30 modes produced no frames.

After applying the last-burst split, stopping 1080p30 YUYV with unmodified =
uvcvideo hung the controller and timed out in xhci_halt().
The same test completed without a hang after batching the URB unlinks.

Regards,
Yasunobu

