Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621391;
	b=WuYdPgPe87c3EOneX1P/WvWUDYcDr6zZkgFd8+HpfadksAlNJfLQQ0E+J7ZHyoancWb9
	 nWBsJ/N8KoNEF1T6d8hZXsfbeaVJ8eGq4iVO5BVqtJm0oSxByi75Lgk22k0mXLVqDuVVI
	 o59waVMe5zUOaEHnVJdH3+hdSlZpVIGB5iAjq9v7HlAfFpVmqqjK0He0eRcbK4h30IHJ9
	 +20swMYI/wMQPUaqiKp/QdCGUlVFa1F/WLooxc6N+xA+OwW93o0kzUrAb4+crqFz4mXG4
	 GHnoG0NENDw74CPvE8QSG5bcHGIgHNs29XZouBSDqdjYcOtTbWDJFdvCiZDXKs4QEdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621391;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6uadD2D33hK/0xMQQdaUyvhXAfBFngO/fZ1m5EjzXqY=;
	b=pSy8bZs2rkHgSb0h2FI5kUpKoF9cDFeq/ddKDfst5ZKtCZzFbVo3ulSqLK153YNDzELW
	 E2IevBkvjPu5URT36YBsvakwj/TWHju/XZ88xB4izOp4nT4NTgXyYESRFTMdGwqRj5fX/
	 IHo7aVGsGCieX3RgV88JiI3qqx+a9RRMmpq8gYG5W1rgjv5yFetmmg+ZL6o8j+sXB8Idy
	 kjy3/kK1Quvsppbbp3bXL4dEUdl4r/wAtZttwQvGlPmm/78fmLWTJcN8EQfa3ApLECTSp
	 mkUN2HgJlU/FBbPAsyRiQz9SXCo5QYGuRCwXOfLL0HojbsmEY8eFFgIOJyIkDIEroTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SrY9T84D;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC6D60A2604;
	Wed, 30 Dec 2026 09:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC6D60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SrY9T84D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=6uadD2D33hK/0xMQQdaUyvhXAfBFngO/fZ1m5EjzXqY=;
	b=SrY9T84DcRINlEBJRGM1GvbXUl7bj5PtB/lZ6/ZKccDBsnIs6rPYCQmef68cj/
	DLd+rXKAUEz3lGPf73XYxNIj8aev0q1r16fkOB519zvqfOwXbKdmMElyj7nhJVIc
	B4G3cQtcHvNIeD+bXrcstR0kiZJX1Hp1sJ/DefF1qAMho=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wBXHMy2yDRrVtpWSA--.47517S2;
	Wed, 30 Dec 2026 17:02:46 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: sakari.ailus@linux.intel.com, hverkuil+cisco@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com
Subject: Re: [RFC PATCH v4 0/3] media: i2c: Y700 camera sensors and VCM (RFC)
Date: Wed, 30 Dec 2026 17:02:46 +0800
Message-ID: <179862136605.19048.14815296317518305847@163.com>
In-Reply-To: <179862131087.2440.5250241404471846995@163.com>
References: <179862131087.2440.5250241404471846995@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wBXHMy2yDRrVtpWSA--.47517S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Wr18tw15XryUCFW5Wr1DAwb_yoWkWwb_u3
	95Xr93J3W8Cr1UZFnYyr4DZF1kKFWUCr9YyF97tFW3W34UZrs5AF4kWr9xuFyxta13AryD
	Grn5trWxGFnxWjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRR0tCDUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xZHS2s0yLYV5AAA3h

Hi all,

I'm withdrawing this v4 series. Following the v3 review, it's clear that
the board-specific y700-camera driver is not the right upstream shape.
The remaining issues include:

- it duplicates the existing ov13b10 driver and claims the generic
  ovti,ov13b10 / samsung,s5k4h7 compatibles without DT bindings;
- it embeds the GT9768 VCM in the sensor instead of using a standard lens
  driver;
- it uses the deprecated .s_stream path and omits the modern sensor APIs
  (enable_streams/disable_streams, v4l2_fwnode_device_parse,
  v4l2_ctrl_new_fwnode_properties, v4l2_async_register_subdev_sensor);
- it has several lifetime, power-management and control-path issues
  (devm sensor UAF on unbind, CONFIG_PM=n, staging ctrl->val, atomic
  writes, etc.).

I'll rework this properly: add a DT-capable S5K4H7 sensor driver, extend
the existing ov13b10 driver for DT and the Y700 module, move the GT9768
VCM to a standard lens driver (or extend dw9768), add DT bindings, and
rework the control/power/streaming paths to current V4L2 APIs. I won't
resubmit the board-specific combined driver.

Thanks,
River

