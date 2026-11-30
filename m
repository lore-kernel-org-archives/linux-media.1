Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063443;
	b=o15LvYZglRMBsy7igbCDiaQTtvzX8QwlHLb6tUd2WBy/S/iY0zXxsqtjLH1oNXv2TwkA
	 2apDdG164wFfX58QoIc20KZyosqf7xZiAZLjxi6ehn1y5T3vVCqSyEQvKfUQBhTf3HXPa
	 2fggHBMsFZGsMReY/SeSyk8mPOR/yUiDDZVENXKvQL3nHCLTcilMeSpgyGoG1q6vofwSW
	 tJAo+Jck5+j8ujb30VxeWY3853TtgK5i7Nw7B6v7gET5Er3LHyyrqk59XkLvYeVjknVre
	 Y2ET/LvCyaNxfUQonB0fbGwFVaHRjFDNzxKgNKGlztij0v01QoBbZjhSkF4pA2mMpZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063443;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pM/HSi9UgAcibNf1ihDfYWSya/5mqzSAModzDzFsT88=;
	b=UV5gmz7V0OW82Y+9mooE1X9VYYvb6vKoQTiJ32ucO8BcegcrVYJrndkjo1b0Qud4MVUr
	 t6Zcg0gOUpr3JjS/umJ46Jo7OP+pkxD83494NDkcIuyCaWZZ7DJ/gORm2FDWOm8GF/QfR
	 Y6BbifWPqjRTdTgnysTENJtkML8qP4k7P0dAB9ulNYrbDmRXeQi/fZ2j284UZ9dGmVHt/
	 oD9ug68ZqQk2N8chHfonwN9r+vpAzSjaR4BtoRdn2jOZoXft7cLCwFDKTYbUC5n5G5rcO
	 HwULexVTf49EigWt/SLGQxOkGmBH4EOCpZWdqHl0ltiFlBfxIsYeHQDeSZsT95KceOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CQh2vTHL;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B893606A6AB;
	Mon, 30 Nov 2026 18:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B893606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CQh2vTHL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063441;
	bh=m7miXcvhKQQGx3LKBt60DoRGiP7TaBNdZUtdp9dnzSo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CQh2vTHLxUG6Hh9wEwpkJt1QrbKEFf/AErFKepKKWU9znD1F+zMgUtMhR/eSTCXEi
	 t7vH1fpqGPL7AW/wbwIUMQ2psLO9GArSl5qukoa3A17Remkxb8kzs7hNV7+c1NLJzZ
	 y0VkJ6j9BSSSkEF0VClAfNqeTEq14gFkzEJRs7PuchakWjKyF4JOM7pruXAT0NFwRO
	 5rFqvZeZW1JxTJ+nIo7ll/ViLu6F46+KpCNZfETVNVzgbKIcOJA87OZWX7YZlWa2Ew
	 U18uV1SWvoWhW0YtDq3ESecaQeSBNpDzOP+BY4DUV5hVGFHKsHqilT1qSrfEMaPsEq
	 ozuJXZeHRO0GA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EF3C017E005B;
	Mon, 30 Nov 2026 19:30:39 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Javier Martin <javier.martin@vista-silicon.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: coda: clear m2m_dev after releasing it in coda_fw_callback()
Date: Mon, 30 Nov 2026 13:29:34 -0500
Message-ID: <179606297699.348956.17642081081711058921.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261029104812.26411-2-fourier.thomas@gmail.com>
References: <20261029104812.26411-2-fourier.thomas@gmail.com>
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


On Thu, 29 Oct 2026 11:48:09 +0100, Thomas Fourier wrote:
> In coda_fw_callback(), if v4l2_m2m_init() or coda_register_device() fail,
> v4l2_m2m_release() is called but dev->m2m_dev remains set.
> v4l2_m2m_release() is also called in coda_remove(). This would lead to
> a double free of dev->m2m_dev.
> 
> Clear dev->m2m_dev on error paths.
> 
> [...]

Applied, thanks!

[1/1] media: coda: clear m2m_dev after releasing it in coda_fw_callback()
      commit: b5134708791bb3bacd98497206d14f0af7f15b39

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
