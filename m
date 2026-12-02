Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.41.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200812;
	b=d6Eh07kThRK0Cc/dx6ShxuQbBQ6/37nGh0bSsjum+MgcYyNRKn+zDKkA/xN+4sFJwd4Z
	 LmVBT12inZsA65hyY3kzBOcW9Tm4pmtKoDJlr3fhndKU3Yp9Y1yTjvYPnN3KT4l4FceXj
	 IphVAI/Dw0ub4awk6ezQyfEe9xLxmePoZ/X720tqFU3b/ETLSuFoMCUa6442L0Bsl6BU2
	 kY8CbsNwLOyd5sxoYAFY0wvcmCMGvGkfQ1sVgPL8QMGTeyYObNpZ/vlh4lZ3KVa8ZvXtr
	 VVCRcxGkF2bbfFwBHFS59aHiJRzAqlemgi1+Tqo6wOYb3lZfc8g8Hl/4CEgmjuaJ9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200812;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Spam-Score:X-Spam-Bar:X-Spam-Report;
	bh=nQ/AgaJx6i9rnewJx8vmnLgQpOU/yLS9XMUJr26dkkI=;
	b=BN9disNccsg5CSdoZWDcAuijY5UYjPU9F3YZXpGM2sqZ9D+T5iOZY/uHfjz5J1ZXd4tc
	 63IGJzT+ZHw3JQdTBcjsWmDKJ/XRGfIlT0/Rc0rHAvtNfzqs9owqSOsGNvVuxImxNAlVj
	 tZAdwbfswi6iCxDvw/ZMVRA32QS/QaigAF6p9vHf5c2vyGuo5cbb/5RU5w8wZYYRAeKTM
	 V0iG5nMicubv3B7J+1nmsTfvg2DAoHcK6nWGW2pRfIuYT5fceHINdLCHuMHBYp8SmQbcw
	 O5J2oF72xt1mmlz8SXxoxqXtj5FNTb+kuFH/8Cut+2NTfv25ClyTg33mmPNhqD5oSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=emfend.at;
	spf=pass smtp.mailfrom=emfend.at;
	dkim=pass header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=LW4RGgEh;
	arc=none smtp.remote-ip=168.119.41.54
Received: from lx20.hoststar.hosting (lx20.hoststar.hosting [168.119.41.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D3A606A323;
	Wed,  2 Dec 2026 08:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D3A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=emfend.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emfend.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=LW4RGgEh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=nQ/AgaJx6i9rnewJx8vmnLgQpOU/yLS9XMUJr26dkkI=; b=LW4RGgEhn1b8wnx8gp7Zb8LPfp
	yEVPRNkUKwk/IA4SWcdB4cY4cycq2oKpfQZZ5VvQUnxm8qfR9mY1+cWjx50+cOVbFzwkR+9SpkWab
	9wsYnKK1A5xPl4QvLdgSpMJJAW9RxbGnMbxgiOu/m1lBdniGdtMMwdp7Yr7mZvRDGRNM=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:49300 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xYfsg-000vbM-1d; Wed, 02 Dec 2026 09:40:02 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Subject: [PATCH 0/3] media: i2c: ov08d10: fix some controls
Date: Wed, 02 Dec 2026 09:39:59 +0100
Message-Id: <20261202-ov08d10-ctrl-fixes-v1-0-778dc83babdd@emfend.at>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF/ZD2sC/x3LSwqAMAwA0atI1gaSivVzFXEhbdSAqLQigvTuF
 pePYV6IElQi9MULQW6NeuwZXBbg1mlfBNVngyFj2RDjcVPrmdBdYcNZH4lIrrJd3TTcegN5PIP
 8IX/DmNIHacON12QAAAA=
X-Change-ID: 20261201-ov08d10-ctrl-fixes-0c36957718d2
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Jimmy Su <jimmy.su@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matthias Fend <matthias.fend@emfend.at>
X-Mailer: b4 0.14.2
X-Spam-Score: 
X-Spam-Bar: 
X-Spam-Report: 

Some fixes and adjustments for the OV08D10 sensor controls. The
calculations used wrong formulas and constants, but happened to produce
quite suitable results for some (standard) operating modes. This was
probably also the reason why the issues remained undiscovered until now.

The necessary information was primarily taken from the datasheet. Some
details were obtained by reading back status registers (especially
HTS/VTS) and by systematic measurements.

Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
Matthias Fend (3):
      media: i2c: ov08d10: fix exposure
      media: i2c: ov08d10: fix vertical blanking
      media: i2c: ov08d10: fix analogue gain step

 drivers/media/i2c/ov08d10.c | 37 +++++++++++++++----------------------
 1 file changed, 15 insertions(+), 22 deletions(-)
---
base-commit: 50d38f9c1359c0bd13963cc6bc09f4323ee212a2
change-id: 20261201-ov08d10-ctrl-fixes-0c36957718d2

Best regards,
-- 
Matthias Fend <matthias.fend@emfend.at>

