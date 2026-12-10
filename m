Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901818;
	b=HmBkp8UKSqKo07LzWs0+k3vafR9RQn70EOmW6Sg6WDx+/wcDUkmZM9HTY27CHM5LCG5C
	 qc6EJGfOxHYoZxkF2l5YcW7I7vhOMzws6Fcv/1HV7k+SUKFr0egxvNuuTvimHPq7KJnZC
	 kOScWQ0oneiWs9kdIvhRfxIKwerwoNCk62i5B2XKQEdEsF3IIEHDSkaIjZhVQaXqf5hsP
	 wP6xVN80wpe7mW1DbnlFio9RFr+r1TEH42bIjYj/bXiiZrCjV+zXwSWVuFXMorPC3SoeA
	 +cwUWST4QW3jObjvmq34llhcSd8buOUm3WHrf/0DGTxe37dAOo012IBDi0jZj1HEOag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901818;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dA2QVadRTKC1j5r3fIL5Bng3cjzl5oyoSrJHBCQQ57Y=;
	b=oKKyyqDmuPsh7U276MinsCndf8HXhq6QPeF/7eO4IE3bUwB0bmPaLYS76CKuO00gMGH9
	 IpQYQC5B7F7nbgFf6+Tlmg+mWAj4WMUE5rueVgGf0JfoLvZdIq/SB/b1seqTaMV++MCVg
	 2vhszVqwynLKLBYzWKej0qdPzSGgVf5gGDyyfcVYMJzKk3//q4PUy74YzAGvTUZ7Z2+7Z
	 ZA6xHsNx0J7SDyeGa/jqWYlcMHxuTrtCC8Tzas2Bw33BnBXqHoN5d7WprTQKGxl0FvdIh
	 Ne2gGBMQOgAuRel9ebafAo4x2zQN7Ul0VbzADFcUi5IAllg7bFyECPFmGdm7YYUOIkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3IC613z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C00606A33B;
	Thu, 10 Dec 2026 11:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3IC613z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901818;
	b=lX42JSmT6Ewt52nIlTmwQYmFyCP9Spak0GGyHEkftStcFs8brfrACVXp/LVgDyhymjTi
	 gSp1n+pXeZxL2f8ZS/DCXimCGxWJvpgCm2XAWcSX/jU2aER6HdTA0cv/ZPuLaHAy7hLKZ
	 TIymVQUZEW6vBS+zYdw5+ckD4UIU+wTQR86Dw9SwqiwwxLuZK8B5JCxuicl85prQHpJeE
	 zxR0W5qp9sJ8ffKsNhsEeS9a8MTlG20OSxS2nVlZzYDeE9Vc7ofO82XMHSkpbXdPR7hOO
	 m6TKFOBbX2fImT6p3cUrEJbim939GPHYyn4JRcR9v7WWtiRB986el6BrM9sO6uLxZgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901818;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dA2QVadRTKC1j5r3fIL5Bng3cjzl5oyoSrJHBCQQ57Y=;
	b=z3gGv4aPUvUFIOI45X8mvtWG443vXwKBkRf3/UcMGpD6gZWdWvFCMOSS+gpxjVapaBp1
	 yj6ybjB5BCiiUwL2wTpw4U/yYbByhYjgus/TIopnSR39p+EATDmlYlugOKWY8w6AP0baq
	 ZbHlCH/4RsfIi+CqCVjRM76j8BIjOJUNtEdrzwk07FM8ZeginvwpICoVt3UW3UG+9tBOY
	 dpcXjWUJ8s0W6ESELcDI8kGC6vgqgS7KwfPstkNFSIQ16i06KkNrdc3nDv4bn/SPIPM57
	 OF0I65plcBoV2cl3R/LR2jikBx9GFkGrLUaI/BJfWwN2TIWmPsVSEcBB2eJ5atJxSyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7B38E1F00A11;
	Thu, 10 Dec 2026 11:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901818;
	bh=dA2QVadRTKC1j5r3fIL5Bng3cjzl5oyoSrJHBCQQ57Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R3IC613zPF3kqiaJor9FiEg4oiT+bLzQsDDaFJV/D8pwa514BDBYRGvjc9T70M0vH
	 t3YFc05/zcFImAlCUMZRndnpcYY7yGkZB4Cuxeek0mIyPINGse5a5JDcorm9FN6mrg
	 UfLt59Jk3fsj1bGrJ+kqrJl7E4KGHalKoFEc5tK28R8blHPYrEDTXtw34eXkUQitXo
	 moMDoSf/+cz/X9J2817/Yu5ed9zfQluObGECVBV/6oDXxCZHpofpzSU8sUwKo8dJwN
	 3A43cCUwod9bcUscbWnQLdIRHYfhcYBq3vSDH+CkiaHPx3DhsOrkpSowVR0J4qPRp2
	 VdICk+Ste1dAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 035D751F69;
	Thu, 10 Dec 2026 11:23:37 +0000 (UTC)
