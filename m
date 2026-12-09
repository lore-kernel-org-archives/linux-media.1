Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824446;
	b=AQf244+daAn7vHTO37aeLT3TtQUgzRIsUxDwhpFb4PP/sJUW1NMmGOZ6Gon5gu7VT/xT
	 iAdvepFTULM4pIqGiCP/5uH3fA76ZyByQiIDl3j00Vh8oyrgfSrCwq7PlqJgzFVRWlu91
	 /DafdKBpBjs2E/K4iwpEYvRfxvkwHvMKWHB51pT9XhBgQHQIfiza7XazUoOQeOTJLBRdJ
	 Cj1h0ReoSP5jdQ9AewodWfIb4kKY3ZQzoeqEmWVfmaQWO2Z5w4VA1aI59Jwt5F47sx+Z6
	 I2EUOUAA5ZsvCpYfZYYlhuK9Jmt6aZMdPkTSTmW4MBeIjwMXTa3nmdOxLfEH78R5++w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824446;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=/InEpMvHLeG9I9w20qXBPu+N+Rc5uZzlY1QRqP+QDbw=;
	b=d586LWRHKCbULC8XSy4Of2ohwUS/UaqQnaj/UNwg1BNM+VzFoPz9sC+Avw0TcjsJM8T5
	 DEabpbM7fCkh3jpB4jEETfWicWGvoq+1nJhK9CBHDxw8SmfXDod1wLx1CLksrL2SEjbkp
	 PxQBprDvhW/X1Q9uDOWc83kV+sTtE/YU9InPrMf8vbI3J0SfG1hq3fi0+gyCvF+QVVDDf
	 ApRZ5frtralsh3tHpy4MmBklWmwFUyCsIcTAURAaI1js7Akddxh5VE3WqxAzucSL2hoBL
	 nZA/EiOBH5ZILmCseKdzyv9+okzioJ6AWXvqjyKET4DyNiN6Gl8WmVgSuXOYWqtZ1nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RGIL5KJd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944E3606A338;
	Wed,  9 Dec 2026 13:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 944E3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RGIL5KJd
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3A4092001F6;
	Wed, 09 Dec 2026 14:54:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796824444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/InEpMvHLeG9I9w20qXBPu+N+Rc5uZzlY1QRqP+QDbw=;
	b=RGIL5KJdk8AzUPutSE9boe5nZnFXWFf1QJvnrg9RgvQUNCskBV2vI1M+R01ic8nI7r82tF
	vClSwEdcznMnBKwBYiOUXM2Vws1MYh2Ly/tjVnYGC4NnarZxaax09HyjLRqkHRcy+7BZpn
	/7Knc/aufGH5wX6JMc82hX/zQSgh7lR8kW5t78zXRkchpOKqhjyiPR4i/AxbFArEp/9y5n
	ujx4ApZaCAiMXMSWM51ACGre7j7JuweDMU1+Y7F/vSlA/C7Py18YhLuMOy7cQFmNRWU/So
	r4kgiDOMwKTyQn0uvcYY9WF0MZh+VnqjhZgSVQXmurGR9AFJHgTTrrzgN+v8lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796824444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/InEpMvHLeG9I9w20qXBPu+N+Rc5uZzlY1QRqP+QDbw=;
	b=Bagg9qA0SMu6goJnRHirOqte100CbZjoD0Z+TiyQkSOvHCk/v5hX76qA/Q08CvSLq2Qwqo
	6gPLuZDvP0YHF08xKupJkb7YlgGFg1TAsj8AqXMI4cvPnI/i5NmudnNm4gpx2p8s+q987G
	23T4/qJT4SVuy4tPUde8ZalS8MC8+tczovMARu9pz6ji3FitNmqUQm/IbtxBwDsB3B3SYC
	a9NND8N428D0KQnB4aw1z2sV7z/aEyGpSfxaRRVdij2pvu46h+xsU/QXuIOEGmrs0LiNUi
	P3eDcUBKaIlRv8vASxZFtf3WCZHtDwLmTm2+R+QOZEwfPYl9cTKtckjh2s5Itg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796824444; a=rsa-sha256;
	cv=none;
	b=JX0KQZXvBlpFtjoWQBgYA2S6J3gwJyAQ8v+U9w/CvIynHbEE1fotxi9AvOv05MtomuAS6V
	PvhOf+s0tEiDk2XAh4c4//YQSc2YzKImJ/awggo/TXVmsEgkSUf3BRnjM68NikHRi5hiBV
	stVDpc3quPXk90TkrgsJS2IAqPebUCmMdhwgIVWEQedwqohh2shP4Uw0hSVIKzkHfW8YFL
	fG0CEaa+Syl6FKoLCc5qB6dJYERYorn6mlGsaRTDvAnkXxbD4eCFSeRB8Pm1TxdYTitTUk
	wlDtsW6XhbC7+jYhCu/53HkKppE4w2XtQDPtbvT89w4evguvHB7MUmuTg4wLDg==
Message-ID: <b2204188c77a96b33073f12561cfce1598d19815.camel@pengutronix.de>
Subject: Re: [PATCH v2 2/4] media: v4l2-jpeg: check the segment length for
 16-bit quantization tables
From: Philipp Zabel <p.zabel@pengutronix.de>
To: aiyengar1990@gmail.com, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans
 Verkuil <hverkuil@kernel.org>, Mirela Rabulea <mirela.rabulea@nxp.com>,
 Ming Qian	 <ming.qian@nxp.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:54:04 +0100
In-Reply-To: <20261205-v4l2-jpeg-dht-rewind-v2-2-45a4131c9c7a@gmail.com>
References: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
	 <20261205-v4l2-jpeg-dht-rewind-v2-2-45a4131c9c7a@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sa, 2026-12-05 at 09:24 +0000, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> The table loop only makes sure that 65 bytes are left in the segment,
> but a table with 16-bit elements takes 129. Such a table at the end of
> a short segment is read past the end of the segment.
>=20
> Fixes: 50733b5b9102 ("media: add v4l2 JPEG helpers")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
>  drivers/media/v4l2-core/v4l2-jpeg.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/media/v4l2-core/v4l2-jpeg.c b/drivers/media/v4l2-cor=
e/v4l2-jpeg.c
> index ee2b4d91d6086..f900e29f9a84d 100644
> --- a/drivers/media/v4l2-core/v4l2-jpeg.c
> +++ b/drivers/media/v4l2-core/v4l2-jpeg.c
> @@ -453,6 +453,9 @@ static int jpeg_parse_quantization_tables(struct jpeg=
_stream *stream,
>  		if (tq > 3)
>  			return -EINVAL;
> =20
> +		if (len < (pq ? 129 : 65))
> +			return -EINVAL;
> +

We already know that len >=3D 65. I expect the compiler does as well and
will optimize accordingly.

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>

regards
Philipp
