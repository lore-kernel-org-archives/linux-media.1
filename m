Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797844497;
	b=qw6gLDreDTsGFSb/xsDLna//Q5FQ/uo6PmM3ocgq+VmpHTnuvCwqdMadQQBYISS+z+z5
	 DfTYny6fVHwTU0kmQybGi7ga4UdHamIPhLrddyLyRqgu4oNB4q2VAAEFs7bnlYcT8NjX4
	 4ce5VMuIpheAY8dYeQD7y9lzPx3sTtGokwm/mrH7dV0DLgBH3C8XBT8EpbPHiz+fUk84H
	 3Kt1kH9Z+30Vd5+1H1HySknoiEdYctaCWbwDxayeuuMkxpEi42bDP0EczDipJV6riOs8j
	 C7+6Dl7gopj6DtejMB0DFE48Z3J7ESDQ5HZd66r0T09hGQEWbBKLSwaNG1VhrrFkzQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
	b=MZcflAABy04jOna6X1vFHMsnVeqUI25rvhSA183Nr0Hkx760nmWhzgMMl5WvFK05Y4Mf
	 G/F8x30O1Fxgp4A6ZHy4bZ88gGnoDVDxQcKO5WfRxBWzl69Ba7Ysmvp69yl77Agsd+/Nz
	 qNBkStifaBosEZOop6koQ92yxI6DrRbsmy4lEJsZo1QHK5K6QfiW1iEGNWbTspn6A7dnd
	 +mqjOaBJ5q3eV+yi+I3LmAz+pHtV/6tFzvPYde+8uJEIywqPUgJg5m9EzQZQGSfYg2MFk
	 9qA/t9LyGBJHbMNKclNw1G85JJQL5tNS/teL90Ne8VDP7duE5v+A11Lq8iOK6V/YMpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhlY1PHw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D754606A336
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 09:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D754606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhlY1PHw
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94caa6bc4d1so568770685a.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 01:14:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797844496; cv=none;
        d=google.com; s=arc-20260327;
        b=o1rkjwFb058g/1kTP9zIhL1r/xrVGVGYWkrh2S/9ZLXO+FFGPCg8ffEjHMLPIfubal
         zlAx6HH5AfUjKgpkWkytT7fegpRnyJ49DyuRzmpl773SGimc1OXitc1Ir4Rq/Bzss3gC
         pFHidmkmvXVtgiwr3d4Aw9IeEEQx+jiblX6T7ia2TAEANmNV1Z3As9KihH3wuFYL/uC2
         PoBt9Mcen2BcO20cEB6/Rzr01OIJYHSBahW2+AxL52ToTxmItor1ahIAFA4d3kMSyFaD
         a4Sy2VRa1qDvwdpgbYFiKU/00VOZyjQDIrp8Qm0kRaq/1mc8Pgoxcv/zRD05hohqlFN/
         pY+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
        fh=5A+I3fq8RKRa1XBPD3CIXKPQW9KxmC5uJ/6MO5UZk+E=;
        b=ixQ0WaTElxAYLGrL3jT1ZINl2oLRp0sJ92JOVB1x4l17mAwizKi5evsNJQbIPvz+kA
         K2CLULwbZxAruHEVZNJ5a4rlSRBucwPg0SWe6ivJMgZICZ+9aE2P34L3prMq6Of84ti1
         tNFBi6iq8DtWwTu8S1pEqd6PjfaGZKPCbzorfrdMTAlRpNG0Ln66OWj0SfOSStiKZC3B
         cRO6Jx0BSsFA4esb7ATXcLjHwPms1ehs5u+fS1FMZJ/Zf033aNWnX6cH4TA7z1gyNSUD
         QEYtOHZtnQCZmBB6e+kK+F+mu0/yeYLemstjTDL6EElEIUlM4EnpGwAXjRrcgCAnObI0
         Xokw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844496; x=1798449296; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
        b=HhlY1PHwhM3S8vdIqjvw+YKf7233sVqK2/v51Af7bc0EVvDPA0KuNxTkNvU+wdFKcP
         KjRGJvDtPZhrqwoWlQ2QmIJxepxOadtIsTb9fz8G4cnE5FrJEmAfNzlrQKPQLRPR6pc+
         U3xfwG2fEb4Rdsx/W666GspQzR6QPeXoTVslL2T9jJTCeVTVgAdjxfNYqXicEMkTLpcJ
         BHtzJZLY5VZGk+t9oG9dwf544d+huifcD5qEEeqAu9/S8lY+JXxY0Ig8BtcQUCkFUyGP
         AVYf66dkwyEGJ1tUotExDs6PYBC6V0Wox//tYX4kbFEfNO7xHffStZrxKhIx9y/ISe7v
         Qd1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844496; x=1798449296;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
        b=BAz1bdOPcdFrKDlKt5I8IHogJdcSzG4py3q/hxhTAbkrj4qRoz2qkGSvJn8L36jUCp
         v13hYGiFlPyyRX3Z2tkUu53vBNds3GMDHRD7qT1LApPxsnTRzR0oobB2rxehHJk4Kerc
         MUaftm8i+tJeIzuSoZoP9UNCswr3PoBlR8YLTQofIA5FxmDvEgeOQVlV3oy5lWSfi2+V
         VSR8YolXCE6RIGsJPhP7reGl7B0aKXptBmPRXrEoSkaIkrLNaLUKBYoqgEzFFL215DKQ
         /wWNBul8aIIsu6O7BAoq5is4b+j7VfMfvRhcz+eQ6+PuliIls+gfz0Wy+h9e0slr+AI4
         g5Ag==
