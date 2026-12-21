Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862614;
	b=FTOMhpHvDfndiUiG7MrJAZPG6cINCrFZ0RRnp8f6+HzUCV8nudXJ37KK+VQR0f+AclYp
	 ZoLBFUNSQEVl+KLvDC64o7S397pcCjvxOunfeODshnZbuX+hn72hWHf+m3TPpNgOwB9OP
	 FGVXfQreGaRtkG3plEHNglyq1sOHxQocE9178E2RsyeVhgKDdb/fzTByMtHcMoqnd55fS
	 h52ROt1MTiGpv83dFaSbxdYmlJcGw95x7Y4vfhVpZjKsuDAg1MNnnF9mZHrN1IceQbsCg
	 xcenNx8Qs2SdNjsMmytGyxii7dB+HS9FyEbjV3RJgMiLl+Bq8ztaTjvK1vvWl795HFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eKs3WUtsaju6mJpqy7xkoJqxMikTYL9ZCbzZGbizEz8=;
	b=tnP1gND5dY84De5TkcMt4KWkPtnxbxDbqRCnG5tmD53pFWYBPG2tl5xk5j51pvxlrjiy
	 X2JsazQ/PRgXJnanlr2juub74t0KAazlClLuFljMrNu6+9OdA52Tusd25csR8ILra1V5p
	 TI9It9hixJVNTa8HW2zH+1vdk6OzSX3VWDH0h1AeWuC/uqYk3XZwcfuPVrz/Jei3XRpg1
	 b7JOgdZc5+0G2TmSV6RTYnUYCP+w8Ewlm8qJq2GZk5bFgBw9O5MMrwqbz+veS4T1tfo4S
	 eRatluEePPPA5Vy3iYp1aVoMXQQTQHmUqJfcV3e8N1KQKRd2qaAoLPkvtGtntva5yjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxIWFdky;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904DE606A333
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 14:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904DE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxIWFdky
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f712c0186cso8386645ad.3
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 06:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797862614; x=1798467414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKs3WUtsaju6mJpqy7xkoJqxMikTYL9ZCbzZGbizEz8=;
        b=bxIWFdkymR3zgTYrzGS9Uwz55zp+qsCDaAUrZvIzE54YvWnk//kgOLl9aaXYkyAut6
         vxvfYbQPIuHA+J7aTAKeYF1DPBaUIyjaEqCLOmUsog3TM1Ef3HNSvtiTi8a/JUf1ey6j
         QgmWobTVIVHUicb/OvtHSkpa+5skW6R7KM99IbCmK3DnLHe0FT+Y6yxAAu54WRBYmgX0
         lZOGeB/hFWXxKp5Ku12kMfmfqKdTiD3L60f03ORDVImfMwr3T9cKMkSLc5eBPeyWmrPN
         RHpVRKZIhl4P7omfO7ISu0qTH3d3OBiMrt/46rWUOsenndrGmtapW6MBr0sVni4lgqlr
         TZkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862614; x=1798467414;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKs3WUtsaju6mJpqy7xkoJqxMikTYL9ZCbzZGbizEz8=;
        b=N1RJtSnMC50qrmrh2Aw2Vf0RqNk1HF3VMWDCKdL7WQwgxlALm4d+N/PdshTbiSH1Bn
         QVzm8U69UsntXeBRQ2ss9UkqT2VwEA2uzfC9aB/LJx5pWnVsSFEvSgP2uZnHF39DWb5v
         rlvXsz0iUYQSGEWxQXmQqU1CljZBr/fCcPV1BKaqVcrtvHUzbOW4Ju34BiTlCK8UJKBU
         rktffWYBdzBJqJwC7bXggvxPPnbE+EBs+89NFt63HfEBYs6V84LCcWmX2o4vPBqgiyN8
         DpiMBWwjp/DFn+h7y+Y+pbMKf2g4BANd0WfZnAkMNroKblcss3/W431ujMAVtKts37r8
         MGuA==
X-Forwarded-Encrypted: i=1; AL+hErFWuu0jIMJcpDlsbiUI95xu40DvLiogahWfazntmRzTX/s+nG5THsJCnrav5mIyUN/4sdzHkFgL8l0TbQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHI8U8/fBlEZW8qX15dBu+9xWjiZKIpGfDmFYMwKQF0OIOk9waa
	NuytJSuj3K34HDo8ZL76312DQtXlZDq42LS6rC08prbip1+hMCThqPo=
