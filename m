Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798633074;
	b=g6n4NF5Fm5a+Ifj393TmaZkuezDoO+tvd+z2QtiJMH2JY7vzuUnqOaTrft4JUq4mt1VS
	 lPnNgeC09OOABSClk72ukIjpvEJPmi7QHR/jWs1AQmLPEHL82UfQxrE+czUHiC6un1iAd
	 5bk8OhDwRR0HWhP++ZTVdpgPBajsamxldmBjJiYzHFFDxS3lZKYQupSQqtlLSy/8hzJMD
	 L7C7VfsQ3A/zZrOSMdRFO6n1ZDtf7MsYDNPDZw81CFd42yuvF8u4c79jDZdvZMlotNEyM
	 tzIlKGetLk0nEeboVMMSl087tsECRw5pJeWDqzbxndXNgRkPnbsGj/DVEuxtSFBAyjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qAIwPooWZVgAw4yNy/1KdsVg5pUL7PAo46GTnR8yq6E=;
	b=2lnV+3YoAM0CacspUYdUKL9gHMwjydsjKQSZP+pO4jxHoVKdIKkOWNCvWBdlo3le1hHu
	 XaUGSraupIn2iLMHpeysI+k+Z5FBKxDAj0ug6/iOCznIbNAd2BYxa8V6YWbrcU+Lw58PZ
	 B+JGPrbqAfh6Phx0aZFbGrK7ID5wKJrsE2LTwIAAquAaqbyjgzSHZyPYNcQlKS5Qdpcel
	 sfgUYWOlhyb7824Apeo+tGg/DkrbwthphBrT3m7zGQbuvKL9mSE7sggEZ5OtPT44FMiOW
	 C+Y6VxZWr681xHuhVk0Doo9QRCrZvRKhnQ/2bOKtgNV82fYym3BbyWlxrgZ2gcpS8CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyNxGJOx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB9F606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 12:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyNxGJOx
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92480dcb0b9so7301736d6.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 04:17:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798633073; cv=none;
        d=google.com; s=arc-20260327;
        b=DM0qxg/EHHYSdOH1rk0G3bM0HblI4g/q0yIjcrIRKepDWl8AxBoJZKMAw0H7l8KBf4
         Day3b7BXyfk9vADskFwzcpWEIjoIx5NV+fk1eH58Kp4JBPAS0Jlg7p9s/46Fi7hf5Ttr
         1rgAjGE7S6cNgEYshEs9wE9W0CTkLcrwCT0IjiEUS4zZd6rbcj+NxemPTG6yMmvUF9C9
         Nv5s1qNsMWWZeUgsK1WNOQ3dOuDcP789VNzayxOqFgrMepOVA1/fQTBZUQu93AAOXjWa
         VOOS2ku7e9pOyZXfRd9IuXO6Yc13t/sbC0RCpWkvlw0MwNKNuZYRHExsZwk7U2Iz8UfZ
         pk5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qAIwPooWZVgAw4yNy/1KdsVg5pUL7PAo46GTnR8yq6E=;
        fh=qQU6L7JvJFv9M/vAw0UhpfFTM253CKssEVQmNLlRzfU=;
        b=mIEREh2W8IGAHkQ62Q0r0s217JwWYRVHZtoX0kvC8AzE/fidezqjKOMvLvtGL51Xys
         A0bz0L/SFTUisKpGCdNoQnX0nJC6NcfulxZqiWJl4oPXU1s+TUwMfBYiPJRYU3wwttJQ
         JzCw+EITI77LaopZnrSJeGvB0RWugm2c+zw8KR7/9kwEGsiZ4VMhQq1A7GSezp73UTlY
         DonzFz3ncYh1LZsWwdt5Q44Jsq2YGw/CyE64AKs9ut92gfJCmrfnb4SypYntLrehSD9m
         Ib13hja7LtJXWxz91a+T9Ef4U7sJuqXxFNLnCx5OH8Ga4GPzcUa+J+lxz50ZmNhPwj5G
         13yQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798633073; x=1799237873; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qAIwPooWZVgAw4yNy/1KdsVg5pUL7PAo46GTnR8yq6E=;
        b=CyNxGJOxy6arMLaaVtab1JbYjMy+ySfNgOIR+BsvYqs0HyTJNBPARIeocP7jQeG6Cf
         mDC/5hVsEgIO8sSoKfnSofRgDOrvoDToCoS/CTxpbvnuZFWw+/udjfWRj/tMxTtzUVO1
         8OaVN/M4kL4wA59CY3B+msRzWVVxUqqVJL+MBaodPxuK6rDpOcoU7v/G40I4acxeYHEw
         SWdg7Rg9sztq1L3j1p1ofyxsRBPva2NWSTHOhj3eIqBjfm0fS6OHduSn5QBJcdw0CYY0
         FxiBDS4PMNp/SH9INvNsTOPgcIPi35CJtYeloKcHwdqVcAKjmQkJheU5k0XDe+u4TTGt
         cF+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633073; x=1799237873;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qAIwPooWZVgAw4yNy/1KdsVg5pUL7PAo46GTnR8yq6E=;
        b=BzZyyHL3TwwxuQDHsE/l2DKP8308fqOlbsRRsjqCIX6OEmHZnPUOTeCP6GE11AASDn
         odIifuibUf8leHfZaaCXxGUdE9Whim4CTq+YYWjYQEndGibB6XJCOK1DzV5XPjxM5evp
         ORR6bpyS7Au2demtTCFI5HiY1VKQSb9RitbBkHWzd8fTIaa5JV8SAcwNi4928b1wxsAc
         IWn75zjaZvIxRzFIzAbIDYG4GS73AujS+0Ax6Yw9Yp/tCBwgQmz3Rsajrc+BRCis+XB+
         J+lMSJ6i3eOC+LB6kl2WOoxx51mOS6fpF67w3fLAY59UArOjwEjiMV5ZQD7kKxu00jWr
         X/sA==
