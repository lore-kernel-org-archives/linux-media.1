Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816093;
	b=jdyVCwKsx+h3YJ80KiWCvxcHpD5wFWWcF24IiMC5YaoUtY+pV3fM4tDrZ1QBcbF3zBij
	 x1oBQyOofiy8VagLX4mWi6bV7CrhO55IoHTQQlbOHlRH2INxQjq2B7U4fdg5Xia6VYpAA
	 acpdkZTgeE7sFgUsrCSG8cWv2EdEPOa1dZEpn4nu2Dd0jsKBphIOSAgRsEbtDA96Hyain
	 j0eFce7RhSQ6ztHMMC4hbINGguNgK1CZsQdNh0x+deUI0DBy8TnoCIjs1ecKTmLSvGcbd
	 ROHJJ/qpzB/jtQFoCd7dNDvYLUAlZhuCYOYesEZZxzCzkrBJDt9C5lrMSGPKEsz1Wqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XyrtYuHKKI7CT8klWLKg0d1grGJ3d5lmbMQAZeGgLBc=;
	b=cBGJj+YYCJiXfFeWC7XvbiK/pqlr8nBJjcD/j2K3Jm6VyivIEweQMazDt+vImVcWnGA8
	 3SDRNVB9S1X5rGowWuRfC9kvmCL4Y3+I5+7YTr2Wcy70hS7R4OFrPm8StuVGjFCNcijXF
	 G5Oan/MUYdUIZzvqTddUhfAtfHcJDyF8ZLbhl2mIOTLApLrlWiLk0i9cE2GVpxqOGI4xY
	 ksUsisW15o6CTVpHdIovgJTkgllxWZoGX9m/hctZRPr4UH2sktUdMLe53JNBuZUbtvHHL
	 yOPdfnNtFFUOTjhRR+PjpxFalzxAAbsFe1M+0Vs4BjDBsJeDWxIs8SKtvfMCfBBo70w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iiUSMSCy;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305EA606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 01:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iiUSMSCy
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9213922de73so55131646d6.1
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 17:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816092; x=1798420892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyrtYuHKKI7CT8klWLKg0d1grGJ3d5lmbMQAZeGgLBc=;
        b=iiUSMSCyF8kOchphVKC/1X8j61LtbK64Qjn6Ce1kNaBiNkyhOm91QEqGA8a81vqse6
         9sgj6MIGcI82DAyfZ6AFxLXDzz6wSKcNtgVRJsiuUhW0esK5zISgwY9/5mHBGO0XBsN+
         3g6HVIvQMJsrVkjYVVl32DxSBbzIIK1EC26aErXHwdLC8V6OqVTzOlG5eK9J3PvmNaPR
         wHSpElvBrQ3h3mMgQIObcb+C5XMxaHLJr1im1b4uvzl13sfmWYT+MbCbKzSsYrYAVa9w
         lht23APJbsCAr8wvxIvGkfFSldq2Kf6gzySsUDoEAz4JdMG+M6zgkh9VJfhsFrNx0MKh
         QYuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816092; x=1798420892;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyrtYuHKKI7CT8klWLKg0d1grGJ3d5lmbMQAZeGgLBc=;
        b=neXb4EAz/N4sU9Vdk/6YALza/4qo+W3NZLPhdhh4qO4MJPkkRSvn00m4Ql5R4ElCKs
         6h3rYccqWwXCqfEReMa74vGWpRhsUIh5STPCSFyDuADDJlKnmP9MJ6Yed4b3N1c9R82I
         J1gZTcqKHp91h9dCs6u9d2F9mExKM6O6poI2Y/emFEyWVqsNA6oiEswtigHg0z4tORDX
         U8njblBZZn4pTbzDZOSdCDK6SwmK4LzgwCjE4bkwnbjEQuLrfmgCUKHqQRA4TGun13XH
         DQ/Oo0XBk/QTE3svGmiaNiPdB/oXszmH/VxrWsPs5WANOtSuS2vRkxxjdhh+jpDJ8dQp
         mrrg==
X-Gm-Message-State: AB4q+uHU/bNErnaFWzQjTF1FY1uxQBjouqCD8AXOS6n4v72z8ia5bibt
	tBe20kcT/zWTcaZ4yaSDTBkbeajsnust7iGwgyRrdK4Pl4/zoDnMerJF
X-Gm-Gg: AZFdTZfBZ2BoTyBqvrs4PUXtztC9A6aMC+F46sa8cTs2biqOWEnVnYyjJr338PWOT4C
	mclkIMvmQV8N2ZMvchgSscVxBkkeX9KEHhhho0zSm/VGpdQJHDwu0AZkS3kJmyU7bYcIf1zY/OP
	SiZxgZb8vlI5okkxsJwj/p/fmT+iiNLcX73PMtrVkeyCyJfP7TP3nhPx5yyrhX0gk1wj4OEOROM
	LyjM9niYkVSFX5WHiWmTAV062V0qYOILfTR7hXJzpz2W+4YwSoXevC4pdqHIeVuZ/tXknEA0LrN
	DfQei3qgQLJYD6cWHUT33/0JOZUdu+1wFa29Kus4LMQog1Q65sILbapUoPKAWVRTA0ZhIK0R7zY
	rZiGrTa/whpryY/dy+uWqXAizogPI73mgxsIH6YPzz/wrcEKFFDlFY7jO5MIRClZkxz56IYePVK
	zdh60X/Cuu+qarCMyTZXbTFKUgXcQa5+6JktSrPdtmwHAa90Sc/SBPcKs07ubGVNq4ixlgYTD1A
	EXJ5HSWr7qAsnlRrA57DAkNEQkEZZ3Tn/1JHSZnsD3BS5YJx4jyKygnuw6gc+HuMNYLRLi/CCyQ
	nb8y69UlAya32IKTZBg8ZVDqS+GRewjY7NmSZClc+FzqRMBljzMgpJ7tVs38HlRnDrrc3WcsWlG
	I2Y6Z7nGFd7WT9TnBvRSj/F4/rjz/BQ==
X-Received: by 2002:a05:6214:5006:b0:924:77ff:1bbd with SMTP id 6a1803df08f44-92477ff20e2mr87868636d6.26.1797816092181;
        Sun, 20 Dec 2026 17:21:32 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92490207a86sm8898676d6.37.2026.12.20.17.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:21:32 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 0/2] media: microchip-isc: Fix white balance races
Date: Mon, 21 Dec 2026 01:21:19 +0000
Message-ID: <20261221012126.22010-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The AWB work races with S_CTRL on the white balance mode: a one-time
WB completion can overwrite a new mode, and a histogram in flight can
overwrite manual gains after AWB is turned off. Patch 2 depends on
patch 1.

Found by static analysis and checked against the source. All patches
are compile-tested only.

  media: microchip-isc: serialize one-time WB completion with s_ctrl
  media: microchip-isc: keep manual WB values after AWB is turned off
