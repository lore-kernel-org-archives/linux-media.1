Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146696;
	b=3V3tSyC/vQfJddOZQpyNwOqzU1udXFU2+8orA/c4CePcCrpJicWrMzbHcIGuS+DI0kZR
	 IWt/DMaoir7BsczDwtBW0xGB6K8X39CHfgMgz8BUGQOsbscGIOnfQKe/FRtDAlvRZkj/g
	 IcQkco9rh+RmLXcWddiLe3oV68BBrABB6ZTs0bIbSmfS17TKv/8rlPkNQXgrxkJ4YF54J
	 GwY97xw2jfTc6x4YB7FV3MCrzfbIZnrLXSSxiAyb5dhqTBrPsLtFheer9U/BrVo8bMNCK
	 sZY3zpK9LbXB942UYFAe1eeA/tI3oR/3hA0F3Wy8OH6h5bdeYsZFcUiVDrIep98KeEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
	b=pi6CD2x12fLn2SFV1fAOLj/yGg80UMEf5RNxpiEijI6z9U8ZVn67Ox2abz0WQDbD6YpG
	 GPhbSVV3T09RjdhFMQdX9Ycl/d127qYhdbIVf4oh8bQHEnZ33wgY20NYxcZK7YsNPCUB/
	 ucmq7mpXot8XRcQoeaAooGU9MGCWNvY1XKauaKKdRn8Pu9FV8GiyecO0E+hXdMpfbacQN
	 E88013jRl+eB4oktyEznqwEZBkvYaXy/cjY3eP8HrNNkD4r0SkG/xU7jNV9BJLHC0jITW
	 t+MgZicLDzpZ6aGTEQFM7G4hfdmd9Jf9yGYgpGxrFkmDkHI2iNNJaVsZmX0/guI7R4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=em4lBWG2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE071606A329
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 17:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE071606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=em4lBWG2
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be4716d76fso1245162e87.2
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 09:38:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146694; cv=none;
        d=google.com; s=arc-20260327;
        b=aLis6uiIGTOovgdQnmFUSvygfz9F3EbPD9INGw80g+YFZrxNOo/V8rJozVNGceVUY2
         U38VIOkd1jWHJ4ez2z55o/wklFfhbcq/k2Z+vSJaL1SBLwppRdJ12E2U/ulHo0MNNry2
         5FGHUWrAnkE07yO0XPVbMutcuZ1EpjN82ZxFRYQ7UoJzpC3ls5hgCNy7u1dRgJxbzwRu
         JubmclIdZFnqwsEdk+zKrFwEUGOFuD3G/LECXIkqrxvgTbw+qXzk0PSwR3y0vVYDvx3s
         ezRDoNrNbVpPxEXCqo0/Lsdj0dr3VHDMqG/ekXSnxEK9WJQ3bT9r+9KKnQek3OY8vF3H
         km9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        fh=wO2bf2YjvWuIMJFpPS3WUOVp/IGZdU24z/Mtmv9q3P0=;
        b=BBAFLdITyMHtohmvIAmN9kWBEeRAYakolGKmmr53ifR05outQWYEjsXCPrOWedXRDF
         /JI2rnTtfXVIXzaH7vDofQNura0NMDOqIXy7oyqYKJ8S7uYxv8Wk1/2MMzcACyMNRD8F
         YfulX9qVzR2WRTzu5y3v3SWJchlhQZUDPmhLvUqcoLV3dwsDMhUWiolSGSr6BzPSG5Xy
         UvfHsMwWh7L414S2Y6C2IS1S/51rpZvRb9OzYRmpApHcg9NNUcVZ84u0ukZsC5lVjD0/
         Rrzk1Nna3rwHOf/++BgYTzlBEGOjkKKvP5i+FLvjrE6tkRC/x5hXOq7PIqRT9jvy8OIl
         BTwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796146694; x=1796751494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=em4lBWG2l4gau4TmtMAk54jq5g0XAgGc4bBmfz2yFx0sse6SODXsEvjv9X/s1xp3/+
         7epS07DixrvbR+MYBQ2KG6dwsqxMQpnqgD/4BJoRK0R7ZvOsrs1FUdRZCQV4t0Lyz8Je
         f389F6e7Y20UxkZSVxPIi41ICgE4JwhwyB6+KvKxNcZmHtZiCIW3gZDga2R3YH96Nrat
         IAEp1zsSNQF/qU9V6CPUVFZQLuNMyrR/NJ/RC0nVwcFZT8XRP1a604D1UWALbLNZm20n
         ewuZbOAeEIrD/kVwHUltISYpjHcy/C0pT179hwqJncBZBS8IWbm9Eu+Np8c9lHlbTriM
         aAXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146694; x=1796751494;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=TrrSm42Hb4SmmzEAGQ5AXHvIir/IxJ++XI8qlFBkbTa3U0bhLIQriWYgGcGiYcfpmu
         1kr8UqhG2yN3RDljMx7NkEDy7U9UuzosDbhv9cZM58dzfq3DBwIH6Z9D8mJsdBhU7Mll
         +55jfpj5pM12U0m8L1VJ1We3H+c5RYIsRMQPcP+FjKm5ChghZDbbuvRKh7vAjKhk7tG4
         K/5IEtq2nOzmPvYqnDKKDbS+n68abNJ3cLT/B7oXuBvTBnE4wlwQWpTQZgBHBwgXfqDl
         Y6t33b8He36Ind+tbmf3LXvcumYbutSNxSkAHpuI4njw9TcY1JRV7HY/Jok6ftkHsLdG
         ThZg==
