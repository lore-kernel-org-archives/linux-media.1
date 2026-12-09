Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.19.78.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802749;
	b=WMDshPTqTCsR+Q1qZImH84U8da2esizZhpDz08krKJQ5NMu8KxgVm84QN+puoEs0X7Wt
	 393uOJtBrGJGVV2lfsUCbS+FC5gIDll0xhXeImM1ZYkMN2TF3PpZ2UaqtSgPcGdzJmP6v
	 dycu/ympy8O+CcChsIaFEM+9kxGb4XbsclzmQfP2CaWJG3kNiiUMQU8ephU9UOB+wT1mr
	 kkhRlLmQGaYyydPpBzSuak5aK+U5AoFECe55D/bovynO7eS0k3AiBhhC9sLRosl6YosKd
	 WsqvVRtggI+ASWBGhkVWsv+F96AuTj9frv1oVBuilrKE7D+h5TjMyEOfgLLnPyLtvIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802749;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam;
	bh=+cP6oT0+RfTYX1i0cn9yeKqReZmNEoJxk4gsMJSJSQk=;
	b=tjxm74SVbuwSEfdSSxsKv4IZ3FKfXk5macD0w3WkG6EjqPHQfTS6f0heVHTEmq8g8j+4
	 y3lAgUiurbfBpwF0gmwKhZd9uQ6Sa9osLRcaFzzmgqWXk9pjAIgKhVHnZoFadnqr2Psl1
	 yiLDcT1Z7Em0zz5inU+1MnwdvJ4L+q51D+MjLMy4fWONyZo0Fp0WuHandLFOTz82uxe24
	 14iTgVwEUaPgTJyfQno/49WU6W5RTKVIY29hKjkvN4sAYf6CrZX4wIKoHGmsz6ypPJsDM
	 rSZuay7ixVk25bwssAXpMxAqdKqKB8IgWPk1utSoJOtljm+5cX1p7z4x1aLXyVGXWmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rambler.ru;
	spf=pass smtp.mailfrom=rambler.ru;
	dkim=pass header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=FkJ19YC5;
	arc=none smtp.remote-ip=81.19.78.119
Received: from carlos8.mail.rambler.ru (carlos8.mail.rambler.ru [81.19.78.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04FF606A31D;
	Wed,  9 Dec 2026 07:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A04FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rambler.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rambler.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=FkJ19YC5
Received: from localhost (localhost [127.0.0.1])
	(Authenticated sender: minimumlaw@rambler.ru)
	by carlos8.mail.rambler.ru (Postfix) with ESMTPA id A90C331C9966;
	Wed,  9 Dec 2026 10:52:20 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
	t=1796802740; bh=+cP6oT0+RfTYX1i0cn9yeKqReZmNEoJxk4gsMJSJSQk=;
	h=From:To:Cc:Subject:Date;
	b=FkJ19YC5wpVEky3WqRPz1nS/8hpOAgbYhp4yZzjErZlA41ePEJ5ltWyU5ExODvBHs
	 KTDNcJB3Bp7CUT7FYVRoLdYrZswMQneMeKLc5ie7MsIty951pZUKR8YtYJtqS3KCxz
	 OHj3k3L/1gLJ2NTMpaFAElM47eI1VQv0RQzQVM3Q=
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	"Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH 0/2] media: rockchip: rkcif: fix MIPI stream stop deadlock and RAW8 16-bit width
Date: Wed,  9 Dec 2026 10:52:08 +0300
Message-ID: <20261209075211.77450-1-minimumlaw@rambler.ru>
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
X-Spam: yes

This short series fixes two issues found when capturing packed YUV422
(UYVY) video over MIPI CSI-2 on RK3568 (using dw-mipi-csi2rx and an
ADV7280-M decoder):

1. Remove an unused v4l2_subdev_lock_and_get_active_state() call in
   rkcif_mipi_stop_streaming(). Since rkcif_mipi_stop_streaming() is
   invoked directly from the hard IRQ handler rkcif_mipi_isr(), taking
   a mutex there causes a deadlock on stream stop.

2. Scale the capture crop width in RKCIF_MIPI_CTRL1 by (depth / 8) for
   RKCIF_MIPI_TYPE_RAW8 formats. Packed YUV422 formats use RAW8 mode
   where VICAP counts line width in bytes rather than pixels, which
   previously truncated the right half of every captured line.

Tested on an RK3568 board at 720x576p50 (UYVY).

Alex A. Mihaylov (2):
  media: rockchip: rkcif: remove unused subdev state lock in
    rkcif_mipi_stop_streaming()
  media: rockchip: rkcif: fix capture width for 16-bit RAW8 MIPI formats

 .../media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

--
2.56.1
