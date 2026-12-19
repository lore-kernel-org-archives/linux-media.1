Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642438;
	b=wHSOutESKEaIrieq6h12EVVxxLYu3xoPiD2SjkIlIER/g/hupSR3eVQFd4piXjtp72Lz
	 HH36mUYq1Et3lQasR5g/7kd6KoMsZlg98sTrUk73JTwmaXMGTEcGSMmrdx/EE3HPMXrkC
	 w8vn3HMUbDt7eCXNO4EcIzMFPNZcqZVCeqYso3TkTu1yfeaIzI1Veq7zZazHX3Ep0e2Ed
	 Pjxdy2D7EqtNJqClYD6DinF5ejATGJa68rNzcIdsQJDQROJR9eyERDbKIu5KU5aJjcB+t
	 496hGXJnztlrA4vByVCi0M4rcO9bGlNBrxu3oM2uV/LmyuEBzM2QG4PiGWYXjvZw/EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642438;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=487tyM7CwlMc6pDetkyahJHE/OeLKmYUTFW0Fc1Qifk=;
	b=SBIQr/4k5dYd7KiCQc7Dy3QyBiUQ5e5YgYRHU1emlqj26tkO7D6PDa9uJeYIvVc7cgJ4
	 EqvK2RRRiQI6HnWCE5vSSC9A4R5Doo1sZbzFY8LCo2FwR+h0qyBxKo/eef7kAWM0O+pXU
	 PSyxgn36AqzZ8oEqYPvkpfl4uxf+Vmp/pISnN8abVhQFbI9DcoH6G9ONikReEcybVTggW
	 qWh94EI3ggVv44KL8VzOKoUFkXwFqUWYngVo8R5hdeTzSTfYY1eAb1TAcsQvp1SJYdDQf
	 mF8v/fc2PyDZ3gBDJPaQ9HuQExH4vvzpg7hE/BceEo3qlXNQYuebyAmGG19B14d6zNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=benboeckel.net;
	spf=pass smtp.mailfrom=benboeckel.net;
	dkim=pass header.d=benboeckel.net header.i=@benboeckel.net header.a=rsa-sha256 header.s=fm3 header.b=lawdScEh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pWvSyjp4;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3881C606A32D
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 01:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3881C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=benboeckel.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benboeckel.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=benboeckel.net header.i=@benboeckel.net header.a=rsa-sha256 header.s=fm3 header.b=lawdScEh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pWvSyjp4
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 5F6231D00126
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 20:07:17 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 18 Dec 2026 20:07:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=benboeckel.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797642435; x=
	1797728835; bh=487tyM7CwlMc6pDetkyahJHE/OeLKmYUTFW0Fc1Qifk=; b=l
	awdScEhhHEZiBy2GJVfzH9H3jHbsWBYGEpvw78O6KIxBywTAe0J3IEdcivdfOWuv
	BZs2kfEDjkO6l2R/IvxVPUomlrEafQwBfnEHb7RGrlv8E4mH1rBh+/cyPi6havvW
	Y53ivMKiuidaZ3vMWbL2t2Fgu8SRDUn2Tndsb+s16o4oaTUGjFjCUxVQRRLuCBCv
	tR3wc+aLXzof1UY4uuqIFMBHPTgGsgp264/uslCM3/CAaeH68NRtWRwXJvGZhH0y
	BqI/vQdTQGkcuUexnelyMFKt+JKdKZLkt80WtXWbZyGp59ZyNQ+OdDs2wNnJSP9m
	4WARcf0y6jKChBjDPoUxQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797642435; x=1797728835; bh=487tyM7CwlMc6pDetkyahJHE/OeLKmYUTFW
	0Fc1Qifk=; b=pWvSyjp41KzPus6guBYWNXXaAnDi8IcFiYIcoScIQjcNMKRoITd
	7wJ9kuYaDIVJgjmbKpKzOw9Gx2AVXFpSQDEnil2bxW40Mi8KoDoZ11rPEAQ36VLQ
	fnKAi+pAZjrUJ08/Ej8mm4NAwzX2GDy8g6Ex1pD3kztbhEAQvu0WIgM7yHf8/Sdl
	b3U1xpPQKX3sexIWO8ZvWtG3XDZ781qpiiq7IcFsHSwiT81F5T//W5ZXt/kWSWgq
	PIkL2tcb/7nIhuNzbYbOyt0H3dcfFao6O2/TUMV3Ov0H7txm0h4AGDDRXCm/r8OR
	ZcYCwfiiGP3mwpFc6+N7YBzcthHfsK3NPig==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=benboeckel.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797642435; d=benboeckel.net;
	mf=PG1lQGJlbmJvZWNrZWwubmV0Pg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:l2nxx2nKg0EL/cbcwZpMRk04L/MuGkCQDBfV8tCLWwe75Yu
	h2i+tjXOGaFj6PS4ohAAlFWJl4SHbJJ29hScXBDkYmC9F4leVLtVbStQDYLXnmAp
	pevWzRM5C0y5s0I09XYeiUMLlm0imHlhXcuGxvXryIn81hxynL2UcyYlgOT/MDAL
	WSRgx+oXR2ro5UL2HjIjUI/v7JM6AgTDMhwUeeN73RoE0B75X7WLIQJvvv3Jyeid
	Broqt7ar2PfzF097M3R8mCRlNRiSsX4Ay3uIbKQpwO3SHC8T0pKHadaDI9gDxKQT
	2K0ObOwutFLdncH91yiWTyPLhe7ygZnLfnUGh3A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:QzyMcY/PbEzEWVjQosFr6i0PH0sAjpdDw/HpiQbv01s=:N2oKpndFGHfWufeNq8148hqZdmSNKM84uUSwGx2JHCY=;
