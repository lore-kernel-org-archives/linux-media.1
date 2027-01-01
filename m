Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815831;
	b=lR0N3LxbA9j0hBNP1xjmGiV+vxz6+19wyQKN35t4QKqF1T22iwZFRc4dpTi6n5sjMZss
	 cnUzAoZ0zVEerE/jmlz2N02pcajXhQR2u2GxLTa/t8lYCGtp8avffFENXZRIs43DLpZaa
	 TKx/lHv2s17YqkRmIlhfKHmIF8zzVk9RZghEdEMtqi1dsBDA/DB/y9ZtUoBJrYSl5VnqY
	 0o/Q8ovY5nzGqrWOzX5fBaiilR2c3UL6WwAloZg8AwklYWOmmCxH/HfhL+SoW+EUM0cmj
	 xn0kct+iiqijyzgtyBAHToRMpMg6TBOF/lyNSOGY/5fWMVP3oWaxOqXSDwQzk/ifRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
	b=RCvSaw7L2geKDCmR1EqhI27hpBKJzsyT4XQ9YV+KVsxqBMSkeLKOSJ6uAi5bc7EKZnPc
	 tHtFrENWl++iVzxeQIHH+VrQDKYovstBbfB1O6Hs6tjzik1zU1lOMA7j5qo4V1DQbF6Lq
	 /k3/vmIgoeDSBl084tMqFLq1Pycgh3xn+KOZ016q+r6FM7KgSdBLHA3tMDRTw+NHxGOK8
	 +7CTUXisqu2m/P9lKMMgbhVYj5s7591Si9wcBQpmToYiWKkJhNqMZyhck18kcewYb+C9e
	 sQSfwhaD8gP3y8prHVVDMqJrDrGgg/Vi22HHxv3IIT7sKT+sHJA2ZzkfjBlMo4stSng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMGp2E3S;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65741606A683
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 15:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65741606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMGp2E3S
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so61220515e9.2
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 07:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798815830; x=1799420630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
        b=VMGp2E3SSopklooRjlXIyIVx10hFx3uH9SlTyRfyki9VZs1fgF/xhD0nkshIIxCT6L
         xvGPpcQIyMdLZxn2+3ibZXPbfYz+JBz8FHosVBj2/UIS270tanFtOXtNFPWbb3cOqeJc
         jFIh+0VZi6cUzt+d+W+oIcnBbfQfJIESMXgHWsDhFGeB0P83nqEcFFW8Z7+pjolPO7Kh
         QTJngX0aeZrsl9DsRK9QIzF3A+MRBnV5lq0rGQHtseLV2xaE/xCkcC+6JvIgfy41cd0J
         1IECC8Ehq+oHnRv5dch7SZ0vtoUq0vW61JAhOaG6CvvhKkwufy42vBrrbdyJL+yQeHOk
         N+GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798815830; x=1799420630;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
        b=Sv1SbrfG28NU1Xg4Nz7/YL0apS9fSOhpCAeigLGPR+6lszHVoITl9d7rs0bR5/im84
         QmatcJGy49b3Iqt2cwMbD9r1hdv30zo/96dA2YB/S3JQDB854u0U4Rbwb0K5XWavj0ne
         Qzm6gvfu1jP+0bxEQyuBChmxjGIeW79p4txggedQ9Gjc9JldPkgkBLnNM1gwcVbFzd7D
         yM9AqwqxqB4aVkzpsW1t0STRPK9spLqPx/3cDLk7G4vZ51n6S4WPpZBLLfCb/+7tva6v
         7S04JvB/HE7H4Nr+VeXYYdcWvjSDdeZTWxFfgrcU+4H1I2oSBxZQpTJpuDDBWbEqbyeC
         nRpg==
X-Gm-Message-State: AB4q+uFSNugHPaejeQFY+PNPUUyHurEbC2o7OQb6HZw6Mhx/vGCEq9aR
	Ts/A4uXLtRHARCGv7c3uQ95KDeJfROiYvvPBoqM0ZM0BRElnILK7I9i5
