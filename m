Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063445;
	b=mVupYCVhh4o18GXErZgYDlH/NMYto5S5EzseIFV80U3lnmFPlTpdXow3EuTRhYPCuaXY
	 wRzlCjXLia0YFdKkOiiXxacwpsPrm2lZwswUQp4mRY3Mjl4/eMS34oPAZZDQPb6pltlEH
	 G5NUbYfgrvRaH6WAeDowuwHuWwZpovzqQIR6Wnrxu9ILuPgNTGb6v2QcxV64vMdSZ19m2
	 6u7ijCHSjVNJSQtzx1dyv4Wolq/VGc8nLGB8P1xvawyG3ikoRnUlPmMYU9doSK2UJj+Hn
	 2kjJtipE2/Fgqzon1GQpowq0rqyihRAYp+yZfdcJQ4Iyb+7XLjHuCjyZJYHG7MPhPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063445;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oiURcqMzSrXs+TrVaoA8G6f8k/gT+85O6C9QA1G/xq8=;
	b=YqYhGuwJgzcCSJxBKe7h5KQ0C2JX/kelM73bfk3SilP9sMZ/mnNBc61XQnwaGMJ5nTXH
	 e33aWordbHFI5I0Yo12ggLdBY7jVYNxmp/d9Wwrl54q+MlRQENNPIbFRpOa7OT1AJCsSY
	 /WPfef1lkeVM+TxkI7TBlU31PIoxZgF48lgf4T7HurcIqCL7Az8ecPIIIjLJQG/qkcr2v
	 osCV+lp16yU5mPJUdZoRVU+l4RmZzHY8up7vgzjsNqAZ/Vdoj+GVo9W7gE92B6Bl3yKdS
	 78svPivRG0ZDmcw8QFl7yB2hD35ZP68s+AwZuvo2NBukzVQilt8I1ii5lYgQ5oeBd7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JAdPJXMZ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F2F606A335;
	Mon, 30 Nov 2026 18:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6F2F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JAdPJXMZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063443;
	bh=oc6GBT86thupxEuP61lRldInZAcN0lpMjIHtK1zzLRQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JAdPJXMZtf1ivlsH7MHAXcZPDa2HuPo1dk7lpgr20+SyW0+oEfYe6S4ouJNU3Xk9u
	 TA7EEc4vTGYBzx6VnCOSD8O8T7z4VP2Yo4exPEqiuNLwO/Wcx9Wxj7U2rnPEEPU7pC
	 6TcjtVw3t88TTRdme1Sh709rlTntcUdJXRr2RaXeFTfcaveQBUAQ1+XXuBUKdLzfQZ
	 +XB6cp3pP7oECtop4x5z7LMLgVqioKhwGeE6zV/bxK0oyQg2tuLjbvonn59wD36qef
	 tOKFFZ2+ULeG7XLAyOXJCPIBVWeWRra9nyXHGGgZwYmSTL+27v7NaHyxXD+bO74VZ4
	 BeTWhn6SfV2UA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CB1A017E0648;
	Mon, 30 Nov 2026 19:30:41 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Yemike Abhilash Chandra <y-abhilashchandra@ti.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Kamil Debski <k.debski@samsung.com>,
	Archit Taneja <archit@ti.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: ti: vpe: fix double free after video device registration failure
Date: Mon, 30 Nov 2026 13:29:35 -0500
Message-ID: <179606297702.348956.13512930459151093783.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261103174036.62882-2-fourier.thomas@gmail.com>
References: <20261103174036.62882-2-fourier.thomas@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Tue, 03 Nov 2026 18:40:34 +0100, Thomas Fourier wrote:
> vpe_fw_cb() is called asynchronously by vpe_probe().
> If video_register_device() fails there, all the cleanup functions are
> called. The driver stays bound, so vpe_remove() later does all of this
> again, freeing dev->m2m_dev a second time.
> 
> Leave the cleanup to vpe_remove().
> 
> [...]

Applied, thanks!

[1/1] media: ti: vpe: fix double free after video device registration failure
      commit: 9519a16d412beadc5575fad2566bc0d8ca024027

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
