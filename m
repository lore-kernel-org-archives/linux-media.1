Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941715;
	b=hkXJHt15AnwUrVkGXMyQeEijqlolcmrfBusyPfDkAVmb7JEbQZde8vBRrCjKrNyqFpSm
	 QDGN8vztGcfml5jFoCqqJ5Pkz8sBTyHDt4fAGTR1yOXUQNKOIa+wL2cFYxIXV4G798ATS
	 s3jILkYl/hosxVKI83Med3m0ppMw/i0VJMeC/k3jISZ71U42IcogW5Hqhahrwu43C2fdU
	 bDPhWPIHHW2OAOcamvIBh/d9JpDB2FDdy99OX4fsaM8xXSXtkfnlOjKXCu4bSQugpgxre
	 HMLawpswt373q2dzmBd0szoBJWLTDsmqx36WtGmwSmeqMEAINDs2cmefs7QDbM3AOvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PKuk0YZHjXoDMvZD12BKmSeb4ybhvCARc6pWJVbQSkA=;
	b=l5fUavQdrwHt3ev2VRMGuH3MAUmQOlTeC0ewNZaRYNU32hZO7eQVjQw0L9ofl04yegKW
	 iqsJtZK3u0hK7M6xfKIbYHgRWsVRDMtq1cFVHVKRowgpIFZekHttPex2H74d+wMr0/tnX
	 wss5QmFiYSc2n0ux3rYMUaqtWD38465f5psCpLeEsoO02lC0WFxkYJ8d3JlVF3pRXCpvN
	 1wvLpUu391ldT1AEELQTuiH5S9PevPheoeTJwhWRdEjHRtp66V+7rmR0mfhMg+cauxCJ/
	 qqCyDjVn/uY2vIbhWcLqhJOqvdrAtRtaOjlxjF/MrrotmnnCf7MBQ0Y+uce5BKooNig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6huUsvW;
	arc=none smtp.remote-ip=74.125.228.74
