Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236324;
	b=ClumTzu/sNPW7ydSX+DRqiR8ewX5kL8pkHJ15KU0DL5R2SLM1uojFMjuLE6o2cieB6nK
	 aNsEHUGFgHVK4pbUQ8bpym4v1wDtXCt9Gykx7yglEncPyPnnKlgcaPvU3VyyJhc1mqfMX
	 jkMjBQ+kRvAgyEZBI0i2OiHSA6P5qRS7KXPTrn5zzrbqcHBCsCtuRsXBkvnY0mrh9fruh
	 LMqss+hvuJ/xZCxPg/p4umdc8aF2K0d7wy3nzAMFQtcTGdHLO1udKQ4IsfRD1/D7L0BWD
	 hDnPia/SqYzNBeeJyzTMBvPCnkciCpwFo1rP39Tnz37Mt2pNgN8PqF5X0SmxJdCpsIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:User-Agent:MIME-Version;
	bh=8tvNH/t9eqAwYcgqFWHFQXSIIgVVx/9awjVILvkAIXc=;
	b=h5zKSbH5wnbci0n7s6z8oN4Jwm+6Mdg4Aib7Jzm07qc/KRuNTgm4FX5Qk0aZYdR+oCmA
	 vLYm76cpNUUQatQ+XLVk2cMt+CPQ6eXUOPooYmAgEOxSqahFUZFeBJSYcH3HN4YzUdDeJ
	 K1T2TVuZgaTdQyD3K7/PzxSRKyoIFkzUqOPdqAjXpyxJM8V97Wi2oJT/MmcCdgD+BczI+
	 wvkGMx62iac1nebtWKQmHpLJZjTC6Gu+oWJZXeXAHzSCHV/hC9MbMiXVNuX6HZnWiq37Q
	 yc9zMqWmx5qP2oPZREHiNfeUTyzJ75u4TjJpOdexe9GlGDK3FH74N2huPmg1R8zd/4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ndufresne.ca;
	spf=pass smtp.mailfrom=ndufresne.ca;
	dkim=pass header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hq6WE1Q0;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079EA606A689
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 18:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079EA606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hq6WE1Q0
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55d6deecef6so133587691cf.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ndufresne-ca.20260707.gappssmtp.com; s=20260707; t=1796236319; x=1796841119; darn=vger.kernel.org;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8tvNH/t9eqAwYcgqFWHFQXSIIgVVx/9awjVILvkAIXc=;
        b=hq6WE1Q0jmP5T+V+3G6iq2voBkeQVMiQMpCyfZKTfnze07NFY84HkXG2owXUPVSRxH
         YodLvwbp/dJDYYvkNAcU37ZEg7lDVNRyeSHUlze9QN4Oj8dXZeOHjAJmidMBt6JsWn/H
         TevRt/eBrnNSCvzp9jCkRP19fY11Z7eNn0fDN2b3v9xM0i5Q8vvdmZqbwsOH2FHILbTP
         6QX4U6zG0gBnXsWiQ8M9WTgiDb478s0GjBZYZ9ln3eifuhMslQDBKu8spIUTvXOGFSmO
         ZdjGtoWKDK2Nj8KepQIYpsorJhk2zog6sti4XJMiz6gTEdyglSEddA0mUmkCgcREeQ53
         vgKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236319; x=1796841119;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8tvNH/t9eqAwYcgqFWHFQXSIIgVVx/9awjVILvkAIXc=;
        b=Qjva5dfpSscfsgRTz1a1bJormjZI/EgKg0YXwISEdEhHF36HXMgJWEoJTFDNjgfxbA
         rtMyrwxhlrkJBDcQYa+/10yUelMeBCZvtFPJ46DvyrSF4exca9WlIDCa/eGYpN2nTUMV
         Gi9wQh3UN+p3TB0EUhPT93gXkSrMRCjQFLb3ky8xqGHb6dKVDf2GolwSxQsmYXZYqxiW
         vvOEVgsHatibdmwHrTzUCwtQhjRmy5vHgiOKCvfngedBwxQ8Mej+ySavU4GlNUq++Ada
         dQgNqFpC9DLbZcV9JAfwEE7JmhHoxprGXnN9qxhyohsVxEuIZy0h7FBUo6jG4ruc0E8p
         EdcQ==
X-Forwarded-Encrypted: i=1; AL+hErFyzhkxKsR9Kao4KwUxcwj8aqrCwijIHyaNQKD7epQhZ4jiAdKHSSFLi6O133QCzK8VEwZPuTkbVj5C6A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/9AmIOeAWbk+DBMWV8BQbcg6EuecPwuRYtFp13jJqu+OG0prKK
	FLWpZwbvkUs85gYzWxu3XRqzojm4k1tiL8GB5J91MRaHQD//1pxBT+UfQmtkfysnk9c=
