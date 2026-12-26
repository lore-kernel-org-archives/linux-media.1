Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301815;
	b=NAvYm3LxcSS6IbX9T2VUQky6PCCKYbDkKfRDPd5fU+85WBlEVFtH4UR/ibWwXenxlHbz
	 n28kOxfC8+NgdfAZRVwDAiD/rQUZtA+U1Lj3jCb73WCpMiDaEtpv3UxX/zaoZO7zy3JKt
	 78OdGVaj913sYNMJVqv/dZMc0m2WAl9TV/lTkw17tfGoC3xAhO028G2FDWKWvUqJONI8+
	 /M3DKGf07bw3AaVe7HvD4DklLO4Gjbiscm9Siqn8uWHcq2HO7o48J+EzQ0lqH+MKCKGjr
	 ruQdcDM8/LL0p1jWVeP4W6w2Pj9cpVdr+k4aMPmdEGuQWAZl+sXVo//j4MLKR0K/Dkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FAFxiJn1EcjUYbD1vyZ4ZeX+WOIrH+zHCbUJ6li6bN8=;
	b=roBC3uervt8EE0pIiWnl9iSa9TGV2Xh9Flc7WKk303V7g09b7uLFNv6U1M7g6+XcMTf4
	 gAGyggjlxDzL11RGd55KEsa4Gak9AcNlN0sbaNx28PyeEdsLJjXDq6cbAn/zO5Fd1ZFxy
	 lAdWWL/0v6liASSe29xduLLFmHpQ44GK5eF0VXm1SKFNiT3BWNrbN1wb8EiPnKGR8RHyE
	 XDKK0ZN4BkKHaK3E/TAkcFxnOb4pHe5ihhLXarCbV+qopJRIHZn37Xis9mK1UL2w6DQy6
	 PLDJ4RE77iq9mfLFhwpgtw2akklskPNwUUxUVPgNU2GEqIIxXZQ0fmrIrBkthi7X0GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5HTf3Rc;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D947606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 16:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D947606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5HTf3Rc
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso29648245e9.3
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 08:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301814; x=1798906614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAFxiJn1EcjUYbD1vyZ4ZeX+WOIrH+zHCbUJ6li6bN8=;
        b=K5HTf3Rcs0G0UBaJ4qTygPNCNhYeGjm2YiB9ttR/EMUlvjObPOxTfCTQPPAxfFzYOL
         4XRbbpdH9RUjnU/kinKsqe9jSxCvSGhpzO41Pm2CYhEwSF+1bc3XPPgHaVT2fZzHZSHZ
         b83NJkXA1B2dwdV93ofYEqeA9va7MQD0kLjwtF+gSZ+F8XMI46ia0ZP920e7EzAf45Cc
         oVHy1XKB+po2Uhp6voHM0etHVIl/vtr9am2Vf4fWeQ3k9CPoC/U4LtCYDUqY5KOrjDVJ
         Z34gI+tpPcA/T0YMjMLvySHbF/c4MCLnKmIylre0JGkw5U8v99VUsI60eri/PpwoGfWI
         cbHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301814; x=1798906614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FAFxiJn1EcjUYbD1vyZ4ZeX+WOIrH+zHCbUJ6li6bN8=;
        b=HmBSSiXx90tQz3C4pxLMi4TvW12k7CyuPw6lkkNoFo4YF5Fc29gNX4Z02eA6FAa/pU
         QESTtYu9C/20q1rtf/B8K3Aqn1iiFOB3DeZM/Xl3LmE4R4W3lVD7L24MWO0NHjtTi5Na
         sLPgWveUfFYLyN43eFyYK66rPsJ/C1TYAgyIuCWTIcEQs7loBje/apJ+/qe5h3FkTMuz
         LKEScm65wwHNNsOrHxgj+sMU6V7oulInszuA7wh4ZPlKGFFXffbg/TrBIUaLCjjskZVy
         0dYnXyIBnH4S+qPGjTN5fVLa2hcASiy7mGCxSfC+379BKihTbLUqg6h4kF1D5mWSoM4V
         WnwA==
