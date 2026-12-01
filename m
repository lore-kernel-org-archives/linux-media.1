Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113534;
	b=mS3MGwAC0Awl63RpKcz4FadY8UdHbTekYBV7hpl16R89BUxB4KylbJonBgoXiHzJ7m3G
	 ceGmnvlTXmcakSeff6MllUQFm1kKoJH1die/isnVluvgsIvjwwmT+5KGHwqfP0OifVQ/L
	 3lDUjwmDf9BnQJaoeat2edzA19C0jQG2rRpwg2htkwr2LeUKJ8TiEpPJWhagEySxwYBAa
	 88jsH3KZ2RvlDCWk0/X9Xv9x7G6cdkPlN03U2VMKbmX++PagJNLc4rd0lejF8id68R+gN
	 W7f3gau6oLWY3GO1+B+6FRBxaiCWK5cQ99ZXnSB/+FIzQhAcybWTXxYU4H8tSw6WzAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113534;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=ZK6jr57JdwKlxQXMueUtj0YXxwvuXKoTgm3FhALJVDY=;
	b=ijE6WU6vxEXqnh26EIQel2dOXb7tBhf1p/8gKdY9Bb7y0DT16jcLzLkSfS9oz+JMdMZd
	 7faYFabJpEI/lBOyaYOfqqxf4mjcTLPzkDBly+qjgvtQ7hkkoIel8iL+crBeLLGKntE3t
	 U4JrcQ/RsjBe68SQDeyzBFbBjI2+40kLQoJKVRLgpgg8sczpcTOnUz5DVjC2TqTD2v5me
	 lUKIAsIy4NTmyz7fakGt0+but7C0W0Hl/yz4pxmVATER39pz4eDxgQf41zlVcw8G6kE9H
	 cg2zGve32WfHS7arEHxTTS9N6Ltt1dEkuwzdjOzaNumSXdcss2EgjLpKWWnI9/jqxLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dFW9JkMa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0680C606A33C;
	Tue,  1 Dec 2026 08:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0680C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dFW9JkMa
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A9D5F201BD1;
	Tue, 01 Dec 2026 09:25:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZK6jr57JdwKlxQXMueUtj0YXxwvuXKoTgm3FhALJVDY=;
	b=dFW9JkMae9NO992Q8hgzGqQpoPb8/UDb8HapBCl/J1G/sZba1XqV5mNOQK++xKeTXfuV6P
	JQfqlaSLQbDZErICQlTxeNnStXnZIq7Dl+9B2ykeOczTvHcYvZEvElByADZ4IH9g+wK+fj
	m+RL/I3BpIZe4DlETkwmedXyShPLVUjQJeZp/j2CQ84+F6Qp78p4CjHAW+dxXnfTQrbCMI
	0ShgR1f0c5stWsiYA4SpUmfoR56ZYUBqx4q20zbcza0KEeZArGrVkhMQ0+0gmNz3csto5r
	sR5508dwAg7LqvGJaf0neUHVnOS1ciLoHkgjj3fP5+9Y/jRd1alcRAd0PCl09w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZK6jr57JdwKlxQXMueUtj0YXxwvuXKoTgm3FhALJVDY=;
	b=IUFiXGPjFu51VOP4S2KXNsiz46ax5HMZbDp1FIY69iqe9ZoGf/4SfzC8xCCY3By24jolIt
	rdZGtWOQLbd+uFMn5svjtXawbAVODzmnzMLLHjpzoqrBbY9LZbfX4c1WCKLsXX5bGxpF9U
	mExv1GBDLWf46Y8LAamZ6irABE4NnEf/xxqUpjjSLMGu4CvCHvSp2V+YGyuVcQJgByZ9UF
	aIhjiMQk6I1XOHwNYq4XpunI9p8WATH+oQOdCq5Gq2dx1QF1v8v35pb3n24F7O/Z2VPep3
	wgeN2UFl9ufiw9PXSJr3AhWSIp9qPIOk01hOta7KX7JmCRFB0cH9uV2AIazBXA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796113530; a=rsa-sha256;
	cv=none;
	b=QPwkPqWlzv8ZG+vhLoy+NsKMYg9d4KlwGFSnb2NSmL/dGW1qq2abxKOAAMICjd/k6gBZ7E
	+ZjR5Sh2hdy1gKTnvkd83S1bePe4FRirhSZIzn54QeakZqFyBfcpKDUASTeM/O803o8vKt
	DohJekavliA11E73gO6f8OFxeQ+UxJHGzMQn/b1snyhOaY5uY4lZQV29ysGo3OvsmIvDv2
	ky65SC1U1aivcpcP4MA39El2xFjStgN3AshZoLI+QP84BSj7kS2Ts/88E84ZAtdN43Kw73
	Ex/PKwiCCT6yEA6wi0kT2h+jmL8RNYDQIlG4/LmYpw4gdg4Rl1mjBbLNfo4UAw==
Message-ID: <4d3f900e2ad2cfb142c2572ad6c645bdd43fe4a5.camel@pengutronix.de>
Subject: Re: [PATCH] media: imx-pxp: select REGMAP_MMIO
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Pengpeng Hou <hppiscas@163.com>, mchehab@kernel.org
Cc: Frank.Li@nxp.com, s.hauer@pengutronix.de, kernel@pengutronix.de, 
	festevam@gmail.com, linux-media@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 09:25:30 +0100
In-Reply-To: <20261130132932.84604-1-hppiscas@163.com>
References: <20261130132932.84604-1-hppiscas@163.com>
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

On Mo, 2026-11-30 at 21:29 +0800, Pengpeng Hou wrote:
> imx-pxp.c initializes an MMIO regmap using devm_regmap_init_mmio(),
> but VIDEO_IMX_PXP does not select REGMAP_MMIO. The driver can
> therefore be enabled without the required register-transport
> implementation and fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 4e5bd3fdbeb3 ("media: imx-pxp: convert to regmap")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>

regards
Philipp
