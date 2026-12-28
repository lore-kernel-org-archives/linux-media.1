Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448767;
	b=S9XMIqyEmXFmOfuAm8xw3g89wx+le2TjjiVgQsg2jyEs+CGe4cXyjRDc8/syp6asz0Uf
	 rVi8IYAGl2JisiSpvwpoxrcjYekNayRuOPTBV5n8k5M8puseUo9j+yxkEKAtXFbqFB8Gv
	 vesW4fibaGRa1UgfILX1KWsI6kujKGO8Su+rqd8Oi3tFVlXLDRJf03a8o1ISsjnMpmnZR
	 zwixOV+FNtmnz18bPJzlDjSsgHZxb1W/lp+um73qPOzauwisiUaYiP9jWFQut/7KePdVb
	 IDwbAwRqwFcnGeg+rOq7WbB3qcubddHXtS+mK7tlpHGEuBNec6f4llsg3UK247v76hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
	b=SoWSduRt9ritAtoNmITUkB9yEzBwLk6KNBJzSH7P+3xtdbwXyuSog4L5aNluHSGIfTex
	 mxIFG1OKIXHUBQKfCQQ3v3QhBrbw4DX/8XrI2h3CXj7amKKK8l13xUggmJPl4DkMXURgh
	 zLVP7sGaijmj6qXmOZDWaAgj4jkb0AsY3vQGqfpiYMDkaeWxzPEdCIKScqi4UAWCdc/mm
	 uhihMp2Hgx2AD1OZRz0OHmduy/Hl8kv9bSwxWN+otjoA1khiSy1/fLiZeRHcvmokNMlv+
	 pMsJIxX/JDnVPa71DDIkssMev1YSxOw1y0tKlruIaq9vTCQ+/pS1dTJWQk6wGixhm+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uMr0/r6p";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3CB606A682
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 09:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMr0/r6p
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68254272790so972753d50.2
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 01:06:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448765; cv=none;
        d=google.com; s=arc-20260327;
        b=jrBlu9x4wN3CNayR0gDtt9lqQC0OCY0TLTmU4eW4jMMPl+Ie2RGSJti4FV6/ALMBjG
         RiheMenv8eVr8RU9ClmCiN1a3o5BbYbyk25K9K5xJqqx6pPOGTbugQuLor7qH5l6ZpTm
         4/gag1F3JAZeR3JmM9EPSdTe4k/F67Ahph9fbQTGXiIjJx0f6xVTPdGVJ78zX6oWmAN3
         AQfRiRNaaYMeH8z8WSqTHMUEKxgd/aAUJPZsFIemn2kAzZOjMuU2m3Qk/EqHARQDmJzX
         McD4B1aZCvVrOpUVP44jBdKouHSV4WuAcjlNKUJH4a7rYINNHSEVutLSYFfZqrwTgqNe
         52XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
        fh=qZJlyb0Xo5eajLqDcct+JubESn/6xIqr4wp0bYBD5o0=;
        b=FBmrvJH5N7puGIBcsCxrcQ9djkLCBmIPEkbBKhQcgP7U9RLFZjS6a8nfI4fEs+jaRF
         y20dfruu5vRw4CQPMgXFsR+/LNxdU1Qmr5zXtD2ZFh6JNtU47uo8dof3PeKgp35h79Fl
         f/lIoZIOM3UQxuCYm+en2+bgp/g9BuWjBZ1KL2XIru0q2g8cCnZPM0LOH5wp5iESR//W
         WaY5A/c7na2W03kLnwBvgj/g50+hwycSuNXGr23sFkBeD4uzOswR68Ior6MO07WR2wXw
         QJPZEXfCpprmKP/5B/0q67+cZ5ZT+k2vhFvj4CcAIoKiT4dFPTlzXe4sFlmSPmNh/38G
         em6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798448765; x=1799053565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
        b=uMr0/r6pWW9R1XioUQcEFew6HNlYxrNeaiA84jg4KwhfErt7s9pZ9hQyDM+oTYiQLf
         hAbI7N/hwsuk03HM/hLIZY2ydVPQPGfNGKSO7b1VBovkAVTM7Sasf+TaPxcnS2OY7Nfp
         wuygQfTPnS3EY4rhRnp4kkMsOzow9e6PTXFAc0sVH+5hMyIH96sAp/adOYr1xPT3XoAZ
         Zt14SUgqrVPwBLb1SOZkO9aOZMkeTyPadjHI2RWjTjUEi00yTD2dItnvuHBhJqNJkJxt
         Gej6U+Rqtmaa1FK0MrNyJ6Jxx3XSsTNAX4gouzbsV2nFfI0qq5OzhD3PPMOOmrgvdqsm
         8ksg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448765; x=1799053565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
        b=LXW5+nCT5k7qFMG/dN3YmNcQm0lkyDx+EL9QLs3EKnEOX0xy7iSj1KDAgTM2j2W3Pd
         rZpQWLf0yBrJSawgLMh+juzwfcuo7380dDuqP1ZseWC+hGokGeaZUKX8pKw5HRCCauFY
         SMdRNtI9SGZo0izxB4tFDzQAckwzjW7hWcHmceRqeKz7twNfzZb/+UhoUcpBzgVt8BTx
         ySOzTRunBIwH+792PGutulL3zcnIeG0DawLiUs99BpjG16tEgYm41I0AMGV6B7RkoYDy
         imyXT5I+m5Am3pz+1CV1sbV1zRSYH5vFy4p09OS4PLcU3T+MuQLD5l8IzItZycVMGiB2
         re5Q==
