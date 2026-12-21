Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866449;
	b=43mq4SZBqsiosLWcY5lBRO2WzadxE05g9FzoEak/VDEQ2xvob1uYU6QlLbd4wlNpauwc
	 CvCEzLYUQO1+OMQeTKPXFaqWAQPzlm4SRAsaPhl5NyYSvjJLRbh/17QPDOAJ9/TOQHB7/
	 BnD8Kfli74HtWfHzb1ew8L0hzTf3N+68wikN44exx23Xxbwe3BCVhk1yF2Lbp5beqcRFE
	 AutZ7S3UgRD8xKeAq8BVgFQC7Rpafv0lZwHUoaP3Rft5toaKJlvaUMAD3D4zdSKqAC6NP
	 jhTw/qV+Y6t6jiNRvR/c573kGrWgTA05pyl1eWlCTFfsnZfa2a+pidsoHJ/dXaPMpqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866449;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=j8xNjTxeDQKaYyLwbRkeOQLWRqSyG+lkOXOKlSOuf78=;
	b=5oI4hLICKsvk/pPmTSs4I5T6QO045Hbkx4EJbuDA+uj8N/CWhz07moBoB44iubMcIRi7
	 0mK4I9ns20rV/Sw2S/7QIYUgt5gdXvBTnHaI8FI8cvnzbrIwUMkSXlmQ3rqo3/SU0sI1s
	 lmJ/KFYQSUobvs+p+yTIdsd5vGwyzF1sUWECevld2fXNbavUcX+3JGrvvtMkJMLb+LgjE
	 U2qgGL9h9K5Y+rDc163mONiQ6cUmr0shkFYPGCEQtU3Jirlf+xcqRy+Lds79TdXaL4HZw
	 mXy+08pQFAowyctGDddzCKolCfxhK/nfR9KnJNHZxXU5MopAC5fsTl+vreIQtBAQm4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lKG7ORVn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F740606A333;
	Mon, 21 Dec 2026 15:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F740606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lKG7ORVn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=j8xNjTxeDQKaYyLwbRkeO
	QLWRqSyG+lkOXOKlSOuf78=; b=lKG7ORVnNxSOfcR9UsPQKZtiklHqAIMpgC+Eg
	lRGDndWNS8U/qlb5hZfkM1rMoBWWHenFMlASDDKkCR73xR/6HFQfxS5NUZBe5jrb
	nrZg/VDEqKnnty1Hral4P4RtsYv/bywcJRw4sHiMPjw5ty7guKNT0Xg+yr3GsxOW
	Ryf8N4=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAH_BbPQylrw22LAA--.52681S2;
	Mon, 21 Dec 2026 23:20:47 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAXxFnHQylrcPYxAQ--.47360S3;
	Mon, 21 Dec 2026 23:20:46 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [BUG 1/2] media: uvcvideo: AB-BA deadlock between status_lock and ctrl_mutex
Date: Mon, 21 Dec 2026 23:20:39 +0800
Message-ID: <179786643922.243262.10330131908303633213@whu.edu.cn>
In-Reply-To: <179786643921.243262.16808429397441817259@whu.edu.cn>
References: <179786643921.243262.16808429397441817259@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgAH_BbPQylrw22LAA--.52681S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWr4UGF1rWF45JF4xZF18Zrb_yoWrtFyfp3
	43Xr43t34UJr4kJFyvyw1q9Fy5uw10grW3Gr9rKFyxG3WYyw1YvF18C3yI9rWUXrW3Ar4D
	Zw4FvrsxtF4UKw7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Fb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_Jr
	v_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY02Av
	z4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcS
	sGvfC2KfnxnUUI43ZEXa7IUerhL5UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGsn9bRAbwAAsm

Hi,

In Linux v7.4-rc4 (7cd8495c0f16), uvc_status_start() and
uvc_status_stop() wait on (or directly invoke) async control event
handling while holding dev->status_lock, whereas control paths hold
chain->ctrl_mutex while calling uvc_pm_get() / uvc_pm_put() ->
uvc_status_get() / uvc_status_put().

