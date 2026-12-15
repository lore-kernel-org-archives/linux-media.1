Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354666;
	b=LVh1kbaQP2ImiW25ub0YL5SKqCD7N/DMho7X6qQfQp5rmaNB4OE8+xTyH8a1NPlbH8Y7
	 zVeGTtC2V56UFs/wURPVCr4H/NKlAwM6zJ0P4ofmhQGg3EYffnDj8ue+rB0iZdJ71wkl3
	 nnCe8RXqNFBO4fNshKS1ZPz2yWLWtsTcPwhyMq1EoNAyHMF8i67uJfbWiDUXA+neIbW2G
	 RFaZkX4fF9ZtCLcdXsVZSdBfF83waekRrd7ZgVkVFPYE9jFDKq/aX9RZBXXWu3lLxyMvd
	 PV2LgaWvZqQrD4xsmS/8QpfZYQXrTlrifkTjFclhqz5WDrJJlc90j3PWLGUcqOWpPbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BT5zQhjmJOw0PmP583Ad7viv2mQNwWXjCzPz6wloEbU=;
	b=A5NLhC+92sHAMtTvMIwvSj2+L/dBa3aGWKEr+LXNLptXGY0yizDTp0jV7dpa381qFE8e
	 Haq/fPLw6G4P+RCptDidzJ9SAHNz83EN1thoEdPBgSTX2LmdMzXwWc9RtuvNU50uHQYKm
	 nIoLq6zEhu0IPAyf/ZK+LZ2y/FPzVgwGBEU6KlTHVNrfjS/VEa5t0SWZtFMfdS/gguocW
	 9fObq6zHla3Sx/Ra6xNjuTBYR/gavjCvYCJLYtBjGfkQoV7t4FOBGOfKv5HgPBluMOIN3
	 mMLfJhmJeJjZNpWc1x0G5piUW6Ri+RABWq3s1hdBPfCv1Uq3rvDEIT26xRmeL7pzqxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5HiUXp0;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64EF606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 17:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5HiUXp0
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a456f1491so2319049eec.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 09:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354665; x=1797959465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BT5zQhjmJOw0PmP583Ad7viv2mQNwWXjCzPz6wloEbU=;
        b=O5HiUXp0fWFeGdu/wMkthghJRPKziKVc8F29O0Qa4SRty9E4fZRtcEBsklE/JNFmPB
         D8ardwO8Cc+FBA+MWRglOa6aAXvEnx47K4WTsCnT0nzI0odNWb0BTZCq0sDpF4g+3lFu
         q3a2L+R/m1j7rqkrquC7zh1qQDesyQPf3ff6kbl6I7p/8rBnqE/C3vt73D7kvLRx5KqC
         femCb0Ms2uOv+n2y1xyC9GkCYh2IO3gWH/FVHCzrxv6nCNv2+A6Wk8WskQHMpRnQszOi
         mwIZxMNlKz41WCeGnMvA9+x+6qI8k4UpTRBERrSOXTwMddGzz0vwA8nnkwnPnLBqsSUW
         WXIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354665; x=1797959465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BT5zQhjmJOw0PmP583Ad7viv2mQNwWXjCzPz6wloEbU=;
        b=OYkXLrAQ/yX5wuPAKOxjjZkWN9I06VJhEIc07mmn/m8GYNdmQNdteds0c+qG35TYJR
         JqUxKSH4vsFnpsy4slX1QZoYOQ3SUB2EWBuR4F8FlR1yQbkP+U24IiOFpopjCVJJWje9
         Eo1Stwe6R97gEuwNI2buo4Xhm49dt3RPKcyi6WPJlpcU9GQ5NccAtSqeGxivfGujfui8
         Z0AE22lQs61bAa5RXMfAjwlxQEAnmnWYsdWwbKdjW2qp8UPSCXnlvcGfkQQk2FZta9DJ
         6VqW40/tQNrGKbza618gArM/i15OFyDcbjXddg/MYp/cKEhbSlqZ/WYHFwCswZ8A6nDl
         GaTg==
X-Forwarded-Encrypted: i=1; AL+hErHezdXpFuuFXfFSI7Izr9KWd4qKMWUV8ZDnQ3O/p5HERrnHnK23W3gTjOzM5/ls1Rq8kIyGXBOpyrf2og==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWF7K+OqPjw+rGM0GXwWXIGGMm24PCD7AxBSBxeDwpFOt1O1oH
	S6d7yNlw8HufOdK4P0LqJjo51SVewB0TZIMZHMlFnNa2jrSzEoPgoXcG
X-Gm-Gg: AZFdTZc2mmK77sAkJJqC9grzPwympyoz4G6QNhENK8/fuYHd+qw9UwdKrN1i5BexC+g
	xm1xh9iKWtfGS8Vv+zgRGRZTX3Bq6mnHndk54xmYQwerrpEH9F8OugI+DkCIk8iVKqY8EFBT4aP
	cuJgEDHuxibhkXElwAiGjRO2W1dzcZcHhAk+vpXKQyjpPeD4qtHOPP5BSpbAH5fsYUJ41dFWwK2
	Oh3jclZs9I3IM/tN3hrKrh+mlAqNSQ/HN7nfJrPl+wXT8PEFFl8HjppzdsyKTaltxZrXEHAAqy4
	eBNcgNGeKdJRChXqcNHA0SYl4aGwwUBmi5TvmbpIqDvJpxIitE+s7MokB0jNqVNgew3q5P9HI0l
	gFFS2WK1skibScCHSFDBnozYt8fR+mW2WQ9RSDvTV4T1pDzPCdG857mV02jCVr2GkLHXhv7TVZ6
	6GMYT2/PgKt+0WP7AMKM7Qp7FroG7PAO91x+/IjF97AbrdRCKjHQfdxXujRia7d2va2d2Cv3Seb
	hdYSpCaEbD9h6pYUNiAI8OLvFmwK/mn8kP6raBJPg/ZJRjZAkAXh/CHhLR9kztUWSRG/qEbxdId
	Dm/ddwGLv/ZjXpfY44A3+gkm+MXgpsMj6MgDrSOE0Wdp1vWNWYP8pfMiv71phrIKX7bA48V9hUE
	=
X-Received: by 2002:a05:7300:f692:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-38a407cba4emr4331142eec.5.1797354664698;
        Tue, 15 Dec 2026 09:11:04 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:03 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 2/5] media: verisilicon: Keep the encoder coded size in sync with OUTPUT
Date: Tue, 15 Dec 2026 17:10:44 +0000
Message-ID: <20261215171051.2074901-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-2-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-2-07357d84a64b@gmail.com>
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

On Thu, Nov 26, 2026 at 05:00:54PM +0000, Arun Iyengar wrote:
> Setting the OUTPUT format leaves the coded size at the 96x32 default,
> so the JPEG header does not match the encoded frame.

Hi Arun,

Tested on an RK3588 laptop (VEPU121), v7.4-rc6 plus the laptop's own
patches, Sergei Khomenkov's stream-limit v3, then this series (3/5 and
5/5 applied by hand next to Sergei's min_size lines, as your cover says
they need git am -3; your lines unchanged).

With only the OUTPUT format set (NM12 1280x720, YUYV 640x480), G_FMT on
CAPTURE reads the same size, sizeimage 6768 as your cover says.

1/5 (a format change while CAPTURE buffers exist) I didn't provoke, so
no tag there.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
