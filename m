Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631233;
	b=MZ9CX9TPKmomGj/pMizkFk6Q3W2lowRql/s68Va1Vba0OImh+Tz1XXY9ZvZYqt4/HW9/
	 z6RqyTUwxa99RQxl6522vQkqpVzTbGOTkNGOUXDhm9wquEXZQCDEOYp0sSR3bZnHogUQo
	 algXiq15DPdJY1AAh/8RmLS69eArbwB84p3AKJ0D5E3adlEmGKS0qeXshvfLMHfqWb8c9
	 4sk1oQN6UkI//hscnpG3SN+48N82HNswO3hyK81AUqY95q6raIGQhWZnMv88CqjJcLHth
	 nVOqCWM6kO9pM0SN3NsJr24fI4/rb07Th590hF7usyN9EH6DtF5r37Sz8lUHAYyOvXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631233;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Vk33KIXt5oGQR8skEWSxMtPvqU6c9u0Ev86eKrCaNW8=;
	b=c2epGEkqni8+EZZdIU73AuGzmPjeWCXk+OJ0heIC6xSAXVgsQJ74xopYfxOHBCj6UJzF
	 TMVQjiPz7W5vYf4XFBLgROt/1QdZA2dNUX0pOQ2xZqftJS4rWBL8zNnFD3VLRaJEpO/Wj
	 r3qT1jGngUkgloAQQO7qUP93O/hUW4GNrrz1ACuMNidhSTzj7xm7w3Y/oIytpXos6S2zt
	 dhO2NaJqTEYQ/luaAq7IbojIZxFOW8dfXTKF51D4lCxaJKhnJn+80maxZezuCcNvHCYIJ
	 bVzTumH8nKM7WUrACcAz2KLbEz7UGGqxs0w+wQwwT/mjF4gG9oYGKEEJ4e/VAu0jz9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=rbG1OSor;
	arc=none smtp.remote-ip=109.224.244.123
Received: from mail-244123.protonmail.ch (mail-244123.protonmail.ch [109.224.244.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D47606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 08:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=rbG1OSor
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796631229; x=1796890429;
	bh=Vk33KIXt5oGQR8skEWSxMtPvqU6c9u0Ev86eKrCaNW8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rbG1OSor/j3O7Yo751rHOKJ22DFQSQVAWjvTmgYKIZcL8CERo/soZafpXZBL/N/FL
	 vBKHQnReBNgKgyT/mY4qrNY50lLk7JNYaKmNAYGvYDZJtI5bhKQfbSQbjrul9Z+DyO
	 iIr13q9YygYnvONftuOnhISt9fESwb5IVJRLOfCKdoPVVxy7p5WxmOj7HEKrzNAEfZ
	 6a4JIwgbugbvb3Hin/FOo46yVk2gzE/KqTmMQxud/KQtovuxk/bDjPflsfmUpreUQO
	 S9TyraudPjDLVfN9clXZO1Lycic6mrxcdSd3N2BIZwvTDftvXnYdvo5S1IsFCh60ep
	 7IAW8PPXx9QwA==
Date: Mon, 07 Dec 2026 08:13:45 +0000
To: Robert Ijtsma <robertijtsma@gmail.com>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans de Goede <hansg@kernel.org>, George Neacsu <geocausa@gmail.com>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: i2c: ov13858: clamp minimum analogue and digital gain to 1x
Message-ID: <20261207081338.25332-1-lsa.uz@pm.me>
In-Reply-To: <20261207-ov13858-min-gain-v1-1-92e5063f7846@gmail.com>
References: <20261207-ov13858-min-gain-v1-1-92e5063f7846@gmail.com>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: 4ae9c97d4bd2edbdeba33fa48fa445cb6f82d879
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

Hi Robert,

The 15.5x cap is no longer in flight: it is in media.git next as
0b19af378cd ("media: i2c: ov13858: cap analogue gain at 15.5x"), so
OV13858_ANA_GAIN_MAX there is 0x07c0 and the first hunk does not apply.
A rebase on media.git next should be all it needs.

Sergey

