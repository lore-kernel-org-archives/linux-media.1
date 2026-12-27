Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798373479;
	b=3/joKBUQB5h5t//VWEXU1ghs6bz3RR3We2igtE2fPcIA4SK7tmG/cn7Eyzg0MGeCU1ND
	 PtY1aGPon2D/QucgOMEvbZ0YOenVrNwkA/BMUlKYgbD7GlBF+1eiCkXo9M3BNTJe8MFHY
	 ymF3LU0JW420iXQnRfxF+M8bk1kVTMc9nf28RMBiSVfO+tD82WYv5TEqkGpr2RoSSIgMF
	 11FNy+G39cIc7fxDGOtx1wbyMLGHiKDdYx7bXvBulTHOFJ20vsXTSoZwqn/4giLqRFb5A
	 vFUrgZ67XuJuVI6VnNlRztF6fJSLYVzxpXhnsfhYDI3+H4ro/ah3FxWE6S8KNG24fSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373479;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=QalmlbaboHXHQOK2/GUS19vDXOnmRn8KVvdsqXDyEpM=;
	b=Ezom2C720jyEgynpAB8fLCXiYQTEBE1gMPmXaWlKwjXP6H5QSN4ww6rZ0fTIYw/wplI6
	 NJWSQAtiWo1qXLIIUC02rirmQ7CCQr39+xUrMpeg4BfahiC09PvH+FfDcORod9ejM17cs
	 O+HWeErwmRIo7nxEmK+bN5BhlfJt6dA1RedLtMU/KcWPZ4O11bQ3ibOsk1KVdHicDJ3fa
	 /NFiZHf3475IzJpyHPaUww/amKuDP0LPIicRURuOtEX/zwR5075V/RQbCtlfp8RqBvbHv
	 +Q7TTbwZx793VFWpvU+CIkjZ5qVel8lsJwTdta51HcYYnyJc2sjlAXM/Zyy8jJlFe8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=adinetech.com;
	spf=pass smtp.mailfrom=adinetech.com;
	dkim=pass header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=oinZL02J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AAC606A32D;
	Sun, 27 Dec 2026 12:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74AAC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=adinetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=adinetech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=oinZL02J
ARC-Seal: i=1; a=rsa-sha256; t=1798373436; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=OiBpU9su8Q0wy5BPFQBE/3R2CjUmf79yzjNkDnJ1N6BF26IGyLKklNkTLJP1gRU7u5KTIldznQ1gtgEMI9TMJ8zM6h55lsLuB3gXzYJy/1kluYzgjcFSWxiNoI5njzUPFsQXtj5uBAdgSjcclKWeeSpkexKr/ylxXMAzR0loQsI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798373436; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=QalmlbaboHXHQOK2/GUS19vDXOnmRn8KVvdsqXDyEpM=; 
	b=G1BGtXeb3kNYt5BU7aKj7wUNXuB205DyJ6c6OD0k0wThKQCbBXQmehNaSxUqbXmk9+/wljtUhnLZoXAhxtAwheolRdW/Axpqm8/eSMlKEzMJBuRQ9+R0aRWBx6RcMg2ga8jfNaIU6HKhzLzNsLKMnw/qye7UT6rOoj8rXtBCsAI=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=adinetech.com;
	spf=pass  smtp.mailfrom=hello@adinetech.com;
	dmarc=pass header.from=<hello@adinetech.com>
DKIM-Signature: a=rsa-sha256; b=oinZL02JaFmxw2FL4niL4l231/GZuM9upY0G63HV4Xhd4Q91vysa5OtSoqbse1zLI3AtGf7NzGLcgEyndKMi/TNjzOqRC3aRzMH4WSfK6mKYZoqbTym7N401fZ6DGaDhURaR89C8/49t/SG/TD3/WsL4+zG584fiJTZLFKbo7fM=; c=relaxed/relaxed; s=zmail; d=adinetech.com; v=1; bh=QalmlbaboHXHQOK2/GUS19vDXOnmRn8KVvdsqXDyEpM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798373434938660.7630009367748;
	Sun, 27 Dec 2026 17:40:34 +0530 (IST)
From: Adine Vikash <hello@adinetech.com>
To: Martin Kepplinger-Novakovic <martink@posteo.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adine Vikash <hello@adinetech.com>
Subject: [PATCH 0/2] media: i2c: hi846: fix runtime PM control return and 4-lane mode check
Date: Sun, 27 Dec 2026 17:40:29 +0530
Message-ID: <20261227121031.66191-1-hello@adinetech.com>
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
X-ZohoMailClient: External

This small series fixes two bugs in the SK Hynix Hi-846 sensor driver
encountered when bringing up a 4-lane HI846 ultrawide camera on
Qualcomm SM7125 (Realme 8 Pro):

1. hi846_set_ctrl() leaves the positive return value (1) from
   pm_runtime_get_if_in_use() in ret, causing V4L2_CID_EXPOSURE and
   V4L2_CID_VBLANK writes to return 1 instead of 0 and aborting
   __v4l2_ctrl_handler_setup() during stream-on.
2. hi846_set_format() checks the lane register list on the previous
   hi846->cur_mode instead of the newly requested mode, preventing
   4-lane setups from ever switching away from the initial 2-lane-only
   640x480 mode.

Both fixes have been verified on hardware capturing 4-lane RAW10 frames
over QCOM CAMSS/CSIPHY.

Adine Vikash (2):
  media: i2c: hi846: reset ret after pm_runtime_get_if_in_use()
  media: i2c: hi846: check lane table of the newly selected mode

 drivers/media/i2c/hi846.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

-- 
2.50.1 (Apple Git-155)