X-Gm-Gg: AZFdTZdxTcFdtL5igjHVpJ7pRzmrTlU1PJZvkPkxLcOzKwh12Q1tIdlBfCa8s3LE04u
	jcPXpACQCZjJ/4h0w7VFBiSzSpaJYqRCmsNsMk00eKynjinM0fMssXCx3/In7awKcRMAyANBkNY
	xK830t6g1fYXNAITk/DJ+LP1XABmzM9wdVxBoyax+P/JMUPV85b5dq7k69eyxq9xQ2+jBzRg1VQ
	FierORKrqYc7Mbx4ehM+E1b4JP7fJ483pLwmF+T9L+Byg0VAaVlXs84ab/qw2K2A4kb+lfNA3QK
	A1pLZqJD2dWRIwoDCmMJAozOi5vWEYY8tEOH6wiA5QtaXFq5zOph7PKjbLcvgdPElQ+jDJS1+iv
	S5d76DsR0lkO+7a/3mSZ3iIuTGP/Om2z8TVbK6LJ5l5g/xxlHm6XTWxxfdS1U4kx2kHzgGHdz1/
	hVc7kfozBzYl7eCbXhPRqzYmhSrXHEjgInWHizLGBWIrl2sL61okMA0jynGWp+kduYhtAMs3ZrQ
	yDfwBLVYRXgCv03TgMTQjzlz7nYB8rswfpN43scw73v8mNTyWPZgy8RopradEhjJaspvNcMrbb3
	1BrhgnWPHXNIKJAWrH5SDk2vSY3YHCAuVnuQMY++FnhuqeLiyOwKLlrNFZIn70P7CV8SQ9Giquh
	8
X-Received: by 2002:a05:622a:903:b0:533:33c6:e635 with SMTP id d75a77b69052e-55d7690fe9bmr799202621cf.8.1796236318928;
        Wed, 02 Dec 2026 10:31:58 -0800 (PST)
Received: from ?IPv6:2606:6d00:11:8ec9::c41? ([2606:6d00:11:8ec9::c41])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a017cfb46sm2119995085a.28.2026.12.02.10.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:31:57 -0800 (PST)
Message-ID: <1b072a36e8c23d344b1570fbc6af7b1f77f206a3.camel@ndufresne.ca>
Subject: Re: [PATCH v4] media: mediatek: vcodec: Validate source buffer
 vaddr in buf_prepare
From: Nicolas Dufresne <nicolas@ndufresne.ca>
To: Fei Shao <fshao@chromium.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>,  AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, Hans Verkuil
 <hverkuil@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, Yunfei Dong
	 <yunfei.dong@mediatek.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Date: Wed, 02 Dec 2026 13:31:56 -0500
In-Reply-To: <20261130-vcodec-null-va-v4-1-7a488076979f@chromium.org>
References: <20261130-vcodec-null-va-v4-1-7a488076979f@chromium.org>
Autocrypt: addr=nicolas@ndufresne.ca; prefer-encrypt=mutual;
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
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-4qGv+kazTThNGfAcnbzK"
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

