Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967778;
	b=zT6WX7x1DDpQILTo+ExSrlSKHweTplS3mzNImGbZK1iYGIKs0D51MiHnJvMH3DqIUWt8
	 YE78xJIWowLBxRxx7uNELQ/b1kyCc4uTxTWzKD9auTv5qEgA+sgNDEANIkiPHv5jUaPOM
	 ElE9yQeHQv1P/AaEWDslu/4p5nXYjXxdshBu3S3+EJm/8BjpbLktrMMM0Fff23ZhsHOXK
	 L78Y/hCILN5aJ9yS3aKCckHVZvWN4X3XR4U//Z9CM6zUyno67dl3tLys/T0bQL93/0oC1
	 DsaAl/jsgKVr8tMKzsNGIjdzwJgy6HuhWETNs6TdD/uUp00UYL6MUkMvf8Ynq4Y8VtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967778;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=He+LM6aVoqTgdX2J3t52W9VFBncuIbXbHs/rfjE4n9o=;
	b=kreTStrPD/KGA9WV0VPeOAM61c2I7cbz/TpaSSTk23Bci7kZEkSNq2WwWR86pfjYEvN9
	 jn5ubmXWOS1Nem2ya13iNRBZ5MP+sw2vHRF4yUF0V/I6LY2Qd0xx6NJaj5uVRVxUDGMB0
	 Mw+/qLenJJSelIKW0uMzTus6dBt+pIckKVXXlsQLYNvXtZMq/W2tRaFAX4vE5G1H4B5cY
	 f31pm99jfEJl+Atw9bt5vwhfRRpeuLaHp0ZHeXqK8wLhI74D59VIm5C373GzPWOaPaRrU
	 TAEFMdrtGjkx+cv0Xvb5O6xerFMCtQVh9FwewA905m3HlyYmleunY3BCN6k9x8gVTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JBpTkePv;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136F7606A327
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 15:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 136F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JBpTkePv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795967771; bh=He+LM6aVoqTgdX2J3t52W9VFBncuIbXbHs/rfjE4n9o=;
	h=From:To:Cc:Subject:Date;
	b=JBpTkePvMjecQZyODydDf/ppadgWR0pqiu/wxaFUupT9XGfKjYHmJFqltuVBS4zak
	 okuK/AIOxekwKhgiSY35FYdRufHWhfHSmvN6Zf5+mO0Prvsr7nGzgDU/Kh9BIg0k+e
	 cy42sXMtnG0eD9X4CK/XZAtQT4vegkecmXcS7kEI=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id E07892DB; Sun, 29 Nov 2026 23:56:07 +0800
X-QQ-mid: xmsmtpt1795967767tfjcujb0p
Message-ID: <tencent_D235E8D305ACC520995F2569CCE01A334709@qq.com>
X-QQ-XMAILINFO: Mb8jOXBTO9mFPo/VVnQjLfdHY3xw+nInTtcvf1KKOtlaWqwQ2f8PrIoR0rScau
	 DdXhysSSF4xjDF5kzhLJ3ocHOmpyrNrQHR4A9FhwmktbWcWKyM+O7jX6BAXMBQy8SLiWEgz07oP0
	 vLPng63O8muZaC3BGkgrHozPsCBuR4ZC01q8wWKxFm7Oc2Z3Mhl120jBUfFSkxiAxiTpaAzWAVgP
	 qAlJrcyQD96oG5RL9O8ap/nMBXeg+ohIwjNuq16QScWNSqZKZrlkT4wDol7QF1p5CBJYgemBbAVE
	 JSGW/B2G0VVmdjP2zEE35b0fZjFI3z1f6/ocs8w8PDYV7nMGSYfL6bwOrtrqhSROlNL6b4GihQEE
	 oxCKStVEXU/zmd7ejvn6mx85HA1rlthbMjJjZB4WjPUbqy7M2K50BsimNUBx0LHJgKjlh8Q/Lr75
	 erB7JoTlEd7F0BELdt/chkW1TKtXtOu5k2Oojt2wUUABbiZDVn9sXCm3YxSkr2mtgSls69AZygdU
	 jqFHLsaxvmE/+/a0FVUhH4d0f3R/5bRaOSossBR2/m+CN+ke/5DAhb4A/loy2Ji6iQltwuNivjYF
	 3iq26jflcJJhmywD8kZ9LGeiYKBlMdweH6zUZOdxdV32VYlu4wF5yNQ5zdUYIyfAtyzHU7h0Ot5k
	 HmRsvbOfkhwfsKez6YLQdfkwKRix5JVHbQwKQCrHFf073Lqrcov0FsSkYWJKt4zO77jJGfCXiCud
	 /JN1pJHXteKRlFaU609S5iTLxgKiQ0wxPVQi/Unf8jED09cive3FOhrK6dyqp2xND+aPpXQMqUcX
	 rO6rkskDJCmLSy671StMQnh8k5oyFRZwZo38yN6vq4MIJtakfrTwAq+Rxck5uj/iWLUhf+ycpsZH
	 9DoRXMdCVBYViQxmtidzOn1SlDMRbSAq+xJrzIJXAcq5R97EwyP1hS4Kp04FO7yK+wZFqjTyERua
	 QXlRH2PVo0dadjvMCtqID6qPlVMfBksGD/GApLCOnldB3HAnd4cJxgfu5CSfSzB3EtXefXt4FcUg
	 9fmNPYH8nUM1v55ZFHdQiWmHUZMrc+oKnFHjpv0BeawP4V/Qpty4aHwyzij1fAHo4ifX7PSuOJ1q
	 Xzru6SG95B2K0Ksdb/CRedS9z4ZwBhBxWlTrKT1RyXhCK9aNgAGeAIhtA49g==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Lin Huiyi <xinghui79@qq.com>
To: cosmin.tanislav@analog.com
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] media: i2c: maxim-serdes: Fix duplicate phy_id in serializer log status
Date: Sun, 29 Nov 2026 23:56:00 +0800
X-OQ-MSGID: <20261129155600.678630-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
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

max_ser_log_status() prints the pipe phy_id twice for each enabled
pipe when the serializer implements the set_pipe_phy operation,
which is the case for the MAX96717. Drop the redundant conditional
print and keep the unconditional one, matching the deserializer's
log status output.

Fixes: 1f43ef0eb75e69d62b6f0ef6e7244621a9c882a4 ("media: i2c: add Maxim GMSL2/3 serializer framework")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/media/i2c/maxim-serdes/max_ser.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/media/i2c/maxim-serdes/max_ser.c b/drivers/media/i2c/maxim-serdes/max_ser.c
index 1c4cec2efb..8eb6c5e047 100644
--- a/drivers/media/i2c/maxim-serdes/max_ser.c
+++ b/drivers/media/i2c/maxim-serdes/max_ser.c
@@ -586,8 +586,6 @@ static int max_ser_log_status(struct v4l2_subdev *sd)
 
 		v4l2_info(sd, "\tphy_id: %u\n", pipe->phy_id);
 		v4l2_info(sd, "\tstream_id: %u\n", pipe->stream_id);
-		if (ser->ops->set_pipe_phy)
-			v4l2_info(sd, "\tphy_id: %u\n", pipe->phy_id);
 		if (ser->ops->set_pipe_dt) {
 			v4l2_info(sd, "\tdts: %u\n", pipe->num_dts);
 			for (j = 0; j < pipe->num_dts; j++)
-- 
2.56.1

