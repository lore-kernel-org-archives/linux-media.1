Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630633;
	b=AEbD3Yncu/aezIQHb6BBdpKhblH0kwHYy5fcTu0DMitro8s/j+9lT+mg+HtAxod2afqE
	 qSYmCGcd9wV7HkXeQrEn8z19XCQ4WC9FR6CdpdUrQBcD8IjawsUJPuohrealYPRtNjznO
	 NCSZXC5Sh1WP7WJWUT1R69rFZ8Wckz1tg76EjRN0lW1o1tDyMoVdJSp6RW49yWZ6zbzBi
	 I6AKhwUj7ZV9kwKezr6k/AyMVCtE6Lp6w8IsvcbD6zApc6hLbjhHCk/X0anc39Wz9vd+F
	 WWJnNz8yOzrquIJjxvo76vJRJvbkrTgs2q+A84hsx1Awr7jumcTskHP21zRXTTnJCvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k/ylSIMXqUm8E+6ROviybo1A5Tt7WtETWsCmLsIYB4U=;
	b=RNfhs0ubj2JybgqVE2onOfKx+6+uYdH4/7cvXl5nBtyUUWcpKu71ACaHXVCUTFkJOj23
	 58G+3kixPuCWEz9Wl1Dh2HaLJ6x2lnpqsCwTEOQMjGAkImyvMMlXs8NDPfOYYvq9Pd75I
	 m+A+oLI9dBUcxkvN308qhrB5TY9I9fTMP43yQxHVIB5Xw2w6/5lqTIgruGnC8CflD0/CO
	 xB71ua725mJaKd/yyFn6p5RuQHc7y2d3h0ZCt/eOv49g9jCVk+aMwnhuJxErWu82r5w6V
	 9DCMIuX1WJaBLB4K/Z5lraoTY5sJ5qtM7k2rYNAW268odmOLZf8aBlmMrIBOmgRrvHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9BxvCm2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2602960A262C
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2602960A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9BxvCm2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so51643775e9.2
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630631; x=1799235431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k/ylSIMXqUm8E+6ROviybo1A5Tt7WtETWsCmLsIYB4U=;
        b=q9BxvCm2E6WSUhwJZDJyeuY9IAPDzdJClczHH8tNTAGGUC6kBwk15oM/GCZFvkK+er
         8NNIw3kv932XEft1wiMsJXCFlQBguiU3zDkbVLWRwATC8VT9rvvEmyIcTXYA32NBBT6W
         O1I7V0/KjFwww2BIoVXh/5Fa+eLII0gWtcMNtO8A+OBcz0v04jkZ1TzFewuWdHna2qQk
         HNKNyjyc4mNMlSc5F0URNt5poRVI1UEkwIXUGPxoMjBHo1CgMDkFkhtKA8aYgd7qUjGZ
         kf3crOCfxXXg3MoX+xcbH5kbXeFIpO9uyPk16hhclf/sYVNVPkhAVW8D/RWL2C7eLChT
         gz0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630631; x=1799235431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/ylSIMXqUm8E+6ROviybo1A5Tt7WtETWsCmLsIYB4U=;
        b=DzVkm4wYOTqNS7kZM+wM0oQWm684QjV51TVqHqmyd20K9MK/4FTZouQgzqTtzaUHj/
         3N4Yt8u+CxsWLB0pKP8eGQOCIYuK56LjkudE0LRCP16qw8N0lnxJXpUM36YFG4CoWxNZ
         phoMNqDFHHTLwJrRAxw+jr7XOcJkaqhdsquw9TtzrzpVOd2+SR2zPVtqyW+yBb7Cf9kx
         ke55dK1q0I0A/UOZESXsc1v1BI5TsRipoVBEBWcjh8+8b18DiC3tx8dKAAiksKyqT6F1
         SfenTlGL/cEms/jOa44dFpfdIrW2RJbmxupcJcs1BJd5nMA1vJ3wmnQXy3GDc4YOzHyz
         CWHw==
X-Gm-Message-State: AB4q+uH+qwyFvobFXWxQlATnSC53MlRBjNHmegKuhRxtcp1tP6Eqgt+7
	1MeGjEk/2Euy05ecCa0HQFmjEd6dLGYfdqNccNCwvMmz9/cll7/WiI6v
