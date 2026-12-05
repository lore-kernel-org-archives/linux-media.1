Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493851;
	b=kJncffNDbagWTzq3JwoM19Zj+NU9vo2hhVh1eWRBUbqdxZS6XgnQ3k8z0VIhOcPDSvTC
	 /BUnBegDrPQNyIvp3HUzqOjDMFl69xTuW5hKA3OS6yVQOqMd4PR9Bs0x0ATGtXS6rBFEt
	 xEurP1XnaksahUxftsfS6BZsAfR7CFEfS3vN6AVjPvfWP1Py7GV6ybjoovkq9I8q2mnia
	 R+p0sec1xJ3s5tJwTZUgwdKtevAlBG6ZtTcjfnvX9Y9p2m+3H3Pf/hkrRw2okFr+XdXVd
	 UXdRindSJTvO/okRGwolk15rpy2vpXbFDHAzuZEzNQLMM4tDKb546aqw2IY0tL9cCCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=PULJ6ylnP6HpxRy8V+Dcw6bm4fAHVCXF9u00rGwzEyc=;
	b=dkrufTuyCbI5B6zd1OiieRL5msjKniYCqjLdwCc7pWPDBtofMn+6vSJoBHfUMyRQths9
	 I+qtqIessrGrlYDi7UzXIIKJBHj+E0lPxSNnvooueE30S3EO0wBHp+ZeJN6lHZ0a5+s2A
	 ArGx7pgbGPVddK7IQEZwAV9gs7GKVhPQdhY+QnM+ulJF48/VX2RJI6NCfpqk4AvtbdKx3
	 IFNpMh618nvCg7da/vnvNw5MfzvMKm7QFxILB+goP8utcUVmaaTO76OI/Gp029kr6fGET
	 ZCxmus6ItaCxyNxQyUNaauD4E0XpveeyXYDSkqYwlwOBQxAg3ugAU9GVOwRMKhJfufA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0UOBbi2;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F055606A322
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 18:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F055606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0UOBbi2
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso1537384e87.0
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 10:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493848; x=1797098648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PULJ6ylnP6HpxRy8V+Dcw6bm4fAHVCXF9u00rGwzEyc=;
        b=A0UOBbi2hZEyI1w0tWnKCji1epVqdpmnFrvL/aX2gJhzf09FifzNTTqYs7KuzdUlom
         sb2yXZ8G6pQ0W/8mGx/u/z7P3A4V5RVsqcpybpw4C5ERSitu6nvUeqGBK5uXc7K9+77T
         +KD3/XBnk9NkVsaUq2Npqib8lF+IcBw1cdefNHfytjGpcXZsRhb5CxBVR4b34f2+Imo0
         /mI0uDxqqCUskhvKJgeRRSLpAk2ZEkOhCBXE/r3YQieaC/ja/wcTkE34shuI/xIhUl8O
         l1Kfq5o2/8mGTkJQH1eqNpcUwMu1XnPQAVqSC1GznaEZb/6i0N2sEJgVsCSSePi1jZyV
         no+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493848; x=1797098648;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PULJ6ylnP6HpxRy8V+Dcw6bm4fAHVCXF9u00rGwzEyc=;
        b=uKiqTPAdLpSiWQUnSPegMSi8CK5aNmlYsjQnSU4ZmWJGPZ7RKPLMileDfEXRn2Cpkx
         9C1heOVyVHmcQsXAygTO9RIKAcRxJ97b4pVpgxuY7d40D/mdPMy9aQ6kfa89ycjpeye1
         CrjTkqG4jVHcoNCdYhTIcksKp7XsPErf0ok1FJpCLlQ5XjHR4VP2axqFigB4AyzwPeyx
         MYmTYA0b9IcW3EzfGLvF6pnlDZyJK4gygvAyYNmnaXr9AWMCmrOoHtxULlRh57fBeLJt
         YXyNreELegqhKzyyvHdrgNnp6iUh1xwNxf1+guHp3r34bkmQrdNLI2NYBTszWsM7l9AU
         6RtQ==
X-Forwarded-Encrypted: i=1; AL+hErGUjV7puVteZec1v5iPvR7P19xDtUnzK76g1LYhB/WjZatfpOHVgE/iLBXbc/j4PvK5X30t+U+uCOB2XA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE147KXQ4ocNw0fa6Ymzc5+yQwhefFXiSvsbOGPpP5/jrCj8XE0
	I2pDrOp5j5dlkY7jLwF9gUAbXeYcZE2IJ4033/1JtwlxMcEDGc0vDDJb
