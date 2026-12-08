Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741390;
	b=e2S9Zn6xWrumaMFLq5+iVotsIZEyq/n0Mq4ZRKlxX0+jUKl5AReFzrJsfplYwUv6Ncvg
	 rJoOeXT0j9vOGJn4ccl6TtjPih+E3o/3cskGuuft2N3vJqPdvjhNXL3GbNOQcS8JB9vx0
	 gd0ylYeXD8VOEkpuyyywX+LFko6zsXVnK2DR+L/NfOV+RR2kk9WWfABvFnzh7UA2qnr95
	 9mzxkYs+0WQyJJfA7J5VPBj84Kpi48X92iGysuaRtUFS8UUmwUIsXgpengk2M1Gg5LClM
	 6SrE1LcroGxiTIZ6oC+QVgE7xofNrAWjOMYIDuI2J9DgxaYyhMnPGKxR+1+TJJ0bCtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741390;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=thv59xNeK0xVR7LAXghOiMqrnAJvtkVljtGXl2SJJpI=;
	b=kWtXVhchHRT97r6LBxCd6sTnpwCOEuCXzBaKqKw7ca8Ip4Vc6NtuNxU4Pa6k32QRC4r3
	 pZc7UNf5aySEojnkC7Ra282EYcHxD3anLaoK/0vr2YKchZOvMiz2znRzTA8hWRMdO50si
	 lDcZNBGNzc6T3YB4GIu/ybTkzz9giCI7Dz50ICiLtzd5IE73uj4riOfr9UR9JxLYMTCY1
	 SR6bUF2Q9mcQEDbCKbVv84PNN6odL37yL9kM6/ZTdcvkYvlCMca8EPTCCgvdIDw/z/naY
	 BnC9o2nDF4szsPNZOVsby5O+FOwxoj18IM/mA0uGjeWS8b5Lu2DZNX4EGCP6zrNx6mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=b415KLdx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BQrWf+Zg;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75FB606A33E
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 14:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75FB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=b415KLdx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BQrWf+Zg
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C4A4D140015E
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 09:49:48 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Tue, 08 Dec 2026 09:49:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796741388;
	 x=1796827788; bh=thv59xNeK0xVR7LAXghOiMqrnAJvtkVljtGXl2SJJpI=; b=
	b415KLdxQLUTd6Y/GYGe1rSGrClizHlhpoATuuvkjaXLcnZACebv3vGhxPrStp/H
	CUbZxICaAQuENgO2Nz3rSUrgm/u0gwiFwEbDQmiPodwwPUb9r7XNNTxLy4JMhPBh
	IKdrkREp3bTioRAcml+L6J9vSjfcOnvOJIf+2hWRdhYo5cO1XrXGQDcepPQAyqAV
	BvyakEPQntJsmoiSAMxl34u+BqFXWujhYYynKsz48lr17Vql4LWpOd1TEz/4Nuic
	aVn0035fgXTofO8FqGsz7hrHKFKrtNK/N0zlU2IAszbpEkBoIEiOi3l1ReBEKtvd
	c+W6XHa1CzbJ84HFgwZytg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796741388; x=
	1796827788; bh=thv59xNeK0xVR7LAXghOiMqrnAJvtkVljtGXl2SJJpI=; b=B
	QrWf+ZglTunPpiq63BpgYHNjrZVhQ0yPYaJ8xXnQO/5iyq4Dwf2XiTWzOMPMJo/7
	1h0+UBUF3IoaZYvsYiLVi0YD/hRYtUEd1Ff1bylrwR5g1HU8xmDh9dUEImz6cnWy
	TQBXJW5ZRGh1uRLSiRkpfYumYml42Acz1URzHqhUSfklPInhgx486PsVc07XIP4M
	b2FHKshrBe6/D21Sp1YUzLso12t9sBnhoIbc96ZkMAZJ2T10Zu0s/XKWEkUDw1tp
	aKGivoQwBGjLAAXgJC4qaZgB6Hr2nJzo/XYRxElQQmH+6rdURy0tagOETmAONBV1
	QvQdKZ+AtETc89Zi7ZheQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796741388; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmQrcmVuZXNhc0ByYWduYXRlY2guc2U+;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:Iwy2ImAyR1w58kAwSwh7D2s8U6geMgCYzZcOxoQIWUlVsiT
	eRzomWeOFAMb7POvA1/tXDf38ZTJLZ0jglqWQhOHx50ac3VfMWmrVNNgOOPBROnZ
	3znlTfwZW+PWzaIIwHrj9rv7P4jFKNWjlWOWcUCVwJ5Eqky2wVbwCANEPOcwspb1
	sASBIqAAipmT4+stNI88I07BOXqzLM1SR9fDTAvrgJSQ/NYVge+W17Alzq4zuj8P
	Z0vlhqZxDMUroL+CBbr2PVbv1M3g3iKAt1u+4/1ll4Su0JAuq2F3+zbeenaPvH/H
	LMHKaCJvhs4bp7G9IPfBNHzy6w+FwUB2M/slu9g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zt6XuZkEfKGk3FKCFvhc9TUdexysECrZssuiZomfAqs=:P/qRG7zFzZhCPCH/WihV5n7IypNjy+RQdnf2RMSbsZk=;
