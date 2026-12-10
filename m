Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942012;
	b=xFGVYQJH8qTGsHD+wvH7GRRylzS2q4NXxYrZd1n+NMIYezs3zEAMl///JhGMy8LOWM8O
	 YhKb7HeBCeEFUQTAtBkAnVX6YwIGuT0q+RvoyiVUnHLJP+GNxGXhwteevU1YCMJy4uzcp
	 KXOx0bh8hKEvK/NfHk0nnSaQuE+5s7bucOnCdjYXyvqWGo1PSXH7Y5DDz3O/IW2YoBIaV
	 xODUlfbdISZs93tV1rlNeYVAjNe69RdbsAMIpp6DiGxxOOcws/O8PW55Y14Pmj7a29Dem
	 9he3CWh9hcvgXmbHeLTcTgdNMo9v2DaM15OrdT+f+3NHxabO7DGCs9PBSV1XV+woYnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZkYGxlxZw2+1cIKrR0pTXKOUO9fl0zz3ZAU5fHAoO9w=;
	b=bqqqmv1EIHKntCTAgDSvG4jxBIpJvslXNwgfc5mHM+nluoej/5UUAgoLMRYjq3CslL5a
	 4gEnFUZXKCJJx3F47llFl93V15umqwSQ/JEV3KG3wbFgji47KsmmpTDM++9Byp0p5845L
	 p86yfFnPrFz0zoXcta2ryMSzc5JAvs69hsiUshwKTMNW3oYORx6TRpbknJ4iauzlqPSzf
	 FUuUXM+DUQhirrCAfCmUhhyRzM9tEO1EwtvDSCtqQT3feEzMtGEyFR5s2Qqc5K1KUcjxi
	 +iHps6/GCi88kTVy5D0tyKEQ4GCmFIIBeHLtantVrL1ExtQOB0531O9Y+9xHZiA/cIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ws9lbLT;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749AD606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 22:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 749AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ws9lbLT
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so1990345e9.3
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942011; x=1797546811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZkYGxlxZw2+1cIKrR0pTXKOUO9fl0zz3ZAU5fHAoO9w=;
        b=0Ws9lbLTzhjM4u9o694jKjv+ln9a00d1EVzc06w433eqmla1Xs4myHoP+t6IjD739e
         lk+WcOJhkQg/PeNsK+xRsq6/oNL6LjSPbHtweSuBZ+lKMQ0NJgs3p4njUdOL+13T0I65
         rTvaiwcAchr7GcHhWuvsq96CAHeHA8m4rYOdhTLR2pSsw0ATYzbHAu1fiS1Gm5NQI1OW
         c/Sk0HuD4tLGCUzKnzyFc2jrgtE1dJr9lAFuJVW3gsyG5azsG7WxW3KI7/MnEBhwoNwO
         5Yk3l+Ydb7fX3NdqHkbMZ6o+nkgvYXPXRz4yVyQDI7oot/HAEZj03yGVoMpBTZLa5j9f
         F5lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942011; x=1797546811;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZkYGxlxZw2+1cIKrR0pTXKOUO9fl0zz3ZAU5fHAoO9w=;
        b=zPEtNSpqkNRBPh/8re8BrGcbosql5d/DdzdeeyU5huHkhwGKT8+NunNYMztyDHJjNk
         DbmdkNBNWJyhDBPHY9FNzqGMVYF2xgZoKZVrRhqUlIm1A6anYOFUzrkdkeJT0MALL4f7
         01QGv3jHxBdGhDAHIsdDRNG3mybpVo2R8/SD2vzcWq05c4hxsBaO65fEnw9Z64gOk0lQ
         oa0Wd9gXkGitdXaZpLtCikhUyrhAO9ulq2WMXwGD0tc38avbCwgCj73NonqkXoEwmCmV
         RgeJV3LKVqFMuCngiSluq86b5V5zog+MWldSE5NZ/FLUSUKMVumrLJLpngMo8EFgCl+r
         vPqw==
X-Forwarded-Encrypted: i=1; AL+hErF8ZarOYPiKAJnjiipjYg3ySiLI8aoIrjTHGkahvYWzLFelOc0tgAPFfJYCXSa/z9ujdJ/3RFqsYhWVtQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/3PK233Ve/SpSxW8Y8iDckzmu3IXFck4QsD/Bo0DH6naRkugim
	g9dOtSpeRWhDp0y5XIyI15O2c9FXTx34cXBccaMRqHxg8NVhrqS4sLXI
