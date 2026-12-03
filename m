Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287631;
	b=19Zaca+enH18dxCCRyLh93VBvGT1C1jJJiJW5H8JILLhWrlkqbpmWaKaIjBd3j5jHbZN
	 0VfTAiOpmvLls32cNlr9z0G5GB3RQThOHZUSgJOMSFGAXOluWX4A/l0Ufl1LjYVTsWVjP
	 KiLSSq4oZMJRUddCAtHg/Ywopd1nCTRsCy8KUcJbVwram+vJs2fRT6b/rphhVi4tNs7I2
	 lcK23bplSEKc9yfyC39It6x19UBKRUNvZ1ruWvSA/q4dgBlZKYft7QKaYbbQLPtb8+M2J
	 AeoS3BlsJTQ6tJa7LePX51PDeXGShl60CdCs54m2qEw+DgYIsFdwzF2+Nqo6YJzOqDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GB5KhzeQ4jo4SLI1wOY/vocVE6O3kPxRlnL0q6f2YMA=;
	b=qbGHDcNJeOPFx5eqAwZxzRzg2H/DMi02cAf0emRlG9Q8kdRLyT9MOLCXlpXQXUbHxIz9
	 6OFlJBxx0cCQVo4L+1d9S2E+hIbumGX3Lba/Lf6Q2k4lXWp0hNY5LpcrRRsJ/XhigXkZX
	 uvxYWgsNay5ZS6J1zDlWoDOl9KAzVt6CohnLw9JQTYrfmMtw7FayC4tY6PI9pEt3tskPc
	 fHU+nmXx6Vn38YtQdtfzfB7z7PEHFTIDBlw1VcF+8NmrWc9fId+g8ONmg4oADTxzJ7KEw
	 l81DD9Itkfp+v1nHcPAbn9qFb+jQ7jHN2pvhzvHqjhGwBLN95KTyPeQpUg2y3V8Sr6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AkTt8i/W";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A028E606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A028E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkTt8i/W
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so2348933eec.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 00:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287630; x=1796892430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GB5KhzeQ4jo4SLI1wOY/vocVE6O3kPxRlnL0q6f2YMA=;
        b=AkTt8i/WOPKj02Q92gqN5dHUXmeWsnw4mbEU2LMYPxQ6GFqYtmmUaTuGAzcuvr+Plw
         3xqV5mZh24wYglhgnsK3GHigBrMY9Yr4yV7lm8aIGX/9mTj6zDljjxSPm0X+9ygL7wof
         EPjU1JDWZuVars3O1EEK9KlB0Q7vdeunkpUvr1jdLJPTrpVk9xJCOOQQQXB7zBb7FvT2
         uR86qqdqdk1DuYIHDD++4t4cP3yYI6BxfP0Me44pGwZh257o7n6NdTQzObdzyKjiyqoP
         IDM8X4o0KOWbdpcyMRnzfm7F0YMLY0c/6rlvU+XVdPLdRAGz2wYABo3NUfRtm0aoVDyW
         uWxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287630; x=1796892430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GB5KhzeQ4jo4SLI1wOY/vocVE6O3kPxRlnL0q6f2YMA=;
        b=ZmBQluGNL00idN7Dg5M5GGIJOQD0OVMB7nXfkh8qGX3dTVVedtFPx0lUBZl7Ri/Cm6
         xgmFdqGHPydsCtSifh11mV0OCk/GZIyrFZXgFmJoYMU7y7g4IUriLsFUwj+YkUHH2zzE
         7uVnTm68va1Gq8T3f3Vovp86EyM+ISr6SrGP13on1u+U4mWqV0tkU2uCKI1NQoMkNHT1
         yrWCDf8kqM5SIr5hnqvIZGyVtqKxcEQQPr+pDBa5g1JCKMh3I/6nWMXtUNp5VHZyZV3H
         S1pVijOqHn1C5uUqv0+E82LYGPPQ5G3dokxTf3GbWuWLcZnJWK9AsWbd5SqSc79kFIJQ
         LGXQ==