X-Forwarded-Encrypted: i=1; AL+hErFLykauDGd3cYN5h3W3PMDwgJ9lyqjj+Gtl3HBdHq7x+AGi/8Wf9wmCZ24sXqQj1rt3UN9DY2t6kA9DKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZHG6IMN0uzs7cE9LCwrJXmJ3S0tjRN5pcoGWhm+W7Fav49cEr
	q8GAxTgTrAyr2iX2XVATC7FvJlDpFra+PM9e6n3B38zboUAv8yg11/aeGJ9Slx6a
X-Gm-Gg: AZFdTZdBXR8DtK0qCwCjN2zU2vunUNfwpOyyX39l2bpTrZCCumJMdvIyWCQcByWiVkt
	WoYccnqnQXXL3VGddbSVnUa14jPXiOcvLtiyxxxkx4rwCBSeJM8//H3dmFjk/TzZs9B/UFvZPRC
	BYlEPAkB248zQpJr1BhB6FuQhtWBCns9IwiSpKjHmIQsJyJhTtxZqxN4qtfjwiFz6hVRKcZr1ga
	lT2Ea/9Y0LZDgeIrtjErQB2IzCnXz/7d11gexmByohUTCZJMzc5I+rGVg8Qft9kk62shYCHsTRq
	NjmSvWy4qxMO8FCCzehTTgaW/r3vVqiFzsda/XoHyI4DpFGPNNn7xpee+couyCFlabGOOK/t5Nr
	n0XH46Tz1C2SnURbmbEX+Aq5QR772V4KjLNZTF+fMLeXPvchS+Xzc45G/Q7ICaO3ljCN44OTnGY
	4po4/GfddcLhHVc6LvrNPVOvAm8FI4ZYfLg5VVGyTmRUqdmn5GfPwc4SkXs+PF5RvJ5lyC3OVI/
	+m5ZDMwIbrGhBlw38gS8g2WdMuy2pCGXAV6psXTOTCij+3RNh6rDnqsbg0HzMiA0GuJ/MVRss/6
	ns2nT78zf5V1uJV9BcmVv3q+bwSeluTkbNzYRkNoK1J18wp34AFA3MolhFJwKvgyrI5dyKSjrYC
	0IY84pLbE+JxehEKX+b+L3sv9tRCpFL/vsHYj+9Zbc1qpnrUlxKmWtwy/6M2XA2LPfiC2fHVqc3
	IcF05JbG6tcnxozg==
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bdcf8e56famr256999105e9.34.1798301813666;
        Sat, 26 Dec 2026 08:16:53 -0800 (PST)
Received: from PC-Marco.lan ([151.59.141.23])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm580778555e9.6.2026.12.26.08.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:16:53 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org
Subject: Re: [PATCH 2/5] media: ov5693: Use pm_runtime_put_autosuspend() on stream stop
Date: Sat, 26 Dec 2026 17:16:51 +0100
Message-ID: <20261226161651.1427949-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261216213611.417299-3-johannes.goede@oss.qualcomm.com>
References: <20261216213611.417299-3-johannes.goede@oss.qualcomm.com>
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

On Wed, 16 Dec 2026 at 22:36, Hans de Goede wrote:
> Use pm_runtime_put_autosuspend() instead of pm_runtime_put() on stream
> stop so that pm_runtime_mark_last_busy() gets called and autosuspend
> correctly keeps the sensor for 1 second after the stream was stopped.

This is the same change as patch 5/5 of my ov5693 series, which you
reviewed in v3. I hadn't seen your series when I sent v4:

https://patch.msgid.link/20261219-ov5693-fixes-v4-5-3cca570bb90b@gmail.com

On its own, it makes the stale mode problem easier to hit: with the
sensor still powered after stream stop, a format set within that second
isn't written to it. Patch 3/5 of my series fixes that, so the
autosuspend change should go in after it.

Would you be OK with dropping this one and keeping it in my series? If
you prefer to keep yours, I'll drop mine in the next version.

Your patch 1/5 doesn't conflict with my v4 in the code it changes.

I used an AI coding assistant to compare the two series and draft this
reply.

Regards,
Marco
