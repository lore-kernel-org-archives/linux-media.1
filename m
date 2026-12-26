Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272321;
	b=q6rCnI1aaw6IpiJ4zwIPo+Q/huHb47zp9FmQxdPMNn5UKVBDHmO7t1oDVd/m8tbOTCUG
	 B52jbHihDWg09mW7QAnfaA7mbLuKMHwnNMenBK8nwryDklRs4q7FJJpPwmB7H36l+dNBA
	 5SNNTg+rA6oYiTorWAe7VEZ9ar1uRc83NTd5eNU+606u0rGXp00dl/qgOMWMPes3imc/b
	 7o7LfNiR6zGXC/bczu5O/N5eIIXIzqZMwsTtaX1rBoql4YJrfA5CTZPQ6IkahRc4gKYaH
	 Ap04ts6mlA2aAKRmtQ52qlhQRVRuyXDgwQEW1E92utmEKoZzkLzeAko7jbLfQqtpcGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=INGzRWdTwuLRa6jpMsBeo9Z/b3T45rIUgweJPrJGBf8=;
	b=bQY2oo737+1Amloksj14dz4lj1JTVTCKyK/ywQ2QwqUMqa+4PGnrnVBegnDntHGUxgQJ
	 zMdAvmUqeFqVPTauaVeR4Mzf3O7488oZFWqx2TgIQYvyWaJP0zIykhH9cdYuQ2iV9laBv
	 xpaNeoSsXpWqFS1VQtjs6+EnjcqQNPCi0pRAW3Ya6FPsDfNNNnmlkbIGNZzFiqTd6auuH
	 j6QI4pC21YCRxVBrtaybnerKLE1E6iAWZ0KFeM4c+tdrWLYEQHfTJQIn9sJr0QwK3n+bf
	 /74uB5la87YFmC1/1mXGNe+RjH8pR3jkZ4CjTMPvxsj3LjbZA9hnQNPx1JS/BGqUHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUPcSRcQ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3529606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 08:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3529606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUPcSRcQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so28233165e9.2
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 00:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272319; x=1798877119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=INGzRWdTwuLRa6jpMsBeo9Z/b3T45rIUgweJPrJGBf8=;
        b=jUPcSRcQc3DTkO8aQVFnwjidztGS1j+cl08e7Bui3c3pBpxomLbizS+1LfyQE559DW
         Vb79rQ81UgZiK70qsOGU4Q2I+eC4icYTJWNlFVYgT2YTEFmx5FpEhbeulqaVANahb8d5
         mPLPwmfZN053e8cHZkiYra2mk40DTXYEAVrv36Pfk2pqbVI8z06TBKye1sKSNr6hjK1N
         1CX+rAC7WUqcAwyfJsiHKIrW1MwF4dRUFAE8B7F2xCkmNOpJj4f4HK8cLOE7hmgSlQW3
         v/CnftB5qb9wRs7YONhmY72WGDSfsjCXu9FvBI853J++BlNS2qh2ULcQRSTJJrm8kMCr
         ADhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272319; x=1798877119;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INGzRWdTwuLRa6jpMsBeo9Z/b3T45rIUgweJPrJGBf8=;
        b=0vHPIxcT8CZjf68RYOLupey56sLaadzyVd6226/rwDivIn0sZ5xatoC1bna1KYSg7P
         vAXnu6Img03DAkslQ0yBKSOi/NAkap6XPnxuTt1gJWqVdwhS6L1fzasNkidV/pVBQrAM
         DwEU3vORp0j7QilC8g6/izuUOpUC0kzt5jgS3q3m3ntGaZet0bhgDOjqQQc/z5Zkt+qj
         QmVxGEbSqTHz1dc6l5G4EceOKctEg88ctDU1DbwesGSAYO9MQ4oqN0Z+vz/QkRLvInns
         6DDYOhDcUor+4wUXL0fcB4l7jnJmaLfc3wjDSyvdnWdPrdkYhzIGssi207s4xk9goLJg
         U1tQ==
X-Forwarded-Encrypted: i=1; AL+hErHHP72ExjIZUk8QxUpuvuN+7qbJsDq5mtPswEgR7Evy03zAjKEtzhJdFVtJCEuq4/VxltvQbad4dskkVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0qYNYDPpKr3zeOiSuST5BkuFf+v4p2cQCKnJwkAjS54JNMZ1+
	SHTe098bScLC6Y/zq3XpP0XJSpH/zRbroWthXsZ8q8YTK0kuiqyksqE=