--=-4qGv+kazTThNGfAcnbzK
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lundi 30 novembre 2026 =C3=A0 13:57 +0800, Fei Shao a =C3=A9crit=C2=A0:
> If an OUTPUT buffer has no kernel mapping, vb2_plane_vaddr() returns
> NULL. Both the stateful and stateless decoder workers only peek the
> source buffer and finish the m2m job without returning it, so the buffer
> stays at the head of the ready list and the same job is scheduled again.
> In the stateless decoder, the media request is also never completed; in
> the stateful decoder, vb2ops_vdec_stateful_buf_queue() also passes the
> source address to vdec_if_decode() without a NULL check.
>=20
> Add a vb2_plane_vaddr() NULL check for OUTPUT buffers in the shared
> vb2ops_vdec_buf_prepare() instead, then remove the late checks from both
> workers. Unmappable buffers are rejected before entering the queue, and
> userspace gets immediate feedback.
>=20
> Fixes: 590577a4e525 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video D=
ecoder Driver")
> Fixes: 7b182b8d9c85 ("media: mediatek: vcodec: Refactor get and put captu=
re buffer flow")
> Signed-off-by: Fei Shao <fshao@chromium.org>

Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>

> ---
> Changes in v4:
> - Return -EINVAL instead of -EFAULT to match the V4L2 spec:
>   https://www.kernel.org/doc/html//latest/userspace-api/media/v4l/vidioc-=
prepare-buf.html#return-value
> - Split the OUTPUT check and CAPTURE payload setup into two separate if
>   statements using V4L2_TYPE_IS_OUTPUT() and V4L2_TYPE_IS_CAPTURE().
> - Link to v3: https://lore.kernel.org/all/20261127-vcodec-null-va-v3-1-e2=
4521086062@chromium.org/
>=20
> Changes in v3:
> - Consolidate into a single patch.
>   Validate OUTPUT buffer in shared vb2ops_vdec_buf_prepare() and drop
>   the late checks from both workers per suggestion in v2.
> - Link to v2: https://lore.kernel.org/all/20261023075642.3671805-1-fshao@=
chromium.org/
>=20
> Changes in v2:
> - Call media_request_manual_complete() instead of
>   mtk_vdec_stateless_cap_to_disp() to avoid dequeuing a capture buffer
>   that may be in use by the core workqueue on MediaTek LAT platforms.
> - Link to v1: https://lore.kernel.org/all/20261019060825.4163770-1-fshao@=
chromium.org/
> ---
>  drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c    | 7 +=
+++++-
>  .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c     | 6 -=
-----
>  .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c    | 6 -=
-----
>  3 files changed, 6 insertions(+), 13 deletions(-)
>=20
> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_de=
c.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
> index d76e891f784b..45cc73f7bb20 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
> @@ -811,7 +811,12 @@ int vb2ops_vdec_buf_prepare(struct vb2_buffer *vb)
>  =09=09=09=09=09  i, vb2_plane_size(vb, i), q_data->sizeimage[i]);
>  =09=09=09return -EINVAL;
>  =09=09}
> -=09=09if (!V4L2_TYPE_IS_OUTPUT(vb->type))
> +=09=09if (V4L2_TYPE_IS_OUTPUT(vb->type) && !vb2_plane_vaddr(vb, i)) {
> +=09=09=09mtk_v4l2_vdec_err(ctx, "failed to get vaddr for plane %d", i);
> +=09=09=09return -EINVAL;
> +=09=09}
> +
> +=09=09if (V4L2_TYPE_IS_CAPTURE(vb->type))
>  =09=09=09vb2_set_plane_payload(vb, i, q_data->sizeimage[i]);
>  =09}
> =20
> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_de=
c_stateful.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_de=
c_stateful.c
> index aa9bdee7a96c..fbd5791e78c1 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_state=
ful.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_state=
ful.c
> @@ -347,12 +347,6 @@ static void mtk_vdec_worker(struct work_struct *work=
)
>  =09buf.va =3D vb2_plane_vaddr(&src_buf->vb2_buf, 0);
>  =09buf.dma_addr =3D vb2_dma_contig_plane_dma_addr(&src_buf->vb2_buf, 0);
>  =09buf.size =3D (size_t)src_buf->vb2_buf.planes[0].bytesused;
> -=09if (!buf.va) {
> -=09=09v4l2_m2m_job_finish(dev->m2m_dev_dec, ctx->m2m_ctx);
> -=09=09mtk_v4l2_vdec_err(ctx, "[%d] id=3D%d src_addr is NULL!!", ctx->id,
> -=09=09=09=09  src_buf->vb2_buf.index);
> -=09=09return;
> -=09}
>  =09mtk_v4l2_vdec_dbg(3, ctx, "[%d] Bitstream VA=3D%p DMA=3D%pad Size=3D%=
zx vb=3D%p",
>  =09=09=09  ctx->id, buf.va, &buf.dma_addr, buf.size, src_buf);
>  =09dst_buf->vb2_buf.timestamp =3D src_buf->vb2_buf.timestamp;
> diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_de=
c_stateless.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_d=
ec_stateless.c
> index ab1894fba0d9..3d5f9e11a49b 100644
> --- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_state=
less.c
> +++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_state=
less.c
> @@ -342,12 +342,6 @@ static void mtk_vdec_worker(struct work_struct *work=
)
>  =09bs_src->va =3D vb2_plane_vaddr(vb2_src, 0);
>  =09bs_src->dma_addr =3D vb2_dma_contig_plane_dma_addr(vb2_src, 0);
>  =09bs_src->size =3D (size_t)vb2_src->planes[0].bytesused;
> -=09if (!bs_src->va) {
> -=09=09v4l2_m2m_job_finish(dev->m2m_dev_dec, ctx->m2m_ctx);
> -=09=09mtk_v4l2_vdec_err(ctx, "[%d] id=3D%d source buffer is NULL", ctx->=
id,
> -=09=09=09=09  vb2_src->index);
> -=09=09return;
> -=09}
> =20
>  =09mtk_v4l2_vdec_dbg(3, ctx, "[%d] Bitstream VA=3D%p DMA=3D%pad Size=3D%=
zx vb=3D%p",
>  =09=09=09  ctx->id, bs_src->va, &bs_src->dma_addr, bs_src->size, vb2_src=
);
>=20
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20261127-vcodec-null-va-cd0008e9f136

--=-4qGv+kazTThNGfAcnbzK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxBkHAAKCRDZQZRRKWBy
9KPeAP9RnUO8dSbJNp4LAq4m7FEpT+fuaD1Z3uHBdkwVFX8Q/AEAxjkEE+emg/vH
puNirV7ZrRet/XqBx+HEizNXYCjS9Qg=
=GPCl
-----END PGP SIGNATURE-----

--=-4qGv+kazTThNGfAcnbzK--