X-Forwarded-Encrypted: i=1; AL+hErGaWSB2SxCT+E47DiBPA2nWqo45TEvCIruMoFW2XGtaLFVVy2W6UNslkLk8Lw0jN7RPzu1OROVZ2qPCfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHU0EqPzcizsyjFrmtcfFoV5OWRe6XMyfB37+BwBAxZlRcFBZhe
	AOCSIJQmJazYix4AVtnN6SBS3YfA2rZC7/Q0Ibbzhx1VdIYtgORU4S9+IFpp60G+QlvBJudnlmF
	Fjaur/VKC6OcbiCTHeLagf+Ds90JBM/vb6PD90G4=
X-Gm-Gg: AZFdTZdwUvrkIm8Xoh0XkEo6/ufft1A2N1u4YvkUdK2QmVGOslrB/gVC1XeLWNeUTNn
	QK9a/81v/sN0nn+Xdy8izAHyAMB9hP0KGiJ9hsK3F8L2B0g+OCs365Om3s+vkP+rTod9W//t5NH
	MI9dxjmwdpZuMhDlfz5nQW8Nbhc3lqy++DhyW4FofJL9rQVSKM8X3sALofI/l3DkTL5j7s9DRNF
	2TjpqiluYTdAEFudp6yz8glXQEkgem/B416qK4QU8cTKPR3YvZ1mnJQJvDRascM5sycXeucG353
	/oTSoMA7KtRsoq0LRH+bpNWJpwWIwvNV9dvn3l3VrJ2x7ruTaT6NuLHxfhEMvjHto8Als6s+fFz
	W044DwK+GRgonON36xL40CfwiCpi/HtKvhz/QGBmsWByhsMwFSPNDgGAktw==
X-Received: by 2002:ad4:5f8b:0:b0:924:9ac7:6f6e with SMTP id
 6a1803df08f44-9249fb70007mr633034806d6.1.1798633073104; Wed, 30 Dec 2026
 04:17:53 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mayank Raut <msingh2127@gmail.com>
Date: Wed, 30 Dec 2026 17:47:42 +0530
X-Gm-Features: Aa3M54rSjHmTWCrbwwqHaSAIfOH92yaMeSI3Pyfns1hxprpSanLzgmbr0Q4eaD8
Message-ID: <CAEsGsFnBRxub2e-dW-eBx_g1uCoc6FwGkbzRxN+O39Jk47V7JQ@mail.gmail.com>
Subject: WAVE420L (Amlogic S905X4) support in mainline: wave5 or separate driver?
To: Nas Chung <nas.chung@chipsnmedia.com>, Jackson Lee <jackson.lee@chipsnmedia.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-media@vger.kernel.org, 
	linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Nas, hi Jackson,

I am working on mainline Linux support for a set-top box based on
the Amlogic S905X4 (SC2). Its HEVC encoder is a Chips&Media WAVE420L
(register block at 0xfe310000). In the vendor BSP the kernel part is
only a thin memory/IRQ/clock shim; the firmware upload and the whole
command flow live in a userspace library.

Before starting any work, I would like to ask:

1. Is WAVE420L (WAVE4 generation) close enough to the WAVE5 host
   interface that it could become a variant in the wave5 driver, or
   would it need a separate driver?
2. Is there public documentation, or reference host code under a
   GPL-compatible licence, for the WAVE4 host interface?
3. Is WAVE420L firmware available for redistribution in
   linux-firmware, as the wave521c firmware is? Or is that only
   possible through the SoC vendor (Amlogic)? I have asked Amlogic
   separately.

If WAVE420L is not something you can support upstream, that is
useful to know too.

Thanks,
Mayank Raut