X-Gm-Gg: AZFdTZeetBjnwhef8XUssRLHKDmHdT8mLyvWT+O2o2aOmJT8/Z+FOuATgBCadNf+1Eb
	AyIe/cSkTcOVk/MbrAugqSAcZj7uNfbPVHoLjsu4/xXIQiYMU/G1jyhUTHQjOVOpnmNBxfY/kbl
	9Ir1Nuh3aP0Cce57MTcg/zve5wwRqszqnvDMkQGXmATP4Y/ctb6Kdi9QoMTz7uZoRtyGlBv04nC
	TzlnEPHPl3ooj7pHsU0bDWIesJ4QJfcGw1yhpI/LmZ1cWk9J4H0s8wXkACCchIgA4/SEQDxxpiT
	wuv7EzGwc26jPuyNdPm2gE5dLAvWtWSoA48Sd4cuiqOmiwlc+UEuFLxi8RfREZGsxZ//oR5ddIV
	SvWY29SO4pTqBzoKjtqHUeIuNYATHXFymb32K/6pqAg2JXXg5fLehSRV9ulUebE+0hOtaUpCC28
	ZhHtPHKPbPmg6ujpetW1QGUcFeAPRjt18KiFG0vA+l6NkkLQ43J8UpHwp0n3saJZYEuwnNT/igq
	9vqyKpCYTB+BKqYnQYwbn9PTxKcpI1xN4ldqmBdpozyXv7ZPTsxzKsMkMOR+hQravNFVeDjYMN1
	RTnEC+70StiBkONdnyKro2Hh/o2wr6F90DXNe4i6F3OmN1+X0vbvfvdSe4QymNU22C703FMN9pT
	kPRw0w7ucGGoY8zpyIOQQqCgJQ+NtPoj3f1tcPIqOCHEjaSmUsSW4HfRVoDTPUnYUCpRnjvCWOX
	NTq/QOJ4yxSjQLoZyEOmhBGf1eBvwl+H7uXT3XSgtMfxZ5YgkIGEcN
X-Received: by 2002:a05:6512:1256:b0:5c1:b29a:1ba3 with SMTP id 2adb3069b0e04-5c3861d4c89mr1489287e87.29.1796493847951;
        Sat, 05 Dec 2026 10:04:07 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0036cb9f9sm20906591fa.5.2026.12.05.10.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:04:07 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Stanimir Varbanov <stanimir.varbanov@linaro.org>,
	Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] media: venus: vdec: signal EOS with a real buffer
Date: Sat,  5 Dec 2026 20:03:52 +0200
Message-ID: <20261205180353.1404720-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260928-venus-vdec-eos-v1-1-6e9eb3ce9849@ixit.cz>
References: <20260928-venus-vdec-eos-v1-0-6e9eb3ce9849@ixit.cz> <20260928-venus-vdec-eos-v1-1-6e9eb3ce9849@ixit.cz>
Content-Type: text/plain; charset="us-ascii"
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

On Mon, Sep 28, 2026 at 11:40:14PM +0200, David Heidelberg wrote:
> Allocate a small buffer the first time a decoder instance is drained and
> use its device address for the EOS command, so the firmware gets an
> address that is mapped and outside the protected regions. The firmware
> then drains normally: all frames are returned and the last capture
> buffer carries V4L2_BUF_FLAG_LAST.

Tested on a Xiaomi Mi 9 SE (SDM712, sdm845-venus-v2, firmware
VIDEO.VE.5.0-00084), on the sdm670-mainline 7.3.7 tree with the phone's
device tree, which is not upstream yet. That tree sends address 0 for
the decoder EOS on HFI 4xx; I reverted that first, so the patch was
tested against the upstream EOS path.

With ffmpeg's h264_v4l2m2m, hevc_v4l2m2m and vp9_v4l2m2m decoders, a
1080p30 clip of 900 frames decodes to the end in each format, and every
frame, the last one included, matches ffmpeg's software decoder. No
driver or firmware errors are logged. With address 0, the HEVC drain
never finished and the end of a VP9 session crashed the firmware.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712)

The encoder has the same problem on this firmware: V4L2_ENC_CMD_STOP
queues 0xdeadb000, the firmware rejects it with session error 1001, and
an SMMU fault and a firmware crash follow. Giving the encoder a buffer
the same way fixes it here: H.264, HEVC and VP8 encodes drain cleanly.
I can send that as a patch on top of this series.
