Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450912;
	b=Ej8P6HemcAfqiHQYreSZ555js+/lGCLnaXKngTPYJ9KtlHiJqHFlZPTqwreWYzP4zo92
	 Kiu06eI46+73bryyXRw+XrAK+alFiwDWzyyhf4vxkEBtExv1SaKHzYX4CVZS+14mKx3AX
	 Ro0dK32u5QPoTo0YZnR2fdiYGxThkTT4iCi+BY6OiZMYRxDXBWynpuiI2tY7gnqAffnzB
	 AWa4ph2C0HAzU1+6BCC6F4J6qyPIgkNvGjNwiNLHRBmPL1y85BFR+Ff0L/UqymPGrXsEw
	 4j2brYxDRpuZlK/qxyDnSe1upiNPq3mbPIH+Ga1GmD4Wd/y/En4Rj/wdstFCMWIcP7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B6+/oeAeq5T7JDArSuegWnQgWdoVdbQpdbhcVq2T/MI=;
	b=K5OMf4yH6uF3aE1+1OM7GHydmKhQqbgfGot+tupdWK9/Ib8mcXXB0UGjDVS8qtlCPWeJ
	 Ex5mSnuw3EqstBu/64/mg5f/QdGOsUSeN4AsNju2Kk1HH7nUUIY/VlHgRAqTONLapXhPk
	 vzmmA9wnbyQW26Y9z6ZLV5vjWqLWB6rizchhpDNIgEp0nYDYZAjVkmthCV3KimplOuej9
	 9FPo1kjQ8UKAsAUgt2FpdDyfz2+GfUn8qqlka4L9jsADq5XwzNv4K0cucrtw8X9hoB598
	 nddsyQV7/QM5F+XMvmlm7nIxDtVJuTSi9G6SyBxm2vDQVS/NzBzmnkAagQLjPi5W6qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2h4LDH5;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E4F606A31F
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 09:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2h4LDH5
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so41929605e9.3
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 01:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450910; x=1799055710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B6+/oeAeq5T7JDArSuegWnQgWdoVdbQpdbhcVq2T/MI=;
        b=D2h4LDH571yjRevDPqz1NubfnW+Cwo3OS4fpQyfcb5h2PDJ0QoHObKLoGPm0QWcYB6
         4a55W4F+T9x+BdBPX3V1FLxTdhXtx1igPljEvgR+eavTJ76ltwBT6Si2quEKMwuzZ71n
         jToPhjxTMNQS9PSFeCYyrGpnyFov5eF2M1w2LsJZ6VlM4ZvHTQp2bsCLiL2KpJ86Ta5y
         TymzrDwf4t7GL1LPP2Jcdnlwh48P/V1udNqGBRl/a2RsQk1jmnjfYCbCC0G/whnVQF5S
         avUSampOXwHTc9wqiKWKdE7jf+J/mR325HSMWYKCLI23Y4MgmV0ufGH9fGhle7PLTDgv
         1puA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450910; x=1799055710;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B6+/oeAeq5T7JDArSuegWnQgWdoVdbQpdbhcVq2T/MI=;
        b=J8v65HZJ4cmY08zhc5AJPhfHQYurQqBkhhFgqkX+VG1RIL8Z7bNqIDMQjD4AtdhR9s
         S6K6uDjyhUG8o0P0Yd0EGS0lcTei42GnBqPmOlVRd0gYU3KajTRxsBvHtjD4C/8gO76+
         L8X62eMexkeA2Pjfw30kK+OfKtREmadP3FH/KI625aIQDm+6BGfXkRQBA4kowud9vh0m
         lJoaKfw+VNmlHtPe415w8WXG3aHAVenH7qbc6VhUI9U39XS5IjrLOcUMqpjnY2lc2Mdj
         7Yo8f5nUO4iBpnfIL8IZr6vBYgwmv6KUD42/0cxEyRaQwZ2cy+T+nwKkBoL8FiOU/K+u
         L0TQ==
