Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693342;
	b=kLkw+btZKglQQcqHRMRr2j8AdJDsW+vTQd9esUYUdcV0O4KcK70SUdfI7632igvLyAU1
	 iiB7XuaQmWHtDQ1hWMDQtdYnKfFHOQyYQC+MNejkuMeaCCjkuHBYHjwi+IHNgH6V+4nRq
	 +5YR7b+QIrOW9x7g6us2x32CK2gJ1xQ5+82X50KzczY9IfTX/KiskYsi8mfjYDkPxwBDQ
	 STYK/88dZszSgpJhOKq/JI7ugZfPksYYoS0jxc6HOyxRF/rNQeESK8NuuMtHzwIvgk22V
	 O+Xg3qvM0Vd8ZlOe4dMUz8yZrxCx9fkhlkxBbbztaKL2P/LAq2KFrCadLVkTxdSd9ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W2i9EfMW1cOETmracEb+YxjLzPz4vczk0u9m3GyKrrk=;
	b=jwNUJYQoNDRbjuDG7x45q5Ej0fOKmjVDFCtgMLyeNDKD7GMoy2Z2AGZbkWYgF27HAFwX
	 Zxh4V7+ziv/qNzD/SK/SN6Ow/eMYCPdUtuqRRIUmyXEYCJ4iy/57mgKn348zCrpXOXT9W
	 d5rjdqeCAwogLztoTrJa9hJTihT7C/3ukHNvqTw3rmhG+WXLA2Aa6cVmv3AjUgKEK1+6h
	 pF1k169TofCSpvVdqTyEBBUslFuY55P0+EAfvHyCMrx7VvwWBvmPDEB31YqZ/6QTfzslO
	 c7gX4IlOD+XwCbmmzAXVQDWZQpH0vZVlSZ/ePWwuwx737LzxLl8dO9aDw7PMsHaWSnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3pz5cqI;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1872606A32F
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 15:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1872606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3pz5cqI
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ee6f64b432so364652f8f.3
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693340; x=1798298140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2i9EfMW1cOETmracEb+YxjLzPz4vczk0u9m3GyKrrk=;
        b=P3pz5cqIgUymsaVPkTGNdW45mmrs1WX37+/Ly3cSVarpkIEmVeJll4vxn2JgZTIPIs
         2MSwBYhEZKL5t20dUSyx6GWW6hoTt/jrbkOvZlFIEjvYY4xP+92SWZYGtN4cgMntMphS
         gx2gmkh6hBD1XhhLO0AB4q/uAxATLWYyrBu5nIRo9QPf4FbsCUm3A4vRC40/1WaqpJ+E
         dQD4qKDjmX2Pvz1D7BWPi8EaWDbxk9EvmgNVGz6ojtuxOXrqHhBoRNB7cW5oza1yTZ2b
         TfHR7duh0U1AsABTct3YyN1Q5PmpSiwQNUO+JDeLvBGt10dfC/3vRIDm5/3BOqSPOt3Z
         ry0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693340; x=1798298140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2i9EfMW1cOETmracEb+YxjLzPz4vczk0u9m3GyKrrk=;
        b=WiDM/lCHr5IxWgPUxjPQoEnPucjknI2ZydnwvVHHZh76FxLDHu8wlN3GfSBDGadzRK
         6Nkjb399oE6G1CoeR/ovln11e70k1WL+jaoEuxuFgSS/kqEfrgeO7lRciqCepNG/GVqH
         +X7UlJHNsxQW+KI3Hxa3V8WQOOLI5d+OEImS3h20viL/cZOPRJDk5aGDXsHU71z/h7pt
         DRfvSUcYyByHBeKE1W84mzk0Wzuud+CGd6yRIpUdvXMUfZPfov6Wj6FhbH7ftKWNVgdz
         +7+yme4bt6eMgzh8f8ElkIOdrfv37AqU2chLpa1tmnXpVsNX0gADsbB29Qd67T55yhcQ
         Pbmg==