From: Daniel Scheller via B4 Relay <devnull+d.scheller.gmx.net@kernel.org>
Date: Thu, 10 Dec 2026 12:23:25 +0100
Subject: [PATCH 4/6] media: dvb-frontends: mxl5xx: Improve SNR and signal
 strength reporting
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
Message-Id: <20261210-mxl5xx-improvements-v1-4-c4443f31b5ef@gmx.net>
References: <20261210-mxl5xx-improvements-v1-0-c4443f31b5ef@gmx.net>
In-Reply-To: <20261210-mxl5xx-improvements-v1-0-c4443f31b5ef@gmx.net>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Daniel Scheller <d.scheller@gmx.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901815; l=1470;
 i=d.scheller@gmx.net; s=20261129; h=from:subject:message-id;
 bh=UZkBQzZCjlXc4PArHLAP6GjYejqW8NclbRkES4VhLdw=;
 b=oXESfsHcWmTCgJY916XveIENFfqg7MdzX6l6pLybisFPw2G2WgKkLINYQA75aTRFt3TjPfBrV
 RRRzyjfMGPCCTUFH7gQ2boXgt6vPwmYBrfUidAT9SroZlQD5cJMlJ18
X-Developer-Key: i=d.scheller@gmx.net; a=ed25519;
 pk=2LcH+xQ4VWOYJQT3ZdSU/QHVsQ0fbgmqrzjNQvHryDw=
X-Endpoint-Received: by B4 Relay for d.scheller@gmx.net/20261129 with
 auth_id=1685
X-Original-From: Daniel Scheller <d.scheller@gmx.net>
Reply-To: d.scheller@gmx.net
Content-Transfer-Encoding: 7bit

From: Daniel Scheller <d.scheller@gmx.net>

The retrieved register values may contain bits outside the valid 16-bit
range. Mask off those bits before interpreting the values as signed 16-bit
integers.

Cast the resulting values to s64 before scaling them by 10 to match the
type of the DVB frontend statistics values.

This aligns the reporting with the out-of-tree driver.

Fixes: 3c4e04153f9a ("media: dvb-frontends: MaxLinear MxL5xx DVB-S/S2 tuner-demodulator driver")
Signed-off-by: Daniel Scheller <d.scheller@gmx.net>
---
 drivers/media/dvb-frontends/mxl5xx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/dvb-frontends/mxl5xx.c b/drivers/media/dvb-frontends/mxl5xx.c
index 9ec57cc3329f..6d7e611a56fa 100644
--- a/drivers/media/dvb-frontends/mxl5xx.c
+++ b/drivers/media/dvb-frontends/mxl5xx.c
@@ -525,7 +525,7 @@ static int read_snr(struct dvb_frontend *fe)
 	mutex_unlock(&state->base->status_lock);
 
 	p->cnr.stat[0].scale = FE_SCALE_DECIBEL;
-	p->cnr.stat[0].svalue = (s16)reg_data * 10;
+	p->cnr.stat[0].svalue = (s64)(s16)(reg_data & 0xffff) * 10;
 
 	return stat;
 }
@@ -583,7 +583,7 @@ static int read_signal_strength(struct dvb_frontend *fe)
 	mutex_unlock(&state->base->status_lock);
 
 	p->strength.stat[0].scale = FE_SCALE_DECIBEL;
-	p->strength.stat[0].svalue = (s16) reg_data * 10; /* fix scale */
+	p->strength.stat[0].svalue = (s64)(s16)(reg_data & 0xffff) * 10; /* fix scale */
 
 	return stat;
 }

-- 
2.56.1


