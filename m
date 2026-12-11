Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017445;
	b=vI3SwSXrirQKay5CkGBdAsUUA615n6/RRGUCx6ajJ4Ddz66xPbc3LEd2Djhc3IoDTbmB
	 cDKZacQOqDa687taGq9DFzQxWqIfbFET1DaYpckXqpydSzMYFeRYhjzqXozkPXLNrJV1C
	 iqa4bZjiGBRyLBoPn6y+/i3li9DGdmkKHXrqlMnZz/efjSFxldbElTv1yNitxXBLI1LdE
	 qdIf8BrCU3l0GPy6F6P495vraaqQPCRFvZPzOsv+Ykcb2xEAXD/pNWaIuuDR7wuCpZvzt
	 kUCIAR96Fle6DQbuqhZkFX9QX4RRX2JLDmh9HSCHVsHrHxrZw6Eo1777eBefqS/ewLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
	b=lNHEofr3cR/WvyVg/IaiD5o1Yftd5NkG42SBYsf2gGVc+Q+une4rDoJxxYIbJ8Gb9XIz
	 3HtY1Vne4oq5jhVIrgrUiRpNymycujuViSuGL+cgugmPT1v5+jrY5bTc/Hjue4LlmvUjb
	 TwmlZQ3z8dgGn3iA20eZFoyI83/hFr1ZgjYFWGQqHbHUR/t7127Al6fEGLduBHEU4CsQo
	 MgO2vvOVpDHqiOT615+EMLqplOMCuVSRrfFLk7bWaoBTKXkegnw3HTE9DEnj9/ZRL26Kq
	 IRogmP5YyyKQUACvYLhOD5lyYYRZIqRX81Tzz9lTUPsvvFQTXgUjLu0q902GFH3JkFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fauKsIoJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Zh/UEcsv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3825F606A31D
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3825F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fauKsIoJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zh/UEcsv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuMV2019156
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:30:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=; b=fa
	uKsIoJuhhT+Hn5xfEoakcUBymhffJwfBwm4vTPt5j9/rxQYDfC9rO8hsHU6FMc/N
	KdqX7Aeer+4OXze2Gs343iFtXCgZiCcPk26Rl2XGgyxmFw0KUP9jho9aeiYkUBMd
	NiMaPrTJcQMm1sqrY8GMVzm1vr51XOXqFTKKvBAIVsl+rWNf7DSkXMqMMGE9orDh
	7cWshH3VQXANa/cAxhLioEtoRREIDr2nNx8FAsjWn4YWeQi1WjTYHL0yaemGfdM7
	Q1Nq6HDKPa6hZD7c9ssiSbRwj+CfWN+AYY4UvB9/odTaXgRM7acGufTx4jrUi9pG
	TaKaG3DXn4wBZCJRv5Dg==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7s70w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:30:43 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8644b22d1e9so414715a34.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 11:30:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017442; cv=none;
        d=google.com; s=arc-20260327;
        b=qi2R8EhurOuISxJw2/jvlL2ULO1bCSbUG/b0hAi8e+KhEeTK6j/sTVXUVYlP4SxE4h
         13AHEhYhaAXHMWe1/bxN6l3bzpMvlMreYDgwQr1CG/q2W1qeNnyjrDR3s+4gzLktHezk
         1LlPUtYlyPOQLjnVr2WRwXSIn3F7VckzdALtmnQPVBwoHdbPFAPeXBMvpqrJLvZVLXsh
         +qcGHskIZIkbXqEXu8UczGBq3Cd8wOOh8gFwdagcB6NlqOMq36jhj8uVL6AW6b7MPxJY
         neivnBalKIv2eX/2x4m+4LUGyVYC0OMtTXufS3QZSUPrZ9o75Hi5h5VIX7OobYWjCMGg
         WY3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
        fh=gCFe0n+3ISOEsF3Rm/ByP2iR+bHkrBE5fV8OIV2vccE=;
        b=sZ+DDzJ0S2eaBz2mgefCJxa+JE5vOAQoIhXARG3lZ7dj19StstQVkg8/K1O6L8D9Xu
         5n9RxpDGvxO+N0hf5WUVJ1zhOt6ePHENV1Z8F4M7+J7FocvBIcyHdUJ3LQo3+CmZkxPC
         L1+RwAghEGgCFuSDkHJqkjhFWDAyUNZNBDbeYl8asRhr55nEFhP3slV5wbNaXXNS/0DT
         BN9aD2cmR0dV6Mh9Q/HRYxvf7WFgn+tWLyKKi3oUNCzwp6welf33qZQ9PsYY7LnCjA6R
         MLxieEu8wjzDGW6xT9ZU81+jXMIoOlmg5WhiiJZauEPHzP3H5qTpX/DhsDGEmZ0T+qZo
         a9og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797017442; x=1797622242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
        b=Zh/UEcsv/FcVtlg5KXye+o44yzagTBn6SNCsX1iwo7jB3oDtPlUbAuvDGUvlL5GhJF
         zpncZkoNS2CckRRxZCQ7IU/tSwd+6ZxIGFHhy9UU8FRTYP7kzMqmW3LugHYqHht/yFlh
         8JTM+zkc2yaw1LwCs/taF8grH0tcFfrL7OTwAfKG4LHxPAbyHP0/ip0gjTVP0WefBcdg
         MuqcyQTe3VFuBZ98UOZbAcHaL1U6daf6Vo3rO85RSa3nQUlMWTz1JWKDuArl94Gy2cQ7
         IE2yi5rZkf+mn4RSjNzxT23/n+w1air8Zo24L8iTNwTttiVSBI7tFZYF8CFqStN7pW+v
         fW3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017442; x=1797622242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
        b=mwgQc4vNrGNn3UpuhbkYtNrM1Xf15DsYy5M8nxV9uTmmeL2O04tr8qBfhUiFe5LZJ6
         1Q2aFWVARngl5SQ+zW2J6bzUD9e7sHXfxI9Y/tOkmvE8iEjwLmCCxl6JZHEyhlvPRy6g
         BGUIFqHOco6+eBbCt6yQZ6kUYtMqxHG1vSDS1hwEqYIWINdML6tDSbP20wr+VUlZ/WUt
         kBiix7tWH+lTTRvJwDOlKZisGe3fA3KYdb1dJrgvy4TlqPS0vAQ3LK/dBOltEvw0KuQ5
         /KBI7w9+1+NWx6q+qdjMvIYK5mtX6XXNiJW3dlPc6xwOiOUMkx3gu2l7jPwz7AHIxYg2
         0nWA==