X-Forwarded-Encrypted: i=1; AL+hErFjnrPuFlk9//p8BIS1J6UnssHt37eh4ifMYUXUuBkAG4Ss4as4KrKvF3ck9KTaYAbrpp6pJILV5f8PEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFP8SylEoY9GFSt0KwyzIaRxcw7n5+Nw5TtTDW36AzzpN26rKws
	WyZVw45iYGHtngPgjG4AXhrPOVAm1/c3gbvu0TAtxIjotO2n3JVZjjd1LQpftsdp6Kyyzv7HL84
	rZKuKpDE6xjpa7tUHVuiVRrnpB+vnBGo=
X-Gm-Gg: AZFdTZfL/U2zgDv+SHeJcKt3KGfReljvMckcPokHhDxW0Vwojwm5x7OW5vCKcT4J1nm
	rfIOi2TckcYl1mX+7al+IQnSH/2NeMZzTZTEveK4rQHFdUPLT3/2gFabxcSqvkUl8+Dm/+imctw
	FnffZJ3DRA/HB9Ov9OKpSNA/GuOdhnYdAAa6fHCXTHzXpKdoTgIfmVQWKNlAuZTaACFSAf0j9ok
	1XAZqq4j1wJNfi/k5pvp/2pOLALCNimx4mzexBh892qucxgIQPu4kmmabeCYns2TGDPVJ33K5Zd
	qnwwSXEBEHQY29lf+m3RRhnYjL895DxQO8mxvr0SXHSdh4kDZju+E7E8cudaO8fqyO4OmgM8s4k
	VLyvCtk2XCeXj/OlIvH5MErDnyqJgdhAYtMEUEqgVDFzVda3gVWjSuxMPJpR92481TFgnE75GGw
	FacqcWJRGWSJAxpnY/FjY6BxLcW1ZQJm423FHS93QJIl3nhS2Ev3aBKJSAEszptc3821YbmYjEq
	Sc9me8x+C0J9XYvXlbLkbEGtuzfjAloBSvOJxO2IjFOhaiiV5+ZWki5FEaUwFHLBW48MjWOrK3O
	2DA30NSdsBcAFlsfdg==
X-Received: by 2002:a05:690e:138f:b0:682:1ff3:3888 with SMTP id
 956f58d0204a3-6821ff33bd3mr3466392d50.42.1798448765623; Mon, 28 Dec 2026
 01:06:05 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-kernel-fix-atomisp-remove-redumdamt-return-v2-0-da81acff33b4@gmail.com>
In-Reply-To: <20261227-kernel-fix-atomisp-remove-redumdamt-return-v2-0-da81acff33b4@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 11:05:29 +0200
X-Gm-Features: Aa3M54pBzztHPYNCTCvQU6L9fVx05vJoZhKTIx8k8hTWNAsTbexvomHguOC3fTU
Message-ID: <CAHp75Vd70fCe2h4_MsFHmyBc=nNg_4-Ly+5i85bCg9FNOuALjw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] EDITME: cover title for kernel-fix-atomisp-remove-redumdamt-return
To: thedirtypanda001@gmail.com
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 4:28=E2=80=AFPM Jessica H=C3=B6ck via B4 Relay
<devnull+thedirtypanda001.gmail.com@kernel.org> wrote:
>

Obviously something went wrong with the cover letter (see Subject and
missing cover letter text).

> Signed-off-by: Jessica H=C3=B6ck <thedirtypanda001@gmail.com>

The below is fine to be put before the SoB tag as it is a cover letter.

> ---
> Changes in v2:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v1: https://patch.msgid.link/20261221-kernel-fix-atomisp-remove=
-redumdamt-return-v1-1-a9c9fa1d67bf@gmail.com
>
> To: Andy Shevchenko <andy@kernel.org>
> To: Hans de Goede <hansg@kernel.org>
> To: Mauro Carvalho Chehab <mchehab@kernel.org>
> To: Sakari Ailus <sakari.ailus@linux.intel.com>
> To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: linux-media@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-staging@lists.linux.dev

--=20
With Best Regards,
Andy Shevchenko
