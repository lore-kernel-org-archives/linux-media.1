Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682164;
	b=ZP560rZRDNAmL/5xAcK/x+4HsdPOWg83G1Ny62kOkCMpi+oHbdu7F6BltRNyS0KiljFT
	 rDucs9P5Bph16vLy+VjK84pm0PB17O5u3xLxZOO9nYOeE7egmArg9rZxnxin1MNb62HG2
	 wMS3N6GP/YMHUMMFnf5VeHNQ8YkDGFGMnPREsDfUttBruN8BVqy4DrbCzxqJ6QxVoEKJa
	 R+YxFNxdQeSnjLThBXqJ1wytD3jTh9dKsW7iQblJqWrj/F7hWojHSDuTTIm6P646vclNB
	 ZrLD5X3t1Q+HxOBapL8R61Cyz4Wirq6nryJFsqkjTbJhGp+IebC+g4A9x6G7zX5CDhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682164;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=62SYKoUwU7fFsfsvVBpUAgCvAhICEyBjBWq+sxyNQiA=;
	b=eK7s72uishU8DlWoTMQHqOe6p9rdPTFgqhwbQchRlGjxq8LoiXqyqG4HOUy7Y8QuNXJq
	 strSL/ypDJvQl4zDWocQyA+NBN5PZQMvWik63BQI6V5eyuAgBlxyOqlhHBHFV1NG1CBa5
	 q4tljiQQBUlzXAssaIJGV1z6GfkaUHGuoqo6gg/oEcyL71W1xOKouune3iT2x+2c072pn
	 F+cINYEWGuuEbz8x9BK8kEx1CTsar4/niKPH6yUBBgySCiNUlh2SkekOSglxuoEAkMqAp
	 /eby8RNozkfh8SHQehCWhlI4R/l/jv86QEfhfHSl5r+RAcYeZ3ZbGOVucXkhoTMXacQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=timsurber.de;
	spf=pass smtp.mailfrom=timsurber.de;
	dkim=pass header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=lKJfWsct;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901F3606A336;
	Mon,  7 Dec 2026 22:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901F3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=timsurber.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=timsurber.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=lKJfWsct
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jjxRt2pFBzKmSh;
	Mon, 07 Dec 2026 23:22:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timsurber.de;
	s=MBO0001; t=1796682154;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=62SYKoUwU7fFsfsvVBpUAgCvAhICEyBjBWq+sxyNQiA=;
	b=lKJfWsct0Ghj1nBcYtd0gDzTvXurUZxAEg6+wbJ+2ZJdKAlrMLIYWmmfq69aN/oFpVdpI3
	W7sv3ane3zxnqbXB+nQyvEnV0o9X6NHdcAZJ4NS3xV2Q9+BLpIsMrDh9cYvxKIqCd/HBri
	IkDHlvLQnSwwoi8rCYuQFDVAWZFOv1jWG/zu5J+Bk4DaV+HDkD5wgpq6jAheYsUuRLuXZ6
	xI9BmvxKuSwblKDMsJIkdEzoF8p3FHbVvKyZtazmLyyXzxm5qCFCUlxfqJcBwaCZXHTMHs
	NnjPFXRoNAl7GGhN2vfaswaUxqGLKjrOmq9J9wVTL9JbzLKPjM1avr+XTJlgiw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of me@timsurber.de designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=me@timsurber.de
From: Tim Surber <me@timsurber.de>
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>
Cc: Tim Surber <me@timsurber.de>,
	Heiko Stuebner <heiko@sntech.de>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Shreeya Patel <shreeya.patel@collabora.com>,
	Dingxian Wen <shawn.wen@rock-chips.com>,
	linux-media@vger.kernel.org,
	kernel@collabora.com,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] media: synopsys: hdmirx: Small fixes
Date: Mon,  7 Dec 2026 23:22:15 +0100
Message-ID: <20261207222223.863861-1-me@timsurber.de>
X-Mailer: git-send-email 2.55.0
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
X-Rspamd-Queue-Id: 4jjxRt2pFBzKmSh

Four small, independent fixes for the Synopsys HDMI RX driver. Tested
on a FriendlyElec CM3588 NAS (RK3588) with its HDMI TX cabled into the
receiver, comparing the driver with and without each fix. Reproducers,
with /dev/video0 as the receiver:

1. The DMA reset does nothing. Print the return value of
   reset_control_reset() in hdmirx_reset_dma(), then change the
   source's mode:

     -> -524 (-ENOTSUPP) on every call

2. VIDIOC_S_FMT accepts a format the signal does not have (v4l2-ctl
   only offers the enumerated format, so call the ioctl directly). With
   a 1920x1080 RGB source:

     python3 -c "import fcntl,struct
     f=open('/dev/video0','rb',buffering=0); b=bytearray(208)
     b[0:4]=struct.pack('I',9); fcntl.ioctl(f,0xc0d05604,b)  # G_FMT
     b[16:20]=b'NV12'; fcntl.ioctl(f,0xc0d05605,b)           # S_FMT
     print(bytes(b[16:20]), struct.unpack_from('I',b,28)[0])"
     -> b'NV12' 3110400, but the DMA writes 6220800 bytes per frame.
        Patched: b'BGR3' 6220800.

3. Formats with an hsync above 200 pixels never lock. With a source
   sending DMT 1920x1440@60 (hsync 208):

     v4l2-ctl -d0 --query-dv-timings
     -> VIDIOC_QUERY_DV_TIMINGS: failed: Numerical result out of range

4. VIDIOC_QUERY_DV_TIMINGS takes 7 to 10 ms, and blocks VIDIOC_QBUF and
   VIDIOC_DQBUF of a running stream for that time. With any source:

     strace -T -e trace=ioctl v4l2-ctl -d0 --query-dv-timings
     -> <0.0078> for VIDIOC_QUERY_DV_TIMINGS. Patched: <0.00003>.
     While streaming and polling it every 50 ms, the slowest
     VIDIOC_QBUF took 8.1 ms (patched: 0.5 ms).

Tim Surber (4):
  media: synopsys: hdmirx: Really reset the DMA
  media: synopsys: hdmirx: Only accept the pixel format of the signal
  media: synopsys: hdmirx: Accept hsync widths above 200 pixels
  media: synopsys: hdmirx: Don't sample the +5V pin in ioctls

 .../media/platform/synopsys/hdmirx/snps_hdmirx.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)


base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
-- 
2.55.0

