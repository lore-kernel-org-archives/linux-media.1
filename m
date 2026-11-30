Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063417;
	b=3g3oc1vVnJbuTlYPhhYCVaa6+Ba+S7qtklxMNRsFG+NBwr9NsSmGloQdYzqyDIWQTvTz
	 D2ijvxY+jWR9KsAHFkNUoba0a9yHqFwPogPT2LBd9G86ox1NHGeaInMKHo5YBM1VNdSn/
	 tZR0NbVmVo1EXEIzKMC+DfteZNGh57YCqkHDdwQY2qS47+iUKWOaK4aakeyLaXJEF8Qas
	 5Yeqi07hPW4WGjsd+JgLHbM7e1BseXCU/ZVQWlqKalQZi0m+b0BzoziJJ/qOD+J032ZZM
	 AydSGNLc5PZ/6LZR1ngtECumbgXkLyG8dZ8r9VrdhHwsnUW6tIvWR//r8/BlORWlL2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063417;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7KhJEYJQWh+Blt/zORXBzFBA3/u6ldAgvffxPYdJx9I=;
	b=u0eKfewoOkJ+PMGXjLJYEv5JlVvqjazy7RX8WdSh87/0woQTtxWWjrkG3C2mgNLJIBvi
	 mQhD9G+I6O38BnCx+5eOCCNB3jbhm/2ALcS4L9qX/RtkbhYUQk7TlbW1gIpNDfFD00DYF
	 za19q93LoqdUGhvmtSbctnrIZnBwStMy/x68hXMNoKXLYqmqvBE0rkR4IaoH92ZSxVfOm
	 WCrLLeAwk9UmCNsNMJ02lFrrmYCDT4fD2/zabExV9YrWn2bQG6r/JKvd6bCfrGFmpFj6e
	 KVdCa/lntLUmoMF7eJnTKBUSxGltkq1avGD8/OGuLu9/2fpf7eDWJ4bavdpwzv2K8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=hw1AEpuP;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AA7606A32A;
	Mon, 30 Nov 2026 18:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64AA7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=hw1AEpuP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063414;
	bh=95LKLnFpsjyodJ/4SWKGKC2UGYvg9mbmoqM8Er7qhm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hw1AEpuPC+Gh8794UYMcmGNc2HD9r63a6DAfQn4OAPgJ4WiJMG9uoqX4d2iHF1L6H
	 tRtFclmaDnAeVqBCPW1u511IfaOxW3JVuGjGp12g9V8zZXM9JhYeV0fKW5TWXHaAbp
	 KU9V107DjYUOPLCfpu7YmGxKdSE+E3hRDUUX/A7hIf2aFFcLIP369O/nnTgVu0BzOY
	 rf//QIfgLjIUKh+kfbb3VkOKJlYlMciHYiyAhgJYjN9sDF+yLC91f9pdDz1NIoOz96
	 SjEqz3lOcbRihke3o43EHVNsAsh8ordIxTRrQveQZlnqF4FMKKw9E1cexGDtIWxjbp
	 nFmZ09stIL5rw==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3AC1F17E0648;
	Mon, 30 Nov 2026 19:30:12 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Adam Ford <aford173@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: verisilicon: Limit the i.MX8MM G1 decoder to 1920 pixel wide pictures
Date: Mon, 30 Nov 2026 13:29:23 -0500
Message-ID: <179606297692.348956.2683847817212449638.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261119-hantro-imx8mm-vp8-v1-1-835dd9b5382c@gmail.com>
References: <20261119-hantro-imx8mm-vp8-v1-1-835dd9b5382c@gmail.com>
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


On Thu, 19 Nov 2026 10:07:58 +0000, Arun Iyengar wrote:
> The i.MX8MM G1 uses the i.MX8MQ format table, which allows H.264, VP8
> and NV12 up to 3840x2160. The i.MX 8M Mini data sheet rates the decoder
> at 1080p60, and NXP's hantro_v4l2 driver offers a decoder of that size
> 1920 pixels wide and up to 4096 high.
> 
> Give it its own table with these formats limited to 1920 pixels wide.
> Heights are kept so that portrait pictures such as 1080x1920 are still
> accepted, as in NXP's driver.
> 
> [...]

Applied, thanks!

[1/1] media: verisilicon: Limit the i.MX8MM G1 decoder to 1920 pixel wide pictures
      commit: 99a9689763b372522ff39a5284c64995ea92408a

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
