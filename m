Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797762458;
	b=mKgH1Alsix/FLXzwcIXwffKETkoBdiwlWFQLKskB2miyYodYeSl5zqkExTyQYwyQdlhK
	 7uDJ4KK8vOgyYntNDdZG+EeeEeux3vriWmx3knlhQKYXSWzKiOUh7eefor/FdtJ0VdOL6
	 Fw1jLS5TOCI0Mcl8h7xToIEpSH/ncY/LB8ktbMNEOfpmofxD/qOAQPfEbVCXuKbyp/5Cv
	 bpdyX5nrR9qPeK1UvdgIG4KifTi+/uQcYbC9ecCS3lb08arq0RqX/i91VIJzEkVaWoD7V
	 +VmKYizehqYmmpKoIkk2Yh+X7nfv/cuOKt63Bhyf8rojCBrDg/M5xvSJukWMiI5GSnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=n5lilmWChD1aPYTFuA7dlSDPN44tsnx/RevAry1hU+w=;
	b=REa2TcaGEj4pPAn4D8m76ZKMQOgckbBvjKRsRu/6e1a0mlTKhLYYkCtfUIDPYcywr2Oo
	 SRya2pDucIiUfh5RJsTfQnPft0Qbu81E7T2TtDP3dyWnRpoo2TffnvRXwkd2XwNcshc7j
	 oLy/3BcBvn/yz+UzwQN5cWg/ka/LPTLr7iugd2MUjpj+KotfbAtUu03aIEywx5fOBKQZg
	 xwYZRrR83PLdvmZTuNveXpDtYzW6yikQ1fNVMwwpSMwAOoeLFCLpTHmZA2M9YeRumHxtO
	 oEqwNbYQwnWI7YfKSiGfhXpMAdd3f/cqpGgqamiobfmNNB1fjO+sd7PpOJuOVb51BJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=056BWftT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBA9606A325
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 10:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBA9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=056BWftT
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8f7e93005so1794277b3.1
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 02:27:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797762457; cv=none;
        d=google.com; s=arc-20260327;
        b=pK+42ze/gT3+sF3JSSdrOfgTm+pDb5tn+JbRfCV657+5Yca99WMTHdgON4slxtNDsi
         FhHNAi4IHup703wgDN+AyxFSv8tfRfdWidlkKeIAQaBlxzo9U5f9z3Ef2PkoP5t6GzSR
         WL8OLktoW9mm5NboMgXFWNaGYA4gD2neyqzrXwrXAokBkA/GlwVtWlDN7Sy3evxdSM6F
         mNW5UZ7epHa4Fu/YURTYTYmgWAV+rthoit4shq/FvNaOLJwv1R7KXWexmWdrK9eA7tsX
         XRadx9SuLPyd1maCC4ntcjO8S+o59GjK8i4ONVhbpGJKFXzVUJ59+lenYID5nqAQFMT6
         yIxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=n5lilmWChD1aPYTFuA7dlSDPN44tsnx/RevAry1hU+w=;
        fh=FsHo/wNC5amqRcvXV34A/iU02Dl45CeNWU1pzAlWhSk=;
        b=JVRD/DG7Il+aYOw3aL2m5/iHsuw//xr4xfxoRV86qOOZt0q4fdxi3gmzJHvwZ8jtvU
         SlrNe47fhEyM4Tsp6sPuBFM88uJFqyaYw5AwdwrI09zBtGqXpQABhnrygElEte8//B+l
         uUil2RrZSaq3q1osLr5pvF/e3nR9jEM0sBvkdoco2G/TjxQnDOYFq1JXUg9UcJqeevho
         J4E0+P7/Cdxi+9UiGpVzpYGzpSkQMQfLwPIyxk5BqylWlHEXS5MPGA+Mo9FCIP3U4bC2
         1Ca6TVzsIkWYU3yCbUCRNoJyJdhl4/OWy0tMNIzRatuoPIGY0X+cVBDeV/XRmCtwzJVZ
         azhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797762457; x=1798367257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n5lilmWChD1aPYTFuA7dlSDPN44tsnx/RevAry1hU+w=;
        b=056BWftTWeL016MTbaiYN36Bu9JtTj4be+qXpoNQipoa9z+dKx+/4eJ7MMbrTPXQ7E
         ADiIACD9mnzILaj/e0XEhCto+GzqbfA1/BX0xnwonOFV1o3CM4FtBSUZEV38YTPCsp2R
         ZbJFA9ZKqPa93bs7W/eWoiRgTwimX3j+PQE5Sh8wfju2ZE75h1vympHxRupbhWiYrj2B
         DaI0c4zaqDB7RlHh14GeHMweA3zhwHFy7Sn2063iZp1JETvRBb9tqZqjQO72BskToIsx
         28NXl5qLC4e2NzzjKgNf+KHV6fGbYTRxOkhZYa1rFGk01GEIaszTIB0cnBW7+EixKUuq
         Dpdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797762457; x=1798367257;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n5lilmWChD1aPYTFuA7dlSDPN44tsnx/RevAry1hU+w=;
        b=Ey29Ld4TPacRwWUtsC9Z3oOzLaTT+HL3SbbKuAnDYyPm+v6pSj1biiJzmK9+xtnDJ3
         QPLzBdBoA6LbO27Hvmnv7t59H4y/xda7gF2n1Pozk+b7mwI4jnGN1GrTmarwsTxMK95L
         7TsPq7rLvvKiV4XIgwOvzMN2LtsUUABAOdlP80LFXrwy1Jv4UdZiLvaLk1ciPtqpmvLc
         icN0bz6byc8WSdwG/4xn0I5pI+B8cEDNizE4wP2p/hdYT1S+EeU0ns4RbnwgQ+5Geb2Q
         Kp3XFcN5jR989R+KQZauPUdurH4FjElqRMTqdcWb1Kdv6TAwGyQRQBbV60VaDi1dkmnu
         tuLA==
