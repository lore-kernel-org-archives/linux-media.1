Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493851;
	b=CHGOIwgXQXrwvafQEHqnWG4tnxnijpgqlheb30gRGw3c+ZNLdvYTdJs7jydrl+xVbaeS
	 dYk1hUcP+YnVna679yGqYa/2B7rRcrkqlSlKd/avIzjJlhhhVHBi8fzuNxYi+pxPwD49i
	 3AzGqD1YrlrX9c5L9Ur7V0/1/5p0w//uYM63FqfFtJ0g67ld85fPC8AkNlAczaQZGaV6h
	 hr1Jf5DcoK4c0I0aCCdBo95i555H5y1ecWyG40p4rl2hl6TFytSlwacMD/MLCwjssBRAM
	 PDGHvXJemZrCOuSmuTIlSturuS3jlZRsZs9XtJfFPpUxIG/q5SDDmn9pWpwaP3lvxqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
	b=cubB0ehgwJmRzeIfYLNtjXX1UNs2oKhj3QHjUl9BASkAjtxV3Z3CgKemmVlPkS5ppSpO
	 J7R/xJbRRUPIVhoEOJHbcZd8ATa/HOFe1LP0uHZotZQiqCL08RAhsmHhzLtcuJHk8jbGb
	 gp1CBZ4TdR56ZM6OCVhfLpyYRvXmtUAmnzNQ8rUJ2F9y3OMuHVNP19L/At5PdJgci8uIa
	 l+7SL07huR3zpzkZ3a7ypxrvtQxav+vi36wIOa6rbKIB7frEfQFJLekA5Z9rY9kvEYK/4
	 iDF0GGiXRTuyJ5I1Han7g081AkyqqTHnQCg5Uvi3G7mU8BmhvD4MWY9pwIR9TszIhbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hM7xj2NY;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BAA606A338
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 18:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15BAA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hM7xj2NY
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b016e664e2so2717091fa.2
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 10:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493849; x=1797098649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
        b=hM7xj2NYsYasNLmQAn0id1bcNUg+UjtEw4knJCVJfG+HgQXOdTayEDssN/V9TwcLvs
         liC9/OoIG8+RIPXdQl0LpALNmV+nVrYY3ksetP44F+5iQb3IFTBxjsBZJhelTImh22K9
         ++Z2a9DgJF8yQM9+qwCRk5E/2zAbwHG7BpHcqs0g8epQy00HMOBm3vIjpZxlc262enev
         2c4YpRwgDXsuxUHwXv3tyk8TAxYvXWTSnK8zGhAMexPpGG+DpoktU8Zdxj1j5+hlDNZM
         IFSzDTTKhykrr4FeAmHi9KfKjgqAZyQZn/e2rL/VKBFjR9046oZLQKLIgFh3PgtL6CE5
         VGdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493849; x=1797098649;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
        b=drgwjzCLBB2pPIzCPVARoFDWOxl/jbIitN/pUdpf4FlNsM5asDGvDdzykdjKlCd02B
         6nderQaiuVjl7pOX6fN59lFO2w9+CcUX/RAjzeON1d2mMboVYJ+V9/3gqkA0sBKhlYb5
         998SaWssaHmRyAK6nEZ5I4Eu/OwZkZgM6GTITHRDduhDoWeGbVBjudJ7yRP3FHtaI2RP
         /eplGLdLh3zRF2Bij5H81ra0H2VAdesWWPNwddwMK1psb4hSN+n4tCOIDyZZA4CCXEJU
         nHX2BZwhhBRSEGYRtbdFsBPOIlwBd38Z7y+6njAl90xiAJ0KXdrGqjixF+ctQS0DxLs4
         aXwA==
X-Forwarded-Encrypted: i=1; AL+hErHx+9Y1URErQsGWdTSeNIFD9ErrrI2hk1X2Bw0LXPqS1VSFpFSyp6C3Pocfl4pYN6+fwF5NWQSqQGs7sQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6azeT9kLLtgyCinRbKQV3dcwyWWp60GvBRKb0KPCtApwqHyhN
	TG+KYngRNWuUAo4uaVrjmp9CKGvbCTy0g6rLOyPjhMJkWZOzMVGrT4q+
X-Gm-Gg: AZFdTZfDwNuADeqGTOCVwDT/oZeqZm5ncyFSn6hRfspzqRv9W7h4+zp5ogN+mAbb6fp
	0q5wWBkyvxGt+Qk92RS5TzaAXIms2jpUJiPbFW4kktLpo0kmY4sBQNyJboq1cs3iXq+W6eLpLoO
	WxAcxe6Vyb7tB1r86Zf20UVdw5dL5IGMpFQAOwzB/NwrC3tjYrhfWakhfRpf0RBo1gM0/xPTTgp
	tsUuq8o5rDx40WAHW2YSXLJMGz7svh6l9iYEPeKQYIljDY1OKAtZnMoUjiaLyS+jVzPi3yQ94bS
	JyjKG7nPBARp5EK3Fa3cG4kkRRu4xtB3u/uOmeHeL21GyXzHQZGDzHQVJ251u/kiYLV/nr9Su2m
	58rlun2RUz+AE0OHHD0cv92A4fsG8SfU84GgsjpWFhCPh/aB9dzE632R3PEZQ+RCLyKwo3TyY6X
	eLbWCWkii+NpxTgagJkF3vP6gxH/2/Yg5JRCid+nrhwx3dfAPLUUYw/QQnNG8ZAIiAPMYgVcjbB
	/t2zul2AHfmLDuy2XrdU6GMC9z7f1a9PW2OsgNZrhl0N5e+AZu4d79qUYG6xAZQL4i/SO/Bci4c
	i/THGcyIodV1THWLEN2oXTh+BaIWVQzDSrCIBYHebRHIhq9/KPlNXL5UaqMP89AWhOF723pZckD
	ZPxZm6tKiGOsnpmrpoMQrQ9Qw/WE2o5t1s9d+qFf8d6Hz6c6bwg/tH3osWMbSwzGfTyahdTwkTh
	kRADfF3x4Nz6pontUOUtnDcP7xQaELx1o=
X-Received: by 2002:a05:6512:252a:b0:5c3:5fb0:8519 with SMTP id 2adb3069b0e04-5c386165aaamr1416475e87.27.1796493849162;
        Sat, 05 Dec 2026 10:04:09 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0036cb9f9sm20906591fa.5.2026.12.05.10.04.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:04:08 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dan Carpenter <error27@gmail.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH] media: venus: core: look up static codec nodes among children only
Date: Sat,  5 Dec 2026 20:03:53 +0200
Message-ID: <20261205180353.1404720-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
References: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
Content-Type: text/plain; charset="us-ascii"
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

On Mon, Sep 28, 2026 at 11:42:39PM +0200, David Heidelberg wrote:
> Use of_get_child_by_name(), which only looks at the direct children,
> where static codec nodes live, and leaves the parent's refcount alone.

Tested on a Xiaomi Mi 9 SE (SDM712, sdm845-venus-v2), on the
sdm670-mainline 7.3.7 tree. Without this patch, a few unload and reload
cycles of venus_core ended in "of_node_release() detected bad
of_node_put() on /soc@0/video-codec@aa00000" and refcount_t warnings.
With it, 15 cycles of unloading and reloading venus_core, venus_dec and
venus_enc, each followed by a hardware H.264 decode, log nothing, and
every decode works.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712)
