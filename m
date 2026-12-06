Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537582;
	b=qpqtVG/BdXswrYTUOuh7cj39DVjGJ6nrRyKnFCzM5NuWcyMw8/GRJuzM1ICYdibgtTut
	 IEx66k1+iDlZB6uJxOoJc617cItVmghG4k3KfmcHLsnd8wgCI8Fz+JeIaqtcwhfJoQqEl
	 IQiX6cG81KmWt0Odg/aU69w72w2kGjPeBxOSVu/BwsunH/5VDScGJooNyyOwEcVsdlQVZ
	 pQB/1+B/a7xxZhmKjcUIE1EBJ9DRuC7vW/wXhHkFGBYJAl9CQQA7FRukUvbTzIzn+eDU/
	 gizjzxH/fC35XGb6r5Puwc5U6KETweUas56i0eVE2LQ1WRQnKJYOM7Ilp2XX/I3W2DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537582;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=X1q/j0Xtq/rO301rOXYgyn2yV8BBg1v67yPOd95D3Hk=;
	b=Ux8VnJQwt4OgK7NdtyY/w1fMDPecOxiFVi/4NkSj0nufeOYkcGpj4WZv/yFqhXO6OPKa
	 QROkOLR/zcyal+YKWgv8BunK6BuPAFP179rjZJW5jP0tiaQLep3ojxLQC5ZSkYmQ85YYZ
	 7nmCSbSoaob6IduDSEiEPHvmXKZAjiKCfX3Y6uDTRAUr6Ny6lKwrYakDvLI8jQ1SVac10
	 Il9s9f4wurbBLWTLLN68VBR2rhWFHjOvdOzPLHHyRUMcfPPx3DjuqUAzt+uOPAtsVclbW
	 bxjLzGjw6QfVQ4/CQFWOt+w/X3uRl/jyoevlaJJ3kITpJu+9j/uq3NIs/0Pw17Il9Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=KiKtMxaw;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=JF9IA1ig;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D88606A31F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 06:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D88606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=KiKtMxaw;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=JF9IA1ig
DKIM2-Signature: i=1; m=1; t=1796537581; d=talkjune.com; mf=PGIxYXVqemx5
	amgydzJhcXl5a2pveGVwc2piZTVlcHdhNHRmYjY1MnNpNXRrM2JjZnRucXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=; s=
	cf-bounce:rsa-sha256:S0dDceTlNzZuE/cmiy3QYSrLaFe3FWcR8NjJzPpVGHQtHD2hKpfT
	8F3CQ6yD6tsQl+3fZ+8i5AHh3WtrxFfy2OltdLzmpzBfghd4LZ8GVOEnEIsGDz9Mn17Q9HxA
	y28mnHNb4+SbIWKpUg17WPLwA84TJuhgGjEWwGJT0rp/w1opTjrnAQxVwezUTGRaqZ6868Qi
	wiRMQgUcr6g78yYGRuTGI+jvpyDYlY9FcNcASfvZ9W1k31E79scxQT8HaP7mlPM4ditwnL++
	SlAtCl203/20fMqYf4143ZRTl1Z703TD82Vh4n2DVJB/7kiizeMhZW9UxW3tGzr2fpHj37X0
	mw==;
