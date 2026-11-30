Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063432;
	b=ogoDyAQTMH+TIouwgo0zmV8Bw3zZPcLbIP+iZ0nEUIyO46q/HXhSVXGUjPoBCBtr0CPX
	 hpd/StGWtEbjtGxuZ1lJszaRz52x6wolQMth84DQq/d+EKDcaTxza7eDtPJc5m224/wnO
	 Omf1KPq8Bl5gl+wFwGkT25W9SO29Bc3a1PWWoOlOJf9jFjc6qZaXlpvFQ9ZC/DPI49d7k
	 hSWT78ep+y5eDP/5nnaQVVe270QwJ9bfgKTqNF4rHT48n86/Yxx/cJnZvqNthugP+HD//
	 HgbvzITHWJccjmscSdU0al/r1dkTgTwNLDwzLYYWYFmoN/pfa0l5koN/C3FXyabkiMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063432;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OVA7Iuwq6nrP+6NUyEGn2hP4WcIhZBNx85vO4gU+ljQ=;
	b=V+grNoHOtO0LEzkORzKgvKh1PMbzO9opGO1thTcWab/Clgc46hBvDQxGkGLaXJwU99Mq
	 SHiNDwVBuk9WDoO8YHJw1DchbDulRnWNlM5e70+nUfT2+9E/Rf8s70OCyU2Q7Vypx8j0+
	 F9vphbYyy+y48pow0AZOLzA4PyiuHas61YooJ9oE7TpYF6bB+DicSxGeKQu40B4LyaRC1
	 szyjqcCm5T90WkKgtOUeaGa9URKHWexhBN1k8hDHit1BSruLtxiMrvLtmglYAzVGwA3Dc
	 NgGiiSLyxKajcUbti4/JT1KpxWK2ydMsI6rILZGHSdgfNv8JLR2xce1PDjp/Bs6yRgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lNUxyVko;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0581A606A6A2;
	Mon, 30 Nov 2026 18:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0581A606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lNUxyVko
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063430;
	bh=tL15zHHh3h6XGW85aXIpcboQhtxxjv1v+R/wTBe9uG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lNUxyVkop1Rlc8WTlC0QoQiQdnv8pSiQrooF/JAYq7iSC2SX4rJApQFLBhGwG9H+L
	 6uEkCVFs/mu4pDK5QKmlQX4JP1XhT4HHNNnX4yki6c4pBf2woU5lSbmbu17+xmQcIZ
	 fxn2zOz/65MpS9jfH+JyBLCdMm1c1vcPTxIh2/VtaBfE6bmBkQkN9G19em0ubphs1B
	 nCi3n8/0dfzWoJXaBrSp8ZTcPrry9OHdg00wVGgspFYJpnPNgBp7TXOlrJfGSjjVEg
	 P2Q8OR6is8MqQKmpgLM3M/y5MzFmzGJPMTlZ0ZSpGbjx6ZNKFlXA9J3fXAM9JKYk+2
	 Sjcg4ykELCpEA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2C10017E0648;
	Mon, 30 Nov 2026 19:30:29 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: p.zabel@pengutronix.de,
	mchehab@kernel.org,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/7] media: verisilicon: simplify auxiliary buffers allocation
Date: Mon, 30 Nov 2026 13:29:29 -0500
Message-ID: <179606297704.348956.12065601004868714594.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123095905.60622-1-benjamin.gaignard@collabora.com>
References: <20261123095905.60622-1-benjamin.gaignard@collabora.com>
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


On Mon, 23 Nov 2026 10:58:58 +0100, Benjamin Gaignard wrote:
> Verisilicon stateless video decoder driver allocates lot of auxiliary
> buffers to decode bitstreams. These allocations duplicate a lot of code.
> This series add helpers functions to allocate and free auxiliary
> buffers. This simplify the driver code and will allow to implement more
> easly incoming feature like disentanglement data buffers from mv and rfc
> buffers or adding reference frame support for more codecs.
> 
> [...]

Applied, thanks!

[1/7] media: verisilicon: Add helpers to allocate and free auxiliary buffers
      commit: 6a61e6d2716cdea3a2c75e8f1c174b3f15367a1d
[2/7] media: verisilicon: AV1: Use alloc/free helpers for auxiliary buffers
      commit: 09a169e53419f7b4725b34788c64d4a05b165766
[3/7] media: verisilicon: h264: Use alloc/free helpers for auxiliary buffers
      commit: aca0e3cfc820779d2deec948978b4fd1bdc62c25
[4/7] media: verisilicon: hevc: Use alloc/free helpers for auxiliary buffers
      commit: 8594695f3643a76f6c0127dee638e15100adca87
[5/7] media: verisilicon: vp8: Use alloc/free helpers for auxiliary buffers
      commit: f5aa58ba4d99b1d24e993cf4dabd96427d7a7855
[6/7] media: verisilicon: vp9: Use alloc/free helpers for auxiliary buffers
      commit: 5ec2c6f7155f9409e731cf2383c5946d5c31164e
[7/7] media: verisilicon: mpeg4: Use alloc/free helpers for auxiliary buffers
      commit: c2fb5a35533fe0f2afb11f43040765dfb4322b4b
      [nicolas: with subject "media: verisilicon: mpeg2: Use alloc/free helpers for auxiliary buffers"]

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
