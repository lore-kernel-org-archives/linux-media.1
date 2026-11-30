Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063449;
	b=M4bMENL0/6XWzbx7bph0AVgCIOs7ic8QvTVq+SP4fZHc+QCh4Fz4L1a6riTyBJMiS2Qj
	 iMcml9/uEBuwaS2I5ozbQk1rXkFZD4nKkoElaVGgv/gfap40vyXfFwqOjmRX3T298WQMW
	 6oN306dvGxhXQTbrsQM9IpBmdH1BcotD19YGuF85arlah9RsBEIrdh0vEviImqqK0mKOf
	 +wKOYGexA4cKYrHCULLcUO/SVoyIXVOGOxkgpR4Kz56GwgOXCyBphGEZbeufq+k2JHIXY
	 lF5q3tx8NSVSTwVK3D6LL2/4bhdU+hUiZsL4UX4ygVQcWgY7em3K/81cJE9B1luWmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063449;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cK/gglpATXw53LZh8EQRPtujIaV8iTAc34gL0edVm/M=;
	b=I+27rQWJd0OrQH7k4q3H2f8Fosgi1Ry5LYEUnhmXXxVej9zI5dPupKAPdvyDk0RHWGf+
	 yvqKGa++z2rrIwvvPqWaU08F7fOs2y1353dbFdruzU00HHimOGlQDaIO/DJ5sK8Zi87OI
	 k2C5N8QJVV/ivUkm6ThTJ5Qmj0e4k7dxWJ6tqbRvonQ9HtgEoXZiv5cbn75ACMO3I5pu4
	 W8BH0azVmBiFs2j5v7iYrCxgi0Zy8Fkn2ZHlqtmCRQclxXRMZpaYR9Rfo65ZRS3EJIVog
	 oGCUcUOqVMUlAbzs6tY2PUmGJ8aal4rKuzGUdtumurztx8SxTgU4oMnkXtbJQW5wZ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kYQsoikR;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6227460A2601;
	Mon, 30 Nov 2026 18:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6227460A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kYQsoikR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063446;
	bh=5vKIiXWbXznVX5zqb8Ax0+tnD3Q9ntoCi+xBXEbr1C4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kYQsoikRsVDtL4LQfGQfXHMvOl2C+kfmghNQHou6AssWMtSSshJBQIVzQTdO//l0S
	 LjWWOHk5yLfjFtDxYJZZkkkHQKXf2o0sQj6Ovl5lH4gXUjjyMLMrf2+bECQGZqwj/T
	 tU7Cqm7uoaAEnpB9+HwCNpQVfFtxD7hAw8Atn+ZOW4/Y4NwRbdczoJJ4BaW29oJygN
	 QQrMu2+CMenY8IE3dbZ/7r5IzX02tmPIZUbAvkIP0oshzbHnkv2oAw7rrwKoKWK/NK
	 iV13w9VW+ff/X2+aYqUbcLBWER/D045n9WF2xCwm2Pt+6Xp0CcdRbRewPOPdM9keG4
	 InFmJ7gXt7qcw==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E661017E12AA;
	Mon, 30 Nov 2026 19:30:44 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Igor Velkov <iav@iav.lv>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rockchip: rga: Keep the clocks enabled without CONFIG_PM
Date: Mon, 30 Nov 2026 13:29:37 -0500
Message-ID: <179606297701.348956.15015374398988054516.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261102-rga-runtime-pm-clocks-v1-1-1bad7807f037@iav.lv>
References: <20261102-rga-runtime-pm-clocks-v1-1-1bad7807f037@iav.lv>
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


On Mon, 02 Nov 2026 17:48:57 +0000, Igor Velkov wrote:
> Only rga_runtime_resume() enables the clocks. Without CONFIG_PM the
> runtime PM callbacks are not registered, so rga_probe() reads the
> version register with the clocks disabled.
> 
> Enable the clocks from probe in that case, as etnaviv and v3d do.
> 
> 
> [...]

Applied, thanks!

[1/1] media: rockchip: rga: Keep the clocks enabled without CONFIG_PM
      commit: bcc468d5729bee156ea28e02ca2aba84c9ab3cfe

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
