Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063446;
	b=gRAnKC2s7Prx7tdUUyycu4AxdqtLn89DcOMvcocZrZpygI8RwCtBTNt3YXoFrGiUvxIU
	 7Xq8vbI2SvT4wvc0FU16CiTiIA9mS1r2EbTjFa/zQD7raHO5BNtzMh/DX7mhJUaFcxm0p
	 37SJzGBt1lHY/dClx06Z5yN5io1E/Xj13Ga4BH3proG6qsZz2jWN3JaBO8b73tBIzwNlP
	 9VxuOgGFZxNNSAZXm7Kya1Rm+4fZuk0itAChqrUdJ47VtDMqYXAj5luPKcYCQwlpMY8E8
	 uRjoMGXG48tEm6TO7JAP+xpAPWkBLpvDIfAML5MPluvgyAhJYVlWMU2Ff7G0qim6uQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063446;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=J7L1nbeG1z4wDvElMBWGkHxse1riDe9L0LezscsN9u8=;
	b=i3t7NlQCS7jU1JR+tx7KxHXJeebpiHvMyw9l8Kq3qCzmlACrBZu+jP9xCoc1ODgmTge8
	 GmpGO2grv2V42uy8pMcixhNGSl8BmLBV7cx6ljXVSWO+szPdvtL+QsPLkfPnB/PYFNd7a
	 zw+BEHoHOp638YIvpL0KcPprjvtsFi8UlNkOb3IMdPdYBHOuNzddmcTvr2hDTOFlXFDd9
	 r8PxGGbfcuTzVkzBBOytcNZQv5KViIpyNNfsTZSeDl4vOfwmTT0r7vivQPC6zBa86TZKT
	 lKgF2MOSJWujQ3EDaab5lzQevKYD4cK+rlM5qp82grMmXA3oqJ5GkuX+2I8Nl8OZj7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=EjdngttV;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF21606A6B6;
	Mon, 30 Nov 2026 18:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF21606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=EjdngttV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063444;
	bh=WBUGpdZH5bkgva/e6QcG39EaE0tQJ+LhBvz64HUfCys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EjdngttVcYOw1c3XnnOJikgZLa1xIYmjr7j/29TjHS2Sz/sBFfSaU9afzWI5FOybj
	 TGbXa172cFav/aHJw+dogjrWmwrG3Pv9M7H1NciIz7dJ7OzQ1wuCPvuSQ0o5WJCPMr
	 ELoGX5KRwaAJIt9J5X3HWjUQhsOCRoBQLbouQ9GdEf5ixGoCqAleMU6nhabmPeP5Vk
	 9YC3W/rTPRf6pkvtQ7JTV92c5Nuon9Xq+D813uSDJSwZ8oSyzu/z96htHTJtjgEvW4
	 LLh/rJKXivXFrdq6tMkr52yLwUBqHxlt04p3hnLeNtbVBJI0CPXVrT3jrxLMTl441Q
	 Ua0R+AjRvUFPw==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 852EF17E0E01;
	Mon, 30 Nov 2026 19:30:43 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	hyunjungg <hj351016@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] media: coda: fix out-of-bounds read when parsing H.264 SPS profile
Date: Mon, 30 Nov 2026 13:29:36 -0500
Message-ID: <179606297702.348956.5894457718234239605.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261106125455.2612376-1-hj351016@gmail.com>
References: <20261106125455.2612376-1-hj351016@gmail.com>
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


On Fri, 06 Nov 2026 21:54:55 +0900, hyunjungg wrote:
> coda_sps_parse_profile() scans the compressed OUTPUT-plane buffer
> supplied by userspace via VIDIOC_QBUF for an SPS NAL unit and then reads
> the profile_idc (buf[0]) and level_idc (buf[2]) that follow the NAL unit
> header byte. Neither the NAL scanning helper nor the final dereferences
> are bounded against the end of the payload:
> 
>   - coda_find_nal_header() dereferences *buf++ before checking buf
>     against end, so it reads one byte past the payload when it is
>     entered with buf == end (e.g. a zero-length or start-code-terminated
>     buffer).
> 
> [...]

Applied, thanks!

[1/1] media: coda: fix out-of-bounds read when parsing H.264 SPS profile
      commit: ec7f6a3a88b57e7c97b0d6ae06c0fbdffc8e30a0

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