X-Forwarded-Encrypted: i=1; AL+hErEk1HTEZAaK6CuhD+cU7e2mGTVshhOB7QRmZLK9jrdc+OBFE0LgYNBKPpDjFLiTcVKpxXT5yzaXTYigvg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ky3+5h9nCD0fW4jYf2ypHAG7+WlYtb2fCdmCbhHZV6rUw9wm7
	0WOivtKwRHdkJTyWbsAjM53IUc9ga5piA7eAijrBABqdwpsbofGP5uFpf5qB1xrg+4sHCMcBfmB
	fDsNqyfKIq6KqXVAjjm4D8EyqEC09djnAvwT59gHlJ7y9e/mpqFL/Yc2+oSPfbE64w4L/3cG0aC
	8Lug/9IOfTkqwVNOSnI+z3uRsy4vfWsNfjfK3ebmk6
X-Gm-Gg: AZFdTZdcoSsoBo1T1xfrQZChcj2x2fNOSsN7OY31+80dzxZcmoDxDVA4ty77XLFJ6IJ
	ZEjyxBLodtu93nReDzHr128+VqrQ3j57XD5SUMTiicuTWGZ6+NSzh0opdxAmyCclHQoSpMgLTTP
	lk5wEFNHTqN6gzQK4ANZAesWdXx3tIsLlzK8QA1NMLIQ0OwuEd4Y1tG0CgNA2xwhuOwO/kfC95S
	Wi1c+p3A44d6yk4riVEig==
