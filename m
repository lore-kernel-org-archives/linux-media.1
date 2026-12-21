Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870293;
	b=TLnS4scLue5NuYZ2Jqucz2iL8qk/UOH4G+UCxClioKslpN/Y78hwItcL1rizFyAdC8G3
	 0/UZplisX36EVGIqavMuAPGKkuB4L6Pb2b75xih18HkTQOjZghhPfY0bRtALw2fH6Lk5c
	 3KbTJGHaZKmkmgV9IJDWrbKKnlIzClycaf/90gTpOaYJI/B6HWATKwnf1oYwvI/f7Y5gc
	 iDHH2dVdjQFv2Vz5i12C1Xza+kC1IYIhSxt4ncQniDiJ/p75sJglkMSux9iWLyUhGzsZD
	 LHkhDJvizN/WE8JGWO3rWQfMtxC7ZmoeHRNUSqNvCqt0gbj8PxT6GrCrPnx2qMnxFhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
	b=1xB/gS4pFjs5LzIdB0K4QDyHc/DlhVqcY9n8d1UIasyDcVS9C9NEMOL1rIqYODS7jqqu
	 srfShXFLdqmlwWfip9YTtBeR+GrGtKAqcAPEo53zb/8rBT71C/O/4xt88tLsikQ9Z4f0/
	 OQY1qxwZ0p6ZXKoeJBLLi5D0RBfYMSUTe5J6HCO9K+PCM87/bExdZz83GvaVPbkTf6yVt
	 kMc9JHVzV2mQVkQdR18fChyL5890G7WeNgHAGNYx5VAVndHZPo7MlsFfJkMchjcxWME7O
	 +wZSe+85eZWBhYh8cidezuuy9ZCLvbyEbJqYUcRAcafv4LepH44AFV//0z9rtaiTCvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9WasCtT;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B00606A680
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 16:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B00606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9WasCtT
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c71ef500aso338144585a.2
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 08:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870292; x=1798475092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=i9WasCtT7GpmRXi+BaGlsptrBHSq+UpWzfCMipufY41h+GSW9ZNM7naoPHeMcBZ5n1
         9s0ibCAK5aseanKEdUwi70cbl/T/o5J+tIKvHbfVENXYe+6Q94xoIe0ZQI2C3R9OOsMI
         R03hW3QLSGMC7ihfIOFpeL5l116R1uu/UXB566ZlPdcr0qCe9dbQyDLCLznnJpvMi+4a
         MYCDbsWGqJfObqIPqN9Ao6qa15HSwqnSMP+IL8gRPwQj/O5fOb4YPY4lJPWP91osM5WC
         Ppl55P32YZHAlAgHVWAMHu+6hlhu6ufYFAvPLrVNa2uBW0iXe7YhVShrMEQWZqebJt8r
         Jdtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870292; x=1798475092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=JR4MburLwrTfmGru0NyrVAVC4aRjP2DhWpQI1LC3FzoxrQW0rW+DcECBrzo/kuJKqb
         sC8jIlwpTZs39rBUSVxnqQriHbgKQ4yDlsOwCDOyTl3JBT8pBJKqRiEle2yuQi7QTSnu
         m2IANzwJmmzEQTg+JHRYQYVD8gCrxIZ0oVYRHoHUdMsSYujZVa05lgryFGNYwIHfjBDU
         TfSY+bZy9XMlyZ++0ux3Cy/yrUwIc5QHFP2zrbKHr0hr6RwMVzuErBk2DZxPMbL8SkjB
         lwhzSmFDStIeGtQFB96OnG+tPIi6LjAk5/8z8JyxXteNpzbO5yEIcZAN1PKCgpbTm5w0
         1egw==
X-Gm-Message-State: AB4q+uGqKylIT9V2dJfRXeHaG2C0CcdLJVlgKP+6PHRc+WC57YkFUe7A
	2G66wNqhCcVgGkroqrB65gnwzEj0mbquwZm36FFikK7EAdYYYQjSJuJeYuuJAA==
X-Gm-Gg: AZFdTZepC0hflSK4WCMFMbYvtDwojou+N1xdvSBqX0G+Vbxf1bQMROJRxPxnVY5T/1t
	XZGBiZ98cqsshE6m2hhdU1IsXwTvWmLOzuXfkK/0PVs/J9U0e3xoI+oSUG1PfKCLECZD2XwOX1E
	PIr8cyTSH9giNfTQ1vuLD3BjrDYYE0TRonEb9NAAtpjg/jY+q7aZpW0jlgRcM2yO34q7lAvmfOL
	RCMuFzs4aMxGL/ZmHEgIUfnCKZPQciQhUYOmuJcyQzVhjDmmDLh6Lh73AlfAuTVcD2a4QrH2jif
	vUqQ8SEDzJ8X2UPWEE6Oy0I1Ku2+CaOG1XyHBV0HgQJOcS6pGN38DquWy126qYgpOgDiOACt7PU
	zTvFkB0CFixNia4KcYNEQY7bYKvTUUzieREziDpvRnH11ON+QsTbQE+sZZpaMYFMth6/wFRC68i
	tDFmonvPf2i2J266IaOWY13PwKqvf5cuGcliIt2Cyyr8qMU+eAsDghmXs3SVvgc0SlYC0A8umVo
	pbIFoKLDvSzOzE/DNABE0wKUfAdJcmlshDwStlQJQfwli/hfVU5mv1W2t1mXR7nWDqx8UEcIEVx
	mpi4agFRIrm/+w9NhwouzpMWBGO4UBLTbW1s0+TbTsfEHtoC7MmUDZ1jU7TH1zpc2MMRJQ/w7OU
	XCLdhWpkI24YR3BZvVGs8YJlow108Yw==
X-Received: by 2002:a05:620a:4004:b0:954:2a97:922d with SMTP id af79cd13be357-9542a9798admr649953585a.3.1797870291563;
        Mon, 21 Dec 2026 08:24:51 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01ce79csm590924785a.42.2026.12.21.08.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:24:51 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Eddie James <eajames@linux.ibm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-media@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org
Subject: Re: [PATCH] media: aspeed: Serialize resolution work with the v4l2 paths
Date: Mon, 21 Dec 2026 16:24:44 +0000
Message-ID: <20261221162445.12083-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012052.21507-1-gyf161023@gmail.com>
References: <20261221012052.21507-1-gyf161023@gmail.com>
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

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.
