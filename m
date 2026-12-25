Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184878;
	b=xYKdrgClxt0K72qKKUAulHJS24zlRIvSOKifARts7FBcgEN1QLmEcudllUq4WqMAEljF
	 ykjvOyPfITig92pyrRyGFMpOxdiQB/YA1HrzHbaIyBt+Og+E7Q29mszHZK6oEeW6OkSma
	 dZhKUXJoH+IpDacAXeuao3aaPDCj33hi+FA5LHvtal+64Dn73q3i0QzR8uMpHaEJmskXk
	 3V0d2PzKNy6NA1wd4yaT9HqJeHKUpq3qqEgetOl00+wimliW3meSkTOCFtM7VRwZ5IKfA
	 9h+8x0fLGQD3C/g9B4szKcyqmJT56bJ9H0V5i3s3sTOlTV4yf5s3mHA/GhMSIPa+iMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xH5E4V42gW7T83w5AsVUUvUg1uh9ENceqkUqOtl9DgU=;
	b=LBfiWeSS0vMMnXyn331Vg/FJG1VBRfr11gYqWuZXzqTEJCKmJiiN8zqW8zh8xeGU8we3
	 +AA4h76l+56cAHB6yOtUZx7JMXaeSmv3oI3zoF2GpPw+TXjCP7W0spwe7KklKnyVGeeNQ
	 0CFULJYEkUwEeP1Coyjk0EjSnoFeCb+cTMBJogooFJcH5I8EurtsIEJBgyDW2kh13eFGc
	 2tY+5dSh1DeLNPDhM8W0y9eJ9+h3PQ7fUcUHFn1Sbmjc2FteK17DuvW5f6ibCemsdSGOw
	 panimws9utkaVq+BnNePpLzP9pI42O+SjxyBiGK54CrWvq/pguqCbPk1awd2beb0T9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBajK9sP;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63591606A31F
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 07:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63591606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBajK9sP
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d01d7e090so2641612eec.1
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 23:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184877; x=1798789677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xH5E4V42gW7T83w5AsVUUvUg1uh9ENceqkUqOtl9DgU=;
        b=xBajK9sP4t1/YJVtJVDZG0mzJe7NbB9Lr5WGHYkAKT+vzm7SP3K+Nxt3vfLLtOvRmX
         800DZ7jyfn0G+Gg5h9paXLKaMjuHSL4rhWMEMtL5ynwHPmbyVBgLYRZs5CUmzOfCkM8Z
         cwB/IwXyT1lUwRcjPDtul2y6TeCvDadJ+5XVefZ4yq2eBDcfe27mPy2co24X5EU7FVeI
         /yH6uppQ66UwKwz2RZlmGajvnIcvMdEQEf3FDwHADPzI4l1M0CcoJR5tuiaPEQYbujeB
         Q3bVoOHL3e4yDMIUN30dtdGW+k6ZS06wfUgVM6sGPKhXNuor5Am4TVCkzTFUKbPY3ysT
         sS9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184877; x=1798789677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xH5E4V42gW7T83w5AsVUUvUg1uh9ENceqkUqOtl9DgU=;
        b=YZZjIuWHaexyd1QGoC9lewT+3YDQxz5sRIhFbSMScZ+JQALawRp1wixsF6/JWAuWxE
         nQzyhJCF8zeVej7aAQKFKB8cdhYYionjtGSYYtHACOucP0v5uqizK1JNW6RehJXIfi2l
         jSQjNHylJVezQ51fiAaeMYysJTCx9W1A6+jnirD85AvEr6exhvqwuc5mYsdh3ScnAQoS
         wG5NgH/mqRsPCxjoFsm6HVDecRZMAhGn0mfRD4A1Jf/Si+bk4djWgxkZBhR45CtLtAbj
         pdxYr9vl6vDace5c9fSdJgzOZUerkdAmjKc2BJnZLXvrCNE7WqkLY62u/vCijrkuvTst
         Uq5Q==
