Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795921731;
	b=dwDjPZdRbfVJL4ti5Ut2NHd81k6dVNGIhYc3asfiCT+hOnx0d1b/pgbbtnNTh2fVNEVT
	 8rX3s59mKTmzMw2uMERH1qw5kjy6wIHR/ioZ7YttABtV120tdedJs9i0PkWyO/Kg07k85
	 vvW+mVPNhdOQpl6/3QVFPjyQiPeKnMbVU179Y7MeNntl+n/QuD63PCXQZt1oW+TrN12t5
	 Ooyf9KmZ9GidSD7HmLQHANoUjFsarcBVRUuFE1lPIrN5uRYOAmmKYAWFEU8Umr4Pe4deq
	 /f9dplrRRMItC4erLxTTXkkMbX8JHOwSTVNl3o4uPT2YoWAXemyfAlLWlNYAwjgh2rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795921731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hw/EK91ijD7o87y48iYSFVO8wTRQNUHNKV0bY8P+U30=;
	b=IWyvXSMcnOa6IUiotBvNVsqgfef8+4+rBHQfTmu735k7GIVCH/KE6gJJomv8/zFqVu7T
	 BlAgk87XmIGOlJM73WXWlJhPefyuLc49tQHRyd0qwrqjS8rFYOrZ7LZ4/mZdMaLhGA1Zh
	 x/L8dOZHVDh22qIrqEgeKJKD+FGwrXnpjitaLofSZnaZxXPgYmvJuYvUlMOs9MMuAtqY+
	 rk9iloyDWZ2LPJ5sdjy+8Oy1R6EgvDT0NBJGuovtT3/sf8Os/+Oscg7Dwwg8gPIUHvhFU
	 VGv73DCvHKvGLhBA0kccIXbyANIhlicU/px5pYG86k1fWdDG3ny2d0WqPSfanxrjFQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHcWaz0A;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D832E606A324
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 03:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D832E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHcWaz0A
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33c10faf6easo1267062eec.0
        for <linux-media@vger.kernel.org>; Sat, 28 Nov 2026 19:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795921730; x=1796526530; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hw/EK91ijD7o87y48iYSFVO8wTRQNUHNKV0bY8P+U30=;
        b=YHcWaz0A9ABpHa7+k8OEJSVc0yexGbVF6xX7ovHvdjr0PiFBBu4s/lCbOFE1JLoE5E
         TRZT6wjfxPXdC1dPsCkytbiYVZ7HSjC/FsUosnHKLi/jw95KWgPuvSytaW0dF/+OttoE
         O8h/Smu5no2HIMZfaoR7fnHT9KNH5nv6872LZqIQvSG7HuOZZ4jiNkABRfWhOBADmNBk
         bONbq7oLnYrvj5ow7wHj0omrpOJJrw+ZETChCqN5o+5iWL2/AZxBqgjScHkdYGughDfJ
         0Ko/SF/8KHLOCGfjxrW9miBfS/8cky9+i/S7NcdVfxw19iW/IfZohgtGC0EvVnJRu1Uf
         NQ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795921730; x=1796526530;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hw/EK91ijD7o87y48iYSFVO8wTRQNUHNKV0bY8P+U30=;
        b=t6mTV/Zx5tMKJjHISLfmPc4bRHB7RgHPWTmSq5tev6VFX3Ij0VM5OVHVV+3q7Bv//q
         cRL5XYQ61baqLeoBaBjtZ7GZQsznUMlzq/phRGqAlyUXEJ12seMVfWU48gh0hZm+qxea
         6sMeIB8P2O6JRYVA+NSOrN9FzbVtoJzC+AhIL0RUt+BsNtjD/DnnCb2jSH89ddkDeg+k
         6yMI8MDi7x0sYAvfLbayjposnbPNxKeZJkU7TbGEXimJfo7pxbCp3JmnAsAymqVF5plr
         IHZ+/zonX2faLq+m62CoQeHLKLyQ3uQYfz+JckZonEpFyKY8YbGtXT5YGWkgocIQq1Yf
         HC6g==
X-Forwarded-Encrypted: i=1; AL+hErEJqwjpNDOXtAc4PcSSC0kp3c7nh/HYGzWubCLaV/jhmNOAVyy4uX8eACuK+/icvHhFuCCbmob/TWrphQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ESzsPTrrfIA+AL2hWfBTkPO4MNWGDqph7DzxJS8mKbQapHM0e
	KpvTPeI13jEhgs82JI6s+1hp3hOQciaaJHZwo24oLRmg93ubToqw10kv
