Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884099;
	b=f1NbbYraCdrewgI2LQmygBY3BpVr/TfOD8hbIhxrCsIpCuFx3TeS0TBBMryCoVdCaUVF
	 +d1vVzaTt86fkg16cLVbsXLTmlKGTTLu//HmhIoWnFEAxK0ACRNZuBdWHP3VqHvvuim/p
	 uQ+bnMjwwt4BpgD9fybBLA4e7uSw8fZP9dGFhWTyVFpiLkZ3PN/vzaYyRvNvN9HzHtB9s
	 kgMqZQw5lUb2bc5PXapf4xzZlmx3Hn4YGEsW+CKP5KPmB5ohidurupcUdDaBUZdNXBAi6
	 9zwFVbzrEy5o+THrDx9c38HGE7WrvdBR0lfnKdL7F0xlhpHJhDyZKrp0kC0AHFw26sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 User-Agent:MIME-Version;
	bh=hFGWxxJtwF5Lgc9ekgHk1CeZz1gk+l4xdGXqZXZW+hE=;
	b=E+FLlRll3r5gTMAq+8lNObn4s0PnyiTH23RM1W2nXSHWe5OWq1qUDc9SI7+c372JNfRY
	 9awsnCGUAnYPZWtelao/+/t+HMAuQjJn5RPus/kr2XM3wTYsF7zEq8EpEaKIgycsSTmS7
	 8tmD45SK9TXz/KKESuANkiNnmpVyA5jVexxKnLvROqBA1e7HAltcwnV9PByqmH+mbAKcC
	 AiL9dCdH0Lq50/2d1rVBF+bmEVusR49p+Gho5ryQwo0ylrD54KIRbXp965RJyE+dFDH21
	 mZyZIiPQN9eRQzmvFoOoRzlEQZ8oaxg9kNh6Ph1xV4lcj9KcoP209G5tnqpQGa9Z9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ndufresne.ca;
	spf=pass smtp.mailfrom=ndufresne.ca;
	dkim=pass header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ROSMoQxu;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FEA606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 20:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ROSMoQxu
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92483006dbdso183646d6.3
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 12:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ndufresne-ca.20260707.gappssmtp.com; s=20260707; t=1797884097; x=1798488897; darn=vger.kernel.org;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hFGWxxJtwF5Lgc9ekgHk1CeZz1gk+l4xdGXqZXZW+hE=;
        b=ROSMoQxu+6b8zavdShiRHALh9TCjV/7pZDSZ1Yf4uk3EuUXzwMPhdP3rXI7UJs4dX1
         eo24NxVHXFX+E7P++RNH4XF15k5tZBwW4h7jYGc5BTfUuZJEVAaB0Oh73+qZnPjLheYJ
         8COOihqjsI2Lol0Ms52fQTp2flpxX7zYT5Io70zhZ3oafle2gX0dQ+fOpkY9DsNLE48P
         VwaVj0nX3kE7XdHX8C+5vW0D9opE9vFVMDrSlhkE6DpNgdtr6gC0rU2STaOCpwgTKXEH
         cxbApwzgGDqhkanRaLcsp7ER+vrZqKQQVcqlewOHHbQ5SVuYIRO5C1XZcJNlyj2ovR48
         Lrqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797884097; x=1798488897;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFGWxxJtwF5Lgc9ekgHk1CeZz1gk+l4xdGXqZXZW+hE=;
        b=nBLLp7wDcQrf27xpyqFouqas27dKBU8/cDkFv0fy60LUbKTpBKSu0PBhamHsR2J1p2
         k9o7zMi8UjXoj1ANhR+YKO6rT2PdLnAdlt6dZiGdehSAhwb2IMtT+R2T0Xbz8NzmFvci
         3ogM0HqddNXIZ9mXtfPQuaTBGoICW1nnhaUodD6WRQbqSMwoKu9cFndVbp3EWFMEdavG
         NgF+zpfsUn1uFQrbEPCCDbefEUxiZVtKCjAw+nOXaxUJK1pC2hUatXa6JGWgtIsLMncD
         90BDnnhHAVx4qYZqKu1yEFJLPjhl+7USDH0rJEuTRdfl1w4wu3yv9SsyWbofHRTT95Ea
         cCPg==
X-Gm-Message-State: AB4q+uER4EO+Evy6TZzJsaWKw0ExG2Mq8Ihd9hqlyU+SzrS7aXVnXlV8
	kcFZos+i+6SdmMD9mr78Ih1jzrypp4OvF0Jw2GH3STbctt5N9K+5Xfc4SiIBe88h6OaEqRlmWUG
	zmPmK
