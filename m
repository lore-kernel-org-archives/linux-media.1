Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979644;
	b=PxiQP1nrUqXTrtDBjBz+PGS3WfuIKwvq4VLVlzVLFrIMH0JGF2Kl5tzr0e1+jVCFgZ0t
	 1xnP5e+ChQhbVrM7vTb4X2PLVYAmEVLCcSgTYiO4eu7i7Ifclpt7OgeYicKEy9TK0YRnR
	 yZXaNyxIl+tN/Jqh2ON0DaMrfvWoYXdVUlI3HKUvvvg2H70YPEE0CftCiLBBAq8jBCuZN
	 7ln5OoLryInBeSFnEb0H1udTNBCUr3QzsUMzUSvIxffISKF+JvNHtAXdE4kM7vmfDjZwb
	 tB+PfkCNWaycPoPrMuEL7dBC8qBTeK4rYGwsglWgbuwSmvqGdF9LFREh4HuMhPKLkCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=YpbHE8T8508eN1uOBCUP6v/B49JxgLWLPpQLvyM2bTI=;
	b=W7gzF53LVlLNI68AUZjjo5EVWlpLv4ZTuh8R0/F9K+152go5DygLmyjJMM/87ZK7qbOH
	 m4KFonpA+9Tn/Jv5hXMPTc6DPZ43w/Vyk5GZbikqN2aJOK2RgNdiOxg5AT8g0oNhaDJfj
	 czTKsvENfjcTrJMXbYGr5gJIZ+mtvAmIPlyiEWlofl9EHrennKgnp7mLu84Umhl97Iz7l
	 FoFjvwD7hZ0T58xylv6iSYfpV5ogdAEfp9XPby2eQCT8mCceruXUZkknQhZjmy3NT2ova
	 dt7vz6c00p7wUvxjpXkDu8jstfIcuPQ4TJhxcTC4CqQvpi72J2j3/k1uFAkrm8aqmCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8VC8Ech;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B088C606A33E
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 09:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B088C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8VC8Ech
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so640503a91.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 01:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979643; x=1797584443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YpbHE8T8508eN1uOBCUP6v/B49JxgLWLPpQLvyM2bTI=;
        b=d8VC8Ech26ua4h2kSc3f4UOqgHOvesezMpQFchEA5PDERkpx/WyxTs1kOtMK6FtkW1
         f/2kaVlUX6TQagIEV1tblTfgkq6+siBE6LaM3EQD9gKbYRjK5x46+hgwWFcY/i4kA0Rj
         nAu16CC5YV9x1ZBrKMAk4FubmQKQmOlnzVQ7vOTT+u39/6olvGv+vUsfsTXCpc8v2v22
         RgMG8qQWwyGYNq1rNzmb23aFbZI77HYDuHDObFa82vF8bMrkmIScfb4oBbsk1vg4EuUS
         X8JxTUhWzoSOL9VbUBLQL+F6LlkPW20bTaGyx3yql0vXzlNFrAf+/wWcJrds/gmuAISZ
         8wWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979643; x=1797584443;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YpbHE8T8508eN1uOBCUP6v/B49JxgLWLPpQLvyM2bTI=;
        b=C5dXqlREHkBaIMKp9osHyJ3L4htZF/kD7pnIXTQy1vcu6WNtI9J/AwjM913yt7adyY
         5CZre/BF4eRjN1LcYbxpWS6IhBlfZh/ju5KDyoQ5DOaH65f2xGFfGUB9RRLLgc7MBW91
         tAV782T71KxzlDtZckYHzZm+DlcP2CzHHwKZeX1LVZFe3/xnJu1AHhePPUIR2WJJG7H8
         MRBxKx+IR3xYYjU4S+uELAq9qk+gcPUUi69JqbboHBueDXxg9Xeb2EISPixwD/oA5xWb
         X9PJA5kdaoDRBrfRh5vMxfrJmPGVaDYJtI6vGcrAWaCZXddy3FgoL+p75+i0tqgVhFXG
         vbjQ==
