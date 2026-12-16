Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413515;
	b=zPSvFfQuatQc+SoMEV23dxZtHOBOL1EteSblQHh/N2F+1//PdwO9t/s5QIkFIebh+my4
	 SsTbSQlbBeCw4cGLqq2N6YS1C52dNnNILSmYGtK+kZ58pj5DrenUHIso3+i5jfMJM/X8K
	 ehp7L6uCfvc8yWToCsYgY/IKQ1O2FAWM1f6uNo6cii61NBTtyxpTdHFpW4g73hLEneZhd
	 mnQdwD2FQujv9AQBw5kwBpkSQQmP4En+E1K/wSYyRMvwfVox1m1CZkZBRR6yQdLBAUugS
	 3eVLrBgHcQ+gse8lTfXi97qV1iT2LkqINiVS1v5f6P2WHNXzBw133HtBs2ceGHynkgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tIdhQeaUPgust8ePVLF/8Fn3hJDpBcDBBFBcgrJYWPQ=;
	b=OMp01itRMPsYUGHsYGPxAgmCzz3VB/J6DKaeSKl2olARPH9WqMkxWzPJiml0Y1o85SV7
	 VaPs8jm2jf1v7i0tzuQ7Hso42nPsJCWBWPdA948eGgcqui9RCERV2pmHR11S2ypbJEvY7
	 nVIJFhrlJFnabkRYBDnZzpUT62z/2zq11K3My7S1Ks0iHOdvLHrjMnGJZRpK5p8k80EGQ
	 +0z6/Lr+36/EfZnuPgY3Ak/BMsrlwYRDLNLTUcL51YTVQP9BYV1uGva71BibmwGKpTUYQ
	 +8gWH7HcBQYWFaE+3w1vUMbkTrFtIfCZl9C8AofvtutCYMBNo84VHXWF+MJCOT+vjlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSlGivmn;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006ED606A329
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 006ED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSlGivmn
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c525b413cceso311295566b.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 01:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413513; x=1798018313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tIdhQeaUPgust8ePVLF/8Fn3hJDpBcDBBFBcgrJYWPQ=;
        b=pSlGivmn29YMmU9nIvF7GKwXWv1kH3wGeeQe5kwekRKljywdY5T/I0GdyEm98LdZoV
         V30DoNmhJDe5Aopum34Gz0624Zd7+TcwyOduoYm0yoNkOjm/XFKnDOvzibTH+1Zf7Cpt
         grCwQdujTU+3aUF5lHlmZb7GfwrSrCKTo9WmfO+wsgQ2720XJY/7Mj4knXK788e7dxAA
         Bnq1S8V5aAr7HT37D5FrFqfPvtRZdZj/V/h0O+fQ7w2t56RyjKTcu0S5Xnker/vxwT0I
         oF7LYh4l8TBYzsRD9N97Gi1DSYVxCclvWI+9Y7pz+j6HUzCGMhHuadd+zWEBzOR4foAg
         EZRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413513; x=1798018313;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tIdhQeaUPgust8ePVLF/8Fn3hJDpBcDBBFBcgrJYWPQ=;
        b=sJgzuHXOwuIxbWSxti1w47AQMYdFELNmvGjOM7Cg8wJiLDMeqOwmYrbmQJ0fJjfgMD
         Bg4KLpsPNpUEZLAHXdwvYSL2p1gD9GpfFtF34izltDOX+4RG+LqnN+oyHoRKpCAKil9k
         N9mAbKZyBUMF6F+LihBIAJ2rPaUxzN+/J7K25NPXPDJnBDUvV5m/wBJnusFkGYQT/LL9
         9oiT0Fhz5kD6ArOYJSc9HPZwIKJrpa3NCIm7DVYaGSEOsYQ3kb8wYqOGMDk+2YVM3dLu
         Znfq2sGXttiIwzyoEEQyWJO9SHXUg+zEiiPyvJoLwnXDD5LpcoDF/HqVnbx0YbUVRP4G
         Rj/w==
X-Gm-Message-State: AB4q+uF5seiUahhn44c9UKcSkBHKORrJ+/xqvybSwoCYlQMuW3BIgxc3
	aytk5kaiiAiG2VAExpaFjGhcUQzedBdHUJxFXZRpvNI/9A8yGBqmERk3
X-Gm-Gg: AZFdTZdHWd/n5InnAd8aTKF1d0JMVi9QXrnc3gX0XKJxXylEmwOZ1VufBcgjsy71Mic
	jcPRt0WrQUbj2mLcTKzSrPeKw91V47v+x35nelSDD6i93DH0f79chK914hc5KH/53x+0jHKe+d2
	8oL2W+YWz9FxiL/W/W/6J6OlGNGrekylmL/K/IoEkpxhG4W2BExl2DAUZuJjDoozZPXwmkUl4XR
	FPcLAHlSEmAMVRUG2O+oSGyOpg2KG79KY06xIncfZuWkOIO9MwDD9LgSsIA/NTUHqXsusj3RH5W
	tvn4WR5XSVxepgyQT8t+E/bXcEE8CF1DhtmsL6usdcFTZmW9a9iIdEHE29EdSwPEVDGX2unen/x
	BQTCaiEnadvA2Kfz9CzT0t1qHPVmT/o2mXrn6w5f/gzscfqbDRL2MWntFmEJqtkwF2HlvZo+phD
	qWFV33upjZrkix1mKnR7xgCINsVb2X+V6/C2mh8cAxHxboVVq4Y/K6UwWDoum30hzmBEHWIPmtO
	/ixipubcGgsWvosUU9AKiOAuGJ59EHrB+XvZWcJR4a5bg/OwC5fHChQY30AC3eX/vW1zvPGqqDU
	lYp6RyLVwu7f8gMIYdB5vfvlsDly7l+lJ/fp3LIIWPnnuwl1uTzXfA9Wfs96aHjgNMg+Hgjy/nz
	gELyAcKE4DTY3kss2AwVbvDw7Nwl7dYg=
X-Received: by 2002:a17:907:fdc1:b0:c55:f3a0:42f6 with SMTP id a640c23a62f3a-c566e4656a0mr187677466b.18.1797413513027;
        Wed, 16 Dec 2026 01:31:53 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:52 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Hao-Qun Huang <alvinhuang0603@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-tegra@vger.kernel.org
Subject: [PATCH v2 0/3] staging: media: tegra-video: vi: fixes before moving to /media
Date: Wed, 16 Dec 2026 11:31:30 +0200
Message-ID: <20261216093133.148097-1-clamor95@gmail.com>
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

Sashiko reported possible preexisting issues in my patchset that
converts Tegra Video from video-centric to media-centric. This
patchset fixes them before migration to media subsystem.

---
Changes in v2:
- added Fixes: tags
- added vb2_is_streaming() check into tegra_channel_queue_setup()
- added commit, fixing tegra_channel_setup_ctrl_handler() calls
- removed video_register_device() comment
---

Svyatoslav Ryhel (3):
  staging: media: tegra-video: vi: Run channel_queue_setup() when
    *nplanes is non-zero
  staging: media: tegra-video: vi: Setup controls before registering
    video device
  staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while
    queue is busy

 drivers/staging/media/tegra-video/vi.c | 49 +++++++++++++-------------
 1 file changed, 25 insertions(+), 24 deletions(-)

-- 
2.53.0

