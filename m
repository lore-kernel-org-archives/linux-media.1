Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229539;
	b=UtidgtqhdWVD2k0gWIPRq1VjKl3RVigjTVWvZ/TLZ51a1c1zVpPlRpzyqT8qjS//NKiW
	 Hvqq1LcMYfNr7/ty7X3vIk1EVH52hpMatoY9zwhyzMALlzCDC3j8k6xufqDlT8WsAOBw/
	 bXB/OCHcsHGdsqY68VfsvXhZFzDXV5JMJXgBy/sSyu9bQMxXvEa3Zf5QSAE22Wx7LVsxd
	 bpckHYbcynGCLbBKnTs4sMUZLJf8nlQqSqtjDcSbwJZKDQX7RjAp6DAR/O+HcyxOnSqRN
	 exSwRJ3gFWduTPsEIlDdqX0lkuhVFwx1s7IMMIDRwZ9Z8U2xidisrtt3TJBq2oyfpog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
	b=WApTQK37C37lkKhFIY1XS0Yffi6brLCQbt3nKrE+PXdPxU4sZbZZzaOzA5JkwKvxSePl
	 WSm42BKq5uei7jhJSSNb5erSSXA+cR562GISMYw/uqaTDyEuOnucNM6Q4vD3IbhO4Vw2e
	 Fw9hS13V8UBK8YEczqCtCTW5QDLWFxIb/TepbwZG4V1pFHk/kNUOAEfLi32KRPvgmEgh/
	 Bpe5tCEh40pQ4U9Jo/fhQNXvp58TJ7zy68y+GAPLokRQJrbtp3OVEX934tb4pxYipg/gH
	 i5x9Y0SiiN5Xys+K12IbMd1E4YXLbwOCW8iIsqdUIdYxFjJW54w7UlH9I6vyfKRBHfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3YfkJpI;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E909606A330
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 16:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E909606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3YfkJpI
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so8357274eec.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 08:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229538; x=1796834338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
        b=p3YfkJpIW514gbmm08lEtZh/6wEJ0FVC52GPnLd+XauKaqnzMAoxYQMQcVRmi+0oXY
         JSyj8uy9jkynmoANsXwlcFYmCr0NDF+31ko9YVGZ3MPtuncj1uFZth3+spu8aAAWNLTd
         tXxpkAG8MapCWSdO93hgOICecCEh33iNtW7BPT0MpYMYLKwSnzoA8s1Gw+yThuc3rDaN
         VpzweRQBQ5VDzAX0qjMwu911o6uQt0BLi3MLM7MtbbDwwFFCnDF5dLn5DxJq7il9eFZc
         YnOqHLkdRwE3xX45KY8yxm/wew1HTgXe7nwOzFBiUwBS/CjDY4l4sVlju/FK1sW5DiDt
         /S8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229538; x=1796834338;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AksiAhdb6ChgnobwTwQPYQAr9qMkyPhS7JSqmHIhX/4=;
        b=gVHp+QHa5DEYW1rMUEggIrcoxuGk8zPCBRM0+NcbwZsXgfK88NUVy0IkfeTGXg8nSo
         0DxBKazBRZf0r3UMrdR8d0DXRYeKG34CawZtZflC3kZcWUvmJWRkuDSW8Yg6Do/H7b83
         F95W8/VNHW2cxY6yp+tyGQ9LClMqi5ejXXo/DVQLIouZVCTTioUiutpg0cX3pk3v4AEu
         H23w9px/sFoVtnWix0IHu9qJze5ShXUozk2ktTtbARSnwE8cOG5WHt+8bj/C+IduRCSN
         74yRiMI72fEzsDRK1FFMcmv7gq3xwEWf4q+J7W9ntxkPXlDux0BjCyGtv2VDDhyzoelq
         Hq+w==
X-Forwarded-Encrypted: i=1; AL+hErFGUXw/8BkLQkqkRG2H2NduS8+u8lKJIGYX/B96aJDI+J3BQAJppUOMONUSbwNV+TeD9rV3XXlIfCtQug==@vger.kernel.org
X-Gm-Message-State: APuU4Z8QOlPsFqKvp7FtEA9Z+MLej1WBM54zKvQl+xwKRNNF8YBwJzDF
	W7c97WzVK8H//4LVYYfRXnPTssAXUW0jlzJ59xe/YeQYofJc+D3LUG+A
X-Gm-Gg: AZFdTZcs0dMk4ypJye5KYGpXZoLkTCnyGwGP98ApKvufMIw89CN5ljlwpVC0Qvm6lhw
	SIuZAsOYKiCjM82SJG75kgT48vYxchHR5NviraH/d+ebjjjY9HOTjPY6ZDfrTf3F2AYf+8/D1MK
	Zq7B0lu4JmGalsHoDNG4/SawyF4c54tKhEdn7V1V4QGKmaRBeb2hFbcGi8O5/NbcPFg11FxWEPj
	k10X8TR+CdwnWOSnX4VYL8/T2HbVwE+dDFI47gBEY3Cws1kzYTA/56n4AcFxQPjMPqsMagOt/Uj
	o5zO26IOKYl3x6TlhqLhUEaxSBYuZqg7CeykL9pb0PljvANMttA69FzeUP5BjChElGlyc2/DwMh
	ZGzU8DFKitPZyeycZwDEGKeXrjYMmHoPCoa01L/fcmq1A08QPGNOib/0/eSaUarfjM1ePHXWyk/
	dsNhX7s373A7zluHFgcO+TSAEJoOMyqbau92MZCmXxH4zylJ0ygPGw9g6PXSOmc4Z19X1ICamQF
	0w2wuai6vs1iT6WAZtWS6FG9cY7IL0ZSePfeJhcyEtK4xKrEPwRX1YNJ0gFfNJmkgCGH4WmnPaU
	o3RxaaN360+NdbCkLKw+QjT9wy5IEn6nvhvlDo9NyOAH3w7nLglZzLixcbFm1X3kCrXcXSa3A+c
	Pc8Qt5guXM1X+lQ==
X-Received: by 2002:a05:7301:c005:b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-386a0c0757fmr38947337eec.20.1796229538019;
        Wed, 02 Dec 2026 08:38:58 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm62969704eec.4.2026.12.02.08.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:38:57 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Thu,  3 Dec 2026 01:38:31 +0900
Message-Id: <20261202163831.743683-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202162645.GG3157946@ragnatech.se>
References: <20261202162645.GG3157946@ragnatech.se>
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

Hi Niklas,

Thanks for the review.

On 2026-12-02 17:26:45 +0100, Niklas Söderlund wrote:
> Nice catch, but could you move the magic values to defines, maybe
> something like,
>
> #define RISP_IO_PARAMS_HEADER_SIZE 8
> #define RISP_IO_PARAMS_MAX_PAIRS ((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / 8)
>
> And use them here?

Will do in v2. The check then becomes

	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
		return -ENOMEM;

and I will also update the comment above RISP_IO_PARAMS_BUF_SIZE, which
says 2048 pairs.

One related question, also in the cover letter: risp_core_job_prepare()
in core.c rejects the buffer if

	pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16

which is 1023, i.e. it counts 16 bytes per pair. Should that become
RISP_IO_PARAMS_MAX_PAIRS as well? If so I can add a patch for it to v2.

Thanks,
Hyeonjun
