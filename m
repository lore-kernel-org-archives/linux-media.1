Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917060;
	b=hBPRoOtN4Lt4dpVlBcuDjiJ65e+ew1EsiLBE7RVPsrQwY2Fj9bN4br25OE86uQFm1AT6
	 FrhWQeTJFUX+vQ5YbZA9aoqD8/uSw85v8X9y/Qh+QpI6FrhSXuE1YbIrvELEmQPL1jmol
	 l4D7+rajgsCxZTJcpHQXt6mcoAURLrh+OAExRAGhI419AdnFks2dQP7HEDfPhD5SR8MGN
	 GUH0m6sYy7I6SGaVC4aEHBGLX0W0SWagLXkGLYatle3drimufYs44K5DTA7mGfeq/leuO
	 MQUGsqtrrwXB2wRzDtvZZeMkIlyGrjUi8s3J5s/fP9eJoAfVGN1TL/DFgjRwCnkqReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917060;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=x5vIf+xkJ3q0YFFg6s4Ay0J9c07Ryd/8GctDRY8ke1I=;
	b=eeMQbLJAvndgKWrYXULKK0I6Dspb3ZKGP2MYPGnjTJC/XTOUjYH0L9wYfZE47StzaS4i
	 TMJIeBLE+fLxY1uar05QrBBnItTzXJvsVTafbNyIKq9ttwWSISC/a62EpRLEtIr1vhfB0
	 099CjM4IJ8rJQaivJUzT0MFSwxR+V3F3HQLuVZOK3I6sBmtp670DedkJxzFePr4KaECZz
	 VXdA/Q/JJQPxCcIRZOibyaO5TvbkdiciLym+N/Lqz6Ha5C/uNEA8lu9ggrrq+0pU9nTgS
	 Ot1veCTvJkIPQAECCDYahQf1bD4ld4huvMveHgOI8IqeV0rqegE6UWN2T3KYXs81BWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mk0YOQul;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FE58606A31A;
	Tue, 22 Dec 2026 05:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mk0YOQul
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=x5vIf+xkJ3q0YFFg6s4Ay0J9c07Ryd/8GctDRY8ke1I=;
	b=mk0YOQulOiXqWK18rreFc7Vxd8rLL6sEjfKIncyYxaaNd32djWK9T9FKPAsPBr
	Zaadyf8Xm9bSnavjmjjebqVyyXxw5J721wsy/S79OeM2HSV3iUIqIHVwRqEFViqD
	/XBd5rNOX0k6iKufmcwRvBGwpZ55zy/bvPwkiaxVuIJsw=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAXTxp+CSprQlGMAA--.48776S2;
	Tue, 22 Dec 2026 13:24:14 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDnot18CSprJGIdAQ--.53036S2;
	Tue, 22 Dec 2026 13:24:13 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Hans Verkuil <hverkuil@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] media: radio-cadet: avoid mutex_lock() in cadet_handler()
 timer callback
Date: Tue, 22 Dec 2026 13:24:12 +0800
Message-ID: <179791705263.243262.2191297886648393496@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgAXTxp+CSprQlGMAA--.48776S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7uw4rCrWruFWrGF18uF17ZFb_yoW8ur1Up3
	y2gFnYyry8Xr1DuF4xGFyUuFZ5X34rGa45CayIg3s0ya15AF17tFyDJa4SvFW8tryxXwsI
	qr4jqryfGF4kuFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkIb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8x
	CEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0U
	Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4AY6r
	1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AG
	Y7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2
	IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI
	42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42
	IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr1j6F4UJwCI42IY6I8E
	87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUnXeOtUUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYJCGspRzUa2QABs3

cadet_handler() runs in timer softirq context and uses
mutex_trylock(&dev->lock) while reading RDS FIFO data, but then calls
cadet_has_rds_data(dev), which calls mutex_lock(&dev->lock).

Besides sleeping in atomic timer context, this deadlocks with
cadet_release(), which acquires dev->lock and calls
timer_delete_sync(&dev->readtimer) while holding it.

Check whether RDS data is buffered while holding dev->lock inside the
mutex_trylock() block instead of calling cadet_has_rds_data() from
cadet_handler().

Fixes: ce0ede2c0620 ("[media] radio-cadet: avoid interruptible_sleep_on race")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/media/radio/radio-cadet.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/radio/radio-cadet.c b/drivers/media/radio/radio-cadet.c
index 53c1d1061cf4..435d38058591 100644
--- a/drivers/media/radio/radio-cadet.c
+++ b/drivers/media/radio/radio-cadet.c
@@ -285,6 +285,7 @@ static bool cadet_has_rds_data(struct cadet *dev)
 static void cadet_handler(struct timer_list *t)
 {
 	struct cadet *dev = timer_container_of(dev, t, readtimer);
+	bool has_rds = false;
 
 	/* Service the RDS fifo */
 	if (mutex_trylock(&dev->lock)) {
@@ -298,13 +299,14 @@ static void cadet_handler(struct timer_list *t)
 			if (dev->rdsin + 1 != dev->rdsout)
 				dev->rdsin++;
 		}
+		has_rds = dev->rdsin != dev->rdsout;
 		mutex_unlock(&dev->lock);
 	}
 
 	/*
 	 * Service pending read
 	 */
-	if (cadet_has_rds_data(dev))
+	if (has_rds)
 		wake_up_interruptible(&dev->read_queue);
 
 	/*

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

