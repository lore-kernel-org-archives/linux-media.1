Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.185.170.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635048;
	b=dUhu6YarPw4JrCUY1jUvVC3HWhTSdF9nyMYSriIjFecmSRBs0m8l1J1vLQNQcfZ7Bqh1
	 RmHpYrOm9tJhHDwh5GvkH8fNwfCw9vL3QzTY4aW7/AaJBGfZCO6+/eF05DfeVE7S+mHNW
	 5PV2tO2lKXKxfd6jWuVshEDnvVk/z8Msz+ly/FdrXft92WDux7LBrs7PNA/Lp4fjOABwa
	 U0LeYbGVL6h+6WR8/iP6sjbHKRPzrug2xV7z8h9bXoiBLci49r3aWNrxISdEFGh7yNiny
	 MUizHIugaXNIOcxysgzeD/6Jh8XvXLQjDMsGkegZLONH8rBCkFLF/LMw/LjukSz8tMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635048;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=fX3/wA4nggMiO2hfWj9s1XlauUKBfkTBsgQwyNQ1PJE=;
	b=rAAGJCGLA53kW+ZYB9oEqpqWBLpaTq0kTSCvWnzOcmv9/IZG5lvJ5hITaYkblRTZyUFP
	 mcFeoymavmllQjtXUspA2i4eM09/XN2NUSV/e4OV6XeDmHf0AsuZ33uZO/Bu5gPdoCTwC
	 YO7o6eZ2FCRhyFhPxhQG3sK33gpVnkdYpylpwGkCYuF/DSDURlXjZy5D8xj60WsWlUMp+
	 x3K5mUsIWM+qIdNo7PotDPDjexM9lhe3ufA7jlD4fqJy+OX7AW6IXwWh0DLCusUwTS9Fu
	 SxVFxjmbYHUoDvGIoqoKEoqUE51TM0Z75PpEbQhs2EULcl9caIUTDX2/UgSq7HbS5iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iki.fi;
	spf=pass smtp.mailfrom=iki.fi;
	dkim=pass header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=lahtoruutu header.b=l1Pt7yrz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.185.170.37
Received: from lahtoruutu.iki.fi (lahtoruutu.iki.fi [185.185.170.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB808606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 09:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB808606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iki.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iki.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=lahtoruutu header.b=l1Pt7yrz
Received: from hillosipuli.retiisi.eu (n18ws8cotq5gnfn8-1.v6.elisa-laajakaista.fi [IPv6:2001:99a:0:19f:4ce7:0:938c:d2f4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sailus)
	by lahtoruutu.iki.fi (Postfix) with ESMTPSA id 4jjc1l3BRGz49Pwg;
	Mon, 07 Dec 2026 11:17:15 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi; s=lahtoruutu;
	t=1796635036;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=fX3/wA4nggMiO2hfWj9s1XlauUKBfkTBsgQwyNQ1PJE=;
	b=l1Pt7yrzCX0WrG7JJPiM6imWr0B6WW5PLYz+squDLuXfWE3WP620sghaC0SyHqcEJ1i+wm
	L0U5ZiiFY0vQ6rndIIVMNcjOP6wwUbv6f2+5AfPs14BpEyweBqdtmrFhEJ5oA9u5amlv/g
	HASax/J0CZKqFt8Swad7w9jU4E8+GCG+F+yQu4gRjUHi7f7CQaxaLjjeMRiUpXLEmIor5P
	Sk/wM32oJmutoyjmsAqjEcKR8e+iV7PMNEP+AkS4z/+K/H2OrrPxynp8xJnfFQDdV6bnZd
	wVKK692/cN7FOgVrouYv/fWu9Ixjgpda1prS2Z+drf8yhBNrR8GYEGSM6nIfdg==
ARC-Seal: i=1; a=rsa-sha256; d=iki.fi; s=lahtoruutu; cv=none; t=1796635036;
	b=mKx+d3RTk7MmiZh5nXwOe9JgZt7tCEH/Da8DKEYj+Vqdkag83qigpwZD9wrr5udAfj5bs4
	8DjkneXM+7rCKFzs2CuqfJVG4iDFoj8ReWgVMn1AiaMtlV40ifvj0fOuj3c1HCzU/mpDQq
	etOphro+IwIkJWaEFmWHWZxqcanC6CNLIwamMtYbHZra44lhSE9K4jPvn4V1kntfCQT60j
	tuPFyI/yfqvR+FHnfblmPWy43ZJra0bbsxRGMMQ0tQLsQpz6McLhsY1s3mfeuwirkY9moD
	7ouKIsDRBWotdaZ1g3saXx9+nBlMv3/O5+DGxy4ykj+lHW2kuH20ZAwoWwRo2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi;
	s=lahtoruutu; t=1796635036;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=fX3/wA4nggMiO2hfWj9s1XlauUKBfkTBsgQwyNQ1PJE=;
	b=tU0dXGuBLdfkkPwyQVgFD2J0qVw/n5mhL58QXxzjgIO6fxVVIzTIPTCVpw/dluSspbUAKn
	VCMu/b98t0SKUcDzbuJmPKhi5GOjCSYutUDB/dZDOqiok27LX5emGMsILU55DnahOuYVsN
	5vVEIBUUcG+XqfqUSYaLn58jXxB/LXqwXG5ETCUFqbzimthvH7mbaq//kRtCengE0Q15d3
	4+wxrzC2KH5X/ZbDBDgr1iMdFWFQUeHnOvq21upktIWS9tWJx5O3MI8xp+UBwF3zANd3M1
	X6+MQpDOlQ4uBIxbuBPurFgWHcTr/b3/0f5iGQxsixSF3DPKKenRnptAP4CT2A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sailus smtp.mailfrom=sakari.ailus@iki.fi
Received: from valkosipuli.retiisi.eu (valkosipuli.local [192.168.4.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hillosipuli.retiisi.eu (Postfix) with ESMTPS id 74501634C1F;
	Mon, 07 Dec 2026 11:17:14 +0200 (EET)
Date: Mon, 7 Dec 2026 11:17:14 +0200
From: Sakari Ailus <sakari.ailus@iki.fi>
To: linux-media@vger.kernel.org
Cc: hans@jjverkuil.nl
Subject: [GIT FIXES FOR 7.4] Ipu6 driver CSI-2 receiver count fix
Message-ID: <axZ5mglGo25DOyB-@valkosipuli.retiisi.eu>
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


The following changes since commit c0aa6ecff92a8ec912bcc57c13982f8339def315:

  media: venus: venc: avoid modulo by zero when computing B-frames (2026-12-05 01:48:21 +0000)

are available in the Git repository at:

  git://linuxtv.org/sailus/media_tree.git tags/for-7.4-1-signed

for you to fetch changes up to fd9dc711a897c86e9e727010ae99830e637ec8f2:

  media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8 (2026-12-07 11:13:39 +0200)

----------------------------------------------------------------
IPU6 fix for 7.4:
- Correct the number for CSI-2 receivers for IPU 7.5 and IPU 8

----------------------------------------------------------------
Yew, Chang Ching (1):
      media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8

 drivers/media/pci/intel/ipu6/ipu6.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

-- 
Kind regards,

Sakari Ailus
