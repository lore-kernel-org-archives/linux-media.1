Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144091;
	b=riMwxXvXBb9/7NASZYjuPWfeAuUZ9jZ2HQKv/1KRSPOTvS+4nHphf3FCBh25y2GA0e0L
	 GT+d+hCk1DWPrPgOOCcjivbwolX8xsyK84WQhGUZGR/ISy1Lo9dppur6FNg3GUY9REnEh
	 8ODVpzihMkne03aS9Pm9UThonyVP+KQEgQ3UseDGntZ94eWHwb0EN4lUFqRfvP5j+tQ84
	 w+ZRfOPR0RK1ri/E4z8oJcrMEZodiGuHPDIiENoa0CtfxPWrV5HeJ0zwcVPDtNK4qX5hC
	 aXk7Z24wypmHrHZEumwn48IOU7JpuzVmP+Xbd6J/5/n0E5zP1K24TMycIHGwgIRMs7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144091;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RC23rZTkWFguF60UWFrZL5AJ68f8f4KqOE7jhQgmbGA=;
	b=plSS1TW31Op+fDIPnBU/qxxyA3bVdEcKeg1PWnv7nzkiqdMk9AHKDLvYgvpHlcBSjM11
	 OfQldHS/pPyl/5BETK0xGaOOdV7TV8gqzaGCKq7FhHJEVBPxsbstLTqizZqPh9yiEJ1LV
	 1Gkc6ph0UcEO8aO9RsPEzLH9SleS1AAeqBoEMUqPwzCcz13NLCFUSVk+yOmpNH/v26GDt
	 Zadj4iGvdRPG1+HydtighAe5xTLDkO6eGdtjgWfk+ho5ktNEAFqV3pDnMGyWM+VvKbPSJ
	 Rn2404GNwDWKiVnSAKVKsPQEK8i1eQX6tEAXnHGlFDaFMWkZu5BR4yJwgHsaWqez6Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="BqXVkM8/";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EEA606A330;
	Tue,  1 Dec 2026 16:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EEA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BqXVkM8/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796144088;
	bh=44TwEA5JjhjBZBej+UMuwVkOqW05JqBSP1gZiie117I=;
	h=From:To:Cc:Subject:Date:From;
	b=BqXVkM8/jWFOqbqTbN8FkUaMmL4u8I+KRcHD3u0iWeh+ILVqY7b8Jp5q3Wv+qMBNA
	 hLJOYf7CExpbW4VgPf2t9Ui4dyQ+whws7Jp7Ifp8280XF0/c3QsiSYrZmnPYAADW+B
	 fgfKhzbrRz/UAsi5DjnsO3IIPDqA8zMc88d/Vvy5NRYATLBpH8xSkUlwk18WhP3v0N
	 J/at63KvJp/i2M6SSGCAyHiiPSc9lz6upzxl1yofR8SumWY2Yx1qMhVCNeL2AP5qSb
	 kIUHsjuV06fIDBGdQRoxQau4OUcGzYpXyP4p2r/Etp+py13tYwWwNAtZmyBd3yGCrQ
	 RKZU9bJYmrdIg==
Received: from benjamin-XPS-13-9310.home (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D0D5417E004B;
	Tue, 01 Dec 2026 17:54:47 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	heiko@sntech.de
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@collabora.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v1 0/2] verisilicon: Get ride of useless structures
Date: Tue,  1 Dec 2026 17:54:40 +0100
Message-ID: <20261201165442.235578-1-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Some fields are duplicated into multiple structures, move them into
a common structure and remove structures which become useless.

Benjamin Gaignard (2):
  media: verisilicon: Get ride of hantro_av1_decoded_buffer_info
    structure
  media: verisilicon: Get ride of hantro_vp9_decoded_buffer_info
    structure

 drivers/media/platform/verisilicon/hantro.h   | 26 ++------
 .../platform/verisilicon/hantro_g2_vp9_dec.c  | 63 ++++++++-----------
 .../verisilicon/rockchip_vpu981_hw_av1_dec.c  | 34 +++-------
 3 files changed, 42 insertions(+), 81 deletions(-)

-- 
2.53.0