X-Received: by 2002:a05:6830:b14:b0:863:2172:f909 with SMTP id 46e09a7af769-8646c4d31abmr161258a34.8.1797017442472;
        Fri, 11 Dec 2026 11:30:42 -0800 (PST)
X-Received: by 2002:a05:6830:b14:b0:863:2172:f909 with SMTP id
 46e09a7af769-8646c4d31abmr161219a34.8.1797017442029; Fri, 11 Dec 2026
 11:30:42 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-8-robin.clark@oss.qualcomm.com> <179701409081.429129.9574095716960453780.b4-review@b4>
In-Reply-To: <179701409081.429129.9574095716960453780.b4-review@b4>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:30:30 -0800
X-Gm-Features: Aa3M54pJPuig7Gi1j1w8t4aAgP97dVlZQz6DZvi7Z0WvdcPvLcPKm8gvKFtZZY0
Message-ID: <CACSVV03_8kzmOPwzETsuCdf6hJW3tPLaDv_toYz6ffU73uuA3Q@mail.gmail.com>
Subject: Re: [PATCH v3 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: Daniel Almeida <daniel.almeida@kernel.org>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX8e71Au6uZqWo
 CgxlThzxOfWj7i08dL73JypYUWo6CJPZGUh/xxbovj+yPafv1i1kLVxQJeUCVzdUiFxxpq4T9Az
 dj25C+t8jJ6xHZkK9DlMKDbovwaCPzs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfXzozJsgLaxiQw
 fS3ceqxAeW+EYSVvpKIYllcFAVBKyARcUaUqW1OkBMGb2visT8/IegLoyYQI/kcY0nzg2bD5rTG
 y3s0T57+m6mRsNs45MPhg9K0v71F0PYiVsvAsSj7KZkX5yfXZxVZyAGL7YFND5Nphm9JBNneM0E
 pdCN2yu6gpXHgl4qWfzVCGhFiQtewh1/hBZQ9oqvdG32Ga9Hn5e8X6eQ0xWJuoM8gw9HYJoIhSt
 eaY1O9FDuP8l7mzNEYW/a3zh1pRz4ipVmhUlR5WjjI9Y8fFMFix/7/qNIzgM4Tb4vEsOC0ehPgB
 MDI1KMOf3BdQ7F1ijTnchf8RTnu9ux/Fnr7lSALC8mcaQR6u+WgBZpD1ja59gza5GCpuprqUhyH
 hK823N2STv717T0/9CwKXq6/Bys1czxnbb7oU9NsWAUOo4OoUXasRlnyGdLqubgtUga3Rr6SJTV
 jZGwOu/4kxkNC05keNQ==
X-Proofpoint-GUID: 2unfjUec2EofYbhi3oVRBlXkWM6JEc_q
X-Proofpoint-ORIG-GUID: 2unfjUec2EofYbhi3oVRBlXkWM6JEc_q
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c4f63 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=zz7IP2W6e504lQ5nlzsA:9 a=QEXdDO2ut3YA:10 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 suspectscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110077

On Fri, Dec 11, 2026 at 10:35=E2=80=AFAM Daniel Almeida
<daniel.almeida@kernel.org> wrote:
>
> On Thu, 10 Dec 2026 15:42:14 -0800, Rob Clark <robin.clark@oss.qualcomm.c=
om> wrote:
> > diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> > index 30b0c7a5f7279..aed0b3cfdb63f 100644
> > --- a/drivers/gpu/drm/drm_prime.c
> > +++ b/drivers/gpu/drm/drm_prime.c
> > @@ -347,14 +343,10 @@ int drm_gem_prime_fd_to_handle(struct drm_device =
*dev,
> >        * to detach.. which seems ok..
> >        */
> >       drm_gem_handle_delete(file_priv, *handle);
>
> The bot seems to be correct here.

Yeah, I've got a v3 (not sent yet) that deals with this.. but
re-arranges this fxn a bit more (splitting out a helper for the
prime.lock part).

BR,
-R