X-Gm-Gg: AZFdTZfEBt3FTnLWqKJ0dGvlR+XzHLCGQrPKZ+vKV0wDQNJcVQShCYEIUYewOPoWpP/
	ZGSKvAIGwGJKa/XakoCYYDTsqR6FB0QnTcgwkQgY0UVyh4n6rsa6AfN1LadAKGau9hO699U0IDQ
	66LRdxWuksurncIUrjpnciZcVnhb4w65I6bkKBg8uTEMdCMwTrdBqXW/OvIIGPZKMaFAldR6qnm
	Av0XUK8cMHEYixcNFi5mqDPcJyd1jgC3YFSVWlXKfYl3nnWVmvoaYfn7iNxcScWhcL9tE3dsIe5
	GuGlbdYbj3ZgXVD4FnZIqOaZGEbgkyFtusTCaFXhE3XMgBvs/veK3JSMJjeDsn53504LlLmoFPv
	p96lt6Ih6/ssObkFFulfuFyOts6ucP/I/o3zuD//M8cYwbBTjj+Omy+O9N5IWpYH9QqCQF4HjSN
	YK9eBxrNyae8/coX/SNOFZ02stKnT00o1+kyU3W7DXfEXFKn25AoMMju/xnrz7W1egPsZrqZNph
	Kdgg0JBMwvpYgnA7vIjSZESgByqSJe/U2wsnbPymOEiwNBQ9P+VGcWmB/b7mnYzp4FINToM7sI9
	TuAdbeL7DttFjpANNmUBJjxwUTg9RAmnzhN6g8ox3jeFy9rF2mrz8Fp5ykegbKwX9HfXOmqA1E0
	kNzSjaRZH1wGSSdzgtWLEnY8r9SNf50SBeTHIP1u/saoo8EBPFCk=
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr417416625e9.16.1798630631034;
        Wed, 30 Dec 2026 03:37:11 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm863584605e9.5.2026.12.30.03.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:10 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] media: rockchip: rkcif: Fix RGB888 geometry and byte order
Date: Wed, 30 Dec 2026 12:37:07 +0100
Message-ID: <20261230113709.1817123-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi Michael, Mehdi,

With a TC358743 HDMI bridge feeding the RK3566 VICAP at 1280x720p60,
the last nonzero column in an RGB888 test pattern was 426. In addition,
the driver advertised RGB24 for a stream that arrived in BGR byte order.

Patch 1 converts the width and horizontal crop offset to bytes on the
RK3568 capture path shared by the RK3566. Patch 2 fixes the CSI-2 format
mapping. Applications that already compensate for the byte order can
still request the old format. The driver warns once and leaves the bytes
unchanged.

This series applies to media-next independently of the packed YUV422
fix. Both touch the horizontal geometry in rkcif-capture-mipi.c.

I tested on a BigTreeTech CB2 (RK3566) with a Geekworm X630 and two
CSI-2 lanes. I built rkcif against the board's Linux 7.4 kernel with
local TC358743 and CSI-2 receiver fixes.

For capture tests I used a local version of the runtime suspend fix
proposed by Mehdi Djait [1]. It skips the CIF reset shared with the
VICAP IOMMU. Full-frame capture, cropping and three 100-frame runs at
60 fps completed. I repeated these tests successfully with just a
different workaround in rkcif_isr(): use pm_runtime_get_if_active()
to guard register access on the shared IRQ.

Without either change the board hung during the first full-frame
capture. Both changes are confined to rkcif-dev.c and are separate
from this series.

On the board kernel with its local line resynchronization code adjusted
to preserve the horizontal offset, the 640x720 crop at (160,0) matched
the corresponding part of the full frame byte for byte. I checked the
component order with colour bars on RGB888_1X24. For BGR888_1X24 I
checked enumeration only.

I also tested the horizontal geometry with the alignment checks
temporarily disabled. The crop origin needs four-pixel alignment,
while the packed line width needs eight-pixel alignment. Patch 1
describes the measurements for each constraint.

[1] https://lore.kernel.org/linux-media/20261112183208.2688580-1-mehdi.djait@linux.intel.com/

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

Benoit DE RANCOURT (2):
  media: rockchip: rkcif: Fix RGB888 capture width and crop on RK3568
  media: rockchip: rkcif: Fix RGB888 format mapping on CSI-2

 drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 47 ++++++++++++++++++++--
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c       | 15 +++++++
 2 files changed, 58 insertions(+), 4 deletions(-)

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1
