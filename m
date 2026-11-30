Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063437;
	b=Hp0q+Rd0YOdMqS6+scZAHBcH3PNvUiTpuQz9H7nIVPZPqj7Bdi8pR0+WtSoJu5n6kH6H
	 kParXWErI0ZXg21ZOGKSMcC192EwYRJRvUVpPXA8CX59wDl0kUq1dVfRY77N/8inFNlaX
	 MEKpbsurRENrDmw+gviLXIouS+u1r05WBn5WbyBYwCuFqPApDJ8sNQ4K1U8498H2i+Xeo
	 GI6HWoOO+EM81Yid2GYvX7OPrYQ8xdvkImXYY/MI4dhyRu9qsy7NCqZX1ID5Qgwgw0hTA
	 nTbEH+4ZKoXS4T1jmZVp/8duW65irbczeTAZLi0R7j+Od6KJbAqQTXSKtFhY+8S/FHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063437;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0PCtIfV1JzyP/BM0lNFTo9sM6xqE4F3RGzzr8SkErMk=;
	b=z9DCX4GLWzL3s3tO9sXOwdUrDpO/5S8tmBq+Vcd7tlKQrX6QSKBzwbOPaphwM1XMWL4s
	 ws19Vw2yMJV8zoNkVCUrE3LOYt6xeuW8mfXw0SeIQXaEOtd9nSX5TwvjFkEqUhvqEJ3w+
	 JpGCJimlwRNWJaKa/GCaC5yBCp1sIdqFbUTbumm7juUj/TOG6PSs2/KAkf0sN5HD/baD/
	 eBtxYpkNTu9D+OTRSKUKw45ccOHmSIAEVCvqAz0DSDFXE0vWNPQkaArqwvYzr9htYjbcJ
	 DT9zrL4vRNXpsyz1fFvdSEes57vIut3wVH92cTr5HP8ZxFv+fJnrN0cTKBmGUudlZfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jreVhSLh;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A9260A260A;
	Mon, 30 Nov 2026 18:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A9260A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jreVhSLh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063435;
	bh=KadujsNWnn4c+zy5mSVVgS0tM/LiJzg9Y18AaWSsN/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jreVhSLhFVqZSatrh6pLujkFfacWiYgNZW/7yLirAMvxJVJEUjtvkEA59rG+4fquI
	 PPv25XNTFybOCmWVvisywdFfxw0UNocCTgFmyT04Yf5s08fbWvV3joiG/oxVvkNUby
	 hGjgqRIdFAX9exW5UzmWz7eV/VtDtrveqcIpjwNHi++EsskoW91YMjOtCJ1w5+X08W
	 3+pVMOrxo65nJBcGS8T2cYH5nR2Jnxk2Z6Wj5EBtEYGHULa76UG5zwZBd9GhdbSB8+
	 O5V3IQF+USYY4PUUyIqdxCxWBrPcohe/i+Kv7rKbkfXidX+mFHUJSDXPkxU23ZcciD
	 5GalLI0KdW3rA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id DDD4617E0A61;
	Mon, 30 Nov 2026 19:30:33 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: p.zabel@pengutronix.de,
	mchehab@kernel.org,
	heiko@sntech.de,
	hverkuil@kernel.org,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@collabora.com
Subject: Re: [PATCH v9 0/4] media: verisilicon: Create AV1 helper library
Date: Mon, 30 Nov 2026 13:29:31 -0500
Message-ID: <179606297704.348956.8235403491770813728.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125122825.236422-1-benjamin.gaignard@collabora.com>
References: <20261125122825.236422-1-benjamin.gaignard@collabora.com>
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


On Wed, 25 Nov 2026 13:28:21 +0100, Benjamin Gaignard wrote:
> Regroup all none hardware related AV1 functions into a helper library.
> The goal is to avoid code duplication for future AV1 codecs.
> 
> Tested on rock 5b board Fluster score remains the same 204/241.
> 
> changes in v9:
> - Split core changes and drivers changes
> - Add V4L2_AV1_REF_FRAME_INVALID
> - Rework checks in validate_av1_reference_index() to be sure that
>   all values of ref_frame_idx[] are in the correct range.
> 
> [...]

Applied, thanks!

[1/4] media: v4l2-ctrls: validate AV1 reference frame index
      commit: fe3cf051968eb8b1f7bcd21d01184dd1ddc538cb
[2/4] media: verisilicon: Use V4L2_AV1_PRIMARY_REF_NONE and V4L2_AV1_REF_FRAME_INVALID
      commit: d15afc1af346f69c84864980c2325f5bc5735a19
[3/4] media: verisilicon: AV1: Fix luma size
      commit: 7459c0b007fe21cdbaa0b293fa7f984b6c6e220b
[4/4] media: verisilicon: Create AV1 helper library
      commit: 615f958f949398b4d209ab0e6046b169d70fb87a

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
