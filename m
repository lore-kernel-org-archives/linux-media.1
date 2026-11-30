Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074877;
	b=xUaD4pjBuH/e9yMe8JiTcRNLwGHA8uGcbAscGWKJswOGgNzoAEVwwKyCE07/1YEKjvQ+
	 fmjv72OGDyn4BcjGohgawALB9DmPnMOYArUinMh+2LPLu4wmuQKY4xeL/IZxMhO8+Vmi5
	 kENi1on6cpvmyL348oZYBCaInHxeigVCYU+MsHNvxqyQHfc4IBNKn8NqXp+kcrbY5XJvV
	 0JJkFH4BJecZhuxkyQzTHtD32CQjNOcx7hq71VlMfBpEaIaSKhvAMB1aySxyL4TkGs9xS
	 8coxaUBh7uf9u0J9UzNiKGl11v7kYyYqQc/a6M+JBq3HZyAP+bEoD6XNSzuc/pg5kWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xR0uGzAUYeHXizmB5gz7bk72g3HspvuhaneBRWP5Mw0=;
	b=hqfOBRC/Yz7N+qVftmJFMDiddGz6rzBFszc3DFqlQB6fac8TpVpiS5nGsnekx52CINDC
	 3MeOkPMpwvloh72o0XPrfhBCcGi0YTBcNRLNzXF5CQkUFCI6ryE84DYAfpSZjkNFZe9ne
	 E5xiB5E/kxGRM8F/45ahi7fgS8AjBMAoJACo7CT+VCjtL8Ye3Pt40ZhxnRc5a4ToOmZfU
	 czEAWLY7OMB0PzraNHMMJ28DiyywWqg67Y4DQzVlewHbSRuQCg2bZDVEy25PP2tHOwVOS
	 y7VR/6rquGEYEEK1ayx3NHeUkqvRuJUyOHW6TeER1HWTjvhk2mGAgAmnOVU+GOqQNjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4PRQ9Ak;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFD3606A320
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 21:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFD3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4PRQ9Ak
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so116930885e9.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 13:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796074875; x=1796679675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xR0uGzAUYeHXizmB5gz7bk72g3HspvuhaneBRWP5Mw0=;
        b=w4PRQ9AkrILXSJrceM+sl6s4ZUKQarRAqKltz7lzsv2OMG0vniyXNt632Qx+Bw47r8
         N8O8br5TwN+Cpg9pjVDn3a8BR7p3o6eWMo7KKX6qhQ/Z9TwPySZ8s6wpNKi0G3vBBLWc
         I7Eo9dNb2YZ3ktMxxdodPqfc/80CWL4eUtDFDgLdqOd7YUHIC/EuM/sReq1GM2EJm0Ms
         37PvrJ5noIynVz87t7N2BD0kK6FJpPX8QrdASXOtM1cI0SHGE6mTNuLaUUUjnYH4Be1Z
         sM25ZCMtDi7y2y7/r3ido4av5JQJpG7qtCcdRTyjWgqlqBsPW6tHLBoz6xngGGoyDOwK
         Odag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074875; x=1796679675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xR0uGzAUYeHXizmB5gz7bk72g3HspvuhaneBRWP5Mw0=;
        b=DMilFtwqB9FMLhQFtKkjK2WyYjqVWMHg81SSJ5li9UFg2zAJDoKi4JnEOORB6PiwaB
         /wRnYuqvPliLQ6HxHICj0oAE8kPStA+huQJqtMP3S3KznkjIan+ihJzZsGPYT0eknzJK
         BhdNM1J8cdE+M301D6CsqXP7ju0Dy/2zzjhquNX6b+Ki9SiJxyOs6EB0x6qPfrI1PqGI
         e9vIMChiHtEn2v32MTCEfQqfZRG83/EPZLigVO0fYEuOvIZw3yE6OQpNU7Jig1RJH0FH
         Z9+AxFO+diP22t4wmdGQvdyzupPpiaQOYWPvfg3HBhZ9U1s64NjHB/f0o6ohFqHWYbk6
         UMpA==
X-Forwarded-Encrypted: i=1; AL+hErFx2pNbUrGP2mCSZbo6LfsDBY/dLjmMhumTtN4CzCLIvutHY2M/W0HhMWiWEzBd1J74RfBuZRAhAilGpQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z95ghlUwn00pfgc0ES/UfHJjFD7O8mXfGM6FlZMQ7DaGe1EYz9h
	Gzixkynudm4jJjU9SEGHx9Z/mo/UUKCktj5/RTY7sNDA2b5q7klHZ7yc
X-Gm-Gg: AZFdTZeWeW/Fe1TOYQ1B8tub60s54kX8ff10UZDTfz/EM046imYQthC29F3aC28ZgQC
	XPq1q+5prlvh8WHTRn8iwhwEe1njiCl4qNej69d5FaalpQkm/tM5u59YKd+PZu1ktjm9L4XlLhk
	DaE8q0L+jFuFrFp8BzD9y9owEDAi2MIfjY7aFETmQxddGooWZ1xhKKcvC1smPnPyKlg3XZ0mhec
	O5Rghs8TwGNszTnePZbcdTk+wZmJewPLL3O3AxpMhXP4wj7mVtF7BGYxsz4UIvJv4XUIraz1wOs
	3VRuSeUe/1wYhliBPAhJQsz9c+mDr1M5ZsSzVgKAd/9Xhq8KuemHo/lJyMxDnaAyoFbipg6f0J7
	fY+jmT7fOYbtp0KxzKxVvjlFBRfVJ+LaLFHAMFbdhpFp2m8Gx1wG+IK9WdG1FTR0ByWFQAdkyWe
	gAyxzuu5u4vGV5MRT2gQG1COVhTGReXKZ/DPephw3J/lsxaLPItPN/einyvqdgJ2i7ePsI9pZPd
	nmw148r9gMphZn/d/irqR7kS1OXtwfRVmdpHFdV1uEqKIt7A54MCi8DraIgYLwWRXot3PAqpAQk
	4Oxc7onI2rQbsTA83fzv+3sJUVUIBOf2W2y3xfH/x9/otk6AxH70+KevxOkgBOen
X-Received: by 2002:a05:600c:674b:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bb8880f267mr644027945e9.7.1796074874751;
        Mon, 30 Nov 2026 13:41:14 -0800 (PST)
Received: from raviolimobile.tail5f26fd.ts.net ([80.176.161.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm969008075e9.8.2026.11.30.13.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:41:14 -0800 (PST)
From: Fernando Rimoli <fernandorimoli11@gmail.com>
To: Benjamin Mugnier <benjamin.mugnier@foss.st.com>,
	Sylvain Petinot <sylvain.petinot@foss.st.com>
Cc: Fernando Rimoli <fernandorimoli11@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hans@jjverkuil.nl>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] media: i2c: vd55g1: Two control fixes
Date: Mon, 30 Nov 2026 21:41:09 +0000
Message-ID: <20261130214110.1371891-1-fernandorimoli11@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261105004907.150545-1-fernandorimoli11@gmail.com>
References: <20261105004907.150545-1-fernandorimoli11@gmail.com>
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

Hi Benjamin, Sylvain,

Gentle ping on this series. Both patches still apply to
media-committers next.

1/2 is unchanged from v2, where Sakari found marking the controls
inactive reasonable:
https://lore.kernel.org/all/aum9ooVly1Oq3phM@kekkonen.localdomain/

2/2 fixes the subdev state running without the lock it asserts, which
goes back to the driver's addition, so it carries Fixes and Cc stable.

Fernando
