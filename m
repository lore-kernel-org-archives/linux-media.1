Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890660;
	b=wh3RfDGRQykmX4cO+/+4KiO4loKAaCTQp0S1xhYZWJGIegqu5RFIUM2KddN3y5/JfbJT
	 si61qnyrySbVujOAIkVdG9BrA/3hs+haf/7cWThvZU2H73ezEsB2Abx8rAkdPnZRr9zYD
	 IJiPWIkb4UOXqGlc6IAUD+n7y2Q4690marcN9hPbL73Eiiw5/+ybtVOoTu6nMaEoCJOcm
	 BiqI0skKkVN/2zcElkp61B9TPlYNHdb5ZuQ8zIciIBN4P7Oc+C8lR9GCXxi4cPgug5peR
	 y3sb0Xmww9i39lxQWwzOF9cd0JPuzPqTgdOlhcYkTBtolIITLpPltPIpppkwpUgNNEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
	b=fim+EFHuI1X7H1bmJrklvVr00af/Fd36XG5Z/nXwMG0vx9Z1r7KdQNVzVnk236byzAqi
	 v8j5uU6Sq79geYK4UUEB5uzbiQHcEYCVmFUkUmm6zbdtCLp11wOs6ReinVRmv5IsLpEjs
	 d+AQGXBuCLft9lbfUyvKmMB83BpmDkvL+plRXh3mkYR+ujZvZ9AV3ii45QrDz5ydGQYXc
	 w/GjBczYPHfVQ6/bITo75TVh/kAKYluvOHyo60GNAtAc18A5Hf0v0fNkbhRRY7AGmKGWl
	 zi+y/7BdWiFHDbKHXlGH4fo3SIRTKxNnXPrWD9WaHvYlow4CdfAhsk5NQPKOKjmZKlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKk4OMOF;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B6B606A323
	for <linux-media@vger.kernel.org>; Sat, 28 Nov 2026 18:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B6B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKk4OMOF
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso70018785e9.0
        for <linux-media@vger.kernel.org>; Sat, 28 Nov 2026 10:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890658; x=1796495458; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
        b=JKk4OMOF7lF6Ygf5hAJSjz89iQYZ2kfxj5EcN1Qi9ltt+6/4VBz2Zgv1rit5iiso8O
         06RUG/tOnYzgutkzaiTAqi0+935a1HXpMouCUhq2HzUmZiei2Qx1xSjNbhc8Jx2aXsJj
         llv6NC3rL2qWLJo4byn0XHJQIUbPoLxi9mi6zYkc+jHYjCr4IntaDIPkUGyk4vvIKE7T
         aoS8dBDRvB5byLyYibcrzWXUYqI18RfwBNYxsjkFiffEKn8p1XijXnVlNTLv31zwm3N7
         Xj7t4LYkvBgugHpkre5tBLAfxBwQ8QhKXknAED8M0huWCHF0uhNS1mM9ANQT3MBDUvAc
         tRmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890658; x=1796495458;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
        b=hdCtKSRL0U/UFRAJcIEbnssqhQ8/vItzqviy6eR3seD+gEbu2b2LQuFVDQ6mcJcJZ7
         r2IY9E7SK9+MgO1DQBOMs95h8AzQ3D3ENcn7s/sEVhIC+NrYBNZJ/Ju5GTpzEcWnBwfN
         ko5WRu4qws9kyhGCmMuGG7dvVD4Cx2xN0t22HkSOR0Sz4cv0uEY4+HiiSw9FHSNujFpL
         RcJEpDgfSO9hZalkb/EkcABK+0uuZ3pILuIR7vJvjMmLWM+AGW9jVc8clbi+Pk9rjvTn
         Ox3WXjTtYm+FioduDdpqk8Pg2sfaqxRglIB0oswXxVaeDJpYaVluqMf7LbC27wF2mNPE
         nD3w==
X-Gm-Message-State: APuU4Z9SAaMG3BWjSgh8Z8nI0hKI9TqG45rK7Q8o1qvSGKyx8tR+2ikH
	A16hJzPrshy3AR+UhyfcT8XjNueMXQuflzF+ur6B3u4CgeIji1DaO18c
