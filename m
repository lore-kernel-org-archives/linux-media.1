Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251521;
	b=5t9pz+bqnq2GapdqtvxVxHZWMCY3fgIhFiavw0RX1SB88jKwrjCtHgJWN8nFPxPxFkM2
	 uh4qaxhi+HqB3k/P4JkZwaWklZmcvHXjGQhPpgLPBC0RGkl1bfrpViDJ72xkyQrWqLIG2
	 oxNv2sch575sXmLpiBEujv2O7IJbg4BIfFaljkID0Z++pM2esHXHJ4czRn5Zv+Es+pJnH
	 yqbOb+wl2jk9B25c5huzGUS7idlug/7f8eO+ZuiYjHbV5+xOF3+MTBzKwhNmSKzj9KYco
	 aWXsDKoX5YPpqtiLrKYmMRX5DBjBO9FzdWkwmSiV/xyrlZFBeKzNdvx5zH+om6cAOMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
	b=NJVBokjNGqvn9ViMV9S7RPqcg/uIqGtd3JZToOv1VWGVk2QEf5zC3sGPm+co1ZPcO4Yd
	 gh16Argd3ObPPUlYjMNxMQ0h0/E1SFp6Hpsz+rIyG0qEl8em2dj9cnnRwa0D5ftZbyjMG
	 gCnt7jMXGv4WAnUDZgRBoHQYb5LPbgcLFuL9zokUarm4MBUY5gTI9nr0R1mTjr0RMEbPe
	 q1nLh//JqdNx+bVtQ2dGNkvZHC9r7XYJb9c2YULNrY3iqHuL2NY1BphpXuy6Aol0bU8ja
	 0NV/QUUvVU7QDvmDQICdyGSB6m/D/xbLLLgIg1KZJFQOtite1qNdkGg/S2g+UuExArw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4gI2N4j;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DF7606A693
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8DF7606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4gI2N4j
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-170135e43c7so5548618c88.0
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251520; x=1797856320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=Z4gI2N4jg0PYCWIduzKEYbnefIp0b04AOZfZ22U51mnuD0SZI13ICi/HeXwhXxzqpK
         6jY2m+h2n8eAgZ4tt6FTgFMss5SFCNgadEXNMs8FbMis1k+YMh0fZJXh/54IitzwoeQD
         tqYKd86HbXyOhLc4P6oHrKc8crzG82TJHmik2kR3aspNZZTMIUV/2LlBVC3G/XPz+ULn
         ApLOcAuYW7bFaBIy0NnT16VrgzPGH0v0oKtbW2KDwIIy2o1ZeKDszSL88QGeQ7uh3Na3
         MPfQko1p3SLZjSJ+d6/UsndnZD1Mh+Zu/neGsvRxA9HIErzrT7vPSlKFfco3e5fHDVZ/
         3bJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251520; x=1797856320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=JBTLquurNG6SyvFNnR05aj5ITtaO3zEfJal23Paa0rpLX19ou1IUeKlVoeiNfCQ6sN
         nishQ5kfRzjXbKwgkQ8zp8sY4wPcyWg+bB91Ztqj+tJ5RMsbVxnhR4xxPGTfYvTF0gBu
         MDOuhSdoyq6y36TAJk7A9uRRjUj9ixWP2tBtVmv2TdvFd3RRz3t1uxi5OWvl87AF5hYt
         jN1Zfn2vSLxxBuwy/22Fc+Wjab5QXQOnsTjJcVDprD+LWEcmVesImdZ7IJN0FeZSykYA
         ctCb0lG+1xElkxAHKZx8eJFBTA8M8j/sdSGyJQJvg3lM+l2x04i0KsWHUXuEX7C6JAr/
         m/SQ==
X-Forwarded-Encrypted: i=1; AL+hErEJCazrVRd6TvX0P7bsGg3kZnKFp9UxM+PN1du6H8Rd8leHOcSXoLT05NvENeZFKDhp+HtlalAWG8xkAA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+w0PrCJikHcWjnXUm+++NzW0HOqkrRAG8o3hIuECZ4Dw3q8uCN
	rnq0yxP7HDjzZH3WKXyjbOf6CnoPEAL9J/JceqZJc1xKmBIe4R613gs6
X-Gm-Gg: AZFdTZfiQlV5nVuoZjGP+EMHjvmilErMDCwY/1oxs4osXkJMUwSdfu0teAVz+4AGl93
	NRaL3t/IdXfcH4HfDnHIObZegcoQFDlSUOh4mCeL1jjG7+xBCDUhlgojkxlxWnALxWoEE485gdM
	wC7F/LA7EKX70BvuJf1zUDBFBLd3dyISDUpvUxjgvgukiXQ3PPuatKWN4oS3RBJisVRP64IBqqT
	B1vgTekY0fT5DrrVBPhdvNYa3/mLxuprW7iH83D9mNzfm/XwqFskd9ZxIEOYUxKoghO86J4Nwqa
	OgeyQ0z+V3/zfzqS1GHwybGgOPyedtIUOw9DXMk2Xn6uAA8sUTWwHJspucuwUNBrAYdSJfql0yV
	xWG9Sb9nKUTVEf6fev4n+HdqIPy/lEgwDjRDil72F9xihoz9Syn1x/wnYwd5WZQTz+gF41G7Ett
	PEDpdmdRKRWsbl154d8KpUGVO2Be1LJUhw6XmyixbjjSDAylnakzk5fp7uvHMyNCWDDF5Qj8Xzb
	7GPUhv4CBm47DDlGFFyp67HtIVExdDsyQXShF0WNYY9Df/5QAnen084e9I44SFYcByLhT+Ru9Zu
	DhW/kuhZZZLklubmMaZ4F46i4LASvd+cHHVnrgKHVbLdWxdBNLgbZq5Uf/eu04iBSHgmoSi4Mxj
	E
X-Received: by 2002:a05:7022:b055:10b0:1b6:195b:e772 with SMTP id a92af1059eb24-1b6252bbab5mr5124691c88.22.1797251519923;
        Mon, 14 Dec 2026 04:31:59 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:59 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 2/7] accel/rocket: Reset the core before detaching its IOMMU
Date: Mon, 14 Dec 2026 12:31:23 +0000
Message-ID: <20261214123125.1896111-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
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

Hi Arun,

SIGKILL during MobileNetV1 inference on an RK3588 laptop, v7.4-rc6
with the whole series: 40 kills with no job timeout, no IOMMU stall and
no iommu.c:157 warning (without the series: 8 timeouts and 7 warnings
in 10 kills). Details in my reply to the cover.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, SIGKILL during inference

Thanks,
Weihong