X-Gm-Gg: AZFdTZdW93x54pDvj95z8AEORV2Hnk6hFidQjo6A6Uu7NvFUKRd8opEgn1DN3/7P7G4
	0IPj6xTae57JGmKvRyHy+/3zERwRCKBi2vRF+DY1wkifEhuNQTtJtHj22mW1DVZVDxRjFIecIl5
	tPd3p1oREVqU9sOu7oPxmWz2e6ZcgIgxDpMVFpNd5o3fP/HgbQQc6LvGpU6Ziyg20PO/zwy+sd3
	1P9FmweLh0ysWRYy63L3wmLPIjV+xx9pOuAFuuWd0gnhzynmsZ8Q3kJV/3jf7EmoxhKB+0YDjsn
	Ewe86EpB58pHS/a6BeSnpa/BOUMO4jFF2Cp2x5qek/+FID8qzpxNHNDdwn8R0WLJGwORVglvYMX
	CoRxohWGi5Q40fxzTwRTCx+Mi1Eye8hycNC1W4fuTwqW5bIvVJfDHpgfr96QmEl9Vp+ZSIlh+rn
	pXU33bn2ZYpeQWjc0nmPVIi4IUSPeOJzu7Fk/t6tV6FsMUo9qzI/vviGCw6NC50IcSqU9JJInrS
	fw8IUOUKdlXksiZosPoM5rxb+GzF0KNg3BcFfPQ5l4rT3i4czwe5i1kKrLvsn2k3BAXUfV8gSaE
	+eH+nHWX9PtpOCCvTJz9qQdEAigB0B9So0C0UeT+Ztrbje6YQ7XnBK7whDSyZuXtK5v5yXffWke
	UmqwxyhJ/Mf52qUw4tyo=
X-Received: by 2002:a05:600d:82f1:b0:4bf:3937:a9e with SMTP id 5b1f17b1804b1-4bf39370c50mr222197365e9.3.1798815829555;
        Fri, 01 Jan 2027 07:03:49 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm671264415e9.0.2027.01.01.07.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:03:49 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-media@vger.kernel.org,
	neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: Re: [PATCH v2] media: meson: vdec: ignore the IRQ while a session is torn down
Date: Fri,  1 Jan 2027 16:03:11 +0100
Message-ID: <20270101150311.1746-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <sashiko-outbox-294737@kernel.org>
References: <sashiko-outbox-294737@kernel.org>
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

Hi,

I looked at the three points of the automatic review. I do not think any
of them needs a v3, but I will send one if a maintainer prefers.

> [Medium] synchronize_irq() called before stopping hardware IRQ

Possible in theory. To reach the next session, the IRQ would have to stay
undelivered during the whole teardown, and then while the next session loads
its firmware and starts. A second synchronize_irq() after vdec_ops->stop()
is one line, but it waits for a handler that runs or an IRQ that is active
at the chip, not for one that is only pending. It would narrow the window,
not close it. I can add it in a v3.

> [Medium] vdec_poweron() enables IRQ before setting irq_sess

The patch does not open this window. Before it, cur_sess was still NULL
there too, and vdec_isr() would have dereferenced it. The decoder also has
no bitstream at that time: esparser_queue_all_src() needs sess->lock, which
is held during start_streaming.

On 6.12.122 with my local patches, a build that logs any IRQ that comes
without a session showed none, for H.264, HEVC and VP9. MPEG-2 was not
tested.

I would rather not set irq_sess before vdec_poweron(): the handlers could
then run before codec_ops->start() has set sess->priv.

> [Low] missing release-acquire ordering on core->irq_sess

Right in theory, I have not seen any effect. smp_store_release() in
vdec_start_streaming() would be enough, as the handlers only read through
the pointer. I can add it in a v3.

This text was written with an AI assistant (Claude Code).

Stéphane