X-Gm-Gg: AZFdTZd0zqm2LymA8nYC4/XoJK8MJ9GK0ZJXo1nXHHvkSaMOcJidy1Yg6XTnmLoE0IA
	AQ6Ol9Xa1gYuWE2IKI4xUP2XyyOcBJVnfa+CJZYeeN4XHYBv5OYQerY4Nb0SHMM4ZGpOjQGJYXf
	N43H2gha16ujBe6kuETn/2PX0eb0ih6cdpQfm2G504aStD/lfHxleq58jfsUrUCSYLFpeLCfJyZ
	QRwZrlr2sFMROQ+slwk31DqfCip41t2oZwfBytMov7fKSG4mjZiAtMFYoyEX17YnNA8oZuOknDg
	IEgnsTe7y9N6G6FfbXoXYArXPBrUxva2oDc/WSfb+CKfoYYW4cRxEh/CKgPUhO96F55MEy8cS/P
	gBOJZaaGcbw/Ebps4GaE/JrWqixv5X+WbjsF/t3SlUrgOAlbNdHhYYiryGHERX89s0eBaJtaRI1
	8rBpTZ5q5S7NsQp571QckDHCEy4Z9QapB3eLcH+8ApG9nUNuaji8K++lg9kFytWw7PDwzvaIFH5
	kj/8lIk+mHacdgaumJWWeHp7jH12j6sUcvYHR+ARQsZoPl6pk/U8dsht3j/veuYYZEpkr+u/r7j
	0Mb+EyIzPJyK45KMYlrSjhabVb+1LChBBbi2hvKVeLtzc8wa3eZP4eMMXMt+4rHm/hyKkYPVmM3
	zwNinop+jo2h5uEWg2JzyvcqSBnNfFEc1iOBavx4k38ZrP2nb7ytRGcJJ6yRvpZWRvxSk6MINUP
	RwDgIaodeu957dJJx/035aLppKW9N1mT1XTzwghL3DnUKM5mJ+DeUUwm2LaykJw1CdFM6Y2QcaS
	10LKXQbJ+7LOcnbKHyuF1Lw2Q==
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr690441835e9.12.1795890657825;
        Sat, 28 Nov 2026 10:30:57 -0800 (PST)
Received: from jernej-laptop.localnet ([2a00:ee2:6a02:9300:bb69:6bcf:1b11:e85b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm772328825e9.1.2026.11.28.10.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:30:57 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, aiyengar1990@gmail.com
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH v2 1/2] media: cedrus: fail buffer allocations that do not fit
 with -ENOMEM
Date: Sat, 28 Nov 2026 19:30:56 +0100
Message-ID: <RfFbI8ONQVOfjM3r1bq-gw@gmail.com>
In-Reply-To: <20261128-b4-cedrus-generic-fixes-v2-1-af8472be660b@gmail.com>
References:
 <20261128-b4-cedrus-generic-fixes-v2-0-af8472be660b@gmail.com>
 <20261128-b4-cedrus-generic-fixes-v2-1-af8472be660b@gmail.com>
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

Dne sobota, 28. november 2026 ob 18:35:52 Srednjeevropski standardni =C4=8D=
as je Arun Iyengar via B4 Relay napisal(a):
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> Behind an IOMMU, vb2-dma-contig builds buffers from GFP_KERNEL pages,
> so a buffer pool that does not fit in memory invokes the OOM killer.
> CMA allocations fail directly and are not affected.
>=20
> Set __GFP_RETRY_MAYFAIL on both queues: the request then returns fewer
> buffers or -ENOMEM.
>=20
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/staging/media/sunxi/cedrus/cedrus_video.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_video.c b/drivers/=
staging/media/sunxi/cedrus/cedrus_video.c
> index ad4ec3490775..9b2d24e77fdb 100644
> --- a/drivers/staging/media/sunxi/cedrus/cedrus_video.c
> +++ b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
> @@ -602,6 +602,7 @@ int cedrus_queue_init(void *priv, struct vb2_queue *s=
rc_vq,
>  	src_vq->dev =3D ctx->dev->dev;
>  	src_vq->supports_requests =3D true;
>  	src_vq->requires_requests =3D true;
> +	src_vq->gfp_flags =3D __GFP_RETRY_MAYFAIL;
> =20
>  	ret =3D vb2_queue_init(src_vq);
>  	if (ret)
> @@ -616,6 +617,7 @@ int cedrus_queue_init(void *priv, struct vb2_queue *s=
rc_vq,
>  	dst_vq->timestamp_flags =3D V4L2_BUF_FLAG_TIMESTAMP_COPY;
>  	dst_vq->lock =3D &ctx->dev->dev_mutex;
>  	dst_vq->dev =3D ctx->dev->dev;
> +	dst_vq->gfp_flags =3D __GFP_RETRY_MAYFAIL;
> =20
>  	return vb2_queue_init(dst_vq);
>  }
>=20
>=20




