Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795512;
	b=gfyOE5pHOJq7hHYpkHUZkgmG/3iw8vHyD5Q4Lm3nch/ZnCh+PZwwb49HTdQKNJnvAVA9
	 vcnZmQ6o6rCaH+m0MbrI9aW7p6k/lduyGC9aK9xy2s2RWl50tbSY5vNyNBzWtDV6tw+cX
	 sqjecd+PcYuVfete2m4OWRMzlmRIYlpUJLxds8YDmYF5ZvDj8trCbu0gL5OKBIhfZPVV4
	 eTI5T3fBZDniWxr3uf2ZXTk6YpS6UxS9zMIc2x0RIw1G1mYCYxnqce4jAy5/FVzsDs2hm
	 p857xEHwcsE/UPFF7+0J18BntveieBqhBscNN5qW+1A9tqhbBDe4v0lukY3MkoQjVRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795512;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=tK5o5rYY06vevYyRntCYJufP9nnJ7r2eWefjhCtI008=;
	b=yxQY8xWCWdWW6xuC3pfH3ZM5IOcOqmXCdJyp860hdsJEB6SYSkHorvZOniQStPt9fIEl
	 d50xQq3w5AMxcuiG98gsKP6fSbhIIFuScP4ac75vQVi7U4Ou8qoQAvCbNyKBDcn6QuX3V
	 +2AKOvQs5alpOwqsiXrXlOW1VfP9s31+Hk1m/d1uAHgsTudfwGHfDd57oE4PtHBNFxcPE
	 WB0Iq/y0/lqtv2epJsWAkzD3N1SWcPKK3kzjSo1mx6wn7mFDu2kXo5jlGK6S8gdf0DfXm
	 5k8vvph+S6JwSyeSPticFt63fJi6HEYvbbdVzi98lSpZoxnHDQqla9rBZXmzsmui4WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=benboeckel.net;
	spf=pass smtp.mailfrom=benboeckel.net;
	dkim=pass header.d=benboeckel.net header.i=@benboeckel.net header.a=rsa-sha256 header.s=fm3 header.b=iAJdRebO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PLeXQhZN;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9E2606A32F
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 19:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9E2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=benboeckel.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benboeckel.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=benboeckel.net header.i=@benboeckel.net header.a=rsa-sha256 header.s=fm3 header.b=iAJdRebO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PLeXQhZN
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id C5BB01D0024E
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 14:38:31 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Sun, 20 Dec 2026 14:38:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=benboeckel.net;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:reply-to:subject:subject:to
	:to; s=fm3; t=1797795510; x=1797881910; bh=tK5o5rYY06vevYyRntCYJ
	ufP9nnJ7r2eWefjhCtI008=; b=iAJdRebO2vLMH9gDyp3muX86yn7tAw9D992on
	O7aTmj9FGUAVUDXyO9QUTC/Y+9kiA2kO5WBwHSg0UmfcVcWvs1x3WE7SqNPGKX3P
	teux06Xl1mSGP/jGCwo4O0lVzfISKcASvSAgYVbEPglYhg+sqcF+ZRA/2PekUZgs
	jHLbjE/n8+UTrRZmnmHONI7UO253Uf1B+z8y268RgXc80aZI349/X9zp6b0ABuAc
	JKK1V/R0ZG0orta+xWTv+FR72gstfw1BhyfcVzh0JeH3tOUGVtP1fvK6lhfslA37
	mjlCm+Yprh0/0KMQLJoD6AYgc1qiERHo2jgJ63WyDbsRMBEPA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797795510; x=
	1797881910; bh=tK5o5rYY06vevYyRntCYJufP9nnJ7r2eWefjhCtI008=; b=P
	LeXQhZNlMQSPzZVhEofJEcYG1uMuQczdnJyCBn/tjfb+Dl+OpI1siNjlMoEZ/XCK
	fnalLBcqXdgs8MbVPRkj2zrbx2QJaVr8hGsiU6kpAw/0yaFxU0mAonPxfK1u00E+
	fGz1/K+qhMvbqYxy1/SdcZ3YV2vaS+6WmP+A54iOFCvc9rgXKqZO0+BH+yEPwNPI
	SY30vwumwxEhN4DYXWyj20DSnaPQpsXyL3ZjKCNnGS9XbuPLy6w84LD49QqS+Z9J
	qy6IdRY7CRbaLq9d7df9sYPlxzxByYgqMrsqxjpOVMk5uFalpy7UDLggYlPO0yzz
	te49kn2HBMZSpYjbKVsNw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=benboeckel.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797795510; d=benboeckel.net;
	mf=PG1lQGJlbmJvZWNrZWwubmV0Pg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:JZ+m2yhA+egnyzuA42HaFr0g24B1rzMy/0P+bOJshncik3/
	9zm4XsyqhGnMQpA06IX10YoIET0l9L6+x6rsI74/J8wN2tDAkufMkCwjldtH8zAo
	1rf31dwu7OeqyhW3dWYxqe8oyAj/bD4CJ8/3OJuqp8ErPgXR3l9HCMt/EOtS7gX0
	2dNg1SSs9/rKnldi0hXI33PmFppGceT1LKSHb/MaWW9KlxpOJkddztC5lbnxpCU5
	ShZTn59t3I0feTBpjcZci60FXKUj1JQTgC4ea5K97GObMx2jrfKmgvQtKxAiXGDj
	cDqyYICnV6ICk6B56Nf/K/i0PS0xWofjrxzsLXw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=15;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,reply-to,subject,to,user-agent;
