Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=195.140.195.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796808248;
	b=W5JU6xIdt+5oPKjFgIOscjTdP6O4AkPipSiQNznhMAQIQRYb3mLag07S6iu5kZiRASlz
	 NVyMCFP+lvYAXWrWfW/pwZAFEsllkBUbvrJyx2eGgqW3S9rcJhTlKVMxTa+s8qGtT2qMq
	 jxzAa3jy6YODi+xBxRuq0pkeDMPT1USGetPBcoblTguQre6t0Gwq79sWf5Jejtl531+nY
	 p36wqv6dxXz7HBAeItH9hqF56IG6M9QRmkIZ5vxEWqvXWwmiZyd2Ni2SVwnP5EBlt4Xyx
	 BovuA/+2ymHpt1vPaOVs6ico3rbioY+cE3+X/HIJb1l6PtkvDXQaFU/JFIwVnz/zO1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=RalRjb9SMP9jXQBdDtHJmXzmEyPs6ZhMkSxYlh1MKLY=;
	b=KsA7Rb5Eh4hf+8qwaJgMzp3WYyXOzE28QlGTCMN/rO0x8lGp7HDAxs0oTfIBLtZe/xcG
	 O8zT6H5da/hlwnAEvzBsX8rFV8hw/Mf7magpnocJ+UQcQQoVXuWUq3SWZk2XzN5YgVFlt
	 QV3/2zSDcsyIPZHaXKkNqIJH+xOZ/cbZno72Afn0rZm563asjv6FMy0kYfgOK7aNlGahn
	 O37W1349iP1yhDUQZqXgeiQt7HPVb8EPKwak1duf3qqxOoVMPAB2OVDBy5n18abt0siTq
	 iuGyDMrr8t3q0Fv8cCy6NF2fNmOkyvMYHfAUommAYcveSDIfNknKMQLrwUbwMVsyOQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iki.fi;
	spf=pass smtp.mailfrom=iki.fi;
	dkim=pass header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=meesny header.b="I6i/ii4I";
	arc=pass header.oldest-pass=0 smtp.remote-ip=195.140.195.201
Received: from meesny.iki.fi (meesny.iki.fi [195.140.195.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C18606A33C
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 09:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C18606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iki.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iki.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=meesny header.b=I6i/ii4I
Received: from hillosipuli.retiisi.eu (n18ws8cotq5gnfn8-1.v6.elisa-laajakaista.fi [IPv6:2001:99a:0:19f:4ce7:0:938c:d2f4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sailus)
	by meesny.iki.fi (Postfix) with ESMTPSA id 4jkr4Z522hzywZ;
	Wed, 09 Dec 2026 11:23:58 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi; s=meesny;
	t=1796808239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=RalRjb9SMP9jXQBdDtHJmXzmEyPs6ZhMkSxYlh1MKLY=;
	b=I6i/ii4IxxSIeBNP04eOw8N46OdN5z+wqvQWHwesGQQavnVxYNv4JpCOsJDABfRHghBmEK
	6T+wnC36qw+B3fP6ejkk1zpT7R8dP4WyTuFwnsFAZOQm/FojX2x7bRLmxKCsfiR0sYgHgq
	KLrhTryUjSEnX+3cXNSpoY2kkg940NM=
ARC-Seal: i=1; a=rsa-sha256; d=iki.fi; s=meesny; cv=none; t=1796808239;
	b=CDTZVin/LhtZ9pIcWQRZC1vlN3fHFfInwWe+4IMTOknHPykJhpw5xJsCIFDUEp/BjVRUd0
	r3xHKadhDGo9r9rRIUrNJQn9874rZ08emk6QfjIu3gfE/LmWTbideczCvCrVL0uFsC97DY
	3dOtdFVnQ8xeXcauQn070tQ0qs3fv6c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi;
	s=meesny; t=1796808239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=RalRjb9SMP9jXQBdDtHJmXzmEyPs6ZhMkSxYlh1MKLY=;
	b=UT2gBXWh6qxJwPN6Qub0ByIHTMNIudflR8UtiZrWgu6IglJzwEKKcs/stQ7RKgbduvr+C1
	dSABSRvL4CxeSUKVepa0ZourK8Et3vZYjyZBGHVMp/LUb37QknavzOSlDb4rGtJvpMxGcK
	H2N/CYsqvUJCJZTc1AQfBFUnJr25tFM=
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sailus smtp.mailfrom=sakari.ailus@iki.fi
Received: from valkosipuli.retiisi.eu (valkosipuli.local [192.168.4.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hillosipuli.retiisi.eu (Postfix) with ESMTPS id 0885E634C50;
	Wed, 09 Dec 2026 11:23:58 +0200 (EET)
Date: Wed, 9 Dec 2026 11:23:57 +0200
From: Sakari Ailus <sakari.ailus@iki.fi>
To: linux-media@vger.kernel.org
Cc: hans@jjverkuil.nl, Manik Bajpai <manik.bajpai@intel.com>
Subject: [GIT PULL FOR 7.4] IPU6 fix
Message-ID: <axkeLWBcYtgGu9Vb@valkosipuli.retiisi.eu>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Hans, Mauro,

Please pull.


The following changes since commit 601effc89f04e2fda7b5713f0d0b598a1f6abd03:

  media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8 (2026-12-07 15:43:20 +0100)

are available in the Git repository at:

  git://linuxtv.org/sailus/media_tree.git tags/fixes-7.4-2.1-signed

for you to fetch changes up to 747964b8ea771b5872c1d4eb9aaed458ec3d84d6:

  media: intel/ipu6: serialize vma_list accesses in the DMA ops (2026-12-09 11:12:41 +0200)

----------------------------------------------------------------
IPU6 driver fix
- Serialise access to vma_list in ipu6 driver

----------------------------------------------------------------
Manik Bajpai (1):
      media: intel/ipu6: serialize vma_list accesses in the DMA ops

 drivers/media/pci/intel/ipu6/ipu6-dma.c | 44 +++++++++++++++++++--------------
 drivers/media/pci/intel/ipu6/ipu6-mmu.c |  2 ++
 drivers/media/pci/intel/ipu6/ipu6-mmu.h |  2 ++
 3 files changed, 30 insertions(+), 18 deletions(-)

-- 
Regards,

Sakari Ailus
