Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243466;
	b=Ttxf7ZohUiQ9psKPaBYi+qD/uWIv9injvnZNyfbJz0GJfJk0elF1eIN5t9/URn5rpCWK
	 qekz/yp4vUbEkosY7cooNHjw/3Hx7Teu+kDDAX+cClW56HBRWtVpwcBIuDSPI3KvGLY+J
	 KUUiREEgiToh/EYQghEczD7jwH+CXM4NWxeQQWqn5dkJT3I4Nej1+wxy54QxZ3Mq9d1AZ
	 6Tj4/wsQKHAAq1/YYr357pde7XR2qaaPwoipc54K69hTnKr/hBjUwMEgYAKaThHif+SIy
	 1McauA9PJXHfNG6P5UnvlIiD39wZ54TiJvsD9qyMCjQ6x0Fn3+Wzm9KSw9nYksoGZvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:User-Agent:MIME-Version;
	bh=nlD7B4qbinPEj/nJOAm+6S2vkTzjAhHqf4/OsI/26aA=;
	b=1rv4M164VwLcVlQiNzPUGTSLjFV3RRyjq1/NhcZnnQ4KY2z+uU5nrRVtGMZZlcE771sm
	 vD20/kunnMUmzj/KhNtjoenyfgd4dvf3Pp+hGJLCAmxS1RCjFeRoN9n9LbIC2Kl3t7bOU
	 w1LwWCebtdMih2QpLOmMdDriL30N7QhpaC9EEy/do2lLrYH+bx7YugYduQwHP1TGocmdU
	 mfA1juye8VYALGDCn3gkli66joOXFvrWZmCoUD4pPyo9gQV75KMGl7tpoCcWgC3Vq6rL8
	 XYoSMcv0uvC0XGGojb83MdhYpVZSi6nvKSvx0qBBT2bB5X//w6JLx0qP9p4SYcwxI1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ndufresne.ca;
	spf=pass smtp.mailfrom=ndufresne.ca;
	dkim=pass header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C+263QYs;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E262606A322
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 20:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E262606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ndufresne.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C+263QYs
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9851592ada1so3770817241.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 12:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ndufresne-ca.20260707.gappssmtp.com; s=20260707; t=1796243464; x=1796848264; darn=vger.kernel.org;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nlD7B4qbinPEj/nJOAm+6S2vkTzjAhHqf4/OsI/26aA=;
        b=C+263QYsD2YYWEwSmjCfcX9kw8A+GKsMv8k+FiCMgMkU6uHnadI92CTjakGFPn5uRd
         U+oE9wzSfFMgNX59yXd6bL4hoiTYtAEkt27qFiE6VLn/MOgrnuk/UsbKytGbY0WxT8Wt
         u5HVtNszZkJaP2etqeKdBqTb8ork5dL1ZZjVkmR+THG9CM556KwjRLK3Rg0KPLcNEDzl
         W/XwrdUFV0rOoFt+QMksNFMrjHcAmGXbloPmK+DVYurkWz71FOBD7eObN2iIgjsn7bMj
         fgMpHFjQrF7McHznpNo/A6r66S0EsFsqFMsN2sAO2+Jk0tdyBuxpOZ99L6vBereFAWSw
         5Mcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243464; x=1796848264;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlD7B4qbinPEj/nJOAm+6S2vkTzjAhHqf4/OsI/26aA=;
        b=Y25OPD14vUQBD/hc1o/CbCxGk/gWmeNxAZfzQzv+Zgg1rHqsSstmy2oplKLM3GPnCD
         1VZSoLqV/nz7fpyYknkrmDng7seI2lWBQ5IHXHBry1Xf6lCgmO4dTamRJEfPabXUDoTj
         JigWRIJngcKNlBXQMMwRRAlcENA0PorEL+OqJc6T31Nn7q6Al82HhvQDKl8tIcLwganD
         bT7TME7qLMJxZ0OBmGcIL+cMF/vUPVocpbWNvM4g4FyzzvNYT6CHYDmq1frIqRWmTFlG
         rckzX5Oa+6ifZISuwgjnD/y2cYx8cooSdS5g2NzXpxRoTtFS68YYi7biQufN5HheaqmH
         6lUg==
X-Forwarded-Encrypted: i=1; AL+hErHswfAY3YazsAdMblcSPIUjZprwAJYvyrJXg9tA+6TaWMWTYEfqghMgafCjC6EtcS1CY90cqYHvzhSDYw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8WujgZPp6vda1MEIhDc7yhxbvt33BIArkz1WDH4MTtD5Xa2al1
	CaVfMvFkSODDa62dAUf232S65lZTxPxmjZ2n9uMD1cffAZE/Z/WjlJnE3RANyAwlr0g=
