Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640915;
	b=btlA24G1XR4ghxcVKw59C7BHNA+QaAKoFUmiUseuKZDxfHFvXQqpgrZJZzcdkdReL8v0
	 48ZT4K5ZZcsBB3oq4+SF55aN6v4XTo8xI5TddA/t/1q3P5xOhPVNPSYq7OfwjwgZfQZ5K
	 YC9/B6hZakibvpZJ5bUSZVbC77JbSxvmdoxxgQIQFNEGGdrF90Hi3covyoo/lxRuZUaQA
	 ZPw9/CFi88t156NE78N9bVBHcVEsz/pVa0J+AquI6LIokX6m7l2datibLVOkpcX8r0de4
	 QfDr4STQTO8xnyd6CXiuQDDunhd0Mdxakha63pTburZ19EZUDsNj/+w+r55alBttgpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3RS+P287uKlEMk2hy7Gau6s+Ylv6wrMtUodfaz3Dn3M=;
	b=NFyhc0KOH8FbJAlDP3fseR72CtOhUgGaF1bfJLwgVm1D/tNv5M2FK/sJnTMv3RjLLx9f
	 5pV9+un4tFIlsUQGvCXnluobfYYZOnV1hU4cIoTc4TG/r+4LJVs5YziGwnGrfMw1QhJgy
	 2C8XqdTx+ddOQdEHezaXicy9LxHanIWXkx/9L9QkEm3sHJnascH9nnMhPdO5MSqG5qU3B
	 24djKEiq7urwUzoSROmkR3/7wLtJWDZZXjHJrDTQNt4LTN9NQyIDOLcx8UKytV+TdImj7
	 8rPbdl16FABB/HOrk2sxJZOgPiGAODACw/vJYkkhB5/Q28s/XGNkifQGuoXx93e2/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3lalb6w;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6E5606A322
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 10:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3lalb6w
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1682993b3a.0
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 02:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796640914; x=1797245714; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3RS+P287uKlEMk2hy7Gau6s+Ylv6wrMtUodfaz3Dn3M=;
        b=Q3lalb6wE4UQXllhZdka1yhwrSEElxMV1WEbgXP1HNIUCrPCS8DsSWTMXL2sEbvIob
         ZFzL5e2oLssJ/3glrKPZ3p52jgD7Wuqn6m88ZV9GkViwBSNPM8JHg8/wdSHYwhk96dcz
         vvRm5AZCEFnK+MW/tDD8qA9dw4MFmSqNFBHAqaS0kf3G1zyAIdsi2hMS/ew9FwFYPJZv
         cYRaqqiz4IWJAwvrjQh3hEiBTcM00qO8vfrlm6O5LvrB4XD9fxDUkEWKjTK/MbxToyLH
         NedQm/mMu9PqOnFQrT8Z4pyPk587Mp4Kn+ERaDZJsph5hHTBdH3+zLfmav8Brw3JZrTw
         PaZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640914; x=1797245714;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3RS+P287uKlEMk2hy7Gau6s+Ylv6wrMtUodfaz3Dn3M=;
        b=om5M2OE1jwzSjWZoEeRK80TchkoVUYF6IIHfqB4GSGyHXSCiHYp8vXkhWHAZvAshRd
         8c9V7btlrYO2zyVpdbOMZprUDSE+5mwFGQK+j4rr66r2rCv7f+wqYkJayFpSo8RiqfGz
         dgMGCWNOLFOU40/2eam6a9Q9NcblANWpQFAodVMTk8CtOSJTlg2tTA8hJnfs4eIp2hj6
         bSBX6NO0UEPkM5vcXTzt5eh9IOt8OoSltnFpK63rVKyEUden5H61+bmMpyvsQdaKRE65
         4jZOe/XpEO/adSNfBO8Xlzvmw9BXYRbQaNea+NEvjI9fVlxlfEyvjSTvkfKFs68+5pEf
         eZKA==
X-Forwarded-Encrypted: i=1; AL+hErE9R7hSmbo0UQuIQEPZoL+HY7S/Zw0Tju8gWVDaoZATOVwZ4icwMV59uvXVeOxbPlbjRHUgQzeA+zKgwQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+rRkq4G4yZlcbeWM25GWML847LJjPf/0EJH5ZRMN0/75G3wT3H
	fKTl8yVq67wAPOKT5717yKmiEHwY6ijAaLKdUx1LqzZoziUxgD4LnsJs
X-Gm-Gg: AZFdTZeP3QtWndNLbhrW1MKpcnRFJk0emNarNxb88Q82ymyU8lkeGdwwB9YbNv8tUy9
	dssjyfO9FohF4OAa7leC3/rWwOuF06WcWuDF6Qo3tK7ZA1bCzC+dM2AIcSmyKIJME3mFuqms1VL
	82dmrycg2K9j0UIRl0Dpj4WR9X7s6t0YVWu/MNYiZ0Y492ENRyKR5+TQIu7WkKSonOifV+c6ulv
	7BZiUespskOdDb0Yq17prm/5qWy2xtiJhbxfN4JKURAINRgKkGb8W7m1EDiuPJvYhXt13Ju55vt
	WJDJ7MET6+csIv6hVG3kQR4sZ7d991IWlTA9r3wul1VSsXfmUj/KabMOQpnmGNLnX8f1Qpt5UQ2
	KwyPfH7EFLrgX2Ynci6xQG4+HYAlyFNnriLoBFP7U/28NmN919zvl7P7NNNtVmmy5n6+0uRFWXr
	mOb7BQdL40k/C7eVvZl/kmfnXExbwNxvwM5/DuGs8P9kRCJjvbKmiu3+CSdwNgjMrothtWUBt7S
	TlJNHuqBGvIF9VhcIhPUB51uqbxpLUzl5EpEbSK9n3y9QMt4EagKoGs2sp3/+UlSP9m0JIIoJgm
	5sFQYg13R5H+clrhD4SEBvxb+vETdrC+AArZn4mT21DE55OnVWhde3JYUsbTwhvtyWLEOWnjZ71
	pld16sxp3fMNO3VhhZe7lD/jv
X-Received: by 2002:a05:6a00:1f13:b0:8e0:7478:9a49 with SMTP id d2e1a72fcca58-8e074789eb9mr3167366b3a.13.1796640914042;
        Mon, 07 Dec 2026 02:55:14 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0f87fa18csm2122526b3a.37.2026.12.07.02.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:55:13 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Markus Elfring <Markus.Elfring@web.de>,
 Nas Chung <nas.chung@chipsnmedia.com>,
 Jackson Lee <jackson.lee@chipsnmedia.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: chips-media: wave5: protect instances insertion
 with irq locks
Date: Mon, 07 Dec 2026 18:55:08 +0800
Message-ID: <179664090842.2827242.4898707451731770953@gmail.com>
In-Reply-To: <d3915228-c9b5-4fc5-9a8f-0424c90b1020@web.de>
References: <20261207070100.2593211-1-shunsheng1218@gmail.com>
 <d3915228-c9b5-4fc5-9a8f-0424c90b1020@web.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Markus,

Thanks for the suggestion.

The spinlock only protects a single list_add_tail() call, with no branches
or early exits. I prefer to keep the explicit lock/unlock pair for
consistency with the surrounding Wave5 code and to minimize the change.

If the maintainers prefer scoped_guard(), I can adjust it.

Thanks,
Yaohan

