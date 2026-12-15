Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354671;
	b=jzoJSGSLM0ObpvnndWC6BAhNuMGCZnChT7yv913JC0TUPlJDPolpnvJQRXB/HXgaArOd
	 wp0K5K6vVt9ghMA+s/KgYbEMOAHhdeWzhIB0VR/5QIc4gMD57/RXAST2HaIz2tBHe8MJY
	 MmY5UiK9jhWJCsMISksTUZUbfDk0R13a7QtfZPK0GivK5tZMwkN+dkrDSOQ6XRX0a25x+
	 0iXmF+aPHyMbqX5HVkZbHYeYPD5i7Omyw27y9idxBHaigS6yxQKF+8vTqP78onYsVRFeS
	 YYQndqHafX1WHZ3j/e0ykvv6awTZIlwBP7f5+PF/XoKSGr0ePdq4knYboGkdAD5+B+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MLRZQ4+83JKiA97vkC3Ijmdu0laD2lPVR4erFYschqk=;
	b=ak5RpTUmJ6zn43pHVoujrtp8mFtdV6Wsp/WZKIm9uqzR/ey6iMNNjU0GiywKvnE35nxv
	 BlIWZmOPd8RrQxSfm3Ukwd9i/B0XiL3Nnt+Nm07Cg5p3lYUzheymcBitSho2fA2k+369f
	 gyNVB8SbyGo26dFm147cagHNfrd4bpJPNdRUwb6IFw/P5kZ4JEXi0u15CP5uWQfzlCDvR
	 M4pPT/AgZJ1lIjq/2W8AkiAESBuFAR3uBiwCCLJ8cOatpLrlREKENm4ZOw83xKnPZLrhZ
	 gynEDIW6V1KyRvF736AM/dit14IYwxcSeBtdYgWBknsYW8/hTWdR22MoLvIe+mHSQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIonQ8h4;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC7A606A32E
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 17:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC7A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIonQ8h4
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1344292c88.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 09:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354670; x=1797959470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MLRZQ4+83JKiA97vkC3Ijmdu0laD2lPVR4erFYschqk=;
        b=MIonQ8h45DYe+cRqCrSmwiF50ee8LHrqShFlHbN3HhX1/uMaLqae3wsNg62MudqZQY
         vsrleFXEVx/DiZ5w6KR9iRF0zTr2g/jwXrNGSzKFGCWWY0ur5UW3+K3qD9kSiFm5Qvvp
         81vveNfm+/BsqwaHadD17+XwoSGVSg8FvEwsK2v3/cbz/sqD1COMLqW0+5XTTmjmEtry
         IAB+GU0kH7J7u3h/NbdN64dB1mYiC1P82BcOPEvnmotbNMepUdhPbOis34mg2f7jGjYc
         c0N+X3sQpG7jZN7SlszmIUtr5hsGx6o+0neIrEpvUIcP6nSSpNBWOVafrTBCCkXPuis4
         UNBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354670; x=1797959470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MLRZQ4+83JKiA97vkC3Ijmdu0laD2lPVR4erFYschqk=;
        b=ku9o1oJvsnzLvyc8hZXD1oKkb1IexEzgU5lFhwYkFv8d5WUL33+2/ir+V7Y/n0fQxk
         SraZzezjl9yz3jwfufsRBTWCP7eQBH4jSW0HY+taUpTTaj4Vo3egF6hrM0aRbwFPJZ5V
         wXDFixIIipLh0lO4+fUrOL2uTlYCBxpux9cSjYemGyu7xlavX2taaEqnplcslodiFUJd
         3Zm36nwTAfKHZcjG87b/BZAOtJYfOsldG4fR6V5Z7TXbgbT2FpOWKRbujQZ7K9BVxBVs
         6Qj1NDSeaNM4aDE3tfrvHP3J5Oj2+SrdJ8LjFDskW4SLcAML2HMhtwtMOwv9OicPi9p9
         6eyQ==
X-Forwarded-Encrypted: i=1; AL+hErEfbi4NjC+xBFwgqPl9ihBZz2DB7ZSHIUABy2v2NyNWaTGSU62iMHqSKGnuZw8UTGulP2fdPlLmOFS4qw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1R/BGfYH5Kz1yEb6xv+iWio7DAF3XxrdDozjew/U3JhZ0ZX4k
	zml+i48BWwWQneiOJ9/cmmuf6r+RXdmAuWodEZFOdB7QYKMBn+OPd9ic
X-Gm-Gg: AZFdTZdlWp65K8blFusewWiHWygfiEE24KS0E03PoF7KuYuv/NfVkAbOfb8/M6oBk3X
	6eQC/tg3pzRYKv9OFYBoq2E//jjDXvt5lvADNAsi4fwrZnxhbiHj9xUljHSaDejXItleaFovSUx
	OCVCCDhiGqV7QGRJQvYn2aaypb0WlcQr64eeEu9LeY3vv3HwmIf12EuN2y6v+ak3CMuPPARM+4t
	xn8O9aCfSqJJvjyInnUHdXskS7wDnjfLJN6dsLOJoViLNAxCHKkzyX1PM+oQqbDDTN5HSfpeLDH
	3F1lzvcLs8z/5tDbxavALVgk/W28bOrBgiE1JYPUwctp1octYhpABQCoRen02FiBzkm/ZdEBCM8
	fCUXvUJQXnnqRufaDpAt+Uk7gFCHivOQknwhic9zBsas/Hhm4WUKwUOeAi57bg5Mp7XejIjUSBo
	bPkKKhjzrm9mW1WayftBcT/oI04I1sZYmXq87A3lILQf1KBW1Q9+5EjEgxrKkNzZyLcY9s96g2E
	5FzgfNHQSu9C2iLqRT9UF1Sc+aAEwSOVmD5pINOmr2KmIrXaHpHSzBjORnFsimePUa4A+gfaUhI
	VBwgZTiERMxGg/d9pZ/X8AqQDXK+73Q8q+/KEyXdGeHFx5kQXx+VAMSsHETTV+2YbfvGvZWzPQs
	=
X-Received: by 2002:a05:7301:686:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38a40b4f8camr3811036eec.30.1797354669597;
        Tue, 15 Dec 2026 09:11:09 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:06 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 4/5] media: verisilicon: Restore the encoder raw format when its reset fails
Date: Tue, 15 Dec 2026 17:10:46 +0000
Message-ID: <20261215171051.2074901-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-4-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-4-07357d84a64b@gmail.com>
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

On Thu, Nov 26, 2026 at 05:00:56PM +0000, Arun Iyengar wrote:
> hantro_reset_raw_fmt() sets ctx->vpu_src_fmt to the default raw format
> before hantro_set_fmt_out(), which fails while OUTPUT buffers exist. A
> CAPTURE S_FMT then leaves NM12 in ctx->src_fmt and YM12 in
> ctx->vpu_src_fmt, and the next job reads the third plane from IOVA 0
> (v4l2-ctl --stream-mmap).

Hi Arun,

This is what I hit on the RK3588's VEPU121 with stock v7.4-rc6: NM12 and
YUYV input faulted in the IOMMU near IOVA 0 on every job and timed out,
with the same v4l2-ctl --stream-mmap. With the series (v7.4-rc6 plus the
laptop's own patches, Sergei Khomenkov's stream-limit v3, then this
series), 1280x720 NM12 and YUYV encode good JPEGs: single frames and
10-frame runs of each, and a 50-frame NM12 run, with no IOMMU fault and
no timeout.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