X-Forwarded-Encrypted: i=1; AL+hErHtK7CjlEaxUImvc+MctsytGG207G2Y0UlAbDh23SjUHFglOxJZwpDxyguoy8DFJ2MmW6i76z2YDUUbAQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9g4upGcI+l6ubtJe6DzDn4p+XfLooUtsuAK9tva525TVkMUr6H
	uk8SuQcg9DZUG91di1zHAVJEhlZFmzOuESJPeX14DYX2qE820mqZbIwI
X-Gm-Gg: AZFdTZfVYV/7Thnki9p3qScsGLX+EZ5k9gx+ffOtJIcE7r/LOj3ns7foefb8UghTmS0
	ileUS+BdSPr6A94Uy4RSL6bAlnWGYtQjTR/7/tqPHp4xU2wj5UGFzJSAMz+aTOoMI06g2E6FI5F
	7oqkOdAsdybAgThB/+Itg+oSs3DbS7OoRfVdly8T22iVtD+f5VeUSxmFYSl715i0yyKnGru85hW
	/dKj6nulIBCakPNUpEO/zSyeMJlVEPQfOE2fde+GdJpLDJk5ghpBO5AHHpE8gsiqk05++e6EQJF
	vGOOmct9DyWRKdYBJaJnNYU6AD/LPu3XrtgPAd7ocI4hDNQvxiUzayxmXMLN5jf9xUXqWGrnLFK
	+I+Y/fItLM0/MRCk1gUn2483ZxxbSxaxfD7JqwOovkn+EEyrsr+DyXPmBtL7C3n1/4RKobdHdbq
	6kYJX7Dcar5soEZ/0JURzNQhC7ZWlwis7iYYF/dE+N/OIXYtO11AzuApngYxsCF52veyHtyybNj
	soxVqs5s4THWUolkcHQGINgBNAEyUTDSbkPdASxiiOACgvfmW6xrl8NicGOPKQiQlZszl5SCsqL
	E/OlEM6Z0irgEfkmPdvGs711vbCXmlh8LTzpMx1Ywxd6BfffRTL+8A==
X-Received: by 2002:a05:7300:f68e:b0:369:21a:dcca with SMTP id 5a478bee46e88-3856e9472e8mr40996057eec.10.1796287629600;
        Thu, 03 Dec 2026 00:47:09 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm124300261eec.15.2026.12.03.00.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:09 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ming Qian <ming.qian@nxp.com>,
	Zhou Peng <eagle.zhou@nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH 1/2] media: amphion: store only whole messages in the instance fifo
Date: Thu,  3 Dec 2026 16:47:03 +0800
Message-Id: <20261203084704.1181994-2-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203084704.1181994-1-maoyixie.tju@gmail.com>
References: <20261203084704.1181994-1-maoyixie.tju@gmail.com>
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

vpu_inst_handle_msg() stores only the part of a firmware message that
fits in the instance fifo. If another message is stored after it, the
reader reads payload words as a header. Its num field makes kfifo_out()
copy up to 8 KB into pkt->data, a 512-byte array on the stack of
vpu_inst_run_work().

Drop a message that does not fit instead of storing part of it.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 61cbf1c1fa6d ("media: amphion: implement vpu core communication based on mailbox")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/media/platform/amphion/vpu_msgs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_msgs.c b/drivers/media/platform/amphion/vpu_msgs.c
index b74a407a19f2..a5bced4c1c94 100644
--- a/drivers/media/platform/amphion/vpu_msgs.c
+++ b/drivers/media/platform/amphion/vpu_msgs.c
@@ -284,15 +284,15 @@ static void vpu_inst_handle_msg(struct vpu_inst *inst, struct vpu_rpc_event *pkt
 {
 	unsigned long bytes;
 	u32 id = pkt->hdr.id;
-	int ret;
 
 	if (!inst->workqueue)
 		return;
 
 	bytes = sizeof(pkt->hdr) + pkt->hdr.num * sizeof(u32);
-	ret = kfifo_in(&inst->msg_fifo, pkt, bytes);
-	if (ret != bytes)
+	if (kfifo_avail(&inst->msg_fifo) < bytes)
 		dev_err(inst->dev, "[%d:%d]overflow: %d\n", inst->core->id, inst->id, id);
+	else
+		kfifo_in(&inst->msg_fifo, pkt, bytes);
 	queue_work(inst->workqueue, &inst->msg_work);
 }
 
-- 
2.34.1

