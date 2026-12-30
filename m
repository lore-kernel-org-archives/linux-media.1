Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630625;
	b=xW8osCkgtRkmSlP6Gb7Ye+MkURNFcx1TexlxHhg8Ct1amgPRbWHhWXharwZrphmqDKrc
	 Aq56WX8RSCVeHs6T3ma98mKW1Rhith1x9IDzmcsoei6YXL98mbjukT2fG90qA56E8ObiM
	 xFGHM5mteIPUKwVn1mTUdhRxRi3wgcqOyPobSJAya4gtjUvnmWYQpevTPiLcmmHfEE9Fv
	 7DXOyGudj2OXh2atcClsvQF9LvFOnw+D9p0dTwP3DcJz6IBsEwF47zcam+t7xMJPYrttl
	 Ybl32LIYo7eX2m0I05uoqrsJF3ys5KAIX48clb2S4s4p1bIFswB8uhdwu34Mpu+P9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DdW51VoEcJJXSB6/doYJUcMxwd50gx01/TTLx5dDGwU=;
	b=WmdpkcbJwZLDOljlGd2Wr2IPslcBqXU7EukNA1rODfSMtkzwBu/fBlJK0Hnk8Qq3vVNz
	 C3TPgTrBZ8PoFNPnH9UQcCD0kYd4pC19SUoKUIS5XH6NtfkTNJltAOVD56fT3KSJqYjjN
	 RGgjxiDuLciWbKG2iTzoNiOvpOv80YOz+RTIRSfYJsUMiz5agGSlHrRnLJJASjYx+FkQR
	 D3KwsI6Zp+LcPnkrtW0+P7WevWA3wBTHsJ/Jttip7OwPkHXacM/LPoMpAMGe9q489st4y
	 bmH6XN/pbRWBBZbooPn7vzcyY0sYYBWdnp9tFGSqc7r1zPICAnluufH3AHL3DO8wBSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6Kg0dCs;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FBC606A690
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97FBC606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6Kg0dCs
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so55638065e9.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630624; x=1799235424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdW51VoEcJJXSB6/doYJUcMxwd50gx01/TTLx5dDGwU=;
        b=x6Kg0dCsHAlzoYbMK1AY/t5AN//VA0fhM1Z4tcb48XDHb8BU/v0RixF9YqOLUv1beL
         BpRFCOy+hOtDbC+IaYePOLN6nlOOyjV2GM/it+F/g3RFAB4HqkuPCCRiB0fitvTxFcEZ
         1i2twSlTFOAb1wiatPXWS9JU244fm6S9EtbxYJAMiv/GXBJryWlUgRMuMVfrfbnpmvQ7
         0kgAALU1KJ/ZtfVKt9kC761HHVMPRKxg/oeGtY2xNUGejm1/knkSysDxjB9RJkAKXcoh
         Ad5BLJyK0ZUuII3GZ1cUx24ZTQOwy7GDOVJZgjwJi0hLleS9ACNAw4cFduVT2Lv5EY63
         7m+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630624; x=1799235424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdW51VoEcJJXSB6/doYJUcMxwd50gx01/TTLx5dDGwU=;
        b=lMgFMpq9SdJbKs+s8dDcJGGcdUojXrgtdvmPlqlP9qv4pnBlqXSOuG7ZaKmKEWtjHd
         dkQr2TgyJBU1sL0+G8w+AgDi4tEl/MRU5w+mxatCoBNiwK6BaswjglbV5HWfgsjs3l+D
         m0RBWNG8zmfF/wlHJxtrT/EvqlRvgWSs1uILD6J2GgVGly3LESsEOXK1Ub2L0jKIw9pB
         DKWAxrVU1khPoGbvwAD8qLHW7jxI61/ecA/58bjThBqQyfcvpOyPpPs2Mok2LrtfrWW2
         QLx1052lsSDCKgxgMle8DJ9uTTdSaY3g5vF6e84gbC755h2Sci4tOfRyuKvHkBpMcIyD
         gYRg==
X-Forwarded-Encrypted: i=1; AL+hErEYJEAdpzByOuZnjnQPTXFo2cHHR7b7If+LDw5NeMIFtvyio10sirINiNzjDxAzGFl5n1LLm0uhhSCXBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgXxq1MsqWUbYvUxvpGIJ5psRvFQ87nZ4DXo1MbIqRACny9Jjx
	OxK/NwEryBk8X69kj2oGXoss+4eMYV/kMFjKDKxps9bDCK+azyfBzE++zb+RLJw9fwk=