Message-Instance: m=1; h=sha256:CdKp598xxW3k956MyAhS20vbXEWokSD94skAUQsg
	Wlk=:emTg0ZnFPLJ3SmDO+nruMj2inN+QvPUZxj+oje4e3To=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796537581; x=1797142381; bh=
	X1q/j0Xtq/rO301rOXYgyn2yV8BBg1v67yPOd95D3Hk=; b=KiKtMxawkYyjRgz3+BzxmuOsxaQ
	Yh2GIJcE4SqnlVKabqjUSIqygJ8IXBUwQN0for06AiStHePuM9jAy2ttfPeqELlQmjlTP7hKgZq
	0vKKsJYTuTYXH5buzmnfRdh9uVtHETPbAmfgE320cztfO6bNzLf/cW1xP0GdYL064LnNFKkAmcg
	+V/I19ueRqhvSjsp5jCnodE5MqoZTz305xR1vSN+FlBofTrmfDTMSKtlBAiaWJ58SXKi+RH86tq
	qqMrjcFmbAd16cC88T8VyvONzkr7VyKPlYEnc8ls8mj7WAN9eLFBoZEGvZzcEc2VJ1L8GJtaUrw
	YvF3n52GK2ajFug==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796537581; x=1797142381; bh=
	X1q/j0Xtq/rO301rOXYgyn2yV8BBg1v67yPOd95D3Hk=; b=JF9IA1igbzjhRjHBrk3Hhz5VbXU
	dj7HPxYPWwEW+l9KY/6tahGnd6vnzgDx1epm416ET3StPOaTLG4YARSVy6KAlE69+OQZ8i6G31X
	bzWSsFW0Y1NOTP1dh0mXHmT/CtKtlX68LCwuMqZZx/P8nvJJVSlKJZgjmKDYDwLKyoxxb0S054q
	gkIWr3Box/RRsRVa5oQ/0BGr0gO6mlaNNVAdjTXV5KO5kJsiBoILNOUESYu83RJCRJjt2OnM8HN
	tOBDA8O4lkrtsADqwH2vybBsSyiO1UqRdXYLZmiAsXwKVC809s4zrJIExggsMiriz8GuBScsWkx
	euBYaJZa0piYeow==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <SnsgmEMRyCBIt1g1CUY61JacjXO4DgN6DMOP@talkjune.com>
Date: Sun, 06 Dec 2026 06:12:51 +0000
Subject: [PATCH 0/2] media: dvb-core: don't free the DVR reader's buffers on
 a writer's close
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>, linux-media@vger.kernel.org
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
Content-Transfer-Encoding: 7bit

With CONFIG_DVB_MMAP, closing an O_WRONLY dvr file while an O_RDWR
reader streams through DMX_REQBUFS/DMX_QBUF releases the reader's
videobuf2 queue. Once the reader queues buffers again, the next packet
written to the dvr device is copied through the freed struct
dvb_buffer that dvb_vb2 still holds as its partly filled buffer.

Patch 2 is the main fix: dvr release, poll, mmap and the streaming
ioctls find the reader from the file's access mode instead of the
dmxdev->may_do_mmap flag that all demux and dvr files share. That also
stops DMX_REQBUFS on a plain O_RDONLY dvr file from oopsing on a queue
that was never initialized. Patch 1 makes dvb_vb2 forget its partly
filled buffer when streaming stops, so no path can reach it after the
queue is released.

The writer path needs a demux with a DMX_MEMORY_FE frontend (em28xx,
au0828, cx23885 and ddbridge, among others, register one). The
DMX_REQBUFS oops needs only the dvr device.

Tested on x86_64 KASAN builds of 7.4-rc6 (007722b8211f) under QEMU,
with a small out-of-tree module that registers an adapter, a software
demux, a hardware and a memory frontend the way bridge drivers do, and
a userspace test that opens dvr0 O_WRONLY and O_RDWR, sets a
DMX_OUT_TS_TAP filter on demux0, queues one buffer, writes one packet,
closes and reopens the writer and writes the rest. Unpatched, KASAN
reports the use-after-free quoted in patch 2 and the kernel oopses in
list_del(); after the writer's close a second O_RDONLY reader can open;
and DMX_REQBUFS on an O_RDONLY dvr file oopses in vb2_core_reqbufs().
With the series, the reader's buffer completes with all eight packets,
the second reader gets -EBUSY, DMX_REQBUFS on the O_RDONLY file returns
-ENOTTY, and a plain mmap capture still works. KASAN reports nothing.
I have not tested on real DVB hardware.

Two older patches on the list, "media: dmxdev: fix repeated
initialization of ringbuffer in dvb_dvr_open()" and "media: dvb-core:
protect dvr_buffer reinitialization with lock", edit the ring buffer
setup right above the dvb_vb2_init() call whose condition patch 2
changes. They don't fix this problem, and neither applies to current
mainline.

Found and written with an LLM coding assistant.

Mar Dominguez (2):
  media: dvb-core: dvb_vb2: forget the partly filled buffer on stream
    off
  media: dmxdev: tie the DVR reader state to the reader's own file

 drivers/media/dvb-core/dmxdev.c  | 49 +++++++++++++++++++++++++-------
 drivers/media/dvb-core/dvb_vb2.c |  4 +++
 2 files changed, 42 insertions(+), 11 deletions(-)


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.53.0