X-Forwarded-Encrypted: i=1; AL+hErFVx9t+goic1QhQOb6orETo+iy30rvFtfJBaWXuN1nLq88541297ee9hLlFvtdZRqI3XbbcJNmzD8j0/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEogOeKRL4h+mEbGgpg1uEudqKZuXyb0rX3nrhE0RTfTyCa0l4R
	5mKYjOMhRnMoFJi3TpOpb6CfPA3jJuUQeXH3mg4RU7es4HjmTP9wHLdZaHJth+0EXglyBeMaldS
	FrtAQAnaYkeJYg6HwC6gw7ZzJEsSIac4=
X-Gm-Gg: AZFdTZeoi2FEnGE2LWyfh3GkgvACENtaXx5Fmny/UgsgdNu1gJgVf9PXAECC2K0QR5y
	Sd/uhX4e09P8/M7OgRD7B0eCEBoDEZ1AyI/yKOAcBJFjBV2PRC7rEVGoD8lqkEIBZu2SW6zQfTm
	n1VKth/kXm5ZNlNU1pJra0Ek/rYF3xsisAHMrSBT+/n0TopmzTBsHsDtmMetZoztfRNqhpY4mYe
	FvlUy4TibqatD1V6mG/fbdPTDfaQIzfuQqwSL6F+fbFvp3C/rKETozkvFJNKVmBeiki7T6idaiV
	2K1n+xPXCGVsNMhGovF50K+9r8JtbMAQLV5SmMtI7nh8gohdpq6aEKulRsRnab3bkInakzHGi3p
	RTsOHE9eJJCrwwAUKmEqC1/VjmA0GtN5u8fC8GJ7CrtpPcVfSlJG2t2h7QMwAnmaJQsk6yyielA
	Ix9ETnVHiugR1+8Io=
