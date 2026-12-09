Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824465;
	b=3YuEuHQOEyCW8QjNk0thNWND24DlGDZDjQIiFgxkjVfdZ8TVkqBMYwLHpnxqikNdCkmh
	 mhBZ7HngSplS5LDR/WvFfG0RNUiUjUncq4tDVWGfRCq6+4haV2sfOQh4xIrziN+5Ulpqe
	 Skny/4iHIJ1LEPAmu1W7BH+GOEfaSSuB9qAxr7gthSnFdbMaSVnb3J9ePVe1b54J+TXd5
	 HCBLzmAxTkufTIVyGoGDySFuYu4+bXE9+zX7cQlIeGtxIXx9hsYFJoFjVciwnVbCv9vvP
	 ONBz4O2jqZoklU/ABH5UF8ybV3t12mNugxaM6todI4BzQKANt8YosKExY6yVYddgXqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824465;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=rCby9iaqWvnu4FqRIpHgD65dFhnYb3BaYZMhyngXUnA=;
	b=b6lllHBiDHrqvUKPOJkVbDoROPnTM5VUX8m5aZ9pgKnC9Yex9zFIoA+deaVBrqmi3Xcr
	 kFaI2fpxBUGt61Nch1QV3kgAqnwfGAOkW7JAqNiRKRDtBuJgxgMiPeiF3JCdtopwAlOrc
	 sCDiBnQ70ZpQod0XKnJDxNe+e+9aqELGRU+MaF4cEZbF1RcrNcRPWuCcEavT/jSgks+VM
	 2Fhj6ltvEudnYlgTBsqg9BFRXzo3cko4pcp/fXvC8jp/yGsa+E9o77e2vwuEsH8YFoS12
	 w3jggTHDwxrUK+0N0tIAFtd8X+whIfMXo20zRFrZ9fwTslIzCXn5J6MgQTBSFJ4O2ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QzxAGvWf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CEE606A31D;
	Wed,  9 Dec 2026 13:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QzxAGvWf
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E45AD202155;
	Wed, 09 Dec 2026 14:54:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796824462;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rCby9iaqWvnu4FqRIpHgD65dFhnYb3BaYZMhyngXUnA=;
	b=QzxAGvWfsD9x0SzfL+aNuq7oW2xMx2fmBVjeo/+ZH86b/Guq2JBgov0tU7ev4sdf7945lc
	oYCVWHiOUem6bTBrbXq2oFP5DxmDbP46ntOrZIOuXA76Z7nB/BrK3g4Xq6GFw+VQRDkYFy
	nunIIpKPXrod/slJOjU0gSza08y6OkoHgYwyNvZs3nf8TYLdZYmmwWsfkzxo85pFG6elso
	eudjhzwB/QMKrwuD2phTyTck4yBhl5wDp1qTaTi9oz2UydDqYFduidx/hezUWnLDUlL9gZ
	9Bh70F8QgrnedZclZohJLnv+35cWsjat046dQvlfpr4qO3uuS4DXyMZqaPhHgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796824462;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rCby9iaqWvnu4FqRIpHgD65dFhnYb3BaYZMhyngXUnA=;
	b=ECsy6RmYUG3BIpu/HTkKtDxb+x54BSJPxcUtPMB47+hv/twzlSlfDgbeKRzOrsKV+FH8cG
	j5tn05bBqxFg3ip/rcT9FM/iNaBR08G1Ehgo4IcAzlHDPc8FM7ENDEOFvlD+59TIq6i7f4
	X56OP9i5yl4wUlrslLVBisFIsDcYoqGJcDG0C+yqcnjW/HCni6bednLXAy7on2j/3R371w
	ltzfpQRcgpNKmaQnjHss9f1AfT1Sz3SvgEvXOkMVIPPRlKyBPOvju8Qx/rxkSjHMO9PDnl
	PJB2izE5MV666LAw02epUQMEKybiUGK15oaRmVehjbJL+ofvxwGbYtEA2U3VBQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796824462; a=rsa-sha256;
	cv=none;
	b=WYYk+poURvD4cDabhanmE7IvW2T9xITGKy+8FAHVVz+VA0SbhctWlGhoLEx9kIWSat3gnS
	1ij6p2ud1fNAW3mp9iu9F1UqUn24i48UHdiefI5v5c2htViMeAr0JEomiq9IGSO9sTnKB7
	h5/7XIcM50YThohrzNv+UdFnN8AkPyu137WgQFEB8CAhM151NvNCEczp6pMSeLaTUHkdkI
	yfkPcwn2PyPVMoTUzrmKHCHdj59k6wpiL3TM9XchdkbbXbN5PLmKMgokE8ZhNfywG4kOBf
	gUXpwWIYxOlSyJoZFprYUTZVdCiOJUNXHYBeeFl7q1Q9Fdz97heRxXjjH6sbXw==
Message-ID: <759d0d0f173d5ef0a04284a26e63661178a00c37.camel@pengutronix.de>
Subject: Re: [PATCH v2 3/4] media: v4l2-jpeg: skip the rest of a
 quantization table segment
From: Philipp Zabel <p.zabel@pengutronix.de>
To: aiyengar1990@gmail.com, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans
 Verkuil <hverkuil@kernel.org>, Mirela Rabulea <mirela.rabulea@nxp.com>,
 Ming Qian	 <ming.qian@nxp.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:54:22 +0100
In-Reply-To: <20261205-v4l2-jpeg-dht-rewind-v2-3-45a4131c9c7a@gmail.com>
References: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
	 <20261205-v4l2-jpeg-dht-rewind-v2-3-45a4131c9c7a@gmail.com>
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
> Bytes left in the segment after the last table are not skipped, so the
> next marker search scans them. A segment that ends in FF C4, for
> example, fails with -EINVAL.
>=20
> Fixes: 50733b5b9102 ("media: add v4l2 JPEG helpers")
> Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
>  drivers/media/v4l2-core/v4l2-jpeg.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/media/v4l2-core/v4l2-jpeg.c b/drivers/media/v4l2-cor=
e/v4l2-jpeg.c
> index f900e29f9a84d..3951e4b56a32f 100644
> --- a/drivers/media/v4l2-core/v4l2-jpeg.c
> +++ b/drivers/media/v4l2-core/v4l2-jpeg.c
> @@ -470,7 +470,7 @@ static int jpeg_parse_quantization_tables(struct jpeg=
_stream *stream,
>  		len -=3D pq ? 129 : 65;
>  	}
> =20
> -	return 0;
> +	return jpeg_skip(stream, len);
>  }
> =20
>  /* B.2.4.2 Huffman table-specification syntax */

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>

regards
Philipp