X-Gm-Gg: AZFdTZdhQgs3jCuimxix6KoQIP837JOKSBcPLBcyDts6ksXNO4A1WVcqx9RQ0fotoqZ
	w8lpxTnzbeYkW0W4preMiwcufS/myRXGDZ9hxAiPumFkIkEnpvjhy/OZgRFqcl0v8WRliDBbzT6
	vvbfhkfbalBWeaC/eEy9s8NM5Qah4eV8Z2Maz1QRTmCpCXUjkfe8Ym+GKsifo+8c5JnIdKO/Vam
	BA9fzVJspzBuB/cfj5Lo457dC20unP2l5z/63she/Hzhs9HKySr8mTWmXcsCgzcRynI3/HRxRlk
	GK6OZgYoKsjsiL2Cyr8Kn7S4TPM348QFUbGbcbLm0o5vKifM2q69WJNIJicpQMXtbuuqkKvYea4
	a0I7ftYHvLafZVFMnVv2xBHSXBGq28N1c+5VEAomheQSUapHSOtII6D4b5cxqE6zEYOqKCn1Aig
	KfXRPdVxROBSCZ5s2GPNPiikg44I4rc1ZzcdQfYNEFZrzOla98O3gOy071QBKAEoer6+QbZ+l3n
	GTPndPfncpl+yfSQAtuajNo+u1PWRslsPbU19TRskpOJ5fpzarFQjDwUZLx/hR5cQ6JgmQi3IF9
	IllJkxy1oekV2NYmcAHu7OR3qGr3aiDgknqc+jCZUnU4YanJS2mUR9o=
X-Received: by 2002:a05:6102:3f4a:b0:79c:99ea:2c9a with SMTP id ada2fe7eead31-7d739696e2emr24763860137.11.1796243464376;
        Wed, 02 Dec 2026 12:31:04 -0800 (PST)
Received: from ?IPv6:2606:6d00:11:8ec9::c41? ([2606:6d00:11:8ec9::c41])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213515f467sm358347216d6.41.2026.12.02.12.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:31:03 -0800 (PST)
Message-ID: <5b9dc6ac5efc90ff8c750ad9cea332d8c06e417a.camel@ndufresne.ca>
Subject: Re: [PATCH 1/1] media: v4l2-ctrl: Improve v4l2_ctrl_g_ctrl{,int64}
 documentation
From: Nicolas Dufresne <nicolas@ndufresne.ca>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org
Cc: hans@jjverkuil.nl
Date: Wed, 02 Dec 2026 15:31:02 -0500
In-Reply-To: <20261201101906.3255-1-sakari.ailus@linux.intel.com>
References: <20261201101906.3255-1-sakari.ailus@linux.intel.com>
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
	protocol="application/pgp-signature"; boundary="=-JRyOJmtpcd8zRNEc76QH"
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

--=-JRyOJmtpcd8zRNEc76QH
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mardi 01 d=C3=A9cembre 2026 =C3=A0 12:19 +0200, Sakari Ailus a =C3=A9cri=
t=C2=A0:
> Improve documentation of v4l2_ctrl_g_ctrl() and v4l2_ctrl_g_ctrl_int64()
> by documenting what the function returns on error (i.e. 0).
>=20
> Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>

Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>

> ---
>  include/media/v4l2-ctrls.h | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/include/media/v4l2-ctrls.h b/include/media/v4l2-ctrls.h
> index cec9217d97ac..ac94bca52a3d 100644
> --- a/include/media/v4l2-ctrls.h
> +++ b/include/media/v4l2-ctrls.h
> @@ -1111,6 +1111,8 @@ const s64 *v4l2_ctrl_get_int_menu(u32 id, u32 *len)=
;
>   * used from within the &v4l2_ctrl_ops functions.
>   *
>   * This function is for integer type controls only.
> + *
> + * Returns: the value of the control or 0 on error.
>   */
>  s32 v4l2_ctrl_g_ctrl(struct v4l2_ctrl *ctrl);
> =20
> @@ -1162,6 +1164,8 @@ static inline int v4l2_ctrl_s_ctrl(struct v4l2_ctrl=
 *ctrl, s32 val)
>   * used from within the &v4l2_ctrl_ops functions.
>   *
>   * This function is for 64-bit integer type controls only.
> + *
> + * Returns: the value of the control or 0 on error.
>   */
>  s64 v4l2_ctrl_g_ctrl_int64(struct v4l2_ctrl *ctrl);
> =20

--=-JRyOJmtpcd8zRNEc76QH
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxCABgAKCRDZQZRRKWBy
9MKAAP4v2qwRJIbSfnSXvE5I+kKkzvJTN1xGmrwrehQZRtBBuwEAn1D1YRa977vk
+jFGawN241zE28P1gtzEU2QVBU7p2QY=
=2v7D
-----END PGP SIGNATURE-----

--=-JRyOJmtpcd8zRNEc76QH--
