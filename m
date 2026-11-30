Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034824;
	b=g3PTvQohD626B+oQInx1+uV9uBjYAFc2sitgTU0KvdYvX6UNG/GBqj/r1KQOK9wlWHXj
	 rpdBTHIFBDYYmzp/i/VJKn/wWoClKPGnuyCniMRngfI3HkJSAymluiQcxXWSD1etcP7jT
	 ibcEeDs3EfoFgIcTCsiZDwfk4+ETUuIAdRXo3Q32hApiNW17bV6G9QbqsXI4cZsbkvR0U
	 Db55LK6730wsETpJFM33SccIsVeinW3nMO7PYUifdeixVsXzuVRfIYfXjSnbmK5nH/elQ
	 j+bdDs8fxYhKEwRWtkJX/EeGD2v2HkwaIVMW+NMQ6jVHizM/r4Ll+wEBsydpJi1FqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034824;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=FbeBMy1wesb9AYq7j11mTcdR8OaAnQPKeqEmK6qHMCA=;
	b=RNSz2kHcqrCA96fPygi3OVgiJbuGh8CdmuQv1NWLf0S3HShyaDcFRgjvsuPLucjMpi5f
	 E8G4OsgIWeci0uH7w7eZpkd3VEdy1ExfsgO17TCtAANF5DCnFr4bgeTsfuyHquI/D07QY
	 hEg9QkKVrW6v8yLAuSw4VL1a3/xvdwiDk5jZ04CUhYAMq6XTqE5ZBskNCApu35smtue5E
	 2KAxuWWHbRQPbEQxhGlcw0/zdBUEh9QqmaDv2Xe5Cv1voxiU2Ur18FbA/b/cM7ut0eBzP
	 H4jhmF1O4kCMkBC3ijnUtX1khg/PR16S8QHd3HAagUp0o8DJhQlZrBO9hEimW7T26GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dLaaxJ4H;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B692606A31C;
	Mon, 30 Nov 2026 10:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B692606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dLaaxJ4H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Fb
	eBMy1wesb9AYq7j11mTcdR8OaAnQPKeqEmK6qHMCA=; b=dLaaxJ4HK0zO8gjL44
	1dSR1jLX5oJ6ipqVPqZmTXLVBxX76DSR3F6kRUgxZcBbKDP+u3VLJC4Q5NeZOt21
	6HW46TWYTLvYaR7SUAhjpBEU8Jkvrp6cdFL0ktJCWGm4vQg03WFY/pWZFj3bGLY1
	Jq3AKJgsSEn/qPN0nSrSMyMT4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3v7z9UA1rd+rSMA--.47582S2;
	Mon, 30 Nov 2026 18:33:34 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: cx88: guard against empty active list in cx88_wakeup()
Date: Mon, 30 Nov 2026 18:33:33 +0800
Message-ID: <20261130103333.1383896-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3v7z9UA1rd+rSMA--.47582S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrZF1xGrW5ArykJF1kJrW8Zwb_yoW8JrWfpr
	y5Kayjvr48XFW8AFWUA34a9as8uF1FgFWUurW8Cw1SvF4aga18Zr1fta1jqrs0yr1I9FW3
	uw4rJFy8WF45Jr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j6yIUUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h5xwWsNUP6NowAA3m

cx88_wakeup() calls list_entry(q->active.next, struct cx88_buffer, list),
unlinks it, and calls vb2_buffer_done() without checking whether q->active
is empty. Because stop_streaming() drains dmaq->active without masking
MO_VID_INTMSK or synchronizing the IRQ, a racing or trailing risc1
interrupt can invoke cx88_wakeup() on an empty queue and corrupt the
owning device struct via a bogus container_of() pointer.

Return early from cx88_wakeup() when q->active is empty.

Found by LLM-assisted static analysis and compile-tested on x86_64.

Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/media/pci/cx88/cx88-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/pci/cx88/cx88-core.c b/drivers/media/pci/cx88/cx88-core.c
index 52be42f9a..691266d64 100644
--- a/drivers/media/pci/cx88/cx88-core.c
+++ b/drivers/media/pci/cx88/cx88-core.c
@@ -522,6 +522,9 @@ void cx88_wakeup(struct cx88_core *core,
 {
 	struct cx88_buffer *buf;
 
+	if (list_empty(&q->active))
+		return;
+
 	buf = list_entry(q->active.next,
 			 struct cx88_buffer, list);
 	buf->vb.vb2_buf.timestamp = ktime_get_ns();

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

