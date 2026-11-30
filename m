Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046652;
	b=fQyJBu8Bks9PWjFlYSNwIH62Qjm/8FYhl8NbcgBeJ3D/N0mM4GWBeVZzpAo1y3cGHy4p
	 NMeRcPDxsqC3lG5vxVKK0+Y//WbBGzyK8uhLBbXQtZZhOCSS0NQxDNBW32syM5Pg4RaeQ
	 +blrCMKcDqH8cM1mrgXo4Yw4biaAdTehT9uIm6F6WFSIWCfKPW8fX1KCCwX6PRqcMomVK
	 QQyKyXpKEHoUipD4p3ljLN2UOXbPn32o3aSh0qA0lVpjMq4NKbSSqHd7Ng2USQeK5055P
	 F9aH7x5gUa4eaVizqGqAIJMKl+GaaPNey/TnfbfaELo9Ee1pI5LXXmvmvQpkiRCUWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046652;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=djMR/MWWEKLJKA13neLuAdCAdqz/qKOQ0XLmEv1zQ6w=;
	b=AYcY8+B/XJKIJ9djbbwes8AiGWwkWQtHoqcbE7RYPyg3edZpD42JpX1xu3IYDm7MZDZ6
	 e62aWtvz/KyMBhV82hC8BvQqyk/aznkGq02xiTR601t/8oc0QoNF4gJC0JsQ1hITL3uWz
	 mVOP8C6MYtf03I5Jhbcf77MInX4Xd29DbC+sam3u1ysjRB3pV5z9ByfZQhb/bIodKujRO
	 6oeVdj0zAKMATdWkioeY5iFZiYiXw089ovMC44KY4JYlrIJglJNdz6Q5IZZLewVyLTIMF
	 s0c/dqbpfiv4D8YxrNcDTFVqulmCXymWx2ESh68NZiYg4CD7L9hndgAdtqtQXS9SeIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uPRWcZAO;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3767606A329
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 13:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3767606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uPRWcZAO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 26D9EC2AC68;
	Mon, 30 Nov 2026 13:50:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0B9A46007C;
	Mon, 30 Nov 2026 13:50:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2742D11EA055B;
	Mon, 30 Nov 2026 14:50:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796046647; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=djMR/MWWEKLJKA13neLuAdCAdqz/qKOQ0XLmEv1zQ6w=;
	b=uPRWcZAOw612Wats380rNZSNuwu2I8QBVaHbd1uD85EUF1eyI+qBU3FCsxA2/9ppEMrR4p
	dsN6SMoP3dHDKBRRf+Ye6ahB2h9xsZzXUPlrkU4bOURZ4+XDkS8swi1CYu/tztezWRsuWC
	pKtSC08611QQ8jlxaA3DdmDi+mcCkK1xICictXQkv/HZ3zp7g38nYGXTW8v/Uhs1jYK6mT
	KQMXfXxenPGsqioio+z4diP6EgeL7aUWNxmHToyO9cZUs81yFoCRcFY+PjEUvaxJxvZ/Cu
	G/s7UWgQvi32RljfkRKDms+JX9aGyBG9Hu7mLsX2+iGFybTYYO3o8dhEUb4dvA==
Date: Mon, 30 Nov 2026 14:50:39 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Rob Herring <robh@kernel.org>, Saravana
 Kannan <saravanak@kernel.org>, Wolfram Sang
 <wsa+renesas@sang-engineering.com>, Tomi Valkeinen
 <tomi.valkeinen@ideasonboard.com>, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, Peter Rosin <peda@lysator.liu.se>, Mauro
 Carvalho Chehab <mchehab@kernel.org>, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, Allan Nielsen
 <allan.nielsen@microchip.com>, Horatiu Vultur
 <horatiu.vultur@microchip.com>, Daniel Machon
 <daniel.machon@microchip.com>, Steen Hegelund
 <steen.hegelund@microchip.com>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v10 5/6] i2c: atr: Set adapter physical device
Message-ID: <20261130145039.2951e152@bootlin.com>
In-Reply-To: <aw1qxUWguBWqroT4@zenone.zhora.eu>
References: <20261118133927.366482-1-herve.codina@bootlin.com>
	<20261118133927.366482-6-herve.codina@bootlin.com>
	<aw1qxUWguBWqroT4@zenone.zhora.eu>
Organization: Bootlin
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Andy,

On Mon, 30 Nov 2026 13:26:54 +0100
Andi Shyti <andi.shyti@kernel.org> wrote:

> Hi Herve,
> 
> ...
> 
> > @@ -824,6 +824,7 @@ int i2c_atr_add_adapter(struct i2c_atr *atr, struct i2c_atr_adap_desc *desc)
> >  	chan->adap.algo = &atr->algo;
> >  	chan->adap.algo_data = chan;
> >  	chan->adap.dev.parent = desc->parent;
> > +	chan->adap.physdev = desc->parent;  
> 
> Can we drop this patch? dev.parent already points to
> desc->parent, and patch 2 uses it when physdev is NULL.

Yes, we can drop the patch. I though it was clearer to set the value even if
it matches the default value.

Do you expect an new series iteration with the patch dropped or do you plan
to handle it on your side by just skipping the patch?

Best regards,
Hervé

> 
> Thanks,
> Andi
> 
> >  	chan->adap.retries = parent->retries;
> >  	chan->adap.timeout = parent->timeout;
> >  	chan->adap.quirks = parent->quirks;
> > -- 
> > 2.56.0
> >   



-- 
Hervé Codina, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
