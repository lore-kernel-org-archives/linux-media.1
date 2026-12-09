Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814104;
	b=nD1WLqm1MhHLJQb9wKWxNXdT4D4tTj7uFMoQTsCmnT+iSdPauOw7cl4M7z/uwG4yo+P8
	 +XKH1l5+cH97hs/a7w72v30ybPcKVm3e1haUHPpJdBzZ0Jqfkc9DrvjI2+A/BFpZwhFkR
	 K1rUzzRPpzXWppwoSyyanXyiJ4X/0wzx3zoy/K+rRXgvrfVFfCaNg9hXZOKHtxie1HaoE
	 T+mifuuc/cM1mTf72TowrSYFwbAr8XCjY2ezalhiLnulohvXu5QSaGAiaQ/8K5mQl1JB3
	 InPbniexeIpTAUfly58/5dYB9pIQoYGCv8tY1ASm+w/Bf3PEdAOJSqRRK2Gb+VsYY8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814104;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ytf4H1x2ly59UQeqOf+NV/b3flrd7I37aSiJcquK5b4=;
	b=ogaReO8Vzio85mYRe7Z6uHgPk8GWK0GKCizcicEqz7lFqSD/J62vuegA0eQYPhyx0Cqk
	 1nMerNpE9KV1voxxuMM/SYrE3y4d44Ns1geNrklq5uHkm3RHgIBl9WYi/F+MONNvv+0VA
	 mz+kcyW0juW0OOI00Ti/qwdXMrjobZ44nq+4Z4mRd3tYzqdJ6K/ioMz1dZOpTGQHpfbp2
	 H4UDDDUyqBLePQiuYMoH2lygsXuNSkjUj+S2fa/CVKRSjtVHojnO+YLaUN/VXDiJ18Tog
	 38OpkLh8WeywXOAw9Tb3/if3qzoQWw6TLOIkanTysZerIf2ki6IRpJJKuYhLUqfb3TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3DoCbf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E799C606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 11:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3DoCbf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435081F00936;
	Wed,  9 Dec 2026 11:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796814103;
	bh=Ytf4H1x2ly59UQeqOf+NV/b3flrd7I37aSiJcquK5b4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=f3DoCbf7MWjMRbHMknErZUgaHPFEnovD/DmNRxDlQ1mUbVqxUvCByYaXGMLdTlJp9
	 zdxZsDqXt3mFdl34ODaeMVGIpa5A/ejM5Bspi2VSStOdsji7ocyCUUYqRjk98II6p8
	 yvMRAYlMSaOmF8LbdIF+EegZtubuWb0bro1MAWY52SrXEjvEOyze/JrdNELKRLujlQ
	 +OnYjphSa11Bimi2JMKrtNYG7BCd+as5PJX/QJp4N3hi6r5r+/460+Lu3hp4Mams8F
	 WsXmQGPBtMGsW8WLtSbBO9E/UQQp0vi7mofz361Wgihx1LTxFlgJuEmOmcfBVRKp4G
	 QxuXy0p0tVFZw==
Date: Wed, 9 Dec 2026 12:01:38 +0100
From: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
To: Ryuki Maruyama <info@doany.io>
Cc: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, Mauro
 Carvalho Chehab <mchehab@kernel.org>, "tskd08@gmail.com"
 <tskd08@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Subject: Re: [RFC] media: dvb: add SYS_ISDBS3 delivery system
Message-ID: <20261209120138.35f60883@foz.lan>
In-Reply-To: <20261209-isdbs3-rfc-acks-4b7e19d2c6a8@doany.io>
References: <TYCPR01MB88506BC7FF73705F292AAE80A1712@TYCPR01MB8850.jpnprd01.prod.outlook.com>
	<20261206105104.58f73ce5@foz.lan>
	<20261206-isdbs3-rfc-reply1-8d41b7c2e9f3@doany.io>
	<20261206134949.1f8a6d49@foz.lan>
	<20261209-isdbs3-rfc-acks-4b7e19d2c6a8@doany.io>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 9 Dec 2026 03:02:09 +0000