X-Forwarded-Encrypted: i=1; AL+hErEbP79reUUcMLMLySdYCVYrAm73Bl/r2wXm5NtG2EunN3aCpr0E+5E7aUc4kXQg0oFaDJMtKd/UXLRFCA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9VlCLTViiH0UHB9pQ0Ol8wukQc/73GFuYUe3yZnl1PduVBuCF5
	i6sutnPS4Dmz5Fx/b9wd6gd3JgLfSj0mQMC9LmPp/jDZEuxRcjITOluCBFgw5cO7ADlsCgw9FH7
	FvtwUQ+Shhu/jzd7Ur8BFs/8Sp07k0RQ=
X-Gm-Gg: AZFdTZfitb9U1rMGQKxuW6hlEuizRlpcm+xX0tdW/9iWFb4ogpJyV+bNuzGvHGhTxx2
	1j22y/Qe0MPl8fG44gPyi8C48p4AUktw6x9zeqGtURorg6cSpx5QlVrPM02024PmpxK13niRcf+
	DQ+j1Any6RpyD74pyoNuadKK1rZ5V7RwlD/E+hVDf2N/sKPEisw/4oVnkqDEVTNG65jDtluo8WR
	WbTK/RD1XULHgstfVNge0XXCqgdCRBwLn8K0jp2JnXlsVOPjmhMKEwbJaX/AFuiJn0rdMw5q+Ut
	hkCpvVhgqEC6eYSknecq3JNA8qBdpo7h5CoVMoIImJR430FMdZcQw8YiHEXRk4u+ctWAznx+Aa4
	JA/dkv1978LFfIEPb1xmVeksXx7s3UfhqzJ4WfSYW/HckQzzsfaXN5nxrt223ZJUx3x40jis=
X-Received: by 2002:a05:6512:23a4:b0:5bf:df58:d669 with SMTP id
 2adb3069b0e04-5c1bc69bf2cmr14058384e87.1.1796146693640; Tue, 01 Dec 2026
 09:38:13 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com> <KlrStotqSi2pajqlEaiobw@gmail.com>
In-Reply-To: <KlrStotqSi2pajqlEaiobw@gmail.com>
From: Arun Iyengar <aiyengar1990@gmail.com>
Date: Tue, 1 Dec 2026 09:38:02 -0800
X-Gm-Features: Aa3M54pRVZQFRxV8viczTa1KUlxHPFtyMAcfBlbD7pP4OysX3h42MBZ9E4giaZc
Message-ID: <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
Subject: Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit
 reader setup
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>, Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
	Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jernej,

On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> Which part of stop sending patch series you didn't understand?
>
> Nothing of this will land in v7.4.

I am looking through my e-mails (me, the actual person, not any LLM)
and I am not seeing any such message in my inbox. If I missed this or
I accidentally deleted this e-mail, my apologies - it was not
intentional.

If you would like this to be dropped, I can re-send later. There were
also a few other things I was working on vetting; if you'd prefer I
hold off on those too, no issues there.

Thank you,
Arun