X-Forwarded-Encrypted: i=1; AL+hErGhGT7gPc28vZFot8+EfkinPhY/TdbQleOQ7MBv4F9lp5dJq+ISkVtiMwsP0l20eqM5g2GDDn+wfmuUdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbMOOI4sIoJVrD7XtkeP64t6xmaQSg/wd1eLvhHDn6SWX029S0
	qb3r4VbHPox13jJlEzFY3YS5z4RRUGWu1ebAqWGDNdMFMgUiz+J0cNhlm3Tf8O6CCJlb3a6OTG8
	sYRoIQROwJqbelisUG6ynyK2mclppDFk=
X-Gm-Gg: AZFdTZf33o1HjfLURr6VmrZcgscQ9K+phjolzXzGXnozd3iEjUOWrReTXFTQE5fxkp3
	vs2NRVTp/tM+rLY/tORJf1ChJhSQsYUdYBvx0SoDR1fnW9RTdvDMM/c3xC6k796He4aApigUUu2
	HdPwgmQ6WBZqX8bd3ZP+mbM1vcXki1LPnBBrbGrk8wy2yL8UUs3cxndKke0V3zBEUPCbySthvRs
	p5OZmlhvx9YgENka20XYzSC4paF+2hjkjnwQPi4qoyxy02El1rG0kvlRWi6U1iFbVhRm2+3q9OJ
	Vomnrl/3jwKDrjD6vhTkesYNkwW4g8Guei45sAgd17nTYJE73R2YYArMwtFiaL0VBSsRZ7ho9sq
	bjmXLdcWYaEckF4NCyydFa+/jsrxYdyTKlbfrxvREU5Dycjsqa5KM9xW2cmCRft8JwozazIRUhJ
	l91FOCC3DN0KemEg==
X-Received: by 2002:a05:620a:294c:b0:949:733e:dde5 with SMTP id
 af79cd13be357-9520c012b1fmr1078019085a.66.1797844496020; Mon, 21 Dec 2026
 01:14:56 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-kernel-fix-atomisp-u-digit-fitting-v1-1-1d015f77614e@gmail.com>
 <2026121713-congenial-lustily-ee3f@gregkh>
In-Reply-To: <2026121713-congenial-lustily-ee3f@gregkh>
From: "Jessica H." <thedirtypanda001@gmail.com>
Date: Mon, 21 Dec 2026 10:14:44 +0100
X-Gm-Features: Aa3M54pfOjaHGz5SpK6e1rxDsB555W0k_24Gg-ABhqedLQXRR1mYA6y5qcw38M4
Message-ID: <CACm3iL2WLwagvr8upgBZbe0FphyQB-y6306ANiD8zg8tN2HNkw@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: rename uDIGIT_FITTING() to u_digit_fitting()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 15:30, Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> Why is "u_" still needed?

Good point! I'll rename it to digit_fitting() in v2. Thanks!