X-Gm-Gg: AZFdTZeTXtJPJ3M3gvVa/TUANm0I5jDSvfroor54KVDEZW63Qjyv+OqDi8JxKqYJtoG
	XeoPbTq2LfJZpsl7XSAAZrmjmMvQEnZ2cQBMoEa3Snq7LYeLBjWGMQTci56KZ6GQIlCviQJ7PhE
	CdNXfzL0Kp3zuopYDUIpTy/51oKDjD7uqYp/2ccpGy7AakPWfu2wrNMhRrnv2Du3zslrV4peKNj
	SfaCCKwHqTyg6HP0v+6FCUfXMbKKE06B8igW1ODeNqKUdRgCIU6aOe/PcBKg0EyIxM0CjNG4gln
	UVqaGJAHZRumqwyMHbG/Epb2aRW2xO4nOHjlnuGaTxA23hQ1xP7CMXmKAcriNk6sx7cY6O2qTSJ
	LZss+bXsbEcts9p8HBzBLJCTkzCdo8SIKGx9HaZOly+UVmpaGHj6O1C/xNYnHv78W1xOwgSiOpa
	IbK600FVoSTf//MGDS6OMOkNgIx0Hg7jKG0TdziWlt7aPezD/Gjm+x7mCtcKy35HM7vxo7te9JM
	a9MUxIuaJ9mBZ8czNzaT8aTI59fWY7F1Bn7FCyT6D/WojvbXHdEshlYE1QEx2+Ss/bSKnJOwFAh
	L2j81wD91NbV6X6drVDoz4QLTJpsRulMNLss6plUQo6wjMlKPFX/GSO05J0ovIrjzfPmrOqdf/x
	35kq3/7Z2L67fRj43LK2JEEhXWNbopO18N0ysmFHVSUN2N9hxLfBET3TYYOihUDdJ0hRTBn9bpc
	nxiRs++zGbUY9BHBVHQJiLfdUIvUcdMIh76w==
X-Received: by 2002:a05:7300:16a3:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-3856ef457b6mr41665392eec.2.1795921729901;
        Sat, 28 Nov 2026 19:08:49 -0800 (PST)
Received: from esteban.lan ([2001:f71:5160:2b00:ae2a:b9d5:71b7:3bb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm87609004eec.28.2026.11.28.19.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:08:49 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Jacopo Mondi <jacopo@jmondi.org>,
	Todor Tomov <todor.too@gmail.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] media: i2c: ov7251: use pm_runtime_put_autosuspend()
Date: Sun, 29 Nov 2026 12:08:46 +0900
Message-ID: <20261129030846.4141522-1-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128-ov7251-strobe-ncont-v2-2-9428bbb6347e@gmail.com>
References: <20261128-ov7251-strobe-ncont-v2-0-9428bbb6347e@gmail.com> <20261128-ov7251-strobe-ncont-v2-2-9428bbb6347e@gmail.com>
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

Hi Robert,

Thank you for the v2. Patch 2 works well on my Surface Book 2, on top
of my v3 series with the Intel IPU3 camera interface. I compared a
module built from my v3 with one built from v3 plus your series:

- Power-off: the sensor now powers off 1.25 s after a stream stops
  (the 1 s delay plus the runtime PM core's 25% timer slack). Before,
  it powered off at the stop after a 1.2 s stream, and about 1 s after
  the stop of a 0.2 s one, as the delay counted from power-on. I
  streamed 35 or 5 frames at 30 fps with v4l2-ctl, then read the
  sensor's runtime_status in sysfs every 20 ms until it read
  "suspended", three times for each length.
- Restarts: a stream started within that 1.25 s gives the same strobe
  registers and frame brightness as one started after the power-off,
  at 30 and 60 fps. With the strobe on, I read 0x3005, 0x3b81 and the
  strobe span registers over I2C 1 s into each stream, and compared
  the mean brightness of lit and dark frames over 120 frames.
- Emitter: the strobe output stays enabled (0x3005 = 0x08) while the
  sensor waits in standby, but the emitter goes dark when the stream
  stops. I filmed it with a phone through three 3.1 s streams with the
  strobe on, and no light appeared after any of the stops.

Tested-by: Antoine Pichot <antoine.pichot@gmail.com> # Surface Book 2 (IPU3)

Kind regards,
Antoine
