Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824885;
	b=hZ8XKtQJ1rlD7cVEAlpLp9z1NGMRBXhGPCQCieQhbmz7zUprPXHLYAo1TCa3U1N6y5+f
	 NkCKTplzhvfHbivahkInyCSHLnW1zzMLSUsU/SLlZ/wxl3wMRDjlJc3Q/RWFYnLAU834Z
	 hoXRun4W3B0jeYFa64zjlple23SwUPTZL8Cq4GTJSYXKwX882iJcBJramX12BXwdocKXz
	 WHEgyEuV6S8JlGu+hluU/q6XtnvahBFm5R+/u7myezf2XlR1AXPAsd8UxISVDiu411yBx
	 B82QiKj+ANeVZkLlvt7F6/ZBWpzqIMGpx3ROO1jYKlARC/lfsMdAKtOWj6yS77VF/JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824885;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=Rlroh8w6gQ3fEp1H6GWotr7Y0qYuVX3EGW5As/YLlq0=;
	b=izR8XaR6NooNaHRUfwy/30XB1YI8sr1VWjEVw0gBPXS9LMykTCM6Wcqh/Ly9KqrusWLb
	 pIpjsI+pF7NoV+M/QoqWTHd4rvAy0luF5zw/CfgEdWRoICe90kxi07pwlV3fHFzRT1oz0
	 +nse2fdxM4jC5bvnPYfFpqKvjFPD61/ndqWzpj6AFueX1XGaB+hNoMX4LWSUgqc8Hg96B
	 3tmOrsVaopJXlsIjQG4CSOXKiFThfuyR/FyjTgFRqKjWUwH4PCuNJQVu7FV4PSwfdqKST
	 kSbtJzxKs7TRdzTF0f/2kiglfpj+pSUYc/cd/kHlfu3j43Qrn0yH9TGk9dDXaw3M7PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UUSMlbj7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC26C606A31D;
	Wed,  9 Dec 2026 14:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC26C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UUSMlbj7
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id ADD3C201ACE;
	Wed, 09 Dec 2026 15:01:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796824882;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rlroh8w6gQ3fEp1H6GWotr7Y0qYuVX3EGW5As/YLlq0=;
	b=UUSMlbj7PV3XZHMSNrL43bUAR2/Y7SkJxb9DcP8SguwwOpVkVpzvgC3WBJnVAvYg+NXdXq
	lt68JmIiJLFq40zrWAQd6qAFWPcvf0XBbWJIq9F2ZDq1Zr9S1QeIxXHtykqE2WFnX8S8fZ
	RTtT34aBIzxiuqHWJjKbFhYxSQ0eM3eUGHzLKRC/1qGDirvEFsfCMuLsQRhP1msnqZxG7j
	wV3oIJMeX/4SG3xn6e1w3cdEM7fa+UPES1ygYXIzuo9+vZU2PL+5UwsnoXaa4m6Pl/i2SB
	keHt+rs9NBugkWiI/AQCRp7LinyFq6chmS0s163g4MfNoPdQOxI6Q6pDF0MQhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796824882;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rlroh8w6gQ3fEp1H6GWotr7Y0qYuVX3EGW5As/YLlq0=;
	b=Pr5n18KqYcc842YR3WaieD3SpXRoBU6wUg5emHkL8N3UmojJNMZH7B9ArEOf1Z2f1f3qOn
	FscjZE5CbLrFqbIlPuamon8JvMVTZXDGYd+ODltGxtUJuGdZIhoQ/SK33Q7+sOj4ej+yIn
	NgUKUgbBCuhY7+jeu5u9CX6iIc/5UYVrAJLqOy19AEY/iyaWDJw0ySJ0EG5OZQpKmXyld8
	6nlwz8AK61B+V0eiCz3+3w0AKZTqUk3AP2Wv1t1rGhILVOqgnUrgpWDy4Zvb/ke3IskSj2
	WXTSyu0ym8lcp2pzMvorakMK4gPy4EWUOf1q4T1GNmfTqu/Kjp69Tz1lrRcNlA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796824882; a=rsa-sha256;
	cv=none;
	b=WAsAwmeMhZCIvfu5X63PtWQHNkoxTdOWr6pMZolFo4hHURdDbDhTZdcgdc8/7fbBOoYd5d
	opd7BQApZi1Ugs07GeT6wzm5tDfeSdmIcp2FY9TgxrhndE5YfNiydnawCzcBKeq3UhtMrB
	FaSERvoZ1bSX0jVQZe7M6A5Z1cXCuikvUcgVx3dGVYU+Zfy8mAXkQ0tGP8VMvSTP3+WnoB
	nu3Z8/kDXkvMdcOiU7bCNSZOFk+oQ8kiGOhHvbLVGFRdq71pJocUBQH/TPwLBcOZ6ZGvT+
	Iw9+vT2AjQLeRQeCx3g8JdqXE3yiOD+thjNgWw6zXL6BmmYnUqnUMWpxq8hLJw==
