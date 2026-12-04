Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349530;
	b=auKu35MP6FGmUp7kxlset73LGUixsiO699ws0X8dleJt6pDAdnpmy5yVwSEZVCmi9nvX
	 6vdZBjL9ebfY9RYT5GpAHTHCDhjJAIpx1HYX/TC04YGWGO2ixDLGGWO6WKBEKiC1YtvA2
	 Jtm26Wfql4g7U/PAkIwRD1+j8raH+05F2ESxAyL0VyMlbgTYvGPCMkaKWMv237aFLKnsM
	 +sQmjaK+btsg7TgvOLaL1u8sn/wOWEnHVoNABfJ6mEMsxTD8HYsudq5x9yGF46n9rEKeN
	 RIC0c8rh5GdrKVdQGlMaAmKuFKbT6v/Evr4E7tg46dOlxQmzUQFPckWXZFBAY81km6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349530;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=2W8eQI74XkkXQQYSTKs5a/PNDMczJ46tQKll5ZgPIaI=;
	b=o0CRTPO0o4XQ/5nZFyKtrlNue1mvXbjWiUqFyFyq4vLmkz6r+QVIF2Lg2ce00j5sx2nZ
	 6CzP5XqrmtsAKKaZdwySrCgYQaxj72qb+mb+/r1AeFDGRQPsh7B6k25caSBqOnL8xmM8a
	 KLywK8VE4sQpvlnM69DW6BmP46BE3FahV+GefDjWTo+nl5R370/Ifl2K1Lm+5Ny2ennmU
	 H640cBPUyrwJEDW7QFbRiBnMkMMqghZL7llhmWqgOxtgrv03qfN9+dLDk1lyITPc/qZkt
	 fUlFIZkh+i6CiK/gJivjzJjEUApJtl7dy+Erg1goJAp6GXFruTpo3z/APGeMfCqpV8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Y9dLzmR/";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8501F606A322
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 01:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8501F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Y9dLzmR/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=2W8eQI74XkkXQQYSTKs5a/PNDMczJ46tQKll5ZgPIaI=;
	b=Y9dLzmR/FQp5oGqBz4GgjkenQVeELY680pYie6jwEgqAg84JCyDKAV67jDhTez
	Wy1WumRdzm7GMgZlPpJFYAaWGl1Lx1NKCWX4Vq3FVrW2JkTzOfEs6aIQiOhqc2c9
	gpiixk9UMzKOOIevJHMZyARgP+J4OqPa5IRUAqOsrxebU=
Received: from Ubuntu26.04LTS (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgA3v+Y3HhJrv7wLIw--.52379S2;
	Fri, 04 Dec 2026 09:58:16 +0800 (CST)
From: Jiaqi Shi <shijiaqi_develop@163.com>
To: Vladimir Zapolskiy <vz@kernel.org>,
	Frank Li <Frank.li@oss.nxp.com>
Cc: Jiaqi Shi <shijiaqi_develop@163.com>,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-staging@lists.linux.dev,
	slongerbeam@gmail.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	Frank.Li@nxp.com,
	kernel@pengutronix.de,
	festevam@gmail.com
Subject: Re: [PATCH v9 0/3] media: imx: staging cleanup
Date: Fri,  4 Dec 2026 09:58:14 +0800
Message-ID: <20261204015814.907870-1-shijiaqi_develop@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <46bf7d8b-04fa-4438-8eb7-0ccc340f4e90@kernel.org>
References: <20261202171827.867089-1-shijiaqi_develop@163.com> <axB4IN9AfrGH2ivr@SMW015318> <46bf7d8b-04fa-4438-8eb7-0ccc340f4e90@kernel.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PCgvCgA3v+Y3HhJrv7wLIw--.52379S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4UtF4kKrWxAr1rWF1xKrg_yoW8XrWrpF
	W3KwnrKr4kK3WS9w1vyw4jqry3ua1fCFW7u39Fq3y5C3y5Jr1rZr4Sya4vgFy5CrsYgF1S
	v3Wj9r98XF9ruFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUpmhrUUUUU=
X-CM-SenderInfo: xvklyxpdtlsvxhyhz0rs6rljoofrz/xtbCzhj0SGsSHjgCggAA31

Hi Vladimir,

On Thu, Dec 03, 2026 at 02:21:42AM +0200, Vladimir Zapolskiy wrote:
> I do have an i.MX6 SabreLite board with the OV5640 sensor, and I can
> ressurect it for testing the series on the weekend. Is it known, if
> this changeset has been tested on some hardware?

Thanks, that would be very helpful. To answer directly: no, this has not
been tested on real hardware.

What I did verify:
- builds on media-committers next; applies cleanly with git am
- checkpatch.pl --strict is clean
- local KUnit for the FIM helper and the capture format logic, and
  vivid/vim2m v4l2-compliance plus streaming in QEMU -- none of which
  exercise the i.MX CSI/IPU register and DMA paths

So your board run would cover exactly the gap. A few things that change
and are worth exercising:

- capture nodes now default to UYVY 640x480 instead of inheriting the
  sensor format, so width/height must be set explicitly on the video node
  (the doc examples were updated accordingly)
- field order: SEQ_TB/SEQ_BT on the source now map to
  INTERLACED_TB/INTERLACED_BT on the capture node, and the user-visible
  field is kept while the resolved order is tracked separately
- controls are no longer inherited to the video node; use the subdev
  nodes (e.g. ipuX_csiY) as before
- the FIM controls/event are removed entirely

If you hit anything, the capture format negotiation (capture_validate_fmt
and __capture_try_fmt) and the CSI/PRP field handling are the most likely
places. Thanks again.

Regards,
Jiaqi