X-Forwarded-Encrypted: i=1; AL+hErHj4xG9etf1UU/umHRixTlLPRwV5XV6sPY+uv5zjyqkro7ZXIwpCKGYLUvNhV5zwb0o5mOI43kEKVWC9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ3nY1NfjngGH+PqRoKv9Ze51L3a6QGU9as6xW/IHzd0XQR0nC
	4zw3Jc5vuBeVxU+t8TwJhcH7SnGtZT94U2pT65M7PDkZNy/yp88fszBq
X-Gm-Gg: AZFdTZfYIvurS+KCvzuJmXKWZ9jdHZa/71tLBWZ432HQxJH+kxOMwl0kOFBOrnt913e
	WBKTZt2CBJ7/J0vRbpkZdH/6HKssdRCXlWJ9Pbiw3EOlpxm6Ah4yVk048xVF/oZZjHXBQwagIyW
	wxwLFRpTSObtLYi0znWMd6SXqfObYku7Rq/jIOA7Krj978Ig10Ahd69NUWNo7D8zXJK3do9XW9G
	PhYsPRY4F3a0yWo4MBE7QE4u5WbpP0M14q+DtMWpMgwlQv5hbP0DDTeh1QSwiWAql+7+GY7wR8v
	xqaYr0P7aVgbVnfrKkvPdkn7hzVUloYn51zWbAqx9IwKdpCCiSYZUoot/jNnOMtgbOE00o2EOgQ
	qoWBjG5/mkB0eQgUy0n3n4fw9+r20e2l17UVKD3piVuPC5433hFsGpP5JlY2zZugzA/i+vtie+g
	YnP/5QDmj8adzJiIRF1czBjuA1IaSZCgpL4awy1E+hhxT/Y9owkBMcYxjfSqwrs0d4PNvQ0BB4o
	qu6e40Z0KPfvV71DGgwakSrXSznfZMB3ndZIcv7cZVid7rvRntzZJ8n+Yobljeb2oTT2x6xpaiG
	vn6pirSCj+TGpvt9HBFP3xJ4yG3ooiWrftiSFb0C24bv0z5DYkmhfBYO5sxWvyZaSOTcTMTGabi
	xHIVnS7UYrpuopUzfKz0X8MA2JH8WadjcMGBgFRTIxpFW2imMHjcrQ9ZmB9NnB27m1Qli
X-Received: by 2002:a05:600c:e554:b0:4bd:b769:a387 with SMTP id 5b1f17b1804b1-4bdb769a4cdmr3919655e9.23.1797693339929;
        Sat, 19 Dec 2026 07:15:39 -0800 (PST)
Received: from PC-Marco.lan ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd0255sm4368987f8f.51.2026.12.19.07.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:15:39 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	=?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	Joonhoe Kim <26rote@gmail.com>,
	David Heidelberg <david@ixit.cz>,
	linux-media@vger.kernel.org
Subject: Re: [PATCH v2 0/6] media: v4l2-subdev: Add core runtime-pm support for sensors and VCM
Date: Sat, 19 Dec 2026 16:15:37 +0100
Message-ID: <20261219151537.556603-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
References: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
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

Hi Hans,

On Mon, 14 Dec 2026 at 23:40, Hans de Goede wrote:
> Note it is not necessary for the sensor driver to be converted for this
> to work, just converting the VCM driver is enough.

I tested patches 1-5 on a Surface Pro 5 (IPU3), which has an ov8865 rear
sensor with a dw9719 VCM, on top of the linux-surface 7.3.9 tree. Patch
2 needed its context adjusted there, as call_s_stream() in 7.3 has no
!s_stream check yet; the code itself is unchanged. ov8865 is not
converted.

With libcamera 0.7.2 and WirePlumber running, the VCM stays runtime
suspended at idle, is active for the whole of a 15 s rear stream
(450 frames), and is suspended again after stream stop. Both cameras
stream with cam, with no kernel errors or warnings.

Tested-by: Marco Ziliani <rylos78@gmail.com> # Surface Pro 5, ov8865 + dw9719, patches 1-5

I used an AI coding assistant to run these tests and draft this reply;
I checked the results on the device.

Regards,
Marco
