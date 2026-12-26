Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301818;
	b=AIgPsg3CYeqYx2N200Rmu/634z8Pb7OB7eZmDAIASM7eRkZO/9tNa6zpG2KRS683j2Ht
	 5cIF5GGPYpXczcs+hrxKeVhzqtI8O+XsvKrA6uBDG5zpRWqSGeS7tbT9QrDvGRSgZYT7s
	 ugLErRLtdMh/55gaj2aKkvnEgVJa1hAaUss/+RBJy2SBMsM8NN4JKqIr3dtWhRdy2qMym
	 Ju0YvQlumc63zGSudIsRAZjDvJI4NxEhcEoXFaV06MaplGwqRLmSmu2n09gICVNG5x00L
	 FxzBHCAzW2A6zj8eGI/P8+9o88qBCOoJLMNIf9dgt+/W+DWVjA7OXoOiwS2lvR2VZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+CsGCnduQKjwY0dPd/QIwe5QnPYYlE9pns0QTCJy6z4=;
	b=sGoZ+salS3OJOCfaG1TWX+9D8lhlYhoWcMmPQ78Hsacuh2itS+bCoV56h4DTFcSCLyEK
	 HYiEK41gWuquCLdZH97QFuQD8Pfa01EcTT5VIO+KxMO31+t+OihOsv8wr12tDBGp34YWa
	 6PBNfrZK1U4ckTn21OWNQjg6DHCHnzyV8E7MZ8U5GFp9KUt0Vwz+cQy8GeEVKxKe9P8NG
	 DlO3bQTAGxPVaxy5EFzd4giOL94FPNb4qrwX2wTrOWH1Jpli0fb4myZG7TnV5CxdfGYH2
	 BL9uhin53+bl0PVbYd8Zs3zJFO350xoYLnA6CGIjooKz/GDXN4jV2HAcdzguZtZjnCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKngGY2I;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0BE606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 16:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKngGY2I
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so29022555e9.2
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 08:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301816; x=1798906616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+CsGCnduQKjwY0dPd/QIwe5QnPYYlE9pns0QTCJy6z4=;
        b=kKngGY2ILQbDCwskhMBQxY3FbGOSgENq2IuEIdRpneisjIR1HEMIBwv3sQJ1oR5d5J
         b23wd+w2d2EX6DgFaRwx9HV3p3NOZ7QPJILy+C9RRwttGYwo0dBjsusYwfhO09U4JFZX
         SGOImg6f2IavjxwYOWNgqfBVk24B9dU2jw/df1uY5mNI3/1FPFTr6ELbQGhnzm6I22IG
         wOYZyb7WJnTwMIZy6Ktcw05JkZTW34hqIza/2tBYLDXZmIC5STvErM6vt7lBavt9NnXi
         Pa+swtt7RmHv8iUs1CGQKNDPrD4VEpME+anR4/XIf7D3ZDT01XRCBfD8m1NEeTdhImRf
         U2fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301816; x=1798906616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+CsGCnduQKjwY0dPd/QIwe5QnPYYlE9pns0QTCJy6z4=;
        b=0QdTuAIaZ2cUQ+I4XtMDTdq3XJsjfhY/oCwYEoKYSDdu76WH4/L5su1pbZqIIskfJg
         OzvR7Elu+8bOlL5h0LV6Q27zX4aTpgw+ibaZqATZZCP/wn3164g5V3gRxzDoReKMsBZt
         GHhi0DMabAYXRQXddeV6mJ9KNSxtEYeDhMsRIjC02EJKMjUbXwgY2ofRJxlNHEJcalMu
         0WT5i47UtOnVAp0ttQtEeqpmb1wYnX1a/oe2usCc3c4WnzlpaPB88LTF6Fj1RcYv5ZXv
         LVePq/ZDVUDDaGwC8dMZKw1bNKTccUMSBeBLMRPpU04tK4tB+g3ong1KEL5r+18pO0GP
         E1Jw==
