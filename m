Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630618;
	b=K9NtlX/Uy0saiMjkOv6JmwdaYv5Fl6MpieYHyPWRYLBobdxYWaIkf3hKAbFDls2CeZt/
	 yzJBA906TgaJab4pE73NMWWsrJjvz2GtpZeaazTPjqVoH8aiKKlB+KZcRkawlL9TZpd+z
	 XNTYL0AETMSd9TU0j196HHjIKt3Sffzx9xS8JPSvV3iRhay6msVl9j55slcLmwZPWFMe1
	 BSDCVDcEGXv2tmuiyLtuXqXrqV0W0ldfZvvSQZfDyrOZjqzrn/kSaTkrtZYOahsHTIyLr
	 lf/3En+kyvgbF6bRoRM+n8Bl3wfb6ua+qIL6rNquLvsN+6ZCHW7+tI4dSdV4axXdPNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3YYLTTKLHfWUxkptYISmIf/IuKFDhyNF222nVrn/9/Y=;
	b=3hcc5VGpINh/8IgmYWsQZIJkRdNxnAxzSRQBZrje5X1RBBj+PlQYfX5mfTquJhT1fi4j
	 MMH8Bo6v+nkmSB6Vwq4DTiwzdsDElHOp32wRY9WOvWnO1Pk9EXsSsHD/f3KEFYfPsDJGh
	 Hxsr1LqSRzcrQVRW9f4tqJB7Ki0Wp+9Xpf2vQ+0GWCYIfUkN7DPwkyIeFdznlL+bcxBSt
	 kwRb1QUZrLkgShfEaSRpQ9U7xgrjDsazopO56+kW6rer2K2Apwck0ZJFhtproNWmbJ9/p
	 aOB7WxS0pHhoDPjQqWwOD8R2KUw0gOSStS5kX2yXDJjB2duBcgZ16BretWo79Ows+5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqmPiisS;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB89606A683
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB89606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqmPiisS
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15e363f36so3344513f8f.2
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630616; x=1799235416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3YYLTTKLHfWUxkptYISmIf/IuKFDhyNF222nVrn/9/Y=;
        b=gqmPiisS2MOfb2kd5eBW3p94SL8GG0W9X6v9ylIFSjKooxMUqVxLImdCwqHjOryJ6D
         y5kTX54ix64C+p65fNxx6rpBeYmekFf9hqJyOPEWKZkSrjsncePMOKpDVB8aAX8ON5Yc
         GnE0OpvD7YD3kJAEKghV0AkY4HeqfFeOByDnsD4iJOhJ55/wZGNG7YAvvC6fodC7M5Ni
         40A2fVl24RaSdgmlowOc807cyJoYLqwKik+RETqRx8ApOnpyHadvw7gDElkmD2I7s+xa
         TsbEDCU93+v1pG0hEVWc/ZHom2XKM/LFvZRODCDAf2Tm2TMYUW2ExuosMgVhaCuR8Fdu
         vksw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630616; x=1799235416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YYLTTKLHfWUxkptYISmIf/IuKFDhyNF222nVrn/9/Y=;
        b=DOxHrelDEZanKkhhzc6YPQOBkX3MDAEhH4gMSkEL0ueZva1DOQaucVX1TO0tgVkbHG
         tei8z96n0m2DoVlF0KaoVEbEI2N8g4Oi7iS1q8mU8V6kYXMt7RDFlAA1aLXRrN00rXnH
         SiGLh3mt+HCMPs9HXp6CY4yEVuaIFgGqd+kwqx//CnDt9BD7bl3NIs/navubi2PCRn5R
         jRrzgOJK94Tjz4lRerIcekLLfoDvRQn9c9ITAkKfVMHhgB2lnwkY+32EV6I9blFI51K/
         P75StqZ1s7UE7XOjACofMxktAaALYKfJ46zd1l0Szkc3Qnt4zqxDzFnM06gDYzFG1gQ7
         R6jA==
X-Gm-Message-State: AB4q+uFTnn/YcJk2p7gbNIq027kXPQTyd6WSQ3Wghb6db6FCIt4/zcdw
	L39KXU+EeGnABKO98Ug5sK43AWXqw9llHUY3+wflkAfLrV8h4j9z0Gdx