1. Lock order A: dev->status_lock -> chain->ctrl_mutex
------------------------------------------------------
Both uvc_status_start() and uvc_status_stop() run with dev->status_lock
held and synchronize with (or invoke) uvc_ctrl_status_event(), which
acquires chain->ctrl_mutex:

  Path A1 (via uvc_status_start):
  uvc_status_get() / uvc_status_resume()
      (drivers/media/usb/uvc/uvc_status.c:396, :378)
  -> guard(mutex)(&dev->status_lock) (uvc_status.c:400, :380)
  -> uvc_status_start() (uvc_status.c:312, :403, :383)
    -> flush_work(&dev->async_ctrl.work) (uvc_status.c:324)

  Path A2 (via uvc_status_stop):
  uvc_status_put() / uvc_status_suspend()
      (uvc_status.c:413, :388)
  -> guard(mutex)(&dev->status_lock) (uvc_status.c:415, :390)
  -> uvc_status_stop() (uvc_status.c:332, :418, :393)
    -> cancel_work_sync(&w->work) (uvc_status.c:362, :374)
    -> uvc_ctrl_status_event(w->chain, w->ctrl, w->data)
        (uvc_status.c:363, :375)

  Meanwhile, dev->async_ctrl.work executes:
  uvc_ctrl_status_event_work()
      (drivers/media/usb/uvc/uvc_ctrl.c:2185)
  -> uvc_ctrl_status_event() (uvc_ctrl.c:2142, :2192)
    -> mutex_lock(&chain->ctrl_mutex) (uvc_ctrl.c:2149)

2. Lock order B: chain->ctrl_mutex -> dev->status_lock
------------------------------------------------------
In the opposite direction, multiple paths hold chain->ctrl_mutex and
call uvc_pm_get() / uvc_pm_put(), which acquire dev->status_lock:

  Path B1 (control event subscription with initial value):
  uvc_ctrl_add_event() (uvc_ctrl.c:2296)
  -> mutex_lock_interruptible(&handle->chain->ctrl_mutex)
      (uvc_ctrl.c:2303)
  -> uvc_pm_get(handle->chain->dev) (uvc_ctrl.c:2323)
      (or uvc_pm_put() at uvc_ctrl.c:2334)
    -> uvc_status_get() / uvc_status_put()
        (drivers/media/usb/uvc/uvc_v4l2.c:37, :46)
      -> guard(mutex)(&dev->status_lock) (uvc_status.c:400, :415)

  Path B2 (async control commit):
  uvc_ctrl_commit_entity() -> uvc_ctrl_set_handle()
      (uvc_ctrl.c:2097, :2454, with ctrl_mutex held)
  -> uvc_pm_get(handle->chain->dev) (uvc_ctrl.c:2118)
    -> uvc_status_get() -> guard(mutex)(&dev->status_lock)

  Path B3 (async control completion itself):
  uvc_ctrl_status_event() (uvc_ctrl.c:2142)
  -> mutex_lock(&chain->ctrl_mutex) (uvc_ctrl.c:2149)
  -> uvc_ctrl_clear_handle() (uvc_ctrl.c:2127, :2156)
    -> uvc_pm_put(ctrl->handle->chain->dev) (uvc_ctrl.c:2137)
      -> uvc_status_put() (uvc_v4l2.c:46)
        -> guard(mutex)(&dev->status_lock) (uvc_status.c:415)

3. Why this is non-trivial and possible fix directions
------------------------------------------------------
If Thread 1 enters uvc_status_get() / uvc_status_put() (acquiring
dev->status_lock) and waits in flush_work(&dev->async_ctrl.work) or
cancel_work_sync(&w->work), while Thread 2 holds chain->ctrl_mutex (in
uvc_ctrl_add_event(), uvc_ctrl_commit(), or uvc_ctrl_status_event()) and
calls uvc_pm_get() / uvc_pm_put() -> uvc_status_get() / uvc_status_put()
for dev->status_lock, both threads deadlock.

Moving flush_work() / cancel_work_sync() outside dev->status_lock
requires care because uvc_status_start() and uvc_status_stop() rely on
status_lock to serialize dev->status_users transitions, dev->flush_status,
and submission/killing of dev->int_urb.

Possible fix directions:
1) Decouple dev->status_lock from workqueue completion and
   uvc_ctrl_status_event(): perform uvc_pm_get()/uvc_pm_put() for async
   controls outside chain->ctrl_mutex (e.g., at a higher layer or via
   deferred status_put), and avoid holding dev->status_lock across
   flush_work(&dev->async_ctrl.work) / cancel_work_sync(&w->work) and
   the synchronous uvc_ctrl_status_event() fallback.
2) Alternatively, document and enforce chain->ctrl_mutex as strictly
   outside dev->status_lock by moving uvc_ctrl_status_event() /
   async_ctrl.work synchronization outside dev->status_lock (for example,
   with a dedicated status start/stop serialization or refcount/state
   machine so uvc_status_start/stop do not block on work that needs
   ctrl_mutex or status_lock).

I have not reproduced this on hardware; it was found by code
inspection against v7.4-rc4.

Thanks.

