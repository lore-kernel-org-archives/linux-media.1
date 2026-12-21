Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843456;
	b=dtxSfPEZCq+lhdshuwOlui2D6gooEpaabNcvioOOTRJ3kc5cLxAldo4mwSX7eeL47UCy
	 ltkmlMDq8d6TCnVnAduMXNoG8LsqgO6k/uPXkHJsQQvEepN15XlhhqXHopheQ3FoOHrpC
	 Ce6gvKwDL4R7LBDUayVVy0D15u/yk5duyLb7AvNMvKWLeU1M2gd+AZ2wKlmISmKmOpn0s
	 joyVWjQLAEwxSBTUjDjJbbgjrwvJ6qz65YoWjQBIwx9a8zpSKf36+mdDIWAeISuQUn2JQ
	 MD8gAWgFvLAW7opJHK+Xyga8oRhp7flszL7oekbTRU7csZuqjRebwGJDIuGbYDLk4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EsRppnWQBG1emEp1aw01u8DKK+suTfTWgyTFhQqG9uE=;
	b=xZCDXcbFx6qgy/+fCvzfKsVanM4oYnfnpEfOEusJ5vjd8bLla41Ty8zeR4t73TJhciCB
	 K3me3C+dSkifwGR2CvAR0Mxjz5FDqYUF5RVBjcSsSS929sf4zfoxesUaRT/Wcq8fdCVtW
	 UOqATPeNWU8+YqoEUES6uAP+sVa3Qi6JM3YpebNf8O+vN2NrNh0XzFMXXRceH3wkc0mzJ
	 W+Cs5jgneF2Ya+aIz1XzKk/xx9ZQYmz/Y1JoTv0HcFjPtbQkSUDc8UE5bhzRTFCGGndCq
	 2IUHCz0yfiDSzqHv738MxdWEeQNCB9ozOANS66r5QeaBrdlj+rt5efWt0b2iKPVW8eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC7gVpzp;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D60A606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 08:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D60A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC7gVpzp
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e647b688a3so1468723b3a.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 00:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843455; x=1798448255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EsRppnWQBG1emEp1aw01u8DKK+suTfTWgyTFhQqG9uE=;
        b=UC7gVpzp+Ylk9T2hALTVZoABJ8/2banxVRb+MBnPQYtq8B4ECXI9wnOeo5o6l5yiyr
         YD9t4KiGbdGHAcfNUBC6wmHbjFriWEk5XN22lwDm1NOexA5H92ihYkcV/Y7EnQuxLCoy
         uPszoKBYMemg+2NWh9tncA8TU4TprmTMpUtNcwwNRzraeJ6Qiq6HarZB6hKd8rjHBKHo
         9sVhx+Ojv7YO5yLnLOm2U9dMhtW4/guqbs5d8XYw4RlRJHk3zQ4/YWKznRIaroJAXFmi
         fBixnCOHk5QOdHZQT5MLCAzPg1K4cgihdHplEOH2wXRC+QrZYOwKTStiQfNzgH2dYE79
         N8AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843455; x=1798448255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EsRppnWQBG1emEp1aw01u8DKK+suTfTWgyTFhQqG9uE=;
        b=2hqvo5mRMbqs2olpFnBDLOYAn01S3/gCC4fTONCYaML/Nsa2jsBG4CZqxB0AHiCLoy
         2dHO/c7eAHQ5M1fCTm9Ysjejz3ejthGss8CQ4OrTIlECD3wJbZKyaPvXbzJFez6iUWkM
         h3ljfwhdq53UZ6AGfgQ0Vt1Jz25ecN3QIhFMBIdfuyuMdFLk+KowewqWRJCQfvS9iUGY
         PB66TA23PV/NJPJ9cYxIcH0EZN7jkrCEDg+Q5uAScKMkerOHgZ9s1DyxncXCTDXJegL6
         QBH2pIkDWiL6lOxlyrBblvCjb7QerVFMkWRAe8c2xmF/QIKqDsg33UQmv+xlMJZn5TGz
         V7ew==