X-Gm-Gg: AZFdTZcIDR74tPLoRA/wkUP9itYnJVTC5WmbDujAtiAXwB3KmNp4lYJKUFhJ8CI8yHJ
	5A31zN9Yuf081yBNfVApjLDgKahoIKv1X/SiOPv685aRHn3asiHTV9+9sRRWA6qEoCfBKUo9QA9
	+0wQApQrXxDOpf7q7Dsw/iKy8oCPTxYAUj64xEO1dR6ZWVbfUffoNqpW/YgNLzQJJ3V6Mvzphk2
	1/dyfkNN1TtHEjHPvcVd09MBUVcYPocdwDQBAaJ9PE1wyaZaxVb2jZToFml2bojMnDyq3UN2sIv
	JNlfO2MpckHO7R3hQqmdF+duZ/BmJ29HsUoprMMxwxknYHM0upCRAt+BZT1vWnmK+6rV28BIyKE
	l9sjbgMviX97NHxQQAB64ttYaZDfisyGgurckTCbJxCXYwbd6KRMCAiLRnlDGKgLfMe7Cqd872s
	8WDgPyM/WWQ9EOrsk3m/PJZsQuP8LLRPkrzrBOTY3U5QzMBSfOQHGp46uNUFYUFveCdN4U5hN1q
	ZTAJf2LUB62vRfsoDs0GuOiaWVN/7icP9MdsD6EaUkYUcou+YqbXNtODRbcImKVO2dwdIWVyd2N
	x1HWRh6wBZKQc6y33UCKqXQBHDbJQ9zKX5grTbKqH+gTVY2kY2fRulSWmWMKYq1fmPoAJFVJN6U
	ai9wZ/VxULYYBNl3gMjX/3uVYKF38iqOwi8Gc5ocW4BfxzmHIekA=
X-Received: by 2002:a5d:588d:0:b0:4ef:c756:a418 with SMTP id ffacd0b85a97d-4effe8ba4a6mr40318132f8f.19.1798630616354;
        Wed, 30 Dec 2026 03:36:56 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm43038996f8f.43.2026.12.30.03.36.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:55 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	"Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	imx@lists.linux.dev
Subject: [PATCH 0/3] media: Fix HDMI capture with the TC358743 and dw-mipi-csi2rx
Date: Wed, 30 Dec 2026 12:36:51 +0100
Message-ID: <20261230113654.1816893-1-b2rancourt@gmail.com>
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

This series fixes three problems found when capturing HDMI with a Toshiba
TC358743 bridge on a Rockchip RK3566, through the dw-mipi-csi2rx and rkcif
drivers:

- the bridge loses one line per frame at low resolutions (patch 1);
- no frame is received when the bridge uses fewer data lanes than are
  wired, as with 1280x720p60 in UYVY, for which it uses only one of the two
  wired lanes (patch 2);
- streaming does not start, as the receiver cannot get the link frequency
  (patch 3).

The patches do not depend on each other to build, but patch 3 is needed to
see the effect of patch 2 with this bridge.

Hardware: BigTreeTech CB2 (RK3566) with a Geekworm X630 HDMI to CSI-2
board, two data lanes at 972 Mbps per lane.

Tested on this base (7.4.0-rc1) with an out-of-tree device tree, and with
local fixes for two rkcif problems on the RK3568: the width of packed YUV422
and the vertical alignment of the first frame. At 640x480, 800x600, 1024x768
and 1280x720 at 60 Hz, and at 1920x1080 at 50 Hz, the captured frames match
the source pattern. Removing any one of the patches brings its fault back.
The scrolling fixed by patch 1 was also checked with the unmodified rkcif
driver.

With the same changes on Linux 7.4, all 36 modes offered by the source PC,
from 640x480 to 1920x1080p50, gave a picture identical to the source
pattern. The fault fixed by patch 1 was also seen on a Raspberry Pi Zero 2 W
with the Raspberry Pi 6.12 kernel.

Not tested: i.MX93 and i.MX95, which share the code changed by patch 2,
links at 594 Mbps per lane, and links with more than two lanes.

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

Benoit DE RANCOURT (3):
  media: tc358743: Limit the FIFO trigger level to one line
  media: synopsys: dw-mipi-csi2rx: Use the active number of data lanes
  media: tc358743: Report the link frequency

 drivers/media/i2c/tc358743.c                  | 20 +++++++++++++++++--
 .../media/platform/synopsys/dw-mipi-csi2rx.c  | 15 +++++++++++---
 2 files changed, 30 insertions(+), 5 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.98.0