X-Forwarded-Encrypted: i=1; AL+hErE+wlxsLciyZc3mH7YCvpl4ibBVW2ddjikK9AIRKrenneb1r4ykVex8L3l7BzHsaTV72HeLOrYPcWT+5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH28+bc0s9B8EL41ovpUBXkFauljsSj5bYPIbDlwZS69WaLgD5k
	N09edyC2u+1esKExnW5jWGXKqpv4ioYXbNOptsKh1huJAfufnxppDh51
X-Gm-Gg: AZFdTZeWw2woGIaE1P5k6TkhAchBj35/O1OJ3NdoR7lSJY43H/3oRNsPxl5+WZwg68z
	9MbDhb8xPLR4VMFzDygVRe/8Tc1OqUp5FrjbFTAgeTl1Phq+Yp3FoExB48EGaiTOPR+FQjasZ5S
	fO0ZDypD1DsBw1QR3XlXRny4yw2j9f/c8pKujkEyx+MgSyRz/MS2XKRt0HbBEREhv/3pM5N3pNq
	/MxiYL6xO8AiRdDbVKS7nZVZSFfMwW6psJuAJjLcSxWMC4fBZqsCA/5ENA4QLCmpwYSxtxxcM9c
	kNj8RL801o1Edze48aDMun5SqG6WmnF9MFbAjJFocY/tdf0urRlRAwYscAh8igs7DRrCBHQxPRN
	X39JlfKJJVr8Ma7ccBvooXttdNOh5epX30EGFKCl08g5zCSv+eQhV3j0p/yiF9p/JiRojwwH4h3
	ZDFrZDfWkaB8HhiRluj+dwIuXJIWeAdmaALAbwcjb4XIT4MeSHg5P1sK6IuI09pt0yvbRGP5EI8
	gLn3Fd7nfRmvMSbtqX8EtGOAqKCWN+zOzo1dqQE4PvtP1M7T9oAT1bkMsAl932LeHudHamXS+87
	puu00n4sn9D27iYgtgo9dQQ=
X-Received: by 2002:a17:90b:224b:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3b8c3009819mr642555a91.36.1796979642926;
        Fri, 11 Dec 2026 01:00:42 -0800 (PST)
Received: from surface-pro-9 ([1.232.94.44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm2588669a91.0.2026.12.11.01.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:00:42 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	=?utf-8?q?C=C3=A9dric?= Bellegarde <cedric.bellegarde@adishatz.org>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	linux-media@vger.kernel.org
Subject: Re: [PATCH 1/5] media: v4l2-subdev: Turn on privacy LED _before_ stream on
Date: Fri, 11 Dec 2026 17:59:49 +0900
Message-ID: <20261211090034.12259-1-26rote@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208193448.28807-2-johannes.goede@oss.qualcomm.com>
References: <20261208193448.28807-1-johannes.goede@oss.qualcomm.com> <20261208193448.28807-2-johannes.goede@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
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

Thanks for this series. I tried it on a Surface Pro 9 (IPU6; ov5693,
ov13858 with a DW9800W VCM, and vd55g0 from Sergey's v5) on top of
next-20261210. next does not instantiate this VCM, so I added a local
ipu-bridge change that binds dw9719 to it as a dw9800k. The VCM and
ov13858 are runtime suspended when idle and while only the VCM node is
open, active while streaming, and suspended again afterwards.

The privacy LED stays on after streaming with vd55g0, though, which uses
enable_streams / disable_streams. The sensor is runtime suspended and the
LED is still lit. With ov5693 and ov13858, which use s_stream, it goes
off.

> +		if (!v4l2_subdev_is_streaming(sd))
> +			v4l2_subdev_post_stream_off(sd);

In v4l2_subdev_disable_streams() this runs before
v4l2_subdev_set_streams_enabled(..., false), so v4l2_subdev_is_streaming()
still returns true and post_stream_off() is not called when the last
stream stops. From reading the code, 2/5 and 3/5 would then also leak the
runtime PM references they take in pre_stream_on(). Moving the check
after set_streams_enabled() should fix it, but I have not tried that.

One more from reading 3/5: the loop in v4l2_async_unregister_subdev()
uses media_entity_to_v4l2_subdev() on every entity of the media device.
Some of them are video nodes, so it probably needs an
is_media_entity_v4l2_subdev() check.

I'll be happy to test a v2.

Claude Code found both problems, ran the tests and
helped write this mail.

Thanks,
Joonhoe