Message-ID: <071038b2e177fce8957e71a76a65e6fcec8a55b2.camel@pengutronix.de>
Subject: Re: [PATCH v2 4/4] media: v4l2-jpeg: reject APP14 segments that are
 too short
From: Philipp Zabel <p.zabel@pengutronix.de>
To: aiyengar1990@gmail.com, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans
 Verkuil <hverkuil@kernel.org>, Mirela Rabulea <mirela.rabulea@nxp.com>,
 Ming Qian	 <ming.qian@nxp.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 15:01:22 +0100
In-Reply-To: <20261205-v4l2-jpeg-dht-rewind-v2-4-45a4131c9c7a@gmail.com>
References: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
	 <20261205-v4l2-jpeg-dht-rewind-v2-4-45a4131c9c7a@gmail.com>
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
> A length below 2, or below 14 in an Adobe segment, makes the skip
> count negative, and jpeg_skip() then moves the stream backwards.
> Return -EINVAL for both.
>=20
> Fixes: b8035f7988a8 ("media: Add parsing for APP14 data segment in jpeg h=
elpers")
> Fixes: 251c0ea6efd3 ("media: v4l2-jpeg: ignore the unknown APP14 marker")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
>  drivers/media/v4l2-core/v4l2-jpeg.c | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/drivers/media/v4l2-core/v4l2-jpeg.c b/drivers/media/v4l2-cor=
e/v4l2-jpeg.c
> index 3951e4b56a32f..e64e8674e0253 100644
> --- a/drivers/media/v4l2-core/v4l2-jpeg.c
> +++ b/drivers/media/v4l2-core/v4l2-jpeg.c
> @@ -577,6 +577,8 @@ static int jpeg_parse_app14_data(struct jpeg_stream *=
stream,
>  	lp =3D jpeg_get_word_be(stream);
>  	if (lp < 0)
>  		return lp;
> +	if (lp < 2)
> +		return -EINVAL;
> =20
>  	/* Check for "Adobe\0" in Ap1..6 */
>  	if (stream->curr + 6 > stream->end ||

This fixes 251c0ea6efd3,

> @@ -596,6 +598,9 @@ static int jpeg_parse_app14_data(struct jpeg_stream *=
stream,
> =20
>  	/* skip the rest of the segment, this ensures at least it is complete *=
/
>  	skip =3D lp - 2 - 11 - 1;
> +	if (skip < 0)
> +		return -EINVAL;
> +
>  	return jpeg_skip(stream, skip);
>  }

and this fixes b8035f7988a8, although it won't apply cleanly due to the
changed context in 41959c4f973b ("media: v4l2-jpeg: correct the skip
count in jpeg_parse_app14_data").

I suggest you split this up and set the Fixes: tags accordingly, and
add a dependency on 41959c4f973b for the latter.

regards
Philipp