X-Forwarded-Encrypted: i=1; AL+hErENPAdejDPqXsn5RN2z8ZPvU8fMLUWvwz/C0YnQ93jknMD3mYSMvKswkvLxAq8lBClmLsuF7aGxK6Qe1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7dFFuD3Xigixbkmo5BTxbXHhdMVo13/bNBPO2CpVD67CgkSXN
	N1zq2jlhZ9yQW6ouacxnVnj51vC7KVC7VYMo4zqwtd21iq0QGalwjReM
X-Gm-Gg: AZFdTZfCAGrgNRN6kmvqPOecRecmXMbxQ1efqI6CfQduvdR5iDrNXW11BPd/aNNl11f
	b+oiTRH+snK+hOl9d+LoYole92G3owaXs6SSkYCI0LVM3lQmyn4B1uycQHtVeyqRDJGof3Efgg0
	VWo6iTk9JSsDxNGf63fuhmGISaXLxErKiUhlaYu0964rYTia10rUKjFNBgqqpXIGgMw+E2FDP6o
	ZgCNcj4bLApZvfs5PJ1ryvdGMHVxGZT2yeRqsQecGhondtgHkG4ydBWWVgWP4/s0yV0ycxXwPhV
	/tfw1rA/xnpIBJrqwZ8tYerfevYzboZKmUvioeda2hh/EtH1LlB0kA4u7cuRRTXCWXA8c04XMPT
	+TSFtHVu9huuy08XYH8/QhYTf7ux/YV0CO35L5szXhbkZhb03ywVudUKQ+/zxwX3doEfrf5OFPw
	azxptFmjixJQfsw5DVFd8XAn35vEaSHwVGCxLDd3P71NiJtQ7mRlvRN8Pd7+qyhavXRpBWvqSS7
	+c5aSysElTHCJJSnPfq6oEeAz9ZKOb5/gssgcFQgj9nmSaOJojSTzuZ8/GcEX2OMhzSkYH56FeG
	ecX5fjQoy8e4iXjfS01Jo/jsYiSvu0pGb1Jo3/g8qiRJ2NPM7WpV7yS9HNa5TmbJ3JP8+gKbciJ
	h6GIQ9/dMFmKhfGRnsXh7wvSqRUUPBWHAqFp9lkJC331wGtZWXFK3vTKQ6r1/ja+JMWitBApH/v
	tXF8JuFpSbu6MIlw==
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id 5b1f17b1804b1-4bdcf85bd9cmr258423375e9.2.1798301816118;
        Sat, 26 Dec 2026 08:16:56 -0800 (PST)
Received: from PC-Marco.lan ([151.59.141.23])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm498990565e9.8.2026.12.26.08.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:16:55 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: Leonid Shutov <leonid.shutov.main@gmail.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Chris Simpson <chris@nilk.net>,
	Tony Garcia <tony@loafecho.com>,
	Simon Kruse <simon0x+git@proton.me>,
	"D. Manresa" <dmanresa@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/5] media: i2c: ov5693: Fix mode changes, flips and autosuspend
Date: Sat, 26 Dec 2026 17:16:53 +0100
Message-ID: <20261226161653.1428017-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222121426.47554-1-leonid.shutov.main@gmail.com>
References: <20261222121426.47554-1-leonid.shutov.main@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Leonid,

On Tue, 22 Dec 2026 at 13:14, Leonid Shutov wrote:
> One thing outside this series: at 1296x972 with both flips enabled I get
> no frames with the series (without flips it streams).
[...]
> I did not check this case without the series

Thanks a lot for the thorough testing, and for the Tested-by.

From reading the code, I'd expect the same result without the series: in
the binned modes the window isn't shifted, and the registers end up with
the same values either way (0x3820 = 0x43 and 0x3821 = 0x1f with both
flips). I haven't measured it, though. Could you run that one case
without the series, when you have time? If it does stream there, it's a
regression and I'll look into it before the next version.

I used an AI coding assistant to go through the code and draft this
reply.

Regards,
Marco