X-Forwarded-Encrypted: i=1; AL+hErEbVlggWGpH8MEBxxckioZl/5QqCsP0cZqswwvN4dOtZqUgk33ruI736QDxpBWGRIJiENDLT1yPCZRvYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlTAtzY+/GJER0+WvLnz56afi8dc3hv3irvXAicg64ekVmD/TI
	iyOuP9FERnpwrWG5mmBfqysRTP6xVjVKG1zjhtULGIgC/R7tlAJ7a2AZ
X-Gm-Gg: AZFdTZfpeda9mvNY+B+ywOHwhhfC4n42r0dXKmWSIFja+7//4zUAQoSs3qHJACNl1+g
	j7fjBAGwLQi+I2DtercBHFiyjlNAlmFnutrMDhLIODCpWxGJRfHEHCqUVmrH7h5378Pw+6332FM
	qTc5WF6ie6FXg0kOLma3GlzO764CC/C2hDSzO59sM0urNd5wNMkoDB4WHqeqBsKWe31CKmh3OtT
	hcl7EpJEaznvKpBAFhxTyUWliBRMYHBiUAjZrt6t600xiiSr2P9OLDeuKYcNukvnCjpaeVZAm0V
	/Ea4/Te0gJ7AZhUpHYE68SrJlYnlSKzgrF0b8jcwNszyVYuStsYFzHvXDPGtVtpcN8U+N0BWcnl
	JqsZel04Zj+qktE0bCseETMaboSY+6UKsgzrDAyWBJhHzGxheQyvs++PgPl4ejjPVmDiWTpkX58
	42UFUmR8Ni+faOeKhaCKNw1LJAiRZA2KYaHsBq1aY5ltOw5/Yae2v2nm2VtkPP7mWameIBakyWz
	xKQsC7SnolRfsZBBM9w89LVfwcM5zXRT7ZcxuzXAzK3ED3xLOQizTvCdPJOJleMR9u5jXrb3IXM
	bPeMrSiTRB0oRJuFfjsVLz95831pv2Bhqo4WT1maHBlcT9M=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2bad:2267 with SMTP id 5a478bee46e88-38d2bad262bmr2301126eec.9.1798184877349;
        Thu, 24 Dec 2026 23:47:57 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:47:57 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/7] media: platform: power off CSI controllers on remove
Date: Fri, 25 Dec 2026 14:47:42 +0700
Message-Id: <20261225074749.299670-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

These five media platform CSI drivers call pm_runtime_disable() on
remove without powering the controller off if it is still runtime
active. Because pm_runtime_disable() does not invoke the runtime suspend
callback, clocks, resets, or regulators enabled in runtime resume can
remain enabled after driver removal.

For each driver, if the device is not already runtime suspended, call
its runtime suspend callback and mark it suspended with
pm_runtime_set_suspended(). For stm32-csi and cdns-csi2rx, moving
remove() below the PM callbacks is split into its own patch. For
stm32-csi (which does not depend on CONFIG_PM), guard the call with
IS_ENABLED(CONFIG_PM).

Compile-tested only (x86_64 COMPILE_TEST, W=1).

Cong Nguyen (7):
  media: stm32: csi: move remove() after the PM callbacks
  media: stm32: csi: power off on remove
  media: sun6i-mipi-csi2: power off on remove
  media: sun8i-a83t-mipi-csi2: power off on remove
  media: sun6i-csi: power off on remove
  media: cadence: csi2rx: move remove() after the PM callbacks
  media: cadence: csi2rx: power off on remove

 drivers/media/platform/cadence/cdns-csi2rx.c  | 32 +++++++++++--------
 drivers/media/platform/st/stm32/stm32-csi.c   | 27 +++++++++-------
 .../platform/sunxi/sun6i-csi/sun6i_csi.c      |  6 ++++
 .../sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c   |  6 ++++
 .../sun8i_a83t_mipi_csi2.c                    |  6 ++++
 5 files changed, 53 insertions(+), 24 deletions(-)

-- 
2.25.1