X-Gm-Gg: AZFdTZdfIuupXWyonbcwPdqtwPS23YHTX8+Ryoto2u+A052pGtX/xI4+qxquZdYUQ0t
	qzBIidfSTDTcsQhDlqR2pXeq7pzWYYYvRmL+fSzkkBudVXS4JOUFOUwij6zn/4NjuiX/7UM72Ab
	CHfZRk/X7VMNP3xrlkbLHUBtTYvC28qLhYdraaQiMI9x9SKZwbAEUE3uomsj0roe7fUKnm2sgNj
	ynArn8WMLk/OKGm0CVIIhkJxr79O6BTKJCvFlO09yfYBkZU2K+Barh128d5UrS6vcpFSbVOuIWw
	lPyXeMgRWMLeWlohtIfYQAPEfjyVYJUzm61twbb1g8ItFsBPlTzbUdpQHQD8vhMIwzYa+XTS6Pf
	otiznmG8ZMxQ4gOvJzgwlHs6IsGcAY28vLfT8HJYqUAxrPSvlR9/dkk0lpVV9QHmB5aYAUFkPn7
	i6Ow/fDfqAn5GEt/9O1j3fzYir9K4baZRYHLTyLCLp/9kdleWXjXYVT0SG2CiLPGERe/AR4qF+J
	2GNlAZGhG4xpYG6L1Cc+We2cT7WxTsgmlTBqDBuUZNHoJWvyArjO75iLMw2byF2vygG+x+Z1J58
	jMnZIOEZfsVX3WAT8P2RrK7k/vvhhjrMLejtqccDC0MZ3NxDOgNLRzUICqIQdzCLLX1UKbXJKLs
	WfzO6NfCBRZcTRQ==
X-Received: by 2002:a17:902:c403:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f590d75ad8mr57137935ad.27.1797862613734;
        Mon, 21 Dec 2026 06:16:53 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:896f:a0a7:24c0:52b7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm46897415ad.21.2026.12.21.06.16.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:16:53 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] media: microchip-isc: fix media device lifetime
Date: Mon, 21 Dec 2026 22:16:49 +0800
Message-ID: <20261215-vc-418-f9d2712d804225-0@gmail.com>
X-Mailer: git-send-email 2.50.1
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

isc_async_complete() registers the ISC media device, but the driver
never unregisters it, so /dev/mediaN can outlive the devm-allocated
isc_device that embeds the media_device. This series unregisters it on
remove and on the sama5d2 probe failures after isc_mc_init(), and
keeps a sensor rebind from registering a second devnode.

1/3 unregisters it on remove. The async notifiers go first, so that no
.complete() can register it again, and isc_mc_cleanup() moves after
the last entity removal.

2/3 registers it only once. When the sensor unbinds and binds again,
.complete() would otherwise register a second devnode and orphan the
first one.

3/3 unregisters it on the two sama5d2 probe failures that can follow a
.complete() run by a sensor registering during probe.

Patches 1 and 2 are both needed to fix remove after a sensor rebind.
The series does not address /dev/videoN or a subdev node held open
across remove: the video device, its vb2 queue and the scaler subdev
are embedded in the isc_device too. Nor does it make a sensor rebind
safe: isc_async_complete() registers isc->video_dev again after
.unbind has unregistered and released it, so the embedded struct
device is reused with a freed name and a freed device_private, and
behind the sama7g5 CSI2DC a sensor rebind runs .complete() again
without .unbind. Remove also does not wait for a /dev/mediaN ioctl
that has passed media_devnode_is_registered() but not yet taken the
graph mutex; that needs reference counting in the media core.

Compile-tested on arm64 with GCC 14.2 and W=1 against next-20261130.
Tested in QEMU (arm64 virt) with the unmodified driver code, RAM-backed
registers, fixed clocks and a fake v4l2-async sensor wired directly to
the ISC or XISC, under KASAN and lock debugging. With the series
applied, remove and the two sama5d2 probe failures no longer leave
/dev/mediaN behind or warn about the graph mutex or the IDA, and a
sensor rebind keeps a single /dev/mediaN. Not tested on SAMA5D2 or
SAMA7G5 hardware.

Found by our LLM-integrated static analysis tool under development.

Yige Jiang (3):
  media: microchip-isc: unregister the media device on remove
  media: microchip-isc: register the media device only once
  media: microchip-isc: unregister the media device on sama5d2 probe
    failure

 .../media/platform/microchip/microchip-isc-base.c   | 12 +++++++++---
 .../platform/microchip/microchip-sama5d2-isc.c      | 13 ++++++++++---
 .../platform/microchip/microchip-sama7g5-isc.c      |  6 ++++--
 3 files changed, 23 insertions(+), 8 deletions(-)

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
