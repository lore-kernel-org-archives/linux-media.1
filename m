Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941161;
	b=iERBa/LsroCW3jwTV3EhE7SgE5GoRdcF15F0jn8SU63tWEsPVMV2soLBcSlCK+mJ/+GA
	 ouPuoUUZtAyhPyDY2hL6qT4apcDv7Mv+bARwdmmS+xLHw9dJqkm98ZIBu0K4Qg8NP71v6
	 GCkC8wpaXhRlqxjZ8dYAeokOC5lFO7euu4tijzvWuSP4pAdEHlHBWRNgoE18r6WJlLow7
	 yb9eJvFsm8eXRnO3GUo6nTfrpiEIQ1aLobAkTd4ODUFI3vGJvIMpiDJ6L5WC8Qsjgc9lH
	 PJOhqaEbiowh+EGVhUACc6HCGmvSx2dABTe5D0qosooC4Pwv1irSqMDhy2BBN6FbeaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941161;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ezLcURP0gdcCq3Ml0GobBgURnklWQcPB/gmY0nqSdX8=;
	b=DoWpqwPGVgqyG+VdPO86BWHy8Ya1iqHrHa88MUspwL0I20ETlYcScy7FgeJ6Mbok1Opx
	 BX15Yrh7IPXA2nPL6Gef/FzHFn6ZeNdICzjhFNTeiUaey0HyHR0ItfwFujvnJbmk7ufvz
	 aRbxGne4f2vsr9C56dxJ/MTkQ6lz6dYFEDlX6V7oqJO1ne/ijDuT0KBUXwtXQXpKMlYn0
	 DHIMztenlt68oY2KxglVuicnsdbUEsev9/DUK8sFSAXF34J3VSHD/SLW1WGSvjMWgXeK9
	 89lX2W9x7T44ZIs7MaDaNkcv2ilIh16bupmXb8I10r5U+bSNN7cH0W3lZTBVcydg23g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SOXcRZpf;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930A1606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SOXcRZpf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=ezLcURP0gdcCq3Ml0GobBgURnklWQcPB/gmY0nqSdX8=;
	b=SOXcRZpf/QZ5/Xui0QgwIy+6TKTid8fIh73JZ1kGTwEve1dFdglin5F38yrDJm
	/QQ3GyFU7BuVimiPp3sEDYwqKOgm0QMegJZAfQu/CRWDy3+FH+iQhGgrhTKMzQpe
	ed5FXzdPPH5HfZT5v2XR85JQjalnTzeZaMaqtTFbrwD30=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHSTaQZypraXHWNQ--.59225S2;
	Tue, 22 Dec 2026 20:05:37 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
 Jacek Anaszewski <jacek.anaszewski@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3] media: s5p-jpeg: fix zero-sized downscale rectangle
In-Reply-To: <20261221085721.203830-1-hyeonjunhong330@gmail.com>
References: <20261213023013.36-1-shxzhaosr@163.com>
 <20261221085721.203830-1-hyeonjunhong330@gmail.com>
Date: Tue, 22 Dec 2026 20:05:37 +0800
Message-ID: <179794113719.17.5450668276437355578@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PigvCgDHSTaQZypraXHWNQ--.59225S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrXFWDtw4xtw4kuF48XFyUGFg_yoWxWwb_ur
	WDt3W7Ww1YqrZxJw1fKF13Crs3XrWj9as8ZF4qqr10yrn5WFsrurZYgw4xu3W8W3y0grWY
	yryqqw12y34xujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUj9qXtUUUUU==
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hFjoWsqZ5HkVwAA35

Hi Hyeonjun,

Thanks for catching this. You are right: EXYNOS3250_DEC_SCALE_FACTOR_8_8
is 0x0, so ctx->scale_factor is 0 after open(), not 8; the v3 commit
message sentence about a plain S_FMT immediately after open() was wrong.

The S_FMT path still matters: after a parsed header has set out_q and a
compose rectangle has raised scale_factor to 4 or 8, a later JPEG header
reporting width/height 0 or 1 updates out_q while scale_factor stays
above 2, so a subsequent CAPTURE S_FMT(YUV420) can still build a
zero-sized rectangle.  I have sent v4 with the corrected commit message
and comments; the code changes are unchanged.

Thanks,
Shirong

