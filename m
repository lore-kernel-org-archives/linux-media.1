Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231106;
	b=3luaG59F8r67dC2Zv+wMNccJ86lBRDYnvEAL4Y5KDhHGMUOV1JwzQUsjvxT3WEJX598s
	 djRtblM3oOI/FFwwKmIjtoLxip5MZ8sDh1E9/hDi2BPZ6qegZbQ8c4Pu56VN7KatcmxXw
	 pyaXnvEO5EOZkaBhujQIce5jtP21hbFscUqMQP3tro5FBW+F5NQiVmeqDo07JbUucwK0z
	 aTBwGIo+SNaKzpOlg5kNrTCWLwe80PbHvvvUD/sLSCGybAZqoTnQ1tqyn2ilJz2SRietV
	 Asusd/1PisI8cbl+yr0OjvC3OF8oZEoQvNJL9E8YRefJfQTqL2zNuHTpTvJV0m85RYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
	b=YwIs90hyjCWKxVSWaIDvALFej+OZXOi1ZB8g+txT5T3C0LsNVjfsC1/wxzGEtNwHR3Dd
	 ciAnTzSidE8LS3cRgqqMOBin/z9t+6Isjn2MMa/4kDzy9oV+S5UpgaR+wAMYTd+A/Q+rO
	 KpIEVai4eRHAGdI1xOxyxwACYNxNZKexUcsg6QVvv7wvXFT/aXbjaAl+oG0c5c7M1y1Ld
	 Q02ZE28PLbrYV3vKLbjaA0C4FJDukaPHL8lGYTYqlP3+aVQXKKyoj9gAsYUlRTVCfUjhP
	 nRakUyR3KV/DPwZOLQTDgVO9IbgiqRRu44sndY0uhfib0mmho4mt9bKwcDqnzkHLafQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8o83j2m;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED107606A32E
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 17:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED107606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8o83j2m
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03920c477so110406775ad.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 09:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231105; x=1796835905; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
        b=u8o83j2m6SHp3dfaF0ZI0UTSTS2Nshaa5pj9f9UTUUmly7QV/l4QPyulhyfqvCbrY/
         5msjz4YVdlHFUF0ITjldKes+OxRJGFGxnlToPk1G9JlLVYemmIpsCXq5wp4UEHhuj6HH
         MUd6s/yg+T1eczvunm4MjVuGhySGdRtFH06XudS3eN99KeEi0bp/DqB1kmrLOGhAPaE1
         E4JB1FeuxLIHfLgjsrQe7RRfWq/q/zwjfD2voG+Z3aOnyvM3dM6bKZRiPWBdqgBsn79p
         1JvjQQ8txMPIJLSsyjlIH66DYm/lcB1qKh6wihWyqa5jEpMZbgPjrwl4wQPsy67RXFbm
         6usg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231105; x=1796835905;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
        b=fySA9PRLG7LwTitt1t0c9lQ3hcB6hGAVRfAzoHM7TPbl7oqhCwSKcozO2FpRM4f3Wn
         QGFOrxqB4SJpT6RIh95pbPC92TIYZQSXDX8lbN7W9bUzKixnjbTqNtj73HTFXpmZvagB
         uPcu2FxwYo1PKN5Fk7elZazdwpJjcrBx2yzWxQbmMQgdktaw8Q/VJg5XC9gYizzElOCa
         ReVgCune2lBJVgCZ15V4fN+Y1pgt8hlpdcWGFOFXlBS5SGC96PR8i72gA29qwwjQhja8
         345JKZ3uarSIb4ixV5L7ghDWMiUpL7rVZmDczXte49b6HL2Kn0KImw+95hdPnyet/4ci
         6FtQ==
X-Forwarded-Encrypted: i=1; AL+hErE/nG6PnuqFvEsSn+MiqGlIfWM8sabwGZWiBTfdAKMm/taNk8x4crnanVnfQyQmLXlrTEzvIScGuPrGHA==@vger.kernel.org
X-Gm-Message-State: APuU4Z90zseR6RvxEsbAUXEAEFC4h2R7H92pPr8nZHZzBv7Xud8k5Ebz
	lnLQHPSw5lFRzrth+IR34ZC0pqxjuhm+3Wx9B6FnPgel4TnOuqpbbnQR
X-Gm-Gg: AZFdTZfK+6biCBklsRozFtrGYHShOZiQuqhYJEjJx62UjBM4SmSSmKHbMUfOs0GfDq2
	07kv/ALfr/pNPEv7sDiCXtjrhDG+MyoWL9bE2/a95bF6dHxvvzbdfoq45CCI6r6wGjNOPG6qD51
	c6tMzxARL5xEGZLeQSOWBmj2p/nHE2sx+WmcYAY7MYKuVWwvX0W2l8GB7noxpxgcCv9E0syw28p
	MapZg34bK6RDG8dTs/In8Fgz9xwHsw8XE0rTSWqDdZKKqlmzrTZV1vA7hsfyDOWUI8u/jfSV/2S
	7nr12L9MUMdphQmWTr7EZWjzAoXUZ9aJqOfANHjkS3rxkWnOg1WDnQyVjRKyK922kmYOtU4TiUI
	JsGw2i9Y0LwhUm9ZXv70WSGnm0nouLxamrxCZfCZd068Yn9w944uMC8fDaIzDLyI33mxjNK5dqC
	3fOS0G+Wld+9Dxt4ZaAlCfyFN+xklXBDdRfaRJKrtQa70X01tRiK8UrvJMBl1G/uvQ7WD6vTCYy
	9BUgAaX32a5F7Ca0ex9fNUIelDi8V9SGmifnXrisfWhUvgcAC4JjAg/GpGLZLsqOel2QlJc1ci2
	NuSWp9f6K8N1mjcatcYYHg8WbubiD7xdktOG9h8nG/lavxT8uXPAp3zKuB26x5MmecaM+z+3Mzv
	pCcgdf1q1OLSBaw==
X-Received: by 2002:a17:90b:2651:b0:3b4:fa58:73d4 with SMTP id 98e67ed59e1d1-3b4fa5874e6mr18807675a91.50.1796231105133;
        Wed, 02 Dec 2026 09:05:05 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78641bdsm37248a91.9.2026.12.02.09.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:05:03 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: rppx1: Validate and process a copy of the parameters buffer
Date: Thu,  3 Dec 2026 02:04:42 +0900
Message-Id: <20261202170442.755465-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202165731.GK3157946@ragnatech.se>
References: <20261202165731.GK3157946@ragnatech.se>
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

Hi Niklas,

On 2026-12-02 17:57:31 +0100, Niklas Söderlund wrote:
> Can't you base your work on Dan's series and list it as a dependency?

Yes, I can do that. I will rework this as a series on top of Dan's
that moves the copy into the v4l2-isp helpers and converts the four
drivers, and drop this patch in favour of it.

I have exams for the next two weeks, so I can only start on it after
that. I can only compile test rkisp1, mali-c55 and c3-isp, so I will
ask for testing on those in the cover letter.

Thanks,
Hyeonjun