X-ME-Sender: <xms:DBkYa0jMytfrCgdgnPMnOfFl-dbq_enhBXgQ-PngmFzxT6142TRxvw>
    <xme:DBkYa-jU4lyPR4JCm4X5aSyuO6lonAc_Wa9k4p03o1WVSYLjctm4iIaSBTQJpNNhZ
    tcuZys2kwvpkishEeuHFN-AedpbWgL2Q-tGNox4Usr8i8QMRkR53w>
X-ME-Received: <xmr:DBkYa8LT0gLBs4FcIu6Z1Xy7Il6N3oTJEQ7M_VYIAh2jU14imanwyYdz3GH1SiIWfVJdOsRRcRBjKZZiLQ4S_X_oNy9JPkU>
X-ME-Proxy-Cause: dmFkZTFo+KTmNjoV+2uxr1GIo5xqoSqVKgQZnsLg5vG3E60HD2i6Q5zodx/9rEShYrLADn
    jDle8zFZIJa4B78Vz70XW9MDz4cWXKAt0O6j7HMTFwvbrCF119l3ElDNyvbp2V92DtuK++
    XR5CmklBiWIlTtB4zaZ0VElrzbwDX1EdgZHr+85jr1JsEkXLPFoAo/Rjoltimaf8PuCWU7
    fMdGnEUpoJv29WRV3ROF7v/Pn5cYVS05uin6t4PEvaCVpolNSS1NXvULuIqg29IDpeD3uz
    1igfh5AoGD/NYXbin4bwEDCURRsLNqw/E/vTH3n0in+ijem/PWMaRoVpCgUMX7u86cPMbQ
    xyOtjyNlWCgPNaSD+D5Fi4qkJdsc14D4FU1DRCBDvUntYBzY+cUH4gYbIrHMyiJgjSxLey
    IjJpqreJT/lX2hiMKoAWKcAcymzPbonZt5WsTCGw4qrGyPMXIBZM9gEDB7T6Ji6na/TVcw
    gi/iHZ9ZT+qbvToa+2Qfpbys5t3u/ZggQy7IgvIN6r8jMf8BGwjXZpY5WmgXZFE5czsif1
    7QdgnP44fLtoF4oD2Y0ejFU07xNGUL3X+rO/cbiv6qyKyPqDEen1A/W1vuwBxqOPwaKVMa
    BZdH5a29YlUn66tzwXz5qqehFl1wyfHkwDUQMjRNO/lAtGmUml2mA0bTbYNA
