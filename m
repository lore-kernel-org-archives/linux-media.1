Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141278;
	b=aVNU75BSWP2bYzF9IvMOgMN7VzaWgNLW4Lw5BDFE++WCVYf3ZFOJUSLQP5Jiu3h5pw5a
	 YS8Hl+kuHUrkc1D0QQjKZU1YKiO4QKDjJyIPjMMqR3veV0kdmPynJfQJkWlAQnKj4/a0D
	 E9gicaVKTdvWZKakmewcdyQ8wQiHIp1Jpn0m8fPKztI3cfXm+NjXqoBVfNqEaTeHfjdoW
	 dUz9TLDIBetIVWMHdWoXsK4tj7EGHg+wmPh0HOAkER3JzuVGipl5E2hhX27fheLk1U0k3
	 v5HNNghmv8D0W0POuzBLVyEQ1edyaBy671Ma3RrqDkekLhwswxgDGwPooVTt4NFwKDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
	b=eFa5+dPHBW9WuOgpsgFM8ncysqvDzSspvU7mQevZT0XzL4WFh7am2tLuGLDV8naZRXeU
	 uQVuJF/rbLIqVwFGy19XkDgSwwpuveYPrL+6DIWy9baJMS9lxUMnwxw+EPBDVUh7KoHqu
	 3PLdEcKQ1Nv83XV9d4ogXJK2dIMo86bjcw9GAy1mbjFGoTdNS1fbdsfhE6tcQejIi6+gt
	 vEd8CSvvGgAEVJe8rbK2KORBFNiT/F0jIVXS02Pm7JIoDXq7wq7EijxGnq1IFcrzogt+R
	 5O3DYHB5NjSwvr9tqoxKQveKzLi6GGRE6b/yNeX99hlqcl5Madl+K8oRqgFH4YVA0qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nROegbHa;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98914606A320
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 16:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98914606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nROegbHa
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso110526375e9.0
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 08:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141276; x=1796746076; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
        b=nROegbHaPVrDi3XikG8EAqtFbku/hbs2eEV2nM4ggKcutZV251yJXtfhWZoAmJ3o2G
         ieBP3hdwS9rgozgRrqJe6ABfhkZtEJlsD6R81bpJlN1sVibVJ9flK4N6LwQcNWajx/+O
         aWc2oTJ7NLqeQRQnpXP/1Lvpvbnj+tGRCVzViV/Ucoo/svQ1ihCSkqiAjJGMn35AQBig
         bkD1DBkhPjOo713EJU2Ith6hf070JUcmR38BINErlOQIpQ3UluYGrJYySrb1ei52jYIr
         HkJu1I3OWZN+IhgDa9IhOSyaxQ4aZIWwJr2qO+X5zc45TojjSODZyHVsC58OXrRrJwZG
         +SiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141276; x=1796746076;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
        b=MLRpQ9k12ZSsODc2L14AjyfbhJtViyZiQ9Lvb0lePz7+ZyRjBOQjJ8POGLpdsV/7Tp
         S/0ftQ3M7OCjPSO1fKshzq32htYgTVXvV7qpnI4u/oMquWZiP7JS74UjYBMsRrKdhIt0
         Wr0nbLndWZIozpiaM6mGz61Di7WZBFgjp7gX9JIuSUyu26WF/HXtO/RCse5nmwLfvLUW
         YCppHleyuWAFv8+5awo0qVegYObovUKPK6P6PNd8q+XowZ2sG6yrtNQPB4t8PQNjjzsC
         sc43zKoMjA+CkLZwL9vVb2qzRClknovvymvOhnlZm66M4zigsihc1LfX42izxvgjmjEU
         cuTw==
X-Gm-Message-State: APuU4Z/ydggbDZXQmuVjwJu7OS/qkWzJx7LCt705B/OCW9M6bEMF34WV
	Brtf/RM/DS5NsWu3G88ga7qrV/AARYcnm6uy0flwRZQt31ykqqfbXHyu
