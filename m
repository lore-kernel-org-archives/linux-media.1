Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001862;
	b=CqFFQF3f8TczqhaVc09JVldd9gKwqGMR6ffEsugZg/Fb0eZtyZSLKbLnGReYdveIFLzW
	 udpbh7T/jnKnoCAsMSPFmX+pes3zC+7krtDaxQCTuzSP5eQzRxqSelVZhoeHZ7k1YvAuB
	 E6RSSzF1WK+0+IoqpsDI78MafRKOPkF+SNNVCDQR0JTdabJR39c2FWw1OuL5u9TaLzgjk
	 2ssVpZU2XXbqmFSSL+hjh+7Qcp9kE6HxbWcNBZNIeTZBQQchnd908km66sHjxw+QCwl1p
	 Ooj3Mr9ETI14fQCL+E5avo8Xgc+IeDyaHzbHxqYVR/a+/P9F0BJG9iMazikzea4+YOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001862;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=Slaz5dPf+Te2gQL5apMAnLB+uFtvlUHkJkYnYjsaC0Y=;
	b=iEwx1eMInBIjAnccjb8CWTy5Lo2fM/7eNEuILig1RLjBEg7F0g0Rkq9KXr0eAWm/8aFO
	 mtLgvSWptGMULQQln8lelVOBCCaiXJF3B30QlCy3T5DFnrwt9qXPgM2EIli948JxxzN4i
	 TSD9dAgM9c27VJ49QYg2pYfBkd7Mde/loX3aj//ewnoj+WCSe9yjy6lSfdeF8qpiKjWn9
	 n9mAznnohCTcApo1XqgFfRdL241xn+f2wcbps2u/uQhdUdHEUWaJAq3i8rvKFMsjr+pfo
	 lFGowWetE2RzgVA7FeLNLAReyI7NGSmc1XXcrXwwLL4GSBcM7wq0NnwrxuF06VQuL8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=PI5yZxuz;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9960606A325;
	Fri, 11 Dec 2026 15:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9960606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=PI5yZxuz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=Slaz5dPf+Te2gQL5apMAnLB+uFtvlUHkJkYnYjsaC0Y=; b=PI5yZxuzaYya8ANDKQTTLCfINY
	JRbcMlGG/ro4Ptt/PDKSwDfvZ/J0lhLqtjGeHMnMFmRm6GwEeHA7gWUi7B3xJ4aZgiiskm+QpVZZW
	rNS5LLsQ6Wy1CxkrFq1DTjHy/ojTmUHW13UCWuxmxTZHAdmsw1Ao7H5QcpFC1hkJPh66w18VnYpJ8
	BTKJ3VBRzwCO958l/8Qqq0P4aJBRbe/hB6IVVOsfDbO5fyHmD3fCphw1WkNYKQ0HOqwW7Ms8Tfv9P
	RLIv846q/qykqp5PLkebZZ4bcND91DWdyxZO4USmrI3t8z1NSdLH1ak612vPUoaxlhlePmYlqonTi
	qLAU9fUA==;
Received: from sslproxy05.your-server.de ([78.46.172.2])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc2Gv-000O7b-1W;
	Fri, 11 Dec 2026 16:10:57 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy05.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc2Gv-000KfB-1U;
	Fri, 11 Dec 2026 16:10:57 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Richard Leitner <richard.leitner@linux.dev>
Cc: Richard Leitner <richard.leitner@linux.dev>,
 Gyula Kelemen <gyula.kelemen@advasolutions.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
Subject:
 Re: [PATCH v2 1/3] dt-bindings: vendor-prefixes: add Vision Components GmbH
Date: Fri, 11 Dec 2026 16:10:56 +0100
Message-ID: <3743251.mvXUDI8C0e@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <20261210-vc-mipi-ctrl-v2-1-3c9b6ee2c497@linux.dev>
References:
 <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
 <20261210-vc-mipi-ctrl-v2-1-3c9b6ee2c497@linux.dev>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: Clear (ClamAV 1.4.7/28208/Fri Dec 11 07:28:04 2026)

Am Donnerstag, 10. Dezember 2026, 17:15:55 Mitteleurop=C3=A4ische Normalzei=
t schrieb Richard Leitner:
> Add vendor prefix for Vision Components GmbH, a manufacturer of camera
> modules. The prefix will be used in the Vision Components MIPI Camera
> Controller driver.
>=20
> Link: https://www.vision-components.com
> Signed-off-by: Richard Leitner <richard.leitner@linux.dev>

Acked-by: Alexander Stein <alexander.stein@ew.tq-group.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93f10..f666bf8d34885 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -1865,6 +1865,8 @@ patternProperties:
>      description: Used for virtual device without specific vendor.
>    "^vishay,.*":
>      description: Vishay Intertechnology, Inc
> +  "^vision-components,.*":
> +    description: Vision Components GmbH
>    "^visionox,.*":
>      description: Visionox
>    "^vitesse,.*":
>=20
>=20


=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


