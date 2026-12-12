Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091421;
	b=wDn03OUwyleHioFAODVAP9J3m0yqdYZQRwQQ3ijB7+qcNCge4wQtlVqgtO5/Ts894fL2
	 pG1+02qA/z6GKVfc98Gj4vVuttXSDEElc7EoXr+L0NOpx8A1Ze3rN7KQI/EtTpVhkk1ZP
	 itR7hx6XYy7VbbGZvJefcz1fn28wKTbuggXkOM3IinH63BPskUkWcaKFEFxZ83tbOBw6X
	 4lzs+npssgf4rgxaopxH/Osh8GrSntgqliWRLYlE1oDzxm4EIiENVTt3W6/SoLmE/XdAE
	 uyyb/9AapRCsuZZCSzkdn4TlDBVZV6B0kKJ5H15DZsEnuf9ghCT8I/83A7ljq7x2gVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091421;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bYUiaOADgpxNaYR/a2XEc1h6QsSsRc8DQsOe6WePZbg=;
	b=e5HTiRoKswbuZnwsojyja8AZYk4XnngvRl0JSmyYuEktn2m1D57WCW4IsFR6J7yv5+G5
	 g/A8+sAam8hrPEDyZwQNB2A18lojSYqS+DLtyYZm1PIEk0QAR+TMXR1T3c7UBMM1I2AWA
	 wJ7Xy9cd6cDlnxWXyVRtWSioxQVoAfcCkCQNsLpOKtEGA6esWUgbGy6e8aXOywD/HnzV2
	 OXaRL13m1/dj6ZMkD8VwMzY7+dW4hmAoU98T0A6lQlq2/9YcIglRHy+pLkcD0vCgKOOgG
	 RO3NLmOuuCpevhDo7fP42Ghylz5/Bvv0reUn1Ism3tBOhjL5ouVUirn2TfgGWCNOjww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C564B606A31A;
	Sat, 12 Dec 2026 16:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C564B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNyQ-000000005N6-04gV;
	Sat, 12 Dec 2026 16:03:34 +0000
Date: Sat, 12 Dec 2026 16:03:31 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Michael Riesch <michael.riesch@collabora.com>
Cc: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] media: rockchip: rkcif: fix the MIPI stop path
 locking
Message-ID: <ax1wU8mkwyy2ORfS@makrotopia.org>
References: <cover.1793702189.git.daniel@makrotopia.org>
 <744eeec346f96d580a9215c657951f5a737e734e.1793702189.git.daniel@makrotopia.org>
 <e5dc7278-519f-4211-9969-bcae3bda4ea3@collabora.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e5dc7278-519f-4211-9969-bcae3bda4ea3@collabora.com>

Hi Michael,

On Wed, Dec 09, 2026 at 10:24:16AM +0100, Michael Riesch wrote:
> > +	spin_lock_irqsave(&interface->irq_lock, flags);
>
> Please use any of the modern guard helpers instead.

Done in v2, scoped_guard(spinlock_irqsave, ...) around the two
read-modify-write sequences.

> > +	/* interrupt enable and status are shared by the streams of a block */
> > +	spinlock_t irq_lock;
>
> Please weave in some notion of register into the name.

It is irq_reg_lock in v2.