X-Gm-Gg: AZFdTZfsP+LAW9AJVG6ffsQonSyuiwUOg+4/yCuzla002+e0sh5TW8VMSZ9f2DJWfmM
	2/mKj2ej36BH/JC+H9oH527vUxUIEpW6Lyyv9eBQW9YGCNtTqa0IihFPpPll2DL5NNUDGyqGC/H
	YbVD4+OjNge6bkLwpLrLPRGaCJT5+ct/3J8Ddy9HIm3jRAHOdckF9uOxQknAnv9HRKpZX1v0twD
	8TTguF/Va1BEWuoOC32CMJy8BMSIkKdsj/MKc33oDlngMfLxO8Cl4JYELN2oAED7VROKoZDknM8
	z3sqh7tHHnGC/PGnRLLfeOlivTONwMjA+uZFE+Yp0unrtJ03R4q1R4zp61qyNiNo6AwX5pYNkoZ
	Oj3CGAQZ+Ue1G3OvjE+ZMIWOQkC7GYMtNb/FgWNf78ptNsIH+uqmfzdgSKeJzjgyE3F7C0iDI0/
	qL+d9r+Z6qgTxC0B1lPc02yFbfOiNhoF1daRWENb3yEAzxDS3Iop0FL1NbxKd44lCuZVSu1Wbi+
	Kptn+YYyJhlTavhJvdQDva0/nwmPtH/0uWJUl1Lpn6jo5fIcjwnkp07gEUK2S/3QIs7ITAm1d0y
	C/c8fdBJSf/CmdjiwzuyxuQ0Ejq5pBKX5TEKGDFAnGJ3QTosHEmGYVTHV1kNbMerNPyhU+h8Zcx
	5N/Qw6W3tvzBOkaEIwIiiyjYlqt8+ewTFtW07nYqTUQK3+IGjxku7PqjsMWktp3NDmoxlkx/SsW
	za0sR1mlHCfIVcnhHC+LqNdEL8r5i/FiV285rChTvjGu7tTwMAuotcNslqOOWOOt/TyTDS9epzS
	PYPjVFIARC0GsPE3unUZxseBhCJhPF0TJ5tIDGFhWhsba2/pOB2EEFWsnHlMnap
X-Received: by 2002:a05:600d:6512:10b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bba3e35821mr317243445e9.8.1796141275814;
        Tue, 01 Dec 2026 08:07:55 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1038567735e9.8.2026.12.01.08.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:07:55 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, aiyengar1990@gmail.com
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit reader setup
Date: Tue, 01 Dec 2026 17:07:54 +0100
Message-ID: <KlrStotqSi2pajqlEaiobw@gmail.com>
In-Reply-To: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 1. december 2026 ob 16:26:56 Srednjeevropski standardni =C4=8Das=
 je Arun Iyengar via B4 Relay napisal(a):
> Cedrus sets up each slice with its bit reader in device_run(), with
> req_queue_mutex held when called from the request queue ioctl:
>=20
> - patch 1: the H.264 bit skip can wait forever, hanging every close();
> - patches 2-3: userspace bit offsets past the slice can lock up the SoC;
> - patches 4-5: H.265 and VP8 ignore bit reader timeouts. Patch 4 is
>   Dmitry Osipenko's 2022 v1 [1], rebased.
>=20
> Tested on an Orange Pi Zero 2 (H616), 7.3 based kernel, with the bit
> reader stalled by holding the VE's IOMMU masters in reset. Before: the
> H.264 skip spun until a VE reset, H.265 offsets past the slice locked
> up the board in 2 of 3 tries, VP8 decoded until the watchdog. After:
> -EINVAL or one -ETIMEDOUT within 30 ms, no lockup in 9 tries, and 42
> conformance decodes run afterwards match the control. On this base:
> build only.
>=20
> Developed with Claude (Anthropic) as a coding assistant; I reviewed and
> tested it.

Which part of stop sending patch series you didn't understand?

Nothing of this will land in v7.4.

Jernej

>=20
> [1] https://lore.kernel.org/all/20220914150105.209484-1-dmitry.osipenko@c=
ollabora.com/
>=20
> ---
> Arun Iyengar (5):
>       media: staging: cedrus: h264: bound the wait for the bit skip
>       media: staging: cedrus: h264: reject a slice header larger than the=
 slice
>       media: staging: cedrus: h265: reject a slice data offset past the s=
lice
>       media: staging: cedrus: h265: fail the job when the bit reader time=
s out
>       media: staging: cedrus: vp8: fail the job on a bit reader timeout
>=20
>  drivers/staging/media/sunxi/cedrus/cedrus_h264.c |  31 +++--
>  drivers/staging/media/sunxi/cedrus/cedrus_h265.c |  40 ++++--
>  drivers/staging/media/sunxi/cedrus/cedrus_vp8.c  | 159 +++++++++++++----=
=2D-----
>  3 files changed, 143 insertions(+), 87 deletions(-)
> ---
> base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
> change-id: 20261128-b4-cedrus-bitreader-49a8ddfb794e
>=20
> Best regards,
> -- =20
> Arun Iyengar <aiyengar1990@gmail.com>
>=20
>=20
>=20