X-ME-Sender: <xms:wtgla9euM9k0kvDpHwNfhJ5EpEm61bEyAPctYZwuS-GOSOLB9SVAlQ>
    <xme:wtgla3FuL4Fv9q4SS-jdGc2Z3T0ZlHmV9-bijDecZlIlHQ8MQpXXHqvyxPNaO5orn
    rt4EtkU38YrwwySsCY6TCh4NRFcGdRVV4-TNtfJKM2IIsGiS7iKzBXw>
X-ME-Received: <xmr:wtglazinYjzBPKXLXUyWKDo42caysdYp5o8wBG-1qkh_4QUzOFbk25Yrtw>
X-ME-Proxy-Cause: dmFkZTEo9Eld9BKFhmmTyctDxiMJPQf/hGhZ7gDqnEM41CmMLXBkt9bu2kaQZs6ErDF5rp
    pHLFaY6HkbHwKEIXWNm26X8YrazhDBSbG52J+MgrxuGEJk5lqEyslvPDbInuKBI6kXbWlo
    cALAOIjU0su5Q5KhTRgH9T8JTJ9f2kKl8iBGYu+rHZi1HA44V8yQhqw8BCgHXJ7+SAbMBN
    KGvm0K8LEDP2TB2gEIln+nSa9CqOOGmH9mlZZTYvmd8ZUG1NQFadmwRqJXkT9YWxw5ByQg
    k6+6i6MgkZ05fr8Pm5vqpzCXiVtR6h3VQJI8h/flmUrpFeyaLLHdhywXtyHPUv7Az9r2Wi
    534InUx+kPBtmgYKNLMCCKdTV+SRL+QR4JqAV5X7PRsOuZvV4ELkrFFkNCUdfnMhI5rPuG
    aQzJgVTPOg1yu/GpH71NMPR9pfdSUX2NOJcot6BK3utOAnkDuxNxl0AhKcmbiKgiPmjvVw
    P7VvzFWtX7HlJjzXAASgRqkGrr2hhY1e9kB5vbAQE/4e/m2YaiL86OJb43TfC2NDL7cH+B
    t1kLPAVdnxD/k7apgUlpsCEmWdl0h8DJsXX+zWefhbaY9vZcdXHMF+i4jhSb52tYFvuzur
    076hpmRH+884a2Xj+heLWtH3tuqDypeXAsrdYXt9oHPRUgYsUtvGCPsa/4Bg
X-ME-Proxy: <xmx:w9gla73tDs1VGUn99q6DZxTJqQ4dfyzv89LOktVPPwP2aqDZXbYEBA>
    <xmx:w9gla-dAgJEWAKUYiBWAtEsP62EMMNi2FiG4Ts1q-4pEHQyqmePCww>
    <xmx:w9gla5xpjYf7cFSbbQDelnKX-H8qNJojSECSiLqDQ-qwlLd-ycJeuw>
    <xmx:w9gla-y1cq4ecOtTwqstFh_2V_7CMfSXRfMxTN-Ddt3BOkhIzVp6sQ>
    <xmx:w9glazgxrhfILZYGTGYZSNJFdGcj9jvqfOWOFTv-mJAW2C6Y3WfRgmrE>
Feedback-ID: iffc1478b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 20:07:14 -0500 (EST)
Date: Fri, 18 Dec 2026 20:07:11 -0500
From: Ben Boeckel <me@benboeckel.net>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Praveen Puglia <praveenpuglia@gmail.com>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Miguel Vadillo <miguel.vadillo@intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Marco Nenciarini <mnencia@kcore.it>, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] media: i2c: cvs: Leave the privacy LED to firmware on
 Synaptics SVP7xxx
Message-ID: <ayXYv4BrDxoVKV96@rotor.lan>
References: <20261008-cvs-privacy-led-v1-1-b78d5c512cba@gmail.com>
 <asjE_UdsewYa4kjz@alaakso-desk>
 <CANfatsqw=XxmJvbCPxD9T-=FBwd_h-e4KaEf+Mz5dgtGoK+pRw@mail.gmail.com>
 <at87pYBHz3YNLGsF@kekkonen.localdomain>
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
In-Reply-To: <at87pYBHz3YNLGsF@kekkonen.localdomain>
User-Agent: Mutt/2.4.3+94 (92af99c1) (2026-12-18)

On Mon, Oct 26, 2026 at 13:38:13 +0200, Sakari Ailus wrote:
> On Mon, Oct 26, 2026 at 04:29:07PM +0530, Praveen Puglia wrote:
> > Hi Sakari,
> > 
> > Gentle ping on this one. It has Tested-by tags from Marco and Antti,
> > and no review comments so far.
> > 
> > Anything you'd like me to change?
> 
> Basically this waits for having rc1 in the media committers tree now. The
> patch is fine and all is well. :-)

Did this miss getting picked up in a tree that headed to Linus? It's
still not merged into mainline.

    Tested-by: Ben Boeckel <mathstuf@gmail.com>

Tested to work for me as expected on a Dell Pro 13 Premium PA13250.

Thanks,

--Ben
