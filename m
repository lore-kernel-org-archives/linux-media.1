Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657154;
	b=p+5DB1O43IS7ar4LLBYeZ9Qsz/c/w5qBrKTarT5Z0GdM7zykte5YqtcG2qooNvi9mU0T
	 B8p7wbOBSTvwwYgiLpi8IWKXX3W7RwY8xIyGVogrReBdozADezgrNchZs3PIPgOKAIeLq
	 n0+lfPRTU7WtYvACliqJAWGeQzVelxoTGtxXBN+7uLglVQ7s+P3v5rRmLzOOA5fANGDei
	 CYrjDsqVN2Y+FO0dIlzxMbgwuLxKufsBa8KfYpEb2b1ha1JVLzgGLo63L/cF4VexbZ2kf
	 p/QLuuKuAAaPDbgMJ8x6Ta30xBCSuiWQad+z/CaKzrDqaXZ3ShZ5jkJpDjM3zPtyhLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657154;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Organization:Content-Type:
	 User-Agent:MIME-Version;
	bh=nS4qaer61p2qjYSb6ahhkM60GxdyxvbQe1FDFcZSuqM=;
	b=H15oHu+LllOHG9etQG62994r4wZ1SUDfrx/IFFoPaSFdyDoJBhagXp2COpcrZIGocbPV
	 dGyqpaneVPwVozV9YSM83PvdG88tys5yjrpE7825X5zdW6Xj6BLpb+5WNC1hj8lTdZYN/
	 JqYWud62hf40VABgqKia/QBEp7EGWloDyGyQdt7No9GUUM/p45DK1vJ1esEhvU7KVrsO9
	 RUgCm3G1VItYgGwOUbgoM2bW08i0xgecFmS6sAW2vFCd5ZMxcfYjOdAafDE830gr941zJ
	 GMvJuvkgvn5hKmMrKXfiaLUm7jLmkzPgAbqV12Ljn1j+e8sFVFs0ELZ0CE2dytJlwhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LjPgE6Tx;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7152C606A68E;
	Mon,  7 Dec 2026 15:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7152C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LjPgE6Tx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796657148;
	bh=L+W+P98kBPyHaSIKGCZUcGVftxgIadwH5YT4oUZkcjc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=LjPgE6TxrXTWieFOxzzcqH2Tx7iaqIFCCYJuM/6RTSr0bIyeZ2I9lH7DaMA/GQxLo
	 yQT3D5nx6wzu3Rvc1i6kWqOZuAYumEvvRe7aESVgViXsERmqGUg2yA/gpun8JRh7oP
	 iIag2yiNV7LNpNsRDnkVjesXyFTXSGX9ZyOF76Z0fWAOTbt765ewmNxE+aZ6jXqVtq
	 Un56lMKbf9thu31L6igFECbdtoAtC4shZNLE6hIWuv3plJY3261AqThZmgqeFyDz8C
	 H6fNlgLxWEZ6yYxtASCjmNXtlPhrdvaVf4BzrMe1W+Q/QDo+5VZfzOWLGeEyIPOYsm
	 4stv9bSVEDqlw==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 35EF817E05BD;
	Mon, 07 Dec 2026 16:25:47 +0100 (CET)
Message-ID: <88648aedc6af867deaf871da0df490fd29954972.camel@collabora.com>
Subject: Re: [PATCH] media: verisilicon: av1: Refuse frames 57 to 64 pixels
 high
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: aiyengar1990@gmail.com, Benjamin Gaignard
 <benjamin.gaignard@collabora.com>,  Philipp Zabel <p.zabel@pengutronix.de>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner	
 <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 10:25:45 -0500
In-Reply-To: <20261205-b4-av1-min-height-v1-1-52f646349e56@gmail.com>
References: <20261205-b4-av1-min-height-v1-1-52f646349e56@gmail.com>
Autocrypt: addr=nicolas.dufresne@collabora.com; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Organization: Collabora Canada
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-70BDbbDl7RnBQxMOKRm/"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--=-70BDbbDl7RnBQxMOKRm/
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Arun,

Le samedi 05 d=C3=A9cembre 2026 =C3=A0 22:52 +0000, Arun Iyengar via B4 Rel=
ay a
=C3=A9crit=C2=A0:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> The RK3588 AV1 decoder does not finish a frame that is 8 blocks (57 to 64
> pixels) high: 64 at widths 16 to 256, and 58, 60 and 62 at width 128,
> with 64 and 128 pixel superblocks. Each frame ends in the decoder timeout
> (status 0x00040100) after about 0.7 seconds and its buffer is returned
> with the error flag. Rockchip's MPP computes the height-dependent
> registers the same way and has no special case for these heights.

Just from you commit message you say that MPP works, we fail, and we simply
hack around our own bug. Unless I read this the wrong way.

Nack.

Nicolas

>=20
> Fail these frames before starting the decoder.
>=20
> Fixes: 727a400686a2 ("media: verisilicon: Add Rockchip AV1 decoder")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> Tested on an Orange Pi 5 (RK3588S): AV1 frames 128 wide and 57 to 64 high
> are refused without starting the decoder (before: 0.7 s timeout per frame
> at heights 58, 60, 62 and 64); heights 49 to 56 and 65 to 80 decode
> bit-exact with FFmpeg and GStreamer.
>=20
> Developed with Claude (Anthropic), which wrote the code and the commit
> messages. I reviewed every change.
> ---
>  drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c | 7 ++++=
+++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_de=
c.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> index f143df99cdb5..171b4088b49e 100644
> --- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> +++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> @@ -1375,6 +1375,7 @@ rockchip_vpu981_av1_dec_set_output_buffer(struct ha=
ntro_ctx *ctx)
> =20
>  int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
>  {
> +=09struct hantro_av1_dec_ctrls *ctrls =3D &ctx->av1_dec.ctrls;
>  =09struct hantro_dev *vpu =3D ctx->dev;
>  =09struct vb2_v4l2_buffer *vb2_src;
>  =09int ret;
> @@ -1385,6 +1386,12 @@ int rockchip_vpu981_av1_dec_run(struct hantro_ctx =
*ctx)
>  =09if (ret)
>  =09=09goto prepare_error;
> =20
> +=09/* The decoder times out on frames 8 blocks (57 to 64 pixels) high */
> +=09if (DIV_ROUND_UP(ctrls->frame->frame_height_minus_1 + 1, 8) =3D=3D 8)=
 {
> +=09=09ret =3D -EINVAL;
> +=09=09goto prepare_error;
> +=09}
> +
>  =09vb2_src =3D hantro_get_src_buf(ctx);
>  =09if (!vb2_src) {
>  =09=09ret =3D -EINVAL;
>=20
> ---
> base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
> change-id: 20261205-b4-av1-min-height-286621097c81
>=20
> Best regards,
> -- =20
> Arun Iyengar <aiyengar1990@gmail.com>
>=20
>=20
>=20
> _______________________________________________
> Linux-rockchip mailing list
> Linux-rockchip@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-rockchip

--=-70BDbbDl7RnBQxMOKRm/
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxbP+QAKCRDZQZRRKWBy
9GZcAQDwec36bSsNAR3YJfFb/Xp5g74qI5aVTTmt67DZKFIO6QD/T4+KtD5AfaKK
JF7pyO+PMpZ1ST9c+bht8upbRvtGSAQ=
=pY73
-----END PGP SIGNATURE-----

--=-70BDbbDl7RnBQxMOKRm/--