Received: from mail-ed2-f10.google.com (mail-ed2-f10.google.com [74.125.228.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AA8606A334
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38AA8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6huUsvW
Received: by mail-ed2-f10.google.com with SMTP id 4fb4d7f45d1cf-6b85f08a841so299514a12.1
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 04:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941713; x=1798546513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKuk0YZHjXoDMvZD12BKmSeb4ybhvCARc6pWJVbQSkA=;
        b=n6huUsvWmrksBU743J7O34WaQpcwuELjVZvSaSHXrPDqaYT72dfXWj+2jGA3oyF3EG
         ja3pYxXYnuY1oYOAaxiAexejSQ+MnzXDwBq55mNEOAC0hDC0tKUyJjp8CjStQmbe7Uf0
         2SrN5NOqoQwllJtaIgyWU0TBbtUQNqr9JSadmeDtR29KtHWRNXi7fQ7cb2ZZvRjeCDgw
         aJKfgil/IVpLi1D2dy0TwqK7PYAqZuW9RWJdTcel2E0OoQVb3qMvMmtJA2uqu159spAZ
         645VQ3xc0WQMGm50Dvi+SpgO2aDJBVW0lxvDFoxlxa9GY9ijQR6tpXvZEDuz7jT2I7SZ
         Dy/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941713; x=1798546513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PKuk0YZHjXoDMvZD12BKmSeb4ybhvCARc6pWJVbQSkA=;
        b=v7JBB6IYqyT239SOheE+bG5u5FlMkLx7lspUGlHEMqAAvzovrSIMpv8GGC9f150iTd
         vYQJiu9QyEVgQ406LEAoE8s80wnKmLtwxWps95+P2cg5B3B2HatMUBJ9ZpbRLh37MnZ8
         mNe3Pd8xna2YPyy5RkLHAEscFxURhu7VYenWtQYQEnBJ+cpOTCSoyU7Ivfk/1e3l95Ca
         bowxWFmEUlzAje4S8BuCJvxmdjBfLxyR43qzt4sKkBnj5V2NhEMcqhWHLpZnAG12azX4
         w1mkKpnXxTpJNpTAFD57N8tnHLSSanpelz+8OnaV+HhkBocd7qTPC3hvmNx37S9AQ5J0
         MkBA==
X-Forwarded-Encrypted: i=1; AL+hErFcql699wQZYzCsqnksCWqLtgYGioCbIFn7OQ/xmL/R0cK9rnrod3Q9rCU0cq9Yvs9OKsZEBstzgJG9Gw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFERxcg2O3tBHxtYgbz25OTelx3DHALTUX9F2NwQ3BFeYUyT4eQ
	+FFvePoShHZmzNwc8UL3dGf1SmlKVsYcAKxt1hSbrYNQfEULjKbMd14p
X-Gm-Gg: AZFdTZcNeP9tM1OYyMtqwrUuSOOOs5AqO1Vp112z74NUYssg9wqvJniJnwh+LR1p9zn
	/wcYv3+Ty6u4dXdfMaGRVSJ93aQZ4lqkoRljtoBWTpyeHGWaf+BbcL8WGnVdbr6jHJ9j8t25/D3
	AAwfmNtIWsqBOugKYjY2qpPYwIlEXutARi/nbjY+GtujN3i20vKhjtw36ht0KAFTBxm/qKKANEU
	wJ6QHF20vLtZLvEnXM+mRmW/PrNBKciP1c2pO7STnPVpkxHd8niWvFQ+M0v8fCi1j81ul2w9UtL
	g2JGhMfKcUlTgqJJiub87INaa1JZbVArFAB6aQu/EWGz5rWJTTCZa4OEdyC6fnX1fmfj+g7uW2+
	Dmb3AVU7tT/0UbhjDriz4TVEr9ZYE6TNyHDtysu2AdYsRKnMBy+eH1NWY1qJSGT4xcJl3lGKBw4
	wA9NV1DoJvqGKZgyVYBvFGn3/YeQ2ki9F2GExg5w76xpC7rAYBzr4jqg1ZMevI/G0VMEXK1E+7B
	eCFZYXWQDgYxYEZWcqqSwB9vszlLqR2pRH++yBEWsEZwrmn0168+lN/2clgDm2LyKCRn3HZY7mh
	zaOC+V2k4EP6CQ/s+SA1cEghzxeuak99PuuMLwJ0lv/oJTK8iyWDOQbexgU=
X-Received: by 2002:a05:6402:1950:b0:6d1:206b:63b3 with SMTP id 4fb4d7f45d1cf-6d2fef25ed4mr1177050a12.14.1797941713433;
        Tue, 22 Dec 2026 04:15:13 -0800 (PST)
Received: from shuleo ([2001:1b81:c54:5f00:bce2:67eb:73b0:9925])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm1653545a12.16.2026.12.22.04.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:15:12 -0800 (PST)
From: Leonid Shutov <leonid.shutov.main@gmail.com>
To: Marco Ziliani <rylos78@gmail.com>
Cc: Leonid Shutov <leonid.shutov.main@gmail.com>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Chris Simpson <chris@nilk.net>,
	Tony Garcia <tony@loafecho.com>,
	Simon Kruse <simon0x+git@proton.me>,
	"D. Manresa" <dmanresa@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/5] media: i2c: ov5693: Fix mode changes, flips and autosuspend
Date: Tue, 22 Dec 2026 13:14:26 +0100
Message-ID: <20261222121426.47554-1-leonid.shutov.main@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
References: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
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

On Sat, Dec 19, 2026 at 04:15:54PM +0100, Marco Ziliani wrote:
> Fixes for the ov5693, found while getting the front camera of the
> Microsoft Surface Pro 5 (IPU3) to work, and since tested on IPU6 and
> IPU4P Surfaces as well.

Tested on a Surface Pro 8 (IPU6, INT33BE front camera) with the
linux-surface 7.3.10 kernel: the v7.3.10 ov5693.c with the linux-surface
camera patches, with and without this series, built out of tree. On 7.3
the IPU6 gets no frames from this sensor unless MIPI_CTRL00 (0x4800) is
written before stream-on, which mainline now covers with the
clock-noncontinuous change, so for the tests that need frames both
builds also write 0x2d there.

Without the series / with it:

- Format change with the sensor kept powered (power/control=on),
  2592x1944 then 1296x972, reading the output size registers
  (0x3808/0x380a) over I2C while streaming: the sensor kept streaming
  2592x1944 every time / 1296x972 every time.

- Autosuspend after a 1.5 s stream: the sensor suspended right at
  stream stop / about 1.25 s after it (default 1 s delay, status polled
  every 50 ms). With the series a format set 0.3 s after stream stop
  reached the still powered sensor and was streamed.

- Bayer phase at 2592x1944, means of the four 2x2 sub-planes of raw
  frames of an ordinary indoor scene: with exactly one flip the greens
  moved off the BGGR diagonal / the greens stayed on it at all four
  flip settings.

2592x1944 streams at 28.6 fps with the series.

One thing outside this series: at 1296x972 with both flips enabled I get
no frames with the series (without flips it streams). libcamera picks
that mode with both flips for 720p here, as the sensor is mounted
upside down. I did not check this case without the series; linux-surface
carries a separate binned mode change for it (PR #2252).

The test scripts were written with help from an AI coding assistant; I
ran the tests on my own Surface Pro 8 and checked the results.

Tested-by: Leonid Shutov <leonid.shutov.main@gmail.com> # Surface Pro 8 (IPU6)