X-Forwarded-Encrypted: i=1; AL+hErFGvQjWRu08vqjX95CQ9ydM+euGY3/f4/yrM0eZbL95cg8NvKhEZWMZlGc9Vjt1w4eT16Og1zwIxDjgnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpHwovTKsKqXyPsuTIDjTXebu5HuHwl/mbVTZxlvVCLwen6IAx
	XPs7bhVrlcCHskb/iSw6ASjbzTk1hVkblUa9jCEbSqjAAP+RaoShrzAh
X-Gm-Gg: AZFdTZfISJRV1nrnLbnEnOx1PZgM5vcn73KSrKvc02MTE8t+usktshxdz2+xc5s0NEQ
	Vy5XMWUF3usgqJKUIa0OqLpFNwsbgloQevlYrcCU7vgsUBUkVy5R+1q2qiZUtA49xHy7kpo+EiE
	Wnc9gkPMyW7YPrumuZONQq1YiGjHutBhVm5gwFDTYlYfsArINJGmCqrFch41pYEaCg3Ut4pglQv
	PvxKvBYdiAXx0dQuZN5LZ1ppdnhwLB7gfuvh6rZ9/CdOkYuu4Pj7e8zDVps5RoFkDrqMysFaVnG
	giivXA94HOz8AUCTvjOL15ZhjjaZz7MQ6hS7VLfYydTfgtq0xEd0fqXs65PWkzpSHv7yde/nl06
	7ATSTAav8eo7qQ0wfe/TTYTeLPNb2bBj3tuU1P75PMFcE2Y3C3TtqqCPTY+lJ9qZ1QxYLvqK3pa
	+8JNI2CrqIhQqXBZ95g/lkGtjKV6+MJQx30Pr84X/ij36KaPuRZE2WrVK440YTtKCijV8s+hJTd
	FiNQOBNFoDO34Zb66iUxyXFMywalfeD3JDTIOHyX6pI6zIsiEmHQa69RIuuEhGdD7pI/PEVwb95
	ScMNKMGiCfhzoWL8Ia1XmjNOsIImJIxuo1JSEdfYn1D31tfZ3OpYTszQrHsua2HmweDpalHddJN
	3k3U2pktUnU8Uur+2QH5cdZDS22V4RVvTTTpe
X-Received: by 2002:a05:6a00:92a7:b0:8f2:380a:6bec with SMTP id d2e1a72fcca58-8f246095c81mr3503387b3a.10.1797843454748;
        Mon, 21 Dec 2026 00:57:34 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm4819550b3a.19.2026.12.21.00.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:57:34 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3] media: s5p-jpeg: fix zero-sized downscale rectangle
Date: Mon, 21 Dec 2026 17:57:21 +0900
Message-Id: <20261221085721.203830-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261213023013.36-1-shxzhaosr@163.com>
References: <20261213023013.36-1-shxzhaosr@163.com>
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

Hi Shirong,

Thank you for the patch. I have one small question about the commit
message, if you don't mind.

On Sun, Dec 13, 2026 at 10:30:13AM +0800, Shirong Zhao wrote:
> zero-allocated and scale_factor starts at 8), and the header parser
> accepts a width or height of 0 or 1.  A plain S_FMT(YUV420) right after
> open() therefore reaches the same zero division without any S_SELECTION
> call.

It looks to me like scale_factor starts at 0 rather than 8, because

  #define EXYNOS3250_DEC_SCALE_FACTOR_8_8		0x0

so right after open() the "ct->scale_factor > 2" test would be false.
Could you please check? I may well be missing something.

I think the S_FMT check is still useful, since out_q can become 0 or 1
later, after a compose rectangle has already set a ratio of 4 or 8. It
would only be the description that needs a small update.

I have only read the code and have no hardware to test on.

Best regards,
Hyeonjun