Message-Instance: m=1; h=sha256:nnx/clh64pSwtylFRe6x+k93ApoifWFOhGuHN1J1IjY=:v0g5oZeDl+mAjcV461suW2PGq0XGa3MHGqhkMybf9HI=;
X-ME-Sender: <xms:tS4oazowOO-nzsfU-eMsNB1Yyr63uynQyti0A6TxmL-O4NhKiJcpHA>
    <xme:tS4oa-FaWincTiTe1fg_4iQZZHVfn8zaDKSdMCWydXYuzfiLvTPUaYaPuNPRTl-93
    9osw2ELH2bgXju7S2uTTb41QhKTJBhEU1t0xAiKqsZKOPzDBRnDbS-1>
X-ME-Received: <xmr:tS4oaw7UkXfpYsll0aTQKiwgXLd3dxN3isXAJgqYnLPW1nmeQx_iIgXDXZD7tm0CfbRxYYBeAwPlBtfv533VTtW17FN_aTKn>
X-ME-Proxy-Cause: dmFkZTGOguSh6wScOPCVslwhsQ19Iq8kzKWvUlTk4HEn582Etfucz4yxh5lspL8KDU3bPr
    44fu3kdCUg5YiidHaUhbxFuoukCLzpdlsPGtZ90oYBnOZEpL1/ZAqgAUjcR3Ggr0bedVlQ
    WgnJVhZwttEJrqx4FQhH2997IRlERKItWQt/SR6bYhJdr/pYnH9xlZ+A8T38L4WxlX2QQw
    wH9g6uGLzsLjQRn9FInT7DVrKGnb0XxWsxa4A+fFaeGQxwysEJ+2nicG29FLMkwTXtL4tP
    7XuCcz6i3EFMihLgcxUmrgSaFM2T5+1dzWq3ennxc5eXyMyZZ5+4Sqi1Xr1U5uihS+YmGR
    Z26f1D2VzR/a8r5k/NSChF0nNvwoxE9x6dN/AQjW5O0jRVrG8QPkYNulra/Y3z1v6Lo8C3
    HJ+jRbQ4CPMaScUOMms79cBA9fH7jtWNR+hpAArAu1HBJEqWE+Y/X4MfrnW186TbdkLo5U
    KBvCq3xI9YfBAwQEYXmaC9DD36f8zDEvbZsV1lhnALs36jgjWgddNZEvAHlgRHSL/H0VBj
    xJaudkUpFmgR2Txp+noKq/pjSbsduZSeVzKiLbIzWWNgLHFx8pJYSYqBTx2zG2y7xEFyO+
    6uuVyj/LzLxESWrSuFj5aB+cYI7MCcvduXgxokqCJ7dcnoBMLVpuUEeehjNg
