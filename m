Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795942164;
	b=BxDEEvqGLeb91axOLuM2p9i//1dKB7LX2dWcl5b6kS2IrV3MZd7pbN0x8xTX1b8KvSDp
	 rGzbhgPrcBOuMPs3DBWEBSbrHtEOSWzzZLw2V+Ugd71DVNUQRLh52VBr/7KJp25KZsKf4
	 0THmFZFezi0q7qy/u+wJaVnaEIPmDA/M6NZt1P3I2Xv2h18qPdbu9Ci9xBHORueiKnuVO
	 YpmNQdM5db3J/cSXKUCDrjnmF3WgPA0lFBfjxP6PXUUl3v5Ffs7y7uybeX/9ty1FYZlq5
	 83YEhseBabMaQJ/Ud6anAiFelpMP0HtV/SNY6d9zBYBfoZfO9+m+X/rkIcgad0KIbXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
	b=sco/CUkbobE+qxalM23fsmQ7tU30/9YnQv13J2w3eb4fFfPUM4vzXKQowohKV9nktVim
	 0DvIpvGCXrk7uH0wVUcfybGgZkPWEQyt4sdgnZRysHQZgjc/siiEhVSHTjVBSOIcnel8c
	 pQa17qzT/s7QCdSaF2FxegQVRr91GB6v18ot0pOKDOS+Rx7gbFvy0xLUiAL3cWAWCfuU4
	 e2WVmWSl9bUwWbWP7a1g9t9fSlofQ7KVPhb4ZkOCaI7WJPz1lx9zxUtKWhMnk/Ok7GdFx
	 uxBTdqdEevvh0iiSvchDjp56RY7TMrOfu0t+U2hAyC5UHZ5WWtmw53L2CqUGNv+iURg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Lyd/Cpwh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0DD606A327
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 08:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0DD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Lyd/Cpwh
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9497a167a6aso1214830385a.1
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 00:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795942162; cv=none;
        d=google.com; s=arc-20260327;
        b=mejCeFcreO8GxPcqembITxYOh051XtZ1t6MTXZ/2C4XvXzWUNUUd2lz/JxPaZXWn5T
         eIc4SU2XAhRlFzgMdEnxhyRRZdySBzgH1dzxfMzlOV1LBD3YfPigRFKepPtm9hJNv3vV
         Wxu6CvL2ZhyzF96U/8XAmW3t10r+Tkq9liaonwm4nVtW7gjCzMgJneqENbYDtc5TKiSt
         K6MGO24AChfA8+M2eE9Ai95u4BcGPShFRBhIILrsk81+zOlgLmbltPpyadybSKSIUPXz
         BacmKN2k5XY0nVJtC7xGxBpNhSmfp6FyvSwk7Olx0BuSNo6BS9MsdSYoOpPCPxqBeg2t
         VXWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        fh=GT8lxyqSxDSV8gjDXeFhBFFGTlBxLUGFWquvQVQJrbY=;
        b=IR5IrqALFNvjLkRid7Oh2x8polS5WhbG+UOMHH12s41ujJE5gSAO7aKgHyOGJYUpbn
         3ClvyC04hAzFstPPBvIOwbAv8ndbb/UezHjz1sewMhmd+q8lnt8s6O0dC9MMK/sY+Y6P
         Sm+7O/VNL0CXnCoryQPt9bgTKPerTlHIAgobrplzlp+MOCnRrprOwgVhHBFV9D3/9L2n
         +ycIEWaQzrZ5a5ndKWpkJmkTTzSwK6kcAUPX3fJlz96bKI9BG+FILPzfwlkvR6b6KHK6
         OUp8+T+WQC0wfI5qmqe7CkjBublrOxkRDr5xifERm8B4YR0GiGvdSRPfYxrD3XjIttQL
         KS/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795942162; x=1796546962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=Lyd/CpwhziaZqroXW4mHNbNKcri2pR3UEOLTUdH/hTeWW9m90ATVAiYVX+K2s7ziTb
         Dik+Y/M4yWBhHXZquvGyN9S8iuukn6SR8au+PSspd09Neqvys4Y5ixgpDSIrfGibwFpv
         xWCTToPGKjFJBVq1fg9A4O37Bz338U1txqqBjaXT/auzra2VcbeEV5EH3dYlAENCQRpu
         O2d3l9gwj864TOZUiJTnD6rUdTLjQbfr/mkOqrxpPJgKWgKELiwCr04pic9r+b19HXbT
         vP/DKwcRm1q+4a/bjIUhOMy9ZD+lCllu+pXRGrEAzMS94EJsIWwWsT7OWKS/6s570FTy
         wKug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942162; x=1796546962;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=FBdTocX5CauPbSwysfcWhEHfylC3KPpMRG62bZyztCN+P+vzpa9/6/QhY3MfksO/fT
         v18m5sOAUcXNXVPAHaSSypmH3WRzEpDsFNDSXeNo8mSbHTyKhlE6TEnQPopXBc9aZBCt
         87WYiw/af7RQXuu2X94sxM3YJftW2IxBtNS2EUMfmIauP1GBEbmBRXUwH+143SF+idil
         INRKPtjjnnSnX2YTvSsO/OxhiaqDPUOXgEY54Gs5jePd431fQLKikfXNcgPiZw2EjWdt
         Q/UbV7YdsU0CkJCzyRBiGFfeOn9lHCygTkrYXz8WusIGN6iNHbg6qYgRRbIy7XoaHWDw
         2mYw==
