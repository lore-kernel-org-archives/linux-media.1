Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745752;
	b=BL7NIZ2ASuHEdJJk6pBSQ7jCJSDZzWOzIt6L3pEc1ohcfTyxhbMhz1sRvddGLuAdpjHQ
	 WB+W3uwAcEMv5iibgOUUUgWGos7b+9a+3VLb61PwMapNf4haXQaBwUVgxKiSYIpYHEVCw
	 BoYLJ5QmobUf/7ZPYn7TNu3vM+FKnkWIKlxc5tknORv+ShkqwX7cU4a8CLUikrP51of22
	 eDmtThEnJSFg4NKtsDc2D5Er3bEYECfTZ2P1yQWRqeZJMIqUfJm/YiiQw76WDAQcQ65NW
	 dn9dNWp+6bgiIlLkFOaijIK+0mLn2wm12ePDXNnwREHamgig5ehjVygfzfE2xJUG7QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745752;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wyOT3XL47anVlrBAtgKcvlUjiA/sBQ7ygKa+F6cVvuI=;
	b=QZrxMwcfdkUQaE9GUlxEhfhs1ihEO/GaLDVEQ/pxT9UUW0YsBY88qinEf41cYGNdA2Rc
	 0lClKm5r7+Tp60zaFkVNa83H/Vs+gQi3zegayeWfksS3R0ul/LrkaW5fi1ZdW4hkb6S2D
	 B7MKZS7DIiUGX2XGXSOCUJeEuPdB3r7MNxCKeYg2ODQ6xhUCUuLPSVC16qJ3qXylH3raZ
	 eZtG27RtdFG3pf6wCddU3wVjWFONy7/Uv/KZMOOzMZvmkwfKsq0Op90nso5Duz7eUandC
	 uJguQeKCgn/7ktMr6MsESu5vG1OPzLsLXzZCgTzP6v5v3y7s2DEuT5iVPTh0MuEM9RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nqMeyIEt;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4138606BA97;
	Tue,  8 Dec 2026 16:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4138606BA97
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nqMeyIEt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wy
	OT3XL47anVlrBAtgKcvlUjiA/sBQ7ygKa+F6cVvuI=; b=nqMeyIEtr3y6mw1oR6
	vMB7VfHZN1fnqxCAhwupu+8IlYY30PlmnknwGBi1nGDUja1v6s80SJ8pEdhmRTOn
	a/Njr2HrQbNhhk9DmsKuNhSqRybipF/3l0spDFtEb8uY5EiBnfTEpEf4aAOXyxft
	adOiEHeCHGJevOX9mE7N5YtSY=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3n4kGKhhrJQoiNg--.41785S2;
	Wed, 09 Dec 2026 00:02:14 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] media: saa7134-go7007: fix hpi_context teardown UAF and HPI module pinning
Date: Wed,  9 Dec 2026 00:02:11 +0800
Message-ID: <20261208160213.2223176-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3n4kGKhhrJQoiNg--.41785S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrZrWkZry8AF43ZrW5WFWruFg_yoW8JF1Dpa
	y5GayFyrW5JrsFkan7Ww1I9a4rGws7J3y3ua4fZ3WfZFyrAa4UuF40vF1jkF9xWw1xJ3W0
	qr4UZr17CF1jvw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jS1vsUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gdsvGsYKgcFnwAA39

This v2 series addresses the two issues flagged by sashiko-bot on v1:

- Patch 1 pins the HPI bridge driver module (go7007-usb or saa7134-go7007)
  via __video_register_device() while /dev/videoN is open so that
  go7007_remove() -> go->hpi_ops->release() cannot run in an already
  unloaded module.
- Patch 2 synchronizes the PCI IRQ before dma_unmap_page() in
  saa7134_go7007_stream_stop() (with a saa->streaming guard against
  latched shared IRQ reports) and clears dev->empress_dev + synchronizes
  the PCI IRQ before vb2_video_unregister_device() in
  saa7134_go7007_fini(), then defers freeing saa and its DMA pages to
  go7007_hpi_ops.release.

v1: https://lore.kernel.org/r/20261208151148.2158506-1-zihengw03@163.com

Ziheng Wei (2):
  media: go7007: pin HPI driver module while video device is open
  media: saa7134-go7007: defer freeing hpi_context until v4l2_dev
    release

 drivers/media/pci/saa7134/saa7134-go7007.c | 40 +++++++++++++++++-----
 drivers/media/usb/go7007/go7007-priv.h     |  1 +
 drivers/media/usb/go7007/go7007-usb.c      |  2 ++
 drivers/media/usb/go7007/go7007-v4l2.c     |  3 +-
 4 files changed, 36 insertions(+), 10 deletions(-)


base-commit: 37760be5a04b538bbd25099000e37d3208c27efe
-- 
2.43.0