X-Forwarded-Encrypted: i=1; AL+hErGmDjhSr8vtV4rWqQ5GhtNIFBVahMC4XhmuOYSoZgbWh4vny0vuRNcsP+khKNOjRsjhV90n5KfBGcHnMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnqepfuX844TYk28yKn7xAL9rfOB4uD/QqYEF292LgflBtDHjQ
	/AGoc71gSrgMe7nIsCACsiKZTPBw516e+y7TwiIod4OjrxZUqDbLjYZ5
X-Gm-Gg: AZFdTZd/8tbd5MMtDSikwwl5XbSckbNmjB2+sHwOhRYmOLt0o8Ldqzu7XbA1WyoRZgs
	8JdQ/rj743BypzO590Xs6Su4z2tdibUSJdbgI0nw7xIwZiRsxsy4x2roeMKoMjXgeWRwFfUfcje
	fveARSE2qNgPuGpWO2aWmbRrfYcsO7WDHMGmSdS9h8RbusAtiEVzqVwzxoJ9Yv3IaHF8szEb1ij
	flH37Nu1eDXBY/o24ONIZSkqiy+t138fAgwr6C5eQr1YtI0DIJsNe2aQ9Tcs8whjdc4aZF6bGbf
	acLO+aBIsk6FEd/UseRozOZ0parl1IbnD6viyrVS20pyhiKaMikGDf/2gz6Yiqy2/uEQOBQh5b+
	EoLhlphvBhxORtM4HeXxlpGM1VByh/fro/5ajSEUonECNgZ0AA3nggGuvih02cXAqPTFAKU2UXI
	IAfkfnV3BTYeoX5omyUh473O85nR+zaiVuGK4eZO3Nyc+12mYj7eeh5ChsAf7ahLHd7kll2KE+e
	/ABjCRQ+EffIXK5835YWEBNZf3I7Qhst/rpBl2oGDYcXobkidhSCqVTAGuLNTVkNxOe8K6lSPur
	9Np4OmyOVUs9Fo4njf1O7/FM2rVWYyEiG5l+mDbZUNz8btXsG+DU75YpwxdeVPd17yOClofj1ni
	4D+L8SsVcFKE4scawTnqsVLLSF+NtdEiY6Fe+u8c=
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id 5b1f17b1804b1-4bdcf8bea62mr295280775e9.32.1798450910058;
        Mon, 28 Dec 2026 01:41:50 -0800 (PST)
Received: from laptop.internal (p5b38bd4f.dip0.t-ipconnect.de. [91.56.189.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm51680569f8f.37.2026.12.28.01.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:41:49 -0800 (PST)
From: Fabian Lippold <fabianlippold1184@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: i2c: Add OmniVision OV08A10 camera sensor driver
Date: Mon, 28 Dec 2026 10:41:42 +0100
Message-ID: <20261228094147.157014-1-fabianlippold1184@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <azIsJcWXmPEXmjfS@monoceros>
References: <20261224071222.29042-1-fabianlippold1184@gmail.com> <azIsJcWXmPEXmjfS@monoceros>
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

On Mon, Dec 28, 2026 at 10:32:47AM +0100, Uwe Kleine-König wrote:
> On Thu, Dec 24, 2026 at 08:12:17AM +0100, Fabian Lippold wrote:
> > +#include <linux/i2c.h>
> > +#include <linux/mod_devicetable.h>
>
> Please don't include <linux/mod_devicetable.h>. You're only using
> acpi_device_id from it and that is already provided by <linux/i2c.h>
> with introducing less build dependencies.

Thanks, I will drop it in v2.

> (Orthogonal to that, is it right to not use i2c_device_id in an i2c
> driver?)

I left it out on purpose: the sensor is only enumerated through ACPI
(OVTI08A1), and the driver needs the clock, the reset GPIO and the
CSI-2 endpoint from the firmware description, so it could not work
when instantiated by name. The other ACPI-only sensor drivers (ov2740,
ov13b10, hi556, ...) do the same. If you prefer to have one I can add
it.

Regards,
Fabian
