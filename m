Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.19.78.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803027;
	b=NGqf+/PUv3QUpRdYSVDyzbVngQdD63MT6LVgrHhXuLOm1ZrHMJUrYMCF+otHlq97T3dG
	 fUTam/QVhz6QH2FbPTuc9PVdp6z/8wPmpNdUsxHMYu2PA8XJtWybhTTfCIqxMqC0TgF5F
	 CmvqemvfptLII3654NyfG4A73NfKy7HASvFojVulwFBb9A6k+A0rK44C0idn5OLmM3fyx
	 guQ6MLE3FbfZI6WBp556MfOFNxGgu9fjkMWJ8tCXESYO17S5KUR/6DgKlOuYx8ITUVWlw
	 mVk3vVFFYG7g9Z09+nAT6PrA1WlgDzobg1ug5NbWPFL+6Im/370B2K5dYgE7Y1hA5SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803027;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam;
	bh=JJoU7s/Q6UlQwQtxq4PxTIxTjwqG4rqT5I4U23JXpDw=;
	b=G42pMONrHIeL0E5fjOFudeCTCzGCNDneOP3u3JA2YHlNBGZfcJ4Gk3OyL8AzXXpW+4Fq
	 0wD+gkD9sBBd11RKYAV1O9Keu+kT2rkhqHYs+6cXPv3CxsiHL7jBc6bAYqbQrqpdZSwX+
	 /vL9LYkdK6KyvXrp1AgNN8Ws3bBCnc85jG/qypfhnZCQ+umXYgft56dR+orrHqZWU4Ws+
	 g5eYPTtJISjY4F/08K0o9lwBNSx8mAoFDvgm1OJJBeBa2FRzXHlLST6u/garWKqrHXlUU
	 B5FknwANYI2XTqiFUlDmLTOuOT3RowfDTHHnnJ692q8mccIVwv9FDJMVQ7XIV9e8mjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rambler.ru;
	spf=pass smtp.mailfrom=rambler.ru;
	dkim=pass header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=XFPDZGXT;
	arc=none smtp.remote-ip=81.19.78.108
Received: from carlos2.mail.rambler.ru (carlos2.mail.rambler.ru [81.19.78.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7018606A31D;
	Wed,  9 Dec 2026 07:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7018606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rambler.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rambler.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=XFPDZGXT
Received: from localhost (localhost [127.0.0.1])
	(Authenticated sender: minimumlaw@rambler.ru)
	by carlos2.mail.rambler.ru (Postfix) with ESMTPA id E97FA175429B;
	Wed,  9 Dec 2026 10:57:04 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
	t=1796803025; bh=JJoU7s/Q6UlQwQtxq4PxTIxTjwqG4rqT5I4U23JXpDw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XFPDZGXT/fSjTg+P79IestJKeU3gkyx1m+m6XtOJOJsBRvIEkSGCW9MtxWnHwJREJ
	 u9f3f4NMJ8j1d12lrYO7n6IWPBubLz0QJPjDa+AsYg5/dscZVsDzXGBa/7M1rsTqGB
	 EFpl4uf8DAp2QaacQDpOiCD2dqToxxu7AGAyckik=
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	"Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH 2/2] media: rockchip: rkcif: fix capture width for 16-bit RAW8 MIPI formats
Date: Wed,  9 Dec 2026 10:52:10 +0300
Message-ID: <20261209075211.77450-3-minimumlaw@rambler.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209075211.77450-1-minimumlaw@rambler.ru>
References: <20261209075211.77450-1-minimumlaw@rambler.ru>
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
X-Spam: yes

Packed YUV422 formats on MIPI CSI-2 use RKCIF_MIPI_TYPE_RAW8 (WRDDR 0x0),
where the VICAP hardware counts crop width in bytes rather than pixels.
Scale the width by (depth / 8) for RAW8 formats so the full line is
captured instead of being truncated in half.

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 7619a0405d3..137d70689d2 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -741,7 +741,10 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	if (match_data->mipi_ctrl0)
 		ctrl0 = match_data->mipi_ctrl0(stream, active_out_fmt);
 
-	ctrl1 = RKCIF_XY_COORD(width, height);
+	if (active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RAW8)
+		ctrl1 = RKCIF_XY_COORD(width * (active_out_fmt->depth / 8), height);
+	else
+		ctrl1 = RKCIF_XY_COORD(width, height);
 
 	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
-- 
2.56.1

