Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206579;
	b=X5X1Z2YNH9DJaLmnU8PzpX4w6F8QFka1fjZXlVPd5YOamXszHDITLK/lmBcvrtOPbhfs
	 VsdYQSnUhGDha1uMVXl9vO1kRU1jbPD1aiNddl7SsrTk3k2iHeIVq+59bDPxjxYTK/ixn
	 oVOJHINMfMvd7G2rga/FKppliK6gwPWWY5meCcuJQiOYCwhDUhx+8bKoGeopKTCr24OUY
	 Fr4fZqsjXgVPxawZphnnYMJptJ7569PWGmbduNKiE7DPjH328AtyBXfBHjhm2jD2NQx9i
	 3bOM4pS1tsb/bL+cbSV8TAGJ/WAHjs5I76NqoPYoPkwNnrxUFjgGm0ZoGqScqxprWeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206579;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:
	 Content-Language:To:Subject:Content-Type:Content-Transfer-Encoding;
	bh=MhE0OvLxVtX1ezDfCMaDO2pSorC8rcwLaFyVgml7jgY=;
	b=GJWqZdFH9Mep3m/GhyC/QmfRJYRBlb8Uu7KcV2wZ4XxAn/O2oWc7LDQbmDXQuC++BqiM
	 DtbLvPmVg6rfRYqZL3PiDwFWwc4OGL6GjIUuZ9upw0rzPKnL+6TFqhy6gqNURP8fvC3dc
	 x2ZzJLhictBKaxYVnWlOVt7zd3CgQI+yJWGw4hL3l9riDzFanEg0lylEfzzdLnkD7CtJb
	 mGluwQXN4uIZzDsKOlEuKcNekkmwnfuTZtHRPHFcYzm+XsYVVk4vRTmW32qPiLQgve+KD
	 hFWC+w13cQGWDbhnWZBFuq5NwJCbH2LIppljkUJW7U9RRwAOhumAJhkjAlM6YXzTMKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpHG8ieD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9C0606A325
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpHG8ieD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0B161F00897
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206579;
	bh=MhE0OvLxVtX1ezDfCMaDO2pSorC8rcwLaFyVgml7jgY=;
	h=Date:From:To:Subject;
	b=KpHG8ieDbIXENMJczit9c+a5a/m2tK0JeUqHJRo2FFJNy46iVtlHY2Q/C0KGBWvOx
	 iHr0ncD+FFz3mEHfUiBV8wuw/tdqHh+2yJbtOUrjbB0opjQ9e78Di80RIIgsQXReaq
	 ED5wmxyFfyguWJoOALYtDzs6rYSWHclAWLff+XvAjdoHHBmFq4aJ10tU+3wBO72NrM
	 1LzmKD2IYakpI+yBnG2l5VST6yuTWb2f9FCrdBrJYoqKygAoJY4gT9EZxT3m1YdtBo
	 OdxAfKW6ZolH5013fV8CxtEqCWJvdo9qqGdXn4pzmFjBHMHK1lweZ9XMbVs3I/opTA
	 sKrSpD0CHemFg==
Message-ID: <085beeed-06fe-499e-abb2-bb33b2b62c9a@kernel.org>
Date: Wed, 2 Dec 2026 11:16:16 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
To: Linux Media Mailing List <linux-media@vger.kernel.org>
Subject: [ANN] pio-la: logic analyzer for the Raspberry Pi 5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi all,

This is an announcement of the pio-la logic analyzer utility I (and Claud) wrote
for the PIO (Programmable I/O) hardware of the Raspberry Pi 5:

https://git.linuxtv.org/hverkuil/pio-la.git/

It requires Raspberry Pi kernel 6.18.56 or up.

The PIO hardware originally appeared on the Raspberry Pi Pico, but since that
uses a USB 1.1 connector to your PC the limited bandwidth made it unsuitable
for use as a logic analyzer.

I worked on adding cyclic DMA support for the PIO and fixed a few issues, so it
is now possible to sample up to 6 GPIO pins at 200 MHz.

This allows you to easily sniff I2C and SPI busses, and really any type of
protocol up to 40-50 MHz (with 4-5 times oversampling).

Currently it supports I2C, SPI, S/PDIF, CEC, and of course regular gpio.

My main goal was to sniff the HDMI DDC lines for debugging HDMI issues, and it
has already been very useful for that.

It works fine on even the cheapest 1GB RPi 5, so for a modest amount of money
(even in these days of sky-high memory prices) you have yourself a quite powerful
logic analyzer.

The pio-la utility is geared towards HDMI (my main use-case). It is beta quality,
but quite usable.

I know that work was ongoing to add PIO support to sigrok (https://sigrok.org/wiki/Main_Page)
as well, but I don't think it has been merged yet.

Regards,

	Hans
