Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796764776;
	b=YpHMUg+Se8T3lqCrgc4760VWAOO6JvgyYknJyQCxjHxo/v7blgOo7W2D4HpjSiZpzkDZ
	 dwCXHbc9LwjbRQqI/h1YsH63zQjMIaUIUxlA+kiNmlZNK7aSkz7nbXsyyU7/ssrMmAbnF
	 C7VgcSKG/2GjCxm1e/8h2ThgqFRm4GpO+K+o/DiDKu4SGZjJArjh6Hgb5DCw7bRWrSpiH
	 G4Bw00gaNY/gFZynvyM+GnGRdmTSk74drhCnpnLiU+fNLFSosyx6YTUXEgmdX5AL4+Izm
	 FH7Zmd7Yqqk04Co+/RF3JDHiPh8BM8r3x56HdIk/x/bfP2/Gqama5yDbS9YBfXkIl6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cPft3V7apHBYjptAPdFoEZgLw09eadeeRP9FvE0RBT4=;
	b=3pVThdTXRIBbORxB9v1UcIzLMkJeHVAauYnPJlrNr2VfN8jWyOC19p19j5FuVsw7WWRZ
	 HdHtEfKRq3mg550DZ/+YPwgwx4aA6Erw3tsxYoQTww43T2Xwx2zk5Ij0bR8DQl88LNrHa
	 Py2e4FRCkHpe0AU0GiKyfpkRxwI/4z3XBcCfvWks+BzypgMKoLfaUuPIldmbeeh1Hecu9
	 mJb2Jkr60+dJMzxT6OBfsdcrCq2AWUoL5vmbhI3J1l3LkSAAtZYK8ywXJxfUN/vxiDaGl
	 l0On+xZaF3Kx+H8io9Pvxw2mreuBGBvbY7mQJuUbhP0oD7X7W3oxEXVK4kLpp5mo6HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYEwIsYh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA4A606A32D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 21:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA4A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYEwIsYh
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55725f83eeso22889266b.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 13:19:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796764774; cv=none;
        d=google.com; s=arc-20260327;
        b=iyW2wxCAczaIAYPVjhf/k8iDy6/pswupRAcuyqAPxJX8k6I26dG/QtGFHC5JieiI6m
         A8LPcz2P5QB2VV0qVGxYwNtDXDoWyAkY3MIA0GumS2gp0tuH12W+WwImgZcZy0pXpCMW
         /w01qKqm5bUA+YvF38WQ4QbuLVeWrMehCWlm3agbjyLOSLTYNsxvqnF6phyx4gn2f1TZ
         4lgpWppiOMGYG8/srI2qpzYuDCd8EKVfzGRGOErL/C0paXjW1GM3KJkdVSJIy2FG+NY7
         n/DE/+JESvRykrMcynYAnVd9cyS2mAlf2kDEv3GGQHim90O7IqAhwGfNVY8XwvLE7T4t
         aPRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=cPft3V7apHBYjptAPdFoEZgLw09eadeeRP9FvE0RBT4=;
        fh=s92sSmFwWoF4jQXopFKo/komoIRIWF0jbJUb7ks1yCw=;
        b=YsSUcWPeNYnczW7mPr+9QJ28Fu5cIGGV+pMoEtf7rVJ1JXjPUiFrigCSVLCAzxObGu
         1dicPnWH0Vgzjv9SVoNJNj4MKy5nszb+QafOVQf/ceQZT9netmRQ7k9GuOL23RmWB1ku
         o4s14vJuY59bLEzQ0UtzPaH8ePsfQ4HgHFYoL4givs4XgoxfGKzpKRY7lwwGsdzezTln
         RgCyA5Y07xycZcTjW2slnlmgux29TmZKVBnT0bT2icVOw+noDfyYjZN+QRFIqSQNYBAJ
         sc/xVSP3Mgj/iv/6qx5v4hyfD29tcGuFEE/sq3dJkvPRXDEIeIJzs/q39LucXuhmmFRU
         oCiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796764774; x=1797369574; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPft3V7apHBYjptAPdFoEZgLw09eadeeRP9FvE0RBT4=;
        b=IYEwIsYhmrfx15+83O2q3/SFRDxLBccJwE+FSaaZ2m5EVoSgH5Yd+TM2JWESmbivC1
         4+dJlmHGHTqxYsfWGNlRUFVvqo+n5SVNag8GEK52hpKjt5bKqUk4PuG9lWHNodbxuPpL
         dn5PPkoWCa6T5VYcep5aOSNT2tg3d7irXhJC3+TE3kyVOPQK+yVy1LKAbJJ65iSmwxe4
         4zAIDZVxx3jUrEqMwnwasd/rkGdLZ6if4TjksdYmy5O6o5Jmm/kdU8tzZ4JrTQPH3aM/
         Z6Ynyf35A/zScc95A6RlV8yt7vTRqiDtaxpr3Tgjbz7T0bpuC0NbouOcusxEmeSmaWoo
         BNhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764774; x=1797369574;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cPft3V7apHBYjptAPdFoEZgLw09eadeeRP9FvE0RBT4=;
        b=rbJw9J8ZdxsIVjUNTeEbCIFG7ZlfrbhENTpY1lMk6EAcyZjnSGIwaw7daptbMmV1QO
         exC1xRNsFOedidSIVxle0Akf9lN1hVp6x3X6vB1Dlx6SBA5JFqUfbW/bICNGqCUv05lk
         QzzydRwqTbLgSeqwnejiF1CZP/h96FwCUECHEE0wR3sWt1rdkm4yHypAMC+TW7x/LNJe
         1PcaCtAGiuB+ai5IiOKokINPVXKFdueLYIgfvx5oH8c2Wg136qiMLGSROUh8fGsXlqho
         QamZr3XeU0uvX/xEyMmqc/Aqr4hDXyeRtSQdKyDE308ZysAIHpAWseqUK9s8VP4AIVEC
         /Pcg==
