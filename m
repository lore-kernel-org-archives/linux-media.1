Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824443;
	b=c9dRodx0iBKZ7WWVkHe1H4yPCUWH7JYIzgO/1A9q+ViSO5S7rIZOTWwL317LxQC1rXUx
	 EeMLAQJ5h43bBDgJcIhy2oJqZgUFLbX0Y7T9Lr71wcdBchjlsQolSByTsBnu2eOsS7vMg
	 GjPK7vL+fDIxqIUR37kUOoFxBGfI8qNzHQ4Cccuft87nV07Lz5NL/hQtAqmknFn9VGDrc
	 XdsRFP2Q24pKZBfIp8846m5eNLrRjHuYFjyLmd8xTP/Iw98bPLa79nH4Sw5Psk+5GIemg
	 AKr3j5HkJOjGEkMmBUUmlAaXbLPl9TCxY2jCkSWLfRcFuvBqxZ7Ie214f6mDp/Nsw9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824443;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=4oLM/zYA4YpzYmifaq4GUcIpJWiGasAqKWWqRGgdi+E=;
	b=M0vFlvlzYZnYoncBLbKhaftgf9WVuhMBF+1GSB/4sO+ZNTJ1luuRgGU5DrYnHAKvFqtN
	 SctaXL3R++QghOLscV4Uzb78FJXZCT1kghiF77+jGBLy9S6aQtvhH2yi+VIAcUq1eA1f+
	 vT7nKt4WP7YA03DKkaufqpy2UngtVXGw0+cWJ00GPFpi62mMOzDo12tqkZdm+iksbdHef
	 9MqBJxRjMLgB1jHxRKVKQvI7a627C8WXpTzq2GFVXH+2WBIakH/LDkLj1XHzONPLAXRLt
	 XQIp1kNGGfw0HRgrnHBC2YwNPQTvTa9f7R8HH0Fvtarxy+FlNhEYBjTOH6v+W6kJlug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KE6Wk8UK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824DB606A32F;
	Wed,  9 Dec 2026 13:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 824DB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KE6Wk8UK
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 713CF2001F6;
	Wed, 09 Dec 2026 14:54:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796824440;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4oLM/zYA4YpzYmifaq4GUcIpJWiGasAqKWWqRGgdi+E=;
	b=KE6Wk8UK2qJdoghUfYVV1WPtPTEj+FiARW9zxf9flZAXGKLZJJxoiQyNB/3keQXm9Dfe7W
	pWSSTxSVwCF5pUHHmHms7UFhB5cNp1ScK/NooaEa4b9nyg0QBBOuHRqUHiLd/wAJJuDpQL
	+abnMTT3d4n0XmaMZ71ocswrabyhTsfyEFVNXKBQDdN4Ut7Xlj4vcDGN9iepx4Gy3HU9++
	ZwPBz+xhRU26HxOlQcTyD/OtwzcMpRT+czd73La2nGyzDFm115vFOwpqn7ONrdeozWDOeM
	PJOE0g2CEyozpy79eufXjFI8TTX0cJERkSkDrxUjAN88R40WmKAzcEGcoqs7YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796824440;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4oLM/zYA4YpzYmifaq4GUcIpJWiGasAqKWWqRGgdi+E=;
	b=d2P/bWLRZ88gihhzJXoZ3eQiW3Fl65vRVomsW9/t9fisql/WOJcy/u1nY0iIy4MfgDW7bb
	ebgbUJu5ugSlG4i10TkA02fhkPRlTEvpcIP01YRWOymrWMsyIPsdw9BPbzHBvI/j/Efmk3
	DAdn0VDoU8m7ZJzEyyYBXfal7NlxnP8hQoiWd11qAqUyuKQwPIlkBArWbtUg0Fs4oIExYi
	wui3K7BxAQkTLVFcuQYVTKL9dDDnLw5a8IYtq6+U57vwoZXX5wZDHnTqYnq3hi1xs4LYUB
	arfAH7WQe9CqaPih7gsCXkrb3A76bkWD7U0up8da616SyesOnDOVsFk0dDVRkg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796824440; a=rsa-sha256;
	cv=none;
	b=PAw0DZR7fSVa4NMp3bD+nHk9Eh7o5RGdk1fUzr5w6gC07w24qguojLNjRkna6ShairhptN
	jOw6r4KeW7Bf5sMC206ToVeox0svNzx5zN1opoWRwrO/PYTiXtn9RpgsfM80fNzq+MYinb
	Toiibjy8Pl9yQ/tQFy/vyi3lJssDHDP4E5wpgv87jvd0JO/P35h5N6ee+raPmWEdGLCCuz
	DilM5yBvFEtiqBaB01CU4xwBA7TJL+Cg44PDdH5LvhODxSO9AI9+SW6XpKN5VtDCE/iruI
	ezRSVVF0BR1KJmTC0u7Lz0kCdeZdN1p2W6LrrD7KLBzA/ZhxeRSBNPkTRiaOuw==
Message-ID: <1b8b277c6e97543c48634db909613062313a0daa.camel@pengutronix.de>
Subject: Re: [PATCH v2 1/4] media: v4l2-jpeg: do not rewind the stream after
 Huffman tables
From: Philipp Zabel <p.zabel@pengutronix.de>
To: aiyengar1990@gmail.com, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans
 Verkuil <hverkuil@kernel.org>, Mirela Rabulea <mirela.rabulea@nxp.com>,
 Ming Qian	 <ming.qian@nxp.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:54:00 +0100
In-Reply-To: <20261205-v4l2-jpeg-dht-rewind-v2-1-45a4131c9c7a@gmail.com>
References: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
	 <20261205-v4l2-jpeg-dht-rewind-v2-1-45a4131c9c7a@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sa, 2026-12-05 at 09:24 +0000, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> After the table loop len is the number of bytes left in the segment,
> normally 0, so jpeg_skip(stream, len - 2) moves the stream back two
> bytes and a table that ends in FF C4 fails with -EINVAL. Skip len
> bytes instead, and reject a table that is longer than the segment,
> which would leave len negative.
>=20
> Fixes: 50733b5b9102 ("media: add v4l2 JPEG helpers")
> Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>

regards
Philipp
