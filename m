Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063426;
	b=kSIk43v7OekQQrIwzbjM0nf8pdtOnHP4pEhXHdJXiZ0hSr+tgHDeUZ9NzSYortOl2dXq
	 7gLDDm91vx+TGDpPiUiG6XK9Mz5XAReUh+mrna4U8FD6t7VHQPKxVyWuHyIndAN5Zf5SJ
	 T++5smz8Luh8wYndw+xR2PvOa8130MSnU+syPlnoMmQEOGegbULS1EqjnqX406fZpoMzz
	 LXsiRWudUi1ArqydgmPa/VCNJtCBbE1h+NOUjClgq09ztJsbAaMEV+akKMM/2XCq3k/SO
	 ptENCDn6vn36fY2SybsMqCv0uLFP5HdwMvq+z2NGJGjLNxmBZreuS+H3H2MPka+HV9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063426;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CdeoI7ldXl5Ct64md0c1rkPQZde7mDV+gauSkhhML9E=;
	b=uTbm/8y++59GO07vkJg8z7L+vT2S//TUXBHUg0IuS09Pwi1zNG6bpScaN8lRtgEC3S2V
	 CZJPho7Q06xy/T9Sd+kRFgvx6ZCn9gbmuBM5IuqTrJZ+Rqw3S9Al4VfTZQ3nN6bm3oKvS
	 V9Tu+L0icP3/MB1z3qKlpSja269aK2CSarqXuNvljKDkcfsu7KyckYdCEl8UTChKQzndS
	 WLt8xFCmEOWbGRIfUZtLsgYvf2aUvhdtvZy6Qcz8n4QCnaDrQDRgean8FRkEF+jYwPnCT
	 lRxt0lj2N4N9w8eOvrinFCsYPGVnjZcZuGt9HMyZ/I0sHxSDdBfWA3nPAKc3GEyNGAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gcnQBsTK;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31171606A333;
	Mon, 30 Nov 2026 18:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31171606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gcnQBsTK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063424;
	bh=2xxTJ/wrE4rJ/ie6dhh52t3XV3rE3NfQXWUiM97deNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gcnQBsTKL666eBQ9sl+euTNeAJBKsvteoQqi/aTesLdu57gj12/I3OS0tPj97S92e
	 H9MzRrBTj2bgVlgHBXouMxRAmaqxlC2/yzOKDewrPy9BiBhRvNRM78sPjVkFf4Dkpe
	 nR4OtrMb1XPCgQ27d7KMoI1OpNcglbwUsmPnrAVQTPz2l5vp+LdFx4vHuGxfVHGYTe
	 4CYSaVPbBKJy9Z3iWxihewmSSwbxH20q1ey3fG1ImCM+4oBwYfhZYb0ArArUeJEauV
	 ZOzfGRrDC2GwDM/A2ZJRTu4U8S4wMeKcNrTnwtCvtY6oL2xEvER/1FrmoGtzYPueSu
	 nlSApRsHbhVNQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 107AA17E0A80;
	Mon, 30 Nov 2026 19:30:22 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: neil.armstrong@linaro.org,
	Alfie Varghese <alfievarghese22@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	gregkh@linuxfoundation.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	error27@gmail.com
Subject: Re: [PATCH v3] staging: media: meson: vdec: propagate devm_clk_get() errors
Date: Mon, 30 Nov 2026 13:29:26 -0500
Message-ID: <179606297681.348956.8298737215020804453.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260717030559.167-1-alfievarghese22@gmail.com>
References: <20260717030559.167-1-alfievarghese22@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Fri, 17 Jul 2026 08:35:58 +0530, Alfie Varghese wrote:
> vdec_probe() hardcodes -EPROBE_DEFER for all devm_clk_get() failures.
> This masks the actual error code returned by the clock framework, such
> as -ENOENT when a clock is not registered or -ENOMEM on allocation
> failure.
> 
> Return PTR_ERR() instead to propagate the real error to the caller.
> 
> [...]

Applied, thanks!

[1/1] staging: media: meson: vdec: propagate devm_clk_get() errors
      commit: 0f812d946bd6a9a0f2a7912c566ba4b5c746f67f

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