X-Gm-Gg: AZFdTZclTu+5G0//+NcYCod4mL9BYMMV5irWJUhTrCuH2XtwLeSfg+KJFrkSULCW9s5
	2ATgzJ+3tZ3FXtCgiufTn2vm7nvtjVD2QVR4ND5Xr/E88xcW6+V7MDDWamKH7Ia62d2i43dTC/s
	a22mdKKsatMRWfOM+/MOHHRVLcb0Coz+mflP9gL+688WMrqBf5tvWVTYsAfXAErer862F1fUuLv
	kc3noFIP171jyy7dRM4z6weqmff4+Fi7ADLT+S2YvfFhufdHKO8jpf1urVw7GvaX+OGncWesPev
	kuaZOGZYowvhcuGLVTSbd8Roo1pqTh11ad91YhIqEKVTihXslYO4UVUjtu/dPnbcLdtXGL8iYQl
	McAdvIC9aJ9r96e3z2xeBfdknb24kNfknY1+iGotuLysdM/x5341Km1/32gOc1p6gMlxTbKRN1h
	iK8mCjintVK9fQG0BlWXdwFjJcxptEEvIX42CP2yiN9vxEOZKIXnCMyvPb7EJWabYlF8ZxsMfla
	8vKQM5Z9fIeX4fKbgVSH+K7kjvegCiH+gWymIV6BK/vn21zNDfksRaobOUulnDNAI/a3SKIUg4g
	5PCly6Xe70SD8lIzQxlc35qXKAfjl71gIo3z87i0iD3UCdAviV4fTDZFDOoU8+X2Pdn3qdZpK7q
	nrj8vKp/EbZqHKUmWPcGT2RixsZJzW4Oy47ME
X-Received: by 2002:a05:600c:4eca:b0:4bc:1d27:691d with SMTP id 5b1f17b1804b1-4bc27b8de2emr11787725e9.18.1796942010642;
        Thu, 10 Dec 2026 14:33:30 -0800 (PST)
Received: from figssurface ([2a01:14:8023:4f00:4df:f921:6504:a63a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm912495e9.7.2026.12.10.14.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:33:30 -0800 (PST)
From: Afonso Figuinha <afonso.figuinha@gmail.com>
To: Tin Posavec <tin.posavec04@gmail.com>
Cc: GuyliandeJong <guyliandejong@proton.me>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Bingbu Cao <bingbu.cao@amd.com>,
	Dan Scally <dan.scally@ideasonboard.com>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] media: i2c: ov9734: Add power on/off sequencing support
Date: Thu, 10 Dec 2026 22:33:28 +0000
Message-ID: <20261210223328.181071-1-afonso.figuinha@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130095020.3717-1-guyliandejong@proton.me>
References: <20261109-ov9734-ipu6-v2-0-0481b512c4c0@gmail.com> <20261109-ov9734-ipu6-v2-2-0481b512c4c0@gmail.com> <20261130095020.3717-1-guyliandejong@proton.me>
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

Hi Tin, Guylian,

I see the same on the Surface Laptop 1 (OV9734 behind the IPU3 CIO2, an
INT3472 discrete device provides the clock enable and the reset GPIO, no
regulators). I applied patches 1 and 2 of v2 to the ov9734 driver of
v6.19 and built it for 6.19.8-surface-3. For testing only, I added a
module parameter for the delay after releasing reset, and reloaded the
module repeatedly, about 1.6 s apart. The counts include the reloads
done for the streaming tests below:

  delay after reset    chip ID read
  427 us (v2)          3/9
  600 us               0/3
  800 us               1/3
  1 ms                 5/6
  1.5, 2, 5 ms         3/3 each

Failures are the same -121 as on the Laptop 2:

  ov9734 i2c-OVTI9734:00: failed to find sensor: -121

As v2 already keeps the clock running for 2 ms before releasing reset,
the extra time is needed after the release itself. I did not vary the
order or spacing of the loads. At 427 and 800 us the first load of each
group passed and the following ones failed, so the time the sensor
spends powered off may play a part.

In one run where the v2 probe succeeded, the first stream failed: the
first register write after runtime resume returned -121, and the stream
timed out with no frames:

  ov9734 i2c-OVTI9734:00: write reg 0x3030 return err = -121
  ov9734 i2c-OVTI9734:00: failed to set plls
  ov9734 i2c-OVTI9734:00: failed to stop stream

So the delay matters on every power-on, not only in probe.

With 1 ms, libcamera (IPU3 pipeline) streamed 1280x704, 150 frames in
5.2-5.3 s including pipeline start, in both runs where the probe passed.
The sensor was runtime active while streaming and suspended afterwards.
One of the six 1 ms loads still failed, so 1 ms looks too close to the
limit here.

The out-of-tree driver I have been using on this laptop waits 6 ms after
releasing reset. It has probed on all 14 boots since early November, as
Guylian's 5 ms version has on the Laptop 2. Something in the 5 ms range
would leave a margin on both machines.

One more thing for v3: the ipu-bridge entry from patch 3 is already in
media-committers next, as commit c410e8f9 ("media: ipu-bridge: Add
OV9734 to the supported sensors list"), so patch 3 can be dropped.

I'm happy to test v3 on the Laptop 1.

I ran these tests with the help of an AI coding assistant (Claude Code),
which also drafted this report. I checked the results and the text.

Thanks,
Afonso
