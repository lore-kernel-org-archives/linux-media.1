Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063454;
	b=2ePxJc/iwHqEFjEWLf5uExRNS9C37fAcUdh9zFMSPqTQ5t1kyEVGxhevdr5rbkipF8tR
	 amwueBVpbkhHttr8fQ1sXoRUhlzKOEemc0cGN8XRbBfCmCSDpR/xog1aIX3yHRGhv2SXB
	 iSIiyqsjWVAArc1XT4Z70Pi0TOZIEvLWQ/2Ongx/QcATMFSgWPrlwEnyGrbQ+3wc/wAYH
	 NTsuozNNPwOLlF+SGwKpi+KzbbWEDkk34eKbTe7A7Xh7oNeRO+TrD6gq96mdVZKdISksl
	 wNNc94b+0wbM79It+g/4+jloGGpZYKsPQsNFyImoJIc1ALPCp/eXOiudhzsAHGmhLxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063454;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nF6jQ6UO4hKJ5Z4kDMHrHBSnZfGG9LleWQBVTLh072o=;
	b=kU9acwnzurUvj+REwdRa9blEqFZMw2XOKS0q/ynz+zFuK3qdnxe7zl9+aHY6rkE8ch+G
	 cCYdKn8yVVdZ2GV6J3iOemxtNAX3kvMdWg+kWGKvbvXr8G+xhnCA7TisWQnDm7dmzsFBd
	 2fDMWWltR/LA+DSZhqEWBmly/YMAnX3K1I0lQLFi09Q9Yna5xbHw2l7Fne99F7Iz5oNSo
	 CZ2Fa3W3w0soXSHsEgXHUx88Ro68ja8QO59y50UiESKug25k+jJ7XcTVnrVBkY6525wJy
	 AYlhuaGSkTtqoL6rsA7aF3mOwYIMhQHFqofsyT7MUMkeL4BhmJsxCm+27+4nnxVWQVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="g/K9mWy4";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF202606A331;
	Mon, 30 Nov 2026 18:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF202606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=g/K9mWy4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063451;
	bh=3Sf8q8WjJmO/7t6kUU4tGkQNP4+gqwl0AdUxLehtFbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=g/K9mWy482KTS2TEDv0hUJ7BxYJo6KbEtEjh6aKVGnnwbIdxYpp2ejvgSGWsFoBAG
	 fh0CFEdTJo6YlSMc8//tvNh3p1aazQtFpFOHBWbXy/pGag/eG6gq5r2ZR2YbJTGsQz
	 +yaylYvaymnIPDJ1MBJRt8oxIcL1bz4J/XNsOiKr3PimrBJNoIalFddRMOsrOLsFdl
	 PvlQJ8/XEgbqQoKFOxnSIGYM+TvJqMpKokxkrQOypGZraOfkaswrp7vplEcL9xwITd
	 3AdRRP5NYMY3iYUzRw4dNJii+0eD64sjssSQP0PYnukTmNNh5XdtTX+A8ut/rHEYL6
	 vSBsmBkkBDMXQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 8F26317E0048;
	Mon, 30 Nov 2026 19:30:49 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: sun8i-di: Don't sleep while waiting for coefficient access
Date: Mon, 30 Nov 2026 13:29:39 -0500
Message-ID: <179606297702.348956.2582925171852177076.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104185930.885203-1-jernej.skrabec@gmail.com>
References: <20261104185930.885203-1-jernej.skrabec@gmail.com>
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


On Wed, 04 Nov 2026 19:59:30 +0100, Jernej Skrabec wrote:
> deinterlace_irq() calls deinterlace_device_run() to start processing
> the second field, so it runs in hard interrupt context. However,
> deinterlace_device_run() waits for coefficient access with
> readl_poll_timeout(), which may sleep.
> 
> Use readl_poll_timeout_atomic() instead.
> 
> [...]

Applied, thanks!

[1/1] media: sun8i-di: Don't sleep while waiting for coefficient access
      commit: f478c1d4f2d00e539a15ddc6e435d5e49411f014

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