X-Received: by 2002:a05:690e:11c1:b0:681:e458:c10c with SMTP id
 956f58d0204a3-681e458c4b5mr621963d50.114.1797762457203; Sun, 20 Dec 2026
 02:27:37 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124213205.807361-1-martin.blumenstingl@googlemail.com>
In-Reply-To: <20261124213205.807361-1-martin.blumenstingl@googlemail.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 20 Dec 2026 11:27:26 +0100
X-Gm-Features: Aa3M54oDLRIpElXSw73-pECcX-EG-muw3i1eviYMmTC6iQcmm9NIxhGVF8g-_rQ
Message-ID: <CAFBinCDfVYBycs+L5=kHqGe34Q09SpBHr=FV437dFoSbcOt2Pg@mail.gmail.com>
Subject: Re: [PATCH v2] media: i2c: saa7115: only select SECAM for SECAM-only
 standard sets
To: mchehab@kernel.org, linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com, hverkuil+cisco@kernel.org, 
	birenpandya@gmail.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 10:32=E2=80=AFPM Martin Blumenstingl
<martin.blumenstingl@googlemail.com> wrote:
>
> For the SAA7111(A), SAA7113 and GM7113C the chroma standard (CSTD bits
> of register 0x0e) is selected in saa711x_set_v4lstd(). Since commit
> a9aaec4e83e6 ("V4L/DVB (5408): Fix SECAM handling on saa7115") SECAM
> is chosen as soon as the requested set contains any SECAM standard,
> even if the set also contains PAL or NTSC standards.
>
> Such mixed sets are passed to the driver in normal use: for these chips
> saa711x_querystd() can only determine the number of lines, so on a
> 625-line signal VIDIOC_QUERYSTD returns all of V4L2_STD_625_50 (PAL,
> PAL-N, PAL-Nc and SECAM). An application which sets the detected
> standard (v4l2-ctl does this before streaming) then gets SECAM decoding
> of a PAL signal. On an SAA7113 this results in a picture without
> colour (U and V are a constant 128) and RDCAP in status byte 2 is
> cleared, so saa711x_g_input_status() reports V4L2_IN_ST_NO_SIGNAL even
> though the decoder is locked to the signal.
>
> The intention of the original change was most likely that a single
> SECAM variant (for example V4L2_STD_SECAM_L) selects SECAM as well, not
> only the whole V4L2_STD_SECAM group. Keep that, but only select SECAM
> when the set consists of SECAM standards only. For 625-line sets this
> is the same condition the saa7127 driver uses for its SECAM
> configuration, and for the sets applications pass in practice
> (VIDIOC_QUERYSTD results, V4L2_STD_ALL or single standards) it gives
> the same result as other decoder drivers such as tvp5150 and adv7180,
> which test for SECAM only after PAL and NTSC.
>
> Mixed sets now keep CSTD =3D 000 (PAL BGDHI for 50 Hz, NTSC M for 60 Hz),
> which matches the behaviour before that commit. This also stops the
> driver from programming CSTD =3D 101 for 60 Hz when a set such as
> V4L2_STD_ALL is requested, which is reserved on the SAA7113 and selects
> PAL 4.43 on the SAA7111A.
>
> While here, document CSTD =3D 101 in the table above the code and add a
> comment that CSTD =3D 000 is used when none of the cases match. CSTD =3D =
101
> is listed in table 42 ("Chrominance control subaddress 0Eh") of the
> SAA7113H data sheet (Rev. 02, 9 May 2005) and in table 26 ("Chrominance
> control SA0E") of the SAA7111A data sheet (1998 May 15).
>
> Link: https://www.mouser.lt/datasheet/2/302/SAA7113H_2-87651.pdf
> Link: https://www.eecg.toronto.edu/~tm4/SAA7111A_4.pdf
> Fixes: a9aaec4e83e6 ("V4L/DVB (5408): Fix SECAM handling on saa7115")
> Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
gentle ping.
Personally, I don't need this to go through -fixes, -next is just fine

I should also have noted that I have tested this with SAA7113H hardware.