X-Forwarded-Encrypted: i=1; AL+hErFJgAXTsS+xFoWSDzCLyvNdHHLQhGlAFjZJlJRz2b3MY/dz0L8mFW1hLSbUBVGgOgx6woezi3KyIrZyJQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/yoW8YCiifhhMOyiuBIsPq650p+flXT5fmu9iIH08GNYw7aYAO
	CrpfQfPALRsob/H4WitDqgwqvzKCsWgDJOyhPnAvWHI9taCKAssLRn3M1A2gVd12Wo/rgfgMFlm
	WmHPtOZ169LA7pQiqFYvNGCnPtd2bdygKdEjO
X-Gm-Gg: AZFdTZesU7VU3WxIBPTMvD28qr1M2a/XPmVWwZMidNt4mwLFx4WjHjr/zd0qDb99YuP
	gfCl4C5tROjsOmpkPtA82U2uRb7boUeAajvq0VVQni+OQy72e3R5zRG9q4/Tcu2Jw5zF08z6SfI
	UZRBeByV43K82os/K3irkgGFCeHUwBBhW9RjPv3RSAyEqjNF6YzEPxFbfN93uCkw5o9Mvo3hf0f
	JyhY4xLJG0w9XCLH6u/N054r0ZHInDhk82nIejMg3iLWTXIQUQr9oZVM6VFBk0eyvC/95GOl6RJ
	fpdu7EBnXy6MTuleUujBa/f8TX0c1/FWE+4i/KD+OJVOqCXF2zAaAqB1DBi8BJUQ2TPPR9bPuHu
	S3qGrZRPNJ+y4eOUBPT5flJqomR8LzBk8PB4k
X-Received: by 2002:a17:906:d288:b0:c40:9839:c892 with SMTP id
 a640c23a62f3a-c55960b65a8mr42940966b.19.1796764774048; Tue, 08 Dec 2026
 13:19:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 13:19:33 -0800
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
In-Reply-To: <37ecd4c5-e768-486f-a7b3-2e8a46e4d4df@fairphone.com>
References: <CA+7Hbh+=SOYBqqQN_z6869s54hE9QpKSr-mZ0+2EtdNG=DMPbw@mail.gmail.com>
 <37ecd4c5-e768-486f-a7b3-2e8a46e4d4df@fairphone.com>
Date: Tue, 8 Dec 2026 13:19:33 -0800
X-Gm-Features: Aa3M54qcK4Phkd4234IO-IJ_2RAYr8XsAnyoq19d8vodgKIuGRW_KDK_Hw2tTgg
Message-ID: <CA+7Hbh+3h94JoEtSfdXxrgJeVrv06+WKQFpe0qhxfEUc39zNZQ@mail.gmail.com>
Subject: Re: Surface Pro 11 OLED: tested optional vddio for DW9800K (re:
 [PATCH v4 0/3])
To: griffin.kroah@fairphone.com
Cc: sakari.ailus@linux.intel.com, git@apitzsch.eu, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Griffin, Sakari and all,

I have a follow-up on the runtime focus ramps in dw9719, separate
from the optional vddio work.

I applied a small endpoint fix on top of your complete v4 series.
It makes the park ramp reach its final step and the resume ramp
reach the requested focus position. The ARM64 driver object built
cleanly with W=1.

Separately, on my Snapdragon Surface Pro 11 OLED, I instrumented our
existing board driver and checked the DW9800K register directly.
In six runtime suspend/resume cycles it parked at 512 and restored
479, 513 or 549 exactly, twice per position. That run used our
board driver, not the standalone patch on v4.

Would you prefer that I send the endpoint fix separately, preserving
the current park position for each actuator, and leave any DW9800K
midpoint parking change for separate review?

Thanks,
George

On Thu, 26 Nov 2026 16:10:59 +0100, Griffin Kroah-Hartman
<griffin.kroah@fairphone.com> wrote:
> Hello George,
>
> Re-sending in plaintext...
>
> On 11/21/26 22:46, geoca wrote:
> > Hi Griffin, Sakari and all,
>
> > Would you prefer the vddio support as a separate series after the v4
> > binding settles, or incorporated into a subsequent v4 revision?
>
> I'll put out a new patchset version soon enough, a solution for this
> could be you using a tool such as B4 to list my patch series as a
> dependency, then you could just send it out as I churn out more
> revisions until successfully mainlined.
> Otherwise, I only work a day a week so waiting for me to finish might
> take a while.
>
> > Thanks,
> > George
>
> Thanks,
> Griffin
