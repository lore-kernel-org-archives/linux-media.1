Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442704;
	b=zO1lmEXjk2ZyeXEgvIPsmbRWiR+U8qae/OLEf5squM/6kNvWkUJIt6qCXakkio2W76Qq
	 Jbq7AUj0KMGV+ie6xDrX7Lg+AlfTXlwesKbEaZiiNBzM6NFViOyo1Gfasp3balN1+gCAH
	 fTy+QCqdhmc5V2Lq7kYC+q2LalrZYbfSRkwvS1dXiZZosE19e98JUlckhrxC6cn2oxHs6
	 Z16+0MwHRkUkbkjLNV/1ZewoJGvtkqPAJVZvP8j6GsCBv02yShkrmBKbt8jOJd82mGlk/
	 csIriFqwvKJXsvu2kKbj0MyxLn1JRkLzaz3/2y6lu+s5GcD1G6b3t/OEQtZhohPsPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=XEBi3eWcw91pzVzXvNIf/DWfZ2XqRDhIFlPZH20oSwY=;
	b=LlsVjSsM0ijlhnNg58dMuGNsLlXlVGwdTtOm3/il4fbumbPBb1gT/dVkC0l6tWwyswFJ
	 CuFqn6gJUczJjbqBK1j/MNtUww2CCElxAzPmnzpMmFKWGEgLVy/oRiM+zBtJJMZrZeA5C
	 ScjrUIhHb0pyeOhwNukbRRNDVEZqczlhVZR5PYlW67TQUTt87Nx2fwfmfl7/t+d1BXB7/
	 rTavyQzhQWYBQuG2Cyik1YtWsewulYqBm/rapwtKtjpyIyA133b+iELqxHYR9RFaUoUz5
	 XQk7e8kUf4rxKzP8R0XrJpB0cOqHWxuT4wch94xiegHqT9B3kpB7ikoMQzRzDU7krEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gFHZFjTT;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AF4606A321
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 17:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3AF4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gFHZFjTT
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f0e191so1703338c88.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442703; x=1798047503; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEBi3eWcw91pzVzXvNIf/DWfZ2XqRDhIFlPZH20oSwY=;
        b=gFHZFjTT4Sk65eHLGgyuZZdc1tzDTaCFvFSTtnxledXL425V93OFFRaFyj9EM7+Z7h
         dQmZHRQXH7Z7s199Bfpfr4H1HS6FxqBnAzd1CQkBGm4twarRfFlZqPZhQwqiptDPO5Sp
         WJ+KhOyHTEM8GDXiob+uJmRxwDDtCXn5jV3bw9p6Hw+uf1vvrS+as89EIzrbo2vFP+rr
         w/89qytddNdJAJ3u99kMM/apNfIEraH2DaqzXm+URNO62GFB1AK8LNp/IqhCi7MYsU3j
         ZMW4GPjfDVxSEsolcBOxJunay5yvmL9Mpz1sLN1vxV0yh6xDWp6/qSkeGYU1OjlILbSa
         VuUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442703; x=1798047503;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XEBi3eWcw91pzVzXvNIf/DWfZ2XqRDhIFlPZH20oSwY=;
        b=OEHZTAfLQwMSRg9qq35NrUx3+kPgkwY5cLh63R1HOQ4aKy7urmG1IacBgRHxFRArwO
         n2kAdMALXUn9LBMEm8xItO8O9szkmuSNXd3aoXmPTMYpGg96v6PJYMUCzM4fklf4hfra
         rtd/fy0q9+hbQSWYZFK4gcAqA8HsNQEQzaPZYb1R6W5NERwl82h06qkhIlD2qiM0R27E
         y1Mz9Cb1VZkRRAYkbtvV8fbcJhCNhMF2pAmGMDSJCTl0veS+qthsmDqcBuToycTmYz0s
         TAFbQLwuWuit9g3Ap3iHdC67LgqYi9w0ceMIw7G7Ne/Eb0R+z8jKTuWJQVQE0ZiONu5C
         f+5w==
X-Gm-Message-State: AB4q+uGlx5zbCF/5VYPcn/AVLOm9aRtXredVzme+qGgEzu03ElmPBVYn
	/PycZDMjbtONQrVbVYmPnYq8QILqHTBZTd0ym4detJ4R5IMxjXydofsw/l4IwIIcNATcgeLCbMa
	N9w==
X-Received: from dlbro10.prod.google.com ([2002:a05:7022:158a:b0:1b2:4b00:1331])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc19:20b0:1b7:7e58:2643
 with SMTP id a92af1059eb24-1b858f4d6f1mr3446693c88.14.1797442702801; Wed, 16
 Dec 2026 09:38:22 -0800 (PST)
Date: Wed, 16 Dec 2026 17:38:17 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216173820.59433-1-elkin@google.com>
Subject: [PATCH v2 0/3] media: amlogic: c3: clear src_pad on error in enable_streams()
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v2:
- Expanded into 3 patches: c3-mipi-adap (2/3) and c3-isp-core (3/3) after checking all other C3 device nodes as requested by Keke Li.
- Patch 1/3 (c3-mipi-csi2): carried Keke Li's Reviewed-by (code unchanged) and shortened subject to <= 75 chars.
- Patches 1/3 and 2/3: clarified commit messages as defensive cleanup and dropped Fixes: since the V4L2 subdev core currently guards .disable_streams() via sd->enabled_pads on single-pad subdevs.
- Patch 3/3 (c3-isp-core): cleared core->src_pad and called c3_isp_core_disable() on media_pad_remote_pad_unique() failure (reachable via multi-pad pipe.start_count teardown; keeps Fixes:).
- Rebased onto next-20261215.

v1: https://lore.kernel.org/r/20261120192432.2873409-1-elkin@google.com

These were originally flagged through a new Clang static analysis checks
for kernel bug classes I am developing, and they flagged this code as
possibly buggy. The findings were triaged/fixed and commit descriptions
were drafted with help of AI, then checked against linux-next (not
runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (3):
  media: amlogic: c3-mipi-csi2: clear src_pad on error in
    enable_streams()
  media: amlogic: c3-mipi-adap: clear src_pad on error in
    enable_streams()
  media: amlogic: c3-isp-core: clear src_pad and disable on error

 drivers/media/platform/amlogic/c3/isp/c3-isp-core.c           | 2 ++
 drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c | 1 +
 drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c    | 1 +
 3 files changed, 4 insertions(+)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

