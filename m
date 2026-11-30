Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063460;
	b=dc2hjtS+vL0cK329v7H3kdBZMn/GwCZ8lS/1T2dpEHNLaQXl4F2anSV03Mgivmtj0Zjq
	 kizDivUyvL6Mm4Z6rMK4JNcFbTLl2AT9Pg9nwPbQBIN7A44/TZIRzX6EdmIJ7/Qn9K5nW
	 Wn9+wv6KZQqgnVmflAg2N9uajoud0fqqeJ0M9Is0StlyF5oawBRLdDAcG5VYDR/z0sdps
	 TCy0P4qLCY1TM0XD9zEzdlsQHEHXA6FCXyfEKEKcvSQcab2B6amUpFYYo1mnUxvWONU2r
	 j0mxTqOd+SSDbyCRi6t7B9NDeORqarCtdamAp4frdTiBh4rzl8tyvhIjri9k7tzX9NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063460;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MYUn6pjzcnNBSmr/aW01Xj3boYawzkmi+AwZ0mAif8I=;
	b=3VSwB2gBKk+Th/J3pRrvJ2l5MQfx9cEB+Rci3nxN8gyShHvtRCM8d+eOvPq14VOU4cyq
	 WguhxTA+4G84XBJJlRm+kzqBqnqFME8QGt/8x6ci90MVBs6SWvVcF9fRmoORJZuZkwRpT
	 6Xu0BBbShzDoxRukJqoPnV5XvupboEV4exYfm8e1m0z2Cn5fVlkGINGYi89CXsp36hKU3
	 HMmJwJAlX82uFbn4P6HUSlcyNLUFPR19Y70EnRqArjn4X5fswXgi5ZwNby3dp7QVgO0Ms
	 QaBRXtsl5/u+Sgb0zYfBp6fOJ2+NliKPXk7TAalj/y0SAM0Rk6lGW3efCDzfwT7824A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LDfapd4e;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776C6606A6A7;
	Mon, 30 Nov 2026 18:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776C6606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LDfapd4e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063458;
	bh=3Qk4eIyMvp4oJc1OLOrg+l4qDk3DFdfD0dDgpZVibws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LDfapd4exz3w2L1Syq4PoSLbLP7wfTmG4Cs3zj/xlCKvbYGNbncowJ/KijwVsaewL
	 51FrfDKLMupcA2hWta+f+2eOu9JoY5aNrABc6iwjNM7DdoZMwROmcSjC6xd8BEzkOb
	 Q2GioUzq8wWwziM2WX+0wL5P5w7MOxKAgKV9x1tjnR2tvSfb7Dy2EMlHXHE9V0NnH+
	 ot3f9pXhHqrHaSwcO5vRMssS/0dXfjP0MHbMCpKy5iG+kDT19OF4ocJFaTTUiILLQZ
	 LPBi/E6x2iAA2LB8kW5iE1brdhYc7EsPULCPQ7tB/XnLCIgcgIHiRFPsMZ/1N9iwjg
	 zMYqk9p+kH1HQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7C5BF17E14EB;
	Mon, 30 Nov 2026 19:30:56 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: detlev.casanova@collabora.com,
	ezequiel@vanguardiasur.com.ar,
	mchehab@kernel.org,
	Lukas Splavec <lukas.splavec@puresig.cz>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	heiko@sntech.de,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rkvdec: Use dma_map_resource() to map RCB SRAM buffers
Date: Mon, 30 Nov 2026 13:29:42 -0500
Message-ID: <179606297686.348956.5926102746124580081.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114094916.28744-1-lukas.splavec@puresig.cz>
References: <20261114094916.28744-1-lukas.splavec@puresig.cz>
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


On Sat, 14 Nov 2026 09:49:16 +0000, Lukas Splavec wrote:
> rkvdec_allocate_rcb() uses the CPU virtual address of the SRAM buffer
> as the decoder's IOVA and writes it into the IOMMU page table directly
> with iommu_map(), bypassing the DMA API. Only the low 32 bits of that
> address are used, which falls inside the IOVA range managed by the
> allocator. The IOVA allocator does not know about this range and
> considers it free. Under load it hands out the same IOVA to another
> buffer, e.g. a capture buffer, whose mapping then fails:
> 
> [...]

Applied, thanks!

[1/1] media: rkvdec: Use dma_map_resource() to map RCB SRAM buffers
      commit: 7ed93fcd8a350df1264a30e3f22c811360c43906

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
