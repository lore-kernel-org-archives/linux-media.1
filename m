Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.19.78.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802904;
	b=vGXUtZfhVaJsodN20RbnxoQGV3kgJWwdjqaF9dRQYvc5ynIWCgg+ALfIe0htFRNRMoRT
	 2dCakFKkKZ38OgG2njMkAmblfMqZu48fplPaGhpO87PUM+F35NKSkB4lm+4bdMEy0qGI1
	 xAtlpokHbByuxVIOqGeeYfvuOg0GWAEZuQ+5qakOElNmmWBg48tk94QIehof+1uMOh7D1
	 uzWa4IiujoCWAfS3Lc9mTG8APMmotgrzc9j56twj8QfO0BJ9/v0GWrfkwVOQlzTP55Z5Z
	 WYOY4379nOQ1dqH7eykFxFKOgnV6lHVCHJhrgVK8mAfvr11us8mQLwf1HJxo+3yHZ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802904;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam;
	bh=SPz4+RyhjYDHWUJLkopMRjqM35+InuySks0cFY0brvM=;
	b=JnLK9ZVxorIw9wyQmfHSbT0u5K2BP4P10e7jRcPz1dqGt3C/4K+Z3jRpVzpbZy72r5Y0
	 YtvgSoTjk6vinjjiIn7gjJTIoaRgxNJjGh2Eg8mVENUn0aUZnS0lkjg7Zv+Grs5MvNauh
	 i59q9cx8LqsxqhyUnFcxmW/RXx3mM45aNCKcHpcEoNt2sWhWFggEJKHxQlbRuaVgEGAXq
	 H3htrCxycpbdi2NyoG3HjbfZ6CDtXdg0BJz/R8eauwTCQXJfY6ud6tk6TXHVucr0alu1x
	 EJ/jwKdJegZkXptIb5KzeElvSTr4oGWxVEAHzAJEYb4Xs0No0QLxNTMqYqWzNIdiKOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rambler.ru;
	spf=pass smtp.mailfrom=rambler.ru;
	dkim=pass header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=oaBbW8zn;
	arc=none smtp.remote-ip=81.19.78.108
Received: from carlos2.mail.rambler.ru (carlos2.mail.rambler.ru [81.19.78.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F60606A32F;
	Wed,  9 Dec 2026 07:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F60606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rambler.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rambler.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=oaBbW8zn
Received: from localhost (localhost [127.0.0.1])
	(Authenticated sender: minimumlaw@rambler.ru)
	by carlos2.mail.rambler.ru (Postfix) with ESMTPA id 293EE1754298;
	Wed,  9 Dec 2026 10:54:56 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
	t=1796802896; bh=SPz4+RyhjYDHWUJLkopMRjqM35+InuySks0cFY0brvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oaBbW8zn46yz8H/dhs1HXr9rhDCKAcx9EiZaoY/xeYFoZYGqg15aIEuBttahPlJaa
	 geIl3sylj+U2l+8HqOPx1gQTelBzmAkxvJV5i25bbdb6TyfhMbB8P1gG7ivP/4WIgB
	 z9/myz93j2j2tPoU0WBHLQa9WCJ7VvzHKGnBWn4c=
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	"Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH 1/2] media: rockchip: rkcif: remove unused subdev state lock in rkcif_mipi_stop_streaming()
Date: Wed,  9 Dec 2026 10:52:09 +0300
Message-ID: <20261209075211.77450-2-minimumlaw@rambler.ru>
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

rkcif_mipi_stop_streaming() is called directly from the hard IRQ handler rkcif_mipi_isr().
Calling v4l2_subdev_lock_and_get_active_state() inside it acquires a mutex in interrupt
context, causing a deadlock on stream stop. Remove the unused state lock.

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index bc9518f8db5..7619a0405d3 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -779,11 +779,8 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
 {
 	struct rkcif_interface *interface = stream->interface;
-	struct v4l2_subdev_state *state;
 	u32 int_temp = 0, int_mask = 0;
 
-	state = v4l2_subdev_lock_and_get_active_state(&interface->sd);
-
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL0, 0);
 
 	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
@@ -798,8 +795,6 @@ static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
 	rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, int_temp);
 
 	stream->stopping = false;
-
-	v4l2_subdev_unlock_state(state);
 }
 
 static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)
-- 
2.56.1

