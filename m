Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.185.170.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646315;
	b=alyABODX7EVyrlQMvBBaaZzgYd29fQQyXYwmGnOMgnko3fbBda9h/hn1GZtNAPDCRds+
	 xP+nE0+EylymIGDaLxP8hXHKuujl7gRUukhNErvpUrBJnywRVCQruBK+UkquQkNlA6C93
	 rB8zOZYs+S2VhtbWWtAK8bhcOkb2YycrdKxLWkFl4NyJoCJDJ1MvnYHycok6jXGv/R/Dz
	 BEi9yEWFyiIGLEGTiE9cGpnQjszr485HTEVrsM9cHJ7X5Y889/9Ovl3NZHPgppt8T3Y/r
	 mqdN6ZC4xoVPDGbqeMBXnaluAlj0H8hGnL38FLvXmWE5UsfFpBDGbQoWWM71lKmBwQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=gvnK0G+IduJsR4tc6VTvNGqNU/Xn0hUt2ksC2D3D330=;
	b=4PRIOKs9153/d7gswL2xnQY/Z9BblJtBAJBZvDk4bOvoIj5kmA147TWtUD2s3X9Bggg6
	 AzLHXkbSm4RHeYm0urS9VuCCba3EvvJTO3/InFnVL6Q67/5Q/OX1TjN2Vy9S8HMl/RKpm
	 eEyMqTWcvjQH54r7R/yN/iWmvHB9agrp+LO1qYqwE8kJ38hmgT68I0B9DHXntp2OuvvW0
	 H1zLPzKXMoZVm9194jVkXssIgXuH0m+L9es/6MaRSKNnf+AxycRt5hCyC4njkAdkBa34q
	 z8i8Ma2rQPS5X11KwwsE9NSv5s67zJtRYfoXiunedoNTj5SnZrKLtPpTfZnB0kf6I0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iki.fi;
	spf=pass smtp.mailfrom=iki.fi;
	dkim=pass header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=lahtoruutu header.b="RlGCZ/Fj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.185.170.37
Received: from lahtoruutu.iki.fi (lahtoruutu.iki.fi [185.185.170.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503F9606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 503F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iki.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iki.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=lahtoruutu header.b=RlGCZ/Fj
Received: from hillosipuli.retiisi.eu (n18ws8cotq5gnfn8-1.v6.elisa-laajakaista.fi [IPv6:2001:99a:0:19f:4ce7:0:938c:d2f4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sailus)
	by lahtoruutu.iki.fi (Postfix) with ESMTPSA id 4jjhBX436Jz49Q33;
	Mon, 07 Dec 2026 14:25:08 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi; s=lahtoruutu;
	t=1796646308;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=gvnK0G+IduJsR4tc6VTvNGqNU/Xn0hUt2ksC2D3D330=;
	b=RlGCZ/FjxYM5u/PoYoDglG+K4rYM9WblNupD/NENY17UbAPMlitikKgCTOPnm9op9mJ5NV
	joCPveOoUaQ2Cwdoq5/21kG+PfES+9ohYWUq+qhbspB0+dNhq9sfKuoIQrbiZapw8lw2J7
	BSzHvtD/hAiX18+yYMkfWAMDoQOF7SzAaAzOvPPkoohQWTcmduhWhUHO5XtB4mW0DbhZ2n
	AUiB5/qllNEKahiacuZ5vBW/0SWRQsL2MsVUwRGihqkQdntXror/V9IEbxzOPJbTwZO1Vw
	v9f3C00zNttMvXLiq1i1kA8WXr90zENTrWYfzx1/lRhAvvRY7u4GMnD+RLNsfA==
ARC-Seal: i=1; a=rsa-sha256; d=iki.fi; s=lahtoruutu; cv=none; t=1796646308;
	b=aWkFrM/rOaKsXIHFYB99rtzmJAwuYgdS4PRJdGeFAs5k7kOdlBNcLckpVdDm8giErhmfYu
	UkLOeLtgPsaZ0ywaE4/dC5y4Dm9m81yunmMcDGKVVOtkyAlJQXQlyrr3tkYUtCJeIH1WMM
	iyupKnrQVPxgVebB7dofxbvLnit16HjeyJTBQbW0hz2nCbz954dQCav6Qnktgvh+oEDRux
	xD1KyNCgK4T4Sf6g48FWq3mlr9rEpA76juyr3pibehDnUIE4yo9rxZIe/v8xv4Tq7AG+OW
	oOPx9x9YfbjC/D55ATFCjH1BDbfL1GVocgAOEPL9iNFt0IOJSbirZ17fQP5unw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi;
	s=lahtoruutu; t=1796646308;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=gvnK0G+IduJsR4tc6VTvNGqNU/Xn0hUt2ksC2D3D330=;
	b=lIj+GkCTES/G4Y6/NthauAQ9NoVLA7Vt2S7Qwkg/nOYUuU8iIOhXqO6DB3noE53UpXuyo2
	+W+o/xHee8q38NhaEmifdA1Q4NvzKAZ6PnS30/HYTRUeGwVQV3EutcyP9EUBhRXulS7K9V
	rbCrl4F31nXOQzyzeCZqm5N7GmXbSDs9Ymed97O/AOqwZRnhZpuB3C6bB0YOdqPGUuODg2
	su/p9/+1zUn3DspquWql6L7Xe+58nlSDhlPmZEGCFN8hT2kQtX+7K2xtvn5I9ZSCiX1Qys
	W1ZfbMcc/lNQbceyKM0dfONfKvHeroMhmjJSY/tyswNmL9ACxp0T6tQQymAfiQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sailus smtp.mailfrom=sakari.ailus@iki.fi
Received: from valkosipuli.retiisi.eu (valkosipuli.local [192.168.4.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hillosipuli.retiisi.eu (Postfix) with ESMTPS id DECAF634C1F;
	Mon, 07 Dec 2026 14:25:07 +0200 (EET)
Date: Mon, 7 Dec 2026 14:25:07 +0200
From: Sakari Ailus <sakari.ailus@iki.fi>
To: linux-media@vger.kernel.org
Cc: hans@jjverkuil.nl
Subject: [GIT FIXES FOR 7.4] Ipu6 driver CSI-2 receiver count fix
Message-ID: <axalo9bwMBx3L2i8@valkosipuli.retiisi.eu>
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


The following changes since commit 37760be5a04b538bbd25099000e37d3208c27efe:

  media: amd: isp4: return capture buffers with V4L2_FIELD_NONE (2026-11-16 09:25:30 +0100)

are available in the Git repository at:

  git://linuxtv.org/sailus/media_tree.git tags/fixes-7.4-1-signed

for you to fetch changes up to 5ac997f52f5544cfb63cf1684581e155f6c947e3:

  media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8 (2026-12-07 14:19:07 +0200)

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