Ryuki Maruyama <info@doany.io> wrote:

> Hi Mauro,
> 
> On Sun, 6 Dec 2026 13:49:49 +0100
> Mauro Carvalho Chehab <mchehab+huawei@kernel.org> wrote:
> >> The proposal does not expand layer[]. DTV_MODULATION and
> >> DTV_INNER_FEC would report only the mode that carries most of the
> >> selected stream, and layer[] would not be used for SYS_ISDBS3.  
> >
> > In principle, sounds ok, but only if all hardware can autodetect
> > and autodetect is mandatory at ARIB docs.  
> 
> As I read ARIB STD-B44, the modulation and code rate are not tuning
> parameters: TMCC signals the transmission mode of every slot, and
> the receiver needs TMCC to know how to demodulate each slot. I could
> not find a clause that says "autodetect is mandatory" in those words,
> but the standard gives the receiver no other way to learn the
> per-slot modes.
> 
> ISDB-S works the same way: tc90522 only takes the TSID when tuning.
> On read-back it reports the two ISDB-S hierarchy levels in layer[];
> for ISDB-S3 the proposal keeps the single main mode in
> DTV_MODULATION and DTV_INNER_FEC instead.
> 
> The out-of-tree TBS6812 driver matches this: for ISDB-S3 it gives the
> demod only the stream ID (the tuner gets the frequency) and never
> writes a modulation or code rate. The only ISDB-S3 demods I know of
> are Sony's (the CXD2857ER in that card and its relatives), and I do
> not know of one that takes the modulation as an input.

Ok.

> >> - the tbsecp3 bridge files say "version 3 of the License, or (at
> >>   your option) any later version", except tbsecp3-asi.c, which has
> >>   no notice  
> >
> > Ok. If the author of the bridge acks and the major contributors, this
> > can be changed.  
> 
> Status of the license permissions for tbsecp3:
> 
> - Luis Alves, the original author (MODULE_AUTHOR), wrote it on his
>   own, not for TBS. He agreed by email on Dec 7 that the license of
>   his code can be changed as needed for kernel merging.
> - otya128, who maintains the out-of-tree TBS6812 driver, said their
>   own changes may be GPL-2.0-or-later [1].
> - An engineer at TBS replied by email on Dec 9 to my question about
>   the tbsecp3 license: "We agree that you can change it to GPL2.0,
>   it's not a problem."

Good!

> 
> I have asked TBS two follow-up questions: whether GPL-2.0-or-later is
> also fine, and whether the commits by crazycat69, tbslucy and
> Davin622 in TBS's tree were written for TBS, so that TBS's agreement
> covers them. I track the answers in [2]. I will Cc Luis, otya128,
> TBS and those contributors on the series and ask for their Acked-by
> on the license change. Every file submitted for mainline,
> tbsecp3-asi.c included, will carry an SPDX-License-Identifier line
> (GPL-2.0-only or GPL-2.0-or-later, depending on the answers) that
> matches MODULE_LICENSE("GPL").

For us, either GPL-2.0-only or GPL-2.0-or-later is fine. Yet,
GPL-2.0-or-later makes more sense for those modules that are currently
using GPL-3.0-or-later.

> Once these answers are in, I will send the RFC series with the uAPI,
> its documentation and a driver, and the libdvbv5 changes separately
> to v4l-utils.

Sounds good. Please copy the original authors on such RFC for them
to be aware of the upstream efforts.

I recommend you, in parallel, to also submit a PR to the OOT project
changing the license there as well.

> 
> [1] https://github.com/otya128/tbs6812_drv/issues/3
> [2] https://github.com/tbsdtv/linux_media/issues/434
> 
> Thanks,
> Ruk

Thanks,
Mauro
