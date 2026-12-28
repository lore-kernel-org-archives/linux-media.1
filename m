Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462815;
	b=SbkF6OjbC2vbRxySM/SiFaUbVGMgTY/6up6T6tBIwfUyZFSCrsXwKN4SbjmRSxKm9oE3
	 9UCMRazhGBEavR53EvMfNE3/Xvp3jimKyLU5Sbw5NuN1SMJT7RoD0hoesVXGgpshShFsc
	 zIum7KTFsEKgILBExMHEvFrJyJMW9GIaZDfxCA/6TVE8FfQRZwQT5DkKGOK5lwNqmZCgD
	 JA2Xog2kyMg3vCnI7TpWm99Zu4qbNPp8VPvIthtf3+rHBCaVoBE7JXMxGJ2OWZa+HyX7u
	 HzNtVKG5Dv60zpVkKDQSUgSZOXM9FB1fuK9nV7YFzrlluKyBzndJWw3UxJr+r+AHlYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462815;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=vclFGFhmU84Rp44T/HEDqY1NvrchBns0V5A1ugLZ4KU=;
	b=KEz38vEJI+x4qmvF0IDNgbRu3e5p/vIYbFctnmdk7Ixuzmgg2t5a2LJkXJhvFaz3ZS8J
	 JatOpFrKJ3Wvqr9OYH+mo9qdSP3cIFBc35+iqeKDNeLmXRrGeaVequajI+3yLihMpi3N8
	 EduJmIU7YoLh3DcdnCaZSsnQJUlwuUL//QYixHZT20o3U80U21Uy6kfKW2X15gvZI6fLk
	 VH53wfro+D+TrS6fyG3uwk9/dZ5juYDtDwitoCzNVf26OObii6ikAtk5JLtC3DwOgxInj
	 Le8JnByde4zaJbBe8ht2S7KxDkGE2DRVkC4cXuRW91gCigmQOD+iptALV+OPiYIy0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Qk0Ihwue;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC67606A684;
	Mon, 28 Dec 2026 13:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC67606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Qk0Ihwue
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=vclFGFhmU84Rp44T/HEDqY1NvrchBns0V5A1ugLZ4KU=;
	b=Qk0IhwuegLhGcMN6+xQnGBitlmhnq6IgxDWWISCN86iCr1+4oCgktqUjb64NE+
	IPxY3byK2IabyTK+sDkv2SqnorJ4azmW2lhFDLA0Cm7wKN9twyjQBh0k5/VsWuq8
	rtbgyhbWP04f2ygVyICGQYf5pOwViudpRhjyYDyUjlC2g=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3XztBXTJrY7JrTA--.64886S2;
	Mon, 28 Dec 2026 20:59:45 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	hverkuil+cisco@kernel.org,
	arpith99@gmail.com,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/3] [RFC PATCH 0/3] media: i2c: Y700 camera sensors and VCM (RFC)
Date: Mon, 28 Dec 2026 20:59:41 +0800
Message-ID: <river-09-media-camera-cover-20261228@163.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3XztBXTJrY7JrTA--.64886S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUx75rUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wLO0msyXULy6AAA3p

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

[RFC PATCH 0/3] media: i2c: Y700 camera sensors and VCM (RFC)

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