X-Gm-Gg: AZFdTZfDHlnPNfCdMoGullM5+VrmAL8AAjx8KNbzgyJaYWSlm6KwYC0elD4UEpJzRct
	OkPrblmearvgmKP8cpyol3jMegapmZBbNQKeoLxykdjoNyHutAd9xEgP3Gg0jP73E90mDU8Y9r+
	+yim50XF6sKtzHHD3RF/hqhciTLwc8Ukz6EQkfdUyDR+UmowA3yn+tvxdNfmMc/TeoFl231z/Ht
	V05foOVV80jtJfO7PIDeudqVDe5ikAX+wWD8ODV9/L+fQE8rxgJwnfk4zjsMg7qjMRi7WCDx3hi
	yadrkeiRxLLaSO43RVEGZDSVWCblx0w7muLPSMEktbNMLDPu6uwGhL7k4+jXuIO/s34MN6d4v5w
	GXImdqV1KsrmXAv11S6mPFR9aSA2uyn8CBSnLs0GXZOUGT8hyhkR5sVIXu586f+6C0DvnSiYV+U
	JsI6oP34DTEu0khh1m1QTmyZokbZo8vbKTrUQXccffqxS65cPElIpQDY8Pqe0cQfWZFu3MwHMVF
	XSK6pqHLyt4I8gm0TUzV3jrnUyx6iT+raNis+JSRiFJZADU3U3JUrXWELV5eXYom9OA7m4b8F35
	DIDpM4URmEhSXqVXUfe2HgxtQkfAmnJ5MZl40bkT3N38hDLLUI9t8SOeBYlTO8ZbmoWaVqcmZam
	xAy/u3Ic7OvnU8zheS1CqqAJLyWGVcw==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr218045555e9.26.1798272319020;
        Sat, 26 Dec 2026 00:05:19 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm374582695e9.10.2026.12.26.00.05.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:05:17 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: =?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>
Cc: Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@pengutronix.de,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Michael Tretter <m.tretter@pengutronix.de>,
	Guangshuo Li <lgs201920130244@gmail.com>
Subject: Re: [PATCH v2 14/17] media: rockchip: rga: move video device to the master
Date: Sat, 26 Dec 2026 09:05:07 +0100
Message-ID: <20261226080509.60007-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260916-spu-rga3multicore-v2-14-23aa2cb74e61@pengutronix.de>
References: <20260916-spu-rga3multicore-v2-0-23aa2cb74e61@pengutronix.de> <20260916-spu-rga3multicore-v2-14-23aa2cb74e61@pengutronix.de>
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

Hi Sven,

On 2026-09-16, Sven Püschel wrote:
> +	v4l2_m2m_release(rga->m2m_dev);
> +	video_unregister_device(rga->vfd);

By this point the cores are unbound and m2m_dev is freed, but a job may
still be running and files may still be open. rga_remove() in 7.4 has
the same kind of problem, and there I could reproduce it.

On a ROCK 5B+ (RK3588), unbinding the driver during a 4K stream
leaves the program in D state in v4l2_m2m_cancel_job(), because the
interrupt is freed before the job ends. The log also has

  rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'vdpu', val=0

and a few minutes later disk writes were blocked too.

I first tried the small fix, v4l2_m2m_suspend() under rga->mutex before
freeing the interrupt. The hang is gone, but it isn't enough: with
init_on_free=1 the board froze. The console log I have starts later and
only shows RCU stalls. One CPU stopped answering during the test, a
second one about two minutes after it. It doesn't say where they were
stuck.

From reading the code, when the running job ends, the context is queued
again if it has more buffers. Then m2m_dev and rga are freed, and closing
the file takes job_spinlock and does a list_del() in freed memory.

So I think the driver has to wait for the running job, and m2m_dev and
rga have to stay allocated until the last file is closed, for example by
freeing them in v4l2_device.release.

I have only read v2, not run it. I can test a new version on RK3588.

I worked on this with the help of an LLM (Claude), which also ran the
tests on my board.

Regards,
Francesco
