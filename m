Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063431;
	b=oFHaPjp1fmF8IzNdBRzzFyHKTVgBvaS+mlTkj3McP0sbfMwbye89Ihu9OfvoQL+GACQ2
	 uv2/lVYD18s7qKI9qwszuTv/o/yMKepvciq1yJwCBy+z//XF8VMBFV1sw3OEmYrKGwCWj
	 naDxyPpPkaB+yLS5YFvFfvaJR32PF+fAr+qv4klsR3ERvk+KnFFQpMB1AlrUpZKoRwik1
	 twngZHc3p7dGz5ywVeNT9XVvcWgao7xeQ/R8ZRU/duVxhH9fkLQxD6WQiPTKaf4whrrAz
	 4JEQocnWFp3B1pOicXXl4vtcFImVdoctHkMK6P2Y4wb0V9IjV2YOGj9NJWDiwDRuHcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063431;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fFJx7eTO70UZsIiTy+wCZogHKS48MTGs0SqibjXajTQ=;
	b=lbCOpwctJ8Xsh7XQQxFA3xtKzaiYHNahw76I3/q6PU10b31elBUybPAEdiumGK5W5crr
	 9WKpWyBMEzqSkn1Tj4ea9KQVgmK9azr15kIAYA2RUsOLe5CJv7Nt1TdKboD8Bqx84linc
	 0w623IqgdgkX8yPjBznaNnqxzv/oD/h/PcPOLBUg6/QGsEhuwA6qji7Q5aShr8H3HP6VR
	 gCFrmBMuEQdoKPwYHBTWfCeUsrAMLEW4NYq3AGIBK2kQRO3BMOT8Z9OZSJi60j4M2aCXl
	 z1c7QhGo5pGgyuu1oPIQDTPwrPBRSgRQbZhLVE/WqR7IQ/WNiJBYK0fiLzPlZjZUY8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="BNy/8hxG";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901CD606A335;
	Mon, 30 Nov 2026 18:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901CD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BNy/8hxG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063428;
	bh=WutHZxnpYKJU1qHo9ua8KQds5MBLfzJWC0nJ7nZ8Bto=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BNy/8hxGPHAyM99pg4QZoHxVXiLUyvoNMbQB7FhSeexDxpBpVyJ7px9stQXpYJEdB
	 JQmC9VuKb0LsR/Oq9axQnabD/LnWs25tdXceY6epTKwrrKl9JbMqc2iSSAzlm/m2mR
	 NGuMxF/9wv65n1RNp8kEJbmbqoKPtDKCAD0M+ziM22LKfKJB6po5fAXVAENl94ZjAc
	 BvQhj1tL31QsHXo+JEheXuomkFUqOZjOeyyIz9h0TJqq+4tvHi3PQbBVeSS8fxCH2j
	 cmLTJ8f2GBIX3xgMXcigO5nxmZQF9FZWq0B6KBjTvzRnYPMj7ewcyT1S4rQZyZkOQM
	 ZXKtqvcvU0hag==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3723E17E0E01;
	Mon, 30 Nov 2026 19:30:27 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: devarsht@ti.com,
	mchehab@kernel.org,
	hverkuil@kernel.org,
	benjamin.gaignard@collabora.com,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Brandon Brnich <b-brnich@ti.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	k-willis@ti.com,
	jai.luthra@ideasonboard.com
Subject: Re: [PATCH v9 0/4] E5010 Probe Cleanup and Adding autosuspend
Date: Mon, 30 Nov 2026 13:29:28 -0500
Message-ID: <179606297693.348956.16767445057233682702.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111170530.809226-1-b-brnich@ti.com>
References: <20261111170530.809226-1-b-brnich@ti.com>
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


On Wed, 11 Nov 2026 11:05:26 -0600, Brandon Brnich wrote:
> I noticed a report from the intel bot[0] which pointed out a valid issue
> with the driver never calling e5010_init_device unless CONFIG_PM was
> enabled.
> 
> While looking at probe though, I noticed that the clk_enable was never
> properly called. That has now been fixed with a proper remove path as
> well.
> 
> [...]

Applied, thanks!

[1/4] media: imagination: e5010: release m2m device on probe failure
      commit: 8247173ecbcf6fb2deaa3715e8ed9517426f6475
[2/4] media: imagination: e5010: Fix clk never enabled without CONFIG_PM
      commit: 9822338c74b827e1f5144ec97316005a2b041784
[3/4] media: imagination: e5010: Update e5010_init_device Call Sites to Ensure Proper Device State
      commit: eb41f276061c38ac77fd8629e41b7a471db3df07
[4/4] media: imagination: e5010: Enable autosuspend for runtime PM
      commit: b61b0dda69011d3982080bc9306dd6539386c1b5

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