X-ME-Proxy: <xmx:tS4oa-fETwbxWiqe5c-Sn9NJULf7CW_JI_8JvdaVPLGXkkIqezIbUw>
    <xmx:tS4oaz6ZeKUe41IGtqQU887IVDZAqYytIBL2fRZu6F6K1bjTsa5WyQ>
    <xmx:tS4oa7_0owdeNlPHM-yadGF8LHr5ZJ8qem3st05LQ-OnfeI_bCe9gg>
    <xmx:tS4oa1Gn5Cy8H-1SOOJNZHfb3ZYVHEbp_kTQUV9QCt0ktSZRLqsnTQ>
    <xmx:ti4oa6tBYhRU0skc34pR-wOe-n7whNFnHSgyNBe09fWLMS6GV1P0UaGL>
Feedback-ID: iffc1478b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 14:38:29 -0500 (EST)
Date: Sun, 20 Dec 2026 14:38:26 -0500
From: Ben Boeckel <me@benboeckel.net>
To: Hans de Goede <hansg@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Edvinas =?utf-8?Q?=C5=A0ulcas?= <edvinas.sulcas@gmail.com>,
	Pierre PINON <pierre@pinon1.fr>,
	Jason Chen <jason.z.chen@intel.com>, Jimmy Su <jimmy.su@intel.com>,
	linux-media@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] media: i2c: ov08x40: Do not expose the broken
 1928x1088 binned mode
Message-ID: <aygusuAy0WV0hdRU@rotor.lan>
Reply-To: list.lkml.media@me.benboeckel.net
References: <c09eb409-a7df-4d9e-8a18-944382a6cf0f@pinon1.fr>
 <20261017132953.45183-1-edvinas.sulcas@gmail.com>
 <24f42252-43ee-429b-a70f-e13ecade1545@kernel.org>
 <25a83b1f-e615-4dcf-bcf0-4e49e3d00e6b@kernel.org>
 <ayJnuFwzu5ndJk0Y@kekkonen.localdomain>
 <8f1fdb6c-d557-41a8-8421-8c58f630ee0d@kernel.org>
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
In-Reply-To: <8f1fdb6c-d557-41a8-8421-8c58f630ee0d@kernel.org>
User-Agent: Mutt/2.4.3+94 (92af99c1) (2026-12-18)

On Wed, Dec 16, 2026 at 19:14:59 +0100, Hans de Goede wrote:
> Right, so my plan has slightly changed since writing this email and
> my new plan is to give the affected sensor drivers a new "binned_modes"
> module parameter which controls the available of binned-modes and
> default that to 0 on x86 and 1 (no-op) elsewhere.
> 
> This way the behavior can be overridden if necessary.

This sounds reasonable to me.

> > My suspicion is the CVS/CVF might require a fixed image size, depending on
> > the camera sensor attached.
> > 
> > The ipu-bridge could create a dummy-CVS device that still sits on the
> > pipeline, and after all I think it's worth having it: it very much affects
> > how the pipeline works (or rather doesn't)...
> > 
> > I wrote a few patches to restrict the size on CVS (the exact limitations
> > are a bit murky to me so I just have a size a little bigger than what the
> > binned mode of ov08x40 has) and libcamera already works with that. If we
> > need to, we can make it specific to the sensor / CVS implementation.
> 
> That sounds good to me but we really need to get this fixed sooner rather
> than later.
> 
> I can make some time to review a patch-series for this, it would really
> be good to get something -next for this soon after 7.5-rc1 is released.
> 
> So if you want this fixed this way it would be good if you can submit
> a v1 series for this soon.

I can test patches on Dell Pro 13 Premium PA13250 (I'm the author of
rhbz#2377621). I could also ask an agent to spin something out, but I
suspect I'm better suited to testing in this case (though I may take a
stab at it if enough time passes).

My current dance to get things to work:

- a static page which has a fixed-resolution request
- request access from that page
- turn it off (it only gets black pixels)
- start `qcam` and exit it
- enable the camera on the static page (it now gets pixels) (*)
- enable the camera in Meet (it just gets white pixels otherwise; the
  agent traced it to asking for one of these bugged modes)
- as long as the static page remains open, previews in permission
  requests and visuals in the main Meet "application" work

(*) The need for the enable/disable/qcam dance likely needs a separate
investigation, but one bug at a time here…

Thanks,

--Ben
