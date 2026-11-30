Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030430;
	b=iNsPOKVaApb2w3yY+iwdJVUqFHWC3VwL2UWhm451dT+4yvB9aHL9iZYTP0FFEuIs3Zc1
	 Slmm1sPTGssOREKuQv6IEcpsz9/aQGDdnoVOqfc/UNIhbLC2VYg4eGwEzG6Y6cbVfRz+V
	 71o21+/62cMyVdJuqnAsMReWWUD0L9o2CGiuizwKXXIOq3SUO9ADNevxgRf6N1lOByZgB
	 RzCgVAL79I7o/v5cN6+IsDgLrxzINsnBqsJB228RkQysEUmdsZGFPa+R0eIeId6rXvux1
	 lYoMilcFzX5hWGdZY7jmyXY6nc0oNqU3Pn9i/yP/SHB5wvNScwcYxPGcAHfsUgWBaYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030430;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gcUxStM4FSsU64UdZKglWzXJBwo1udnhzNCXIY0hQXE=;
	b=OzkkhtqynyWeeODdg7pbqyj+O5HanXcmXLxJzBtE78WQGfltjfcfB21alVDGsF2k2KbQ
	 zk2FavQSOfEf/VYqwMQCh783IVJEdX4kUWWgDHJ5dKkZbkDZBN96FCSupVyHOD8OFyl1m
	 WT7yfgb7pVNipc2xNvOd5UNcKAKAY1ob0eQtnq/R6rPxhulzMSWIS4+ROZIZJyHoW2JAS
	 pwHAdpcKWOgXwRAqhmNr5Pnv61B1t1Tu/Og/I/PI9hxogZd6GMXkBPjTsy5usIXAoNlJs
	 hbyBKQpe8xQeSGHxVaxZMiI5MrgPEvXBamYVJrqEZUZcx/c4lTCNmHZaRzfSndDEQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=KWQz84iZ;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D07606A327
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 09:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D07606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=KWQz84iZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796030427; x=1796289627;
	bh=gcUxStM4FSsU64UdZKglWzXJBwo1udnhzNCXIY0hQXE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KWQz84iZNbnf/9yJxcfks3kInGwC0PyXd36B2U+oGxmW08TeRi8DqMK57H367XF22
	 KiQ9Hu4Akb9HGYd+qRRpz49Dsu99d2CVScclwlREhpqVgBnqEvTN6CZGgRbWArldfY
	 gPG++A9XCHxaua3PCz5pjSEQBzGJY9Jjskxp2HlSD0EGjyXvMPG1wP65AzoNrtSFTR
	 q6Hrt7Xc3fu69MbCmwkcvaNbQpW8/hzb1K52+lYarM1md2+bDsmmrhyPP0T5b4PmXq
	 DHs8tTDNEDBQG/dL8PZ+5qC3nyU+T4j7ssyNhGNhKWRO385kXm/ITggZ3BXk9J0Ns8
	 2IcauwEZTkb8g==
Date: Mon, 30 Nov 2026 09:20:23 +0000
To: Benjamin Mugnier <benjamin.mugnier@foss.st.com>, Sylvain Petinot <sylvain.petinot@foss.st.com>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: i2c: vd55g1: Bound the number of st,leds entries
Message-ID: <20261130092017.92095-1-lsa.uz@pm.me>
In-Reply-To: <20261109180732.84703-1-lsa.uz@pm.me>
References: <20261109180732.84703-1-lsa.uz@pm.me>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: a3155aa2466a0fb6ea02c0c1bb540b9d2a429052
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
Content-Transfer-Encoding: quoted-printable

Hi Benjamin, Sylvain,

A gentle ping on this one. It still applies to media-committers next
(fb8b2c10a588); vd55g1.c has not changed there since v7.4-rc1.

Sergey