X-Gm-Gg: AZFdTZcdW6h5wv7JciglLMLXIXdAzKcanzrWoxQIgcfEtmXIyKff7/zBrJ3qrQ6Bj+T
	ImdNR+s9tq4Eu6N6aN/cvCcjkk1CBjvltAPBUTSWuXu9XfjLg95UOmkgLU0i+ND8pwkdzC4PwXM
	sq+NU/XW/+UvVd4d/2xvFWwH8GvFx4zQI9pQ7sHZ4WznG4LByS9iYPSvMrd0QtqExHBRAiaEK7o
	b8a6klmF3yGnQHyhRG6Z5zeATW88h0A+1r7XR0CvLA0Zxr2CrxOUw2CDMVccZZHBWBISXHU0Jqt
	SUOwfJDtLd+1yBYztPv5b5hiC7b8anua9mTAHUWxfzN9NIvFi9GlwfJq/+UQEC0E5peWtO7IpN9
	1amDxDMi4t0DH1jD1MVpy4JjwV9MWmiPPEavgawX47Dxj8s3hURrR4JkKFbOIrsumwcpoj8ER2m
	dW2KTUJpCCB4tg/4I1YRoEm/rJig1N7Xccydyve70vmAoemN/K6dx6jEhnDFqTHeubu5dtVhQv9
	bACzHbnQwCGobo/3equSdaqMSDvsjjo/Cpjm/5nKYE9HHgnXkk8Tj4bKmzz+InPUU1SVhpERt2R
	K6kYDua6Vl0SxONh3GZarqUQqh+BZT7mM2pPpBWkGdPt+a48pmX0c1W69qhGMBzoqu3TQJHRE6h
	v
X-Received: by 2002:a05:6214:d8f:b0:924:9a11:5e2d with SMTP id 6a1803df08f44-9249a115f0fmr36944546d6.31.1797884097597;
        Mon, 21 Dec 2026 12:14:57 -0800 (PST)
Received: from ?IPv6:2606:6d00:11:46a9::c07? ([2606:6d00:11:46a9::c07])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f5e4sm62353476d6.27.2026.12.21.12.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:14:56 -0800 (PST)
Message-ID: <38f6fd9c9cd1728fe34d1c93d630236b7066c1f5.camel@ndufresne.ca>
Subject: Re: [PATCH] media: coda: destroy vdoa context on coda_open() error
 paths
From: Nicolas Dufresne <nicolas@ndufresne.ca>
To: Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>, p.zabel@pengutronix.de, 
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 15:14:55 -0500
In-Reply-To: <20260527022353.2069271-1-lihaoxiang@isrc.iscas.ac.cn>
References: <20260527022353.2069271-1-lihaoxiang@isrc.iscas.ac.cn>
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
	protocol="application/pgp-signature"; boundary="=-ra+fcRjzZHzW96tOv+HF"
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--=-ra+fcRjzZHzW96tOv+HF
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Le mercredi 27 mai 2026 =C3=A0 10:23 +0800, Haoxiang Li a =C3=A9crit=C2=A0:
> vdoa context is not released in the error path. Call
> vdoa_context_destroy() to do the cleanup.
>=20
> Signed-off-by: Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>

Your patch was missed, feel free to ping when this happens. If you didn't
submit close to a release and it wasn't replied to by the release time, its
good enough delay.

Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>

I'm also adding a fixes tag, I think this one is good match:

Fixes: e7f3c54810350 ("[media] coda: use VDOA for un-tiling custom macroblo=
ck format")


br,
Nicolas

> ---
>  drivers/media/platform/chips-media/coda/coda-common.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/media/platform/chips-media/coda/coda-common.c b/driv=
ers/media/platform/chips-media/coda/coda-common.c
> index 33f712ff8556..bdc597781e6c 100644
> --- a/drivers/media/platform/chips-media/coda/coda-common.c
> +++ b/drivers/media/platform/chips-media/coda/coda-common.c
> @@ -2721,6 +2721,8 @@ static int coda_open(struct file *file)
>  err_clk_enable:
>  =09pm_runtime_put_sync(dev->dev);
>  err_pm_get:
> +=09if (ctx->vdoa)
> +=09=09vdoa_context_destroy(ctx->vdoa);
>  =09v4l2_fh_del(&ctx->fh, file);
>  =09v4l2_fh_exit(&ctx->fh);
>  err_coda_name_init:

--=-ra+fcRjzZHzW96tOv+HF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaymIvwAKCRDZQZRRKWBy
9F4FAP9a5EEth1BYjzE0vo0i0vbNE0R7qZI7Nc4smZWfnlHQlwD+ILT6i357l6ML
cmlhbya6d68V64KWB3Y4n9Ox1nI7ZgU=
=oU4i
-----END PGP SIGNATURE-----

--=-ra+fcRjzZHzW96tOv+HF--