X-Gm-Gg: AZFdTZexs/zURsWF5iZZRnJoE1NOh1RNABGMNbqQapZ7ioPxKnpJAJ4YI3oxiCp0wzh
	w1GDSh//+Nj39mSHHvClEtHHRS/lkkwjK//x8OOq3m1AbzqXi0sW5+x2JpRETpUnBJWLEt/ixC+
	dfPrsssTXimkQVHjnGfA7+bbmZDUy46E83H618loPiYwbdFJPSSJzQvpvFHTP9keHhIo/rksOh4
	q8UJso7d8bvbW3b3k2DXMqRJqRbONbltEGUhWfxDIJn06wfJXDbzqfPDCgmgFJRy9a9RZdAqE7o
	mFwvDUeBYnp3k7lMxxjJf+2LdX8XmlFPUrOGAspQQJkN2Ja6qNRbyw5+lE/OGMrHwbWqVsYumHb
	VrpukkUpUtbV6JyQziQfYag7ig46JDO88EWgGu1YbpWwdlydGUF2AeynHHlkwu3FXGF0IPOWrPe
	r0aob1vDUeNZvNnM8hp0ZU4ygzb8HKvBzloiZiihL403Mx2ie32YeD+O0MQiiQ32evuVBgsp9hi
	lqr/N2YeJaDCpeVy2eUZTRv7CejqlKDQ6/cmUBH3jrlZ7pZOZw0sbud8eDPUYvOK2yvzDqzRJz0
	H89KiXpoa4Qql9DZNt0AseOh8lpegQV6f78ROraWMOZ4AXBNwrqMeJ0LNGctosMea9f31jQQSEm
	yuHlSjbahyW4Tg8KOsXRXIeHVIEamYG01G1vdnPb93WX8/U4937dGpmbbs4At6Iz/MMyAKl+x
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdcf8e76fbmr408454905e9.32.1798630623921;
        Wed, 30 Dec 2026 03:37:03 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:03 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/5] media: rockchip: rkvenc: Fix and extend encoding on the RK3566
Date: Wed, 30 Dec 2026 12:36:57 +0100
Message-ID: <20261230113702.1817047-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1794666330.git.daniel@makrotopia.org>
References: <cover.1794666330.git.daniel@makrotopia.org>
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

Hi Daniel,

You wrote that you would test the vepu540 variant on an RK3568 board before
the next version. I use your driver on an RK3566, to stream an HDMI capture
in H.264, and these are the changes it needed:

- H.264 pictures are corrupted without the "cross lines" bit (patch 1);
- the motion search uses the RAM layout of the RV1126 (patch 2);
- packed YUV 4:2:2 and RGB input (patch 3);
- controls that applications written for other encoders expect (patch 4);
- the requested size of the coded buffers is ignored, so frames can still be
  lost when the application limits the QP (patch 5).

Patch 1 probably matters for the RV1126 as well, as Rockchip's MPP sets the
bit on both variants. On the RK3566, streams up to 1920 pixels wide decode
without any error although they are corrupted, so the problem only shows when
the pictures are compared with the source. I do not have an RV1126: could you
check it there? Patches 3 to 5 apply to it too, and are not tested on it
either.

If the driver moves to the DRM side, I expect patches 1 and 2 to remain
relevant, as they are about the register values.

The base is RFC v2 as found in OpenWrt (commit 5dfb7451eb7f, patches 183-03
and 183-06 for Linux 6.18), ported to Linux 7.4. I did not find that version
on the list. Feel free to fold these changes into your next version, or tell
me which tree to rebase them on.

Tested on a BigTreeTech CB2 (RK3566) with Linux 7.4, by comparing the decoded
streams with the source, at 640x480, 1280x720, 1920x1080 and 2560x1440 in
H.264 and in HEVC, and with live 1920x1080p50 captures.

Two problems remain on the RK3566, with or without these patches:

- HEVC pictures wider than 2048 pixels are wrong, from the first frame:
  2048x1152 is fine, 2304x1296 and 2560x1440 are not;
- for pictures wider than 1920 pixels, two runs on the same pictures give
  different streams. In H.264, and in HEVC up to 2048 pixels, they still
  decode correctly.

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

Benoit

Benoit DE RANCOURT (5):
  media: rockchip: rkvenc: Encode H.264 slices of several rows correctly
  media: rockchip: rkvenc: Size the motion search RAM of the vepu540
  media: rockchip: rkvenc: Accept packed YUV 4:2:2 and RGB pictures
  media: rockchip: rkvenc: Add the repeated header control and
    constrained baseline
  media: rockchip: rkvenc: Honour the requested size of the coded
    buffers

 .../media/platform/rockchip/rkvenc/Kconfig    |   5 +-
 .../platform/rockchip/rkvenc/rkvenc-v4l2.c    | 120 ++++++++++++++----
 .../rockchip/rkvenc/rkvenc-vepu541-h264.c     |  48 ++++++-
 .../rockchip/rkvenc/rkvenc-vepu541-hevc.c     |   9 +-
 .../rockchip/rkvenc/rkvenc-vepu541-regs.h     |  26 ++++
 .../platform/rockchip/rkvenc/rkvenc-vepu541.c |  25 +++-
 .../platform/rockchip/rkvenc/rkvenc-vepu541.h |  21 +++
 .../media/platform/rockchip/rkvenc/rkvenc.h   |   5 +-
 8 files changed, 222 insertions(+), 37 deletions(-)

-- 
2.56.1

