Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063440;
	b=RABGzDz5uXDQu4emyn0LhnuLIP8nZzE9fRB4mdVRlNd0qWAJIFXMJuqjl1yv8ZeUDW4b
	 7XEHHAZn3gtNUYCDbLefN0xbLXsJnvaz1tDwEm1eNuBUxdKxwSy4U0vZt9wWPpz4QqrrB
	 nMQ6UCx87KmBczgReTSZfs1lnTupLKtMr2QmQQIfjQ1/IcnoZSPvdJnMiYdoxP3pT6gjp
	 VG9cWYySZz4v+hXokbyabCRuCEDTOLIGCfzdYcDw5kfRF2Xy23ULCKzUa+nGl6kw+SKRD
	 YJGVWLAH6apyXKadNBGtyLYj+ylf3WplZPbhbWkhRh3YkjaLT+wqwtmSjjyURXF+CtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063440;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6Pc2dWECgFNEXcOT+84LabR4fHyv1zBy76lB5u0ewLA=;
	b=Noi+axE5mvnV64+TWKA2fWaCIgXww+eZeu/pVY04ZzpnSplWMQoshd3KnePArYosoqpu
	 ULve2hDwdbYe/VngVXCmHhytKlOwmXayCS6HpJJUF8ljGT1oeFaSWjvPSYN6UV8/umj1j
	 H1+bqqzcay+m7fcAO2kQzRR8HNUWGk5n0OsWTjkzq3gvIqmwXK9618oAQca1qdr16hpR4
	 +cph6MH1+w6r46BsP5pU/o934OwTRf/NGDl9gvVY7wJDJC0ReRsF0wpDipiIl7LsdQaDw
	 Zs8jRNg4MwUU+SepVf0D6esOmeD6hoKjkSXiMngHcdnTM3Z6Hm9CT69H9LyMf/MVnIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZY67atgd;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497E0606A33E;
	Mon, 30 Nov 2026 18:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497E0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZY67atgd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063438;
	bh=rUlmZyjLKAHL8Zm3JbcuuCEdbqPI6ciO5/nYcObKEn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZY67atgdflu15v3PWTufGLVYFVUDrUCo86pFOSHViVajIJ9WzA3/yjP/fawn8fczB
	 88HmXQrrV0AkZ61j37FTiFTE0xsdktSaDvMUg4MkODBjtCqqesJUIMpPFNwdxB1y59
	 HU4hHQYMZx6AhJLNtLOTtUi1xkOL/FcGrmPno1PkLD30d3wvZtS9jAQYVCEMGsIaMP
	 trdbOILyNakeR1NO92W7OyIwD+C/wI+wWstniPwJUbNP8mXMx2WuDVxo+FC2afkkiC
	 T7wF7N5mvod7EBdfPKCQMgLmybJ6zzn4Huc029hj6M/Q4EeVUU0E3Yayee7LKc4u9o
	 AZ//qxQwlEUUw==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E894017E09D8;
	Mon, 30 Nov 2026 19:30:35 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: mripard@kernel.org,
	paulk@sys-base.io,
	mchehab@kernel.org,
	Caio Vinicius Ferreira <contatocaio.ferreira7@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	gregkh@linuxfoundation.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: cedrus: fix typo in comment
Date: Mon, 30 Nov 2026 13:29:32 -0500
Message-ID: <179606297695.348956.2056656718467032384.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261007140056.7447-1-contatocaio.ferreira7@gmail.com>
References: <20261007140056.7447-1-contatocaio.ferreira7@gmail.com>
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


On Wed, 07 Oct 2026 11:00:56 -0300, Caio Vinicius Ferreira wrote:
> Fix a spelling mistake in a comment: Neightbor -> Neighbor.
> 
> 

Applied, thanks!

[1/1] media: cedrus: fix typo in comment
      commit: 82299b4d48a365fabfa9deedb8a9e85427a24d3f

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