X-ME-Proxy: <xmx:DBkYa1HP2BSfTx2MbixKWOgbP6isP-NCtHf0FophbMG4ufuuOIBfpQ>
    <xmx:DBkYa4RTeF0QUK2mQ529X2chDDcrMK4unLC9zJd78SuMESDsEwc7rQ>
    <xmx:DBkYa5doZVQj0DrMXiremZGr4ykn_kO6NvGHmHLoS--yQ-jSuo6PdQ>
    <xmx:DBkYa_qMHLEhF2Zqe4e_zas2iKuzDhNwmTofJWutFMqxh8Hcgw4vBQ>
    <xmx:DBkYazLvTKZOaPEH3zyfDnC7jWxEAwmRyjdjsX1RWM8pMKv-mmpw8dXu>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 09:49:47 -0500 (EST)
Date: Tue, 8 Dec 2026 15:49:46 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: linux-media@vger.kernel.org,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Paul Elder <paul.elder@ideasonboard.com>
Subject: Re: [PATCH raw2rgbpnm v2] Fix sign-compare warnings on 32-bit
 platforms
Message-ID: <20261208144946.GB2085107@ragnatech.se>
References: <20261206154500.187343-1-giulio.benetti@benettiengineering.com>
 <20261206164303.1570127-1-giulio.benetti@benettiengineering.com>
 <20261206174822.GA1344126@ragnatech.se>
 <008cdb02-c41c-44d8-ae8a-4a6a6ec9b43b@benettiengineering.com>
 <b5c0aea9-6c55-44da-9c35-d39cd578d97e@benettiengineering.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b5c0aea9-6c55-44da-9c35-d39cd578d97e@benettiengineering.com>

On 2026-12-08 15:12:45 +0100, Giulio Benetti wrote:
> On 12/8/26 3:02 PM, Giulio Benetti wrote:
> > Hi Niklas,
> > 
> > On 12/6/26 6:48 PM, Niklas Söderlund wrote:
> > > Hi Giulio,
> > > 
> > > On 2026-12-06 17:43:03 +0100, Giulio Benetti wrote:
> > > > On 32-bit platforms long and unsigned int have the same size, so
> > > > comparing the long file_size with an unsigned int value triggers
> > > > -Wsign-compare, which breaks the build as werror is enabled by default:
> > > > 
> > > > raw2rgbpnm.c:173:36: error: comparison of integer expressions of
> > > > different signedness: 'unsigned int' and 'long int'
> > > > [-Werror=sign- compare]
> > > > raw2rgbpnm.c:185:23: error: comparison of integer expressions of
> > > > different signedness: 'long int' and 'unsigned int'
> > > > [-Werror=sign- compare]
> > > > 
> > > > Check the value returned by ftell() against UINT_MAX right after
> > > > getting it, and store it in an unsigned int variable, so that the later
> > > > comparisons are between unsigned values and the casts can be dropped.
> > > 
> > > This is reworked, and also addressed, in a series fixing NV formats [1].
> > 
> > I've completely missed it. Thanks a lot, going to use that one and send
> > a new iteration to Buildroot.
> NAK: The series drops one of the two original errors, but get_file_size()
> still declares long file_size and keeps the > UINT_MAX check, so the other
> one now lives in the helper. So I'm going to keep
> my patch as is and once you release a new version of raw2rgbpnm I will
> rebase.
> 
> Problem is that you still need:
> ```
> --- a/raw2rgbpnm.c
> +++ b/raw2rgbpnm.c
> @@ -78,7 +78,7 @@ static unsigned int get_file_size(FILE *f)
>  	if (fseek(f, 0, SEEK_SET))
>  		error("fseek");
> 
> -	if (file_size > UINT_MAX)
> +	if ((unsigned long)file_size > UINT_MAX)

Ahh, cool thanks. I will update my patches.

>  		error("too large file");
> 
>  	return file_size;
> ```
> so I suggest you to rework your actual patch and send a V2.
> 
> Best regards
> Giulio

-- 
Kind Regards,
Niklas Söderlund