X-Forwarded-Encrypted: i=1; AL+hErHl8+LS0ipGtlBtUwRd0hybM+UnloFmYToT3F/Nkm0FuLWGNxlgVNd1OQPMxtVJaKsM0hxZjZSgUVq8Cw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+P+YQig0xhFTpzDjwCuCxtDqTizkFGAADnPzd07RgMj7fvr5rD
	59Gvt2+nRoiwjCEJQMj+fKR3Y209SeTWI2G1vt8aXjKBRSevyut2NadkjGOJHbKdo2UtfFrVazv
	vktUxmaRHzcP2qLPTO7+w4NbV5m68gGvXjPoDKobtog==
X-Gm-Gg: AZFdTZd2ThK5EesMKmpaMrADtgA99DgLYEyUPdVLwrmLUqzK/NByt/wNO4TYR1IYqev
	SYgWBKINTAWVSVBixPZJM1LTBU/TUMpp+xgZFctrXcXaI4r7qM7y1TbVlNFSLjm2nE0ANJFpFoa
	2G/Xb0DruewIcj4bBvSsT+HgK/pGCXxSsSOFwooz2HKJnVuh2fdvHR/wRRIxvCwkO1w5fSSk6au
	NnTjxsm+pBg0aPCtfVklj61I2gF9lMjsMT43aG4Qmz/nEzQwvDsavPTixBigg9qCBEA5p9DiBzm
	MSU3jMiLGwBZzPkHYOdscNNH9rEWMwJjThkpouGQUswq77ppHRkUe6if+tJfrOaROnsaEV0phXi
	GfewsTEugwuFjqBM2bgWYSBqEPCfqShm4L5u9T0Yda8lHxcj26sE6jYLfoo2OIoudcfPK4mIMem
	VWOqHi5Fl2IYszg9j2NuI=
X-Received: by 2002:a05:620a:29c8:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-949baa09d3cmr5138971285a.35.1795942161665; Sun, 29 Nov 2026
 00:49:21 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-2-3ab40aa17157@tomeuvizoso.net> <20261026-illegal-gifted-rooster-047a1a@quoll>
In-Reply-To: <20261026-illegal-gifted-rooster-047a1a@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 09:49:10 +0100
X-Gm-Features: Aa3M54p7GJ5Ss2cjXAcaMR3h4-G0ruol84bIbd8RXtmKmjpssIV0-_V6Q9_Kr50
Message-ID: <CAPsqS2Q=ykF35p-W0QQQYKqt6VoZYtux2QEZU78Ys7gb-1iEbg@mail.gmail.com>
Subject: Re: [PATCH v3 02/16] dt-bindings: remoteproc: k3-dsp: Allow a second sub-mailbox
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 8:49=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:27AM +0200, Tomeu Vizoso wrote:
> > Allow specifying a second sub-mailbox that could be used by the firmwar=
e
> > in addition to the first one, which is taken by remoteproc.
> >
> > This is required by firmware that doesn't use rpmsg for their
> > communication with the Linux kernel.
> >
> > Assisted-by: LLM
>
> Drop
>
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
>
> DCO mismatch.
>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml        | 10 ++=
++++----
> >  1 file changed, 6 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index 278b88b7f906..d6319c8e96f8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -51,10 +51,12 @@ properties:
> >
> >    mboxes:
> >      description: |
> > -      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
> > -      communication with the remote processor. This property should ma=
tch
> > -      with the sub-mailbox node used in the firmware image.
> > -    maxItems: 1
> > +      OMAP Mailbox specifiers denoting the sub-mailboxes allotted to
> > +      communication with the remote processor. The first is the one th=
e
> > +      remoteproc core uses and should match the sub-mailbox node used =
in the
> > +      firmware image. The second is optional.
>
> Instead list the items with description and minItems: 1. Don't repeat
> constraints in free form text.

All feedback taken in v4, thanks.

Tomeu

> > +    minItems: 1
>
> Best regards,
> Krzysztof
>
