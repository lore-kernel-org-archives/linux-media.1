Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866457;
	b=LFpXbsrOsi7lNwLaIceTDc2U2faJdO580cEa+g6qjXqBd+cvu5BWo2i4y6wikFAj7c9a
	 varVEXMiUgz64j78aGihVBgAR3UP1WD9kX1oLnXZ2qbvVE5e9L9GOPrvZEWiZL5UjjrAQ
	 JXY/rr1PXhF7E9pUDmQyasfYwVsBm1lBHsiriFU4DS1KDlGDEGIexc5GJeRbUrMvlqSmI
	 Tiqe8HeW/CqnU/jGhLmoyiuMhCnnD97VgCwH3rwTNVpvtMScseqpL7oT0iGnHfg2+8whS
	 H4+koScU4NZxt6j2S0EdffizZ1X2nZTeVM03JNozs/G1oDfhJKpzzck9A62nZaAt6lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866457;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/5KNXLShDdMjZyGdB2TAI7ZVMSxWWYWiimhI+8IQ/6k=;
	b=oQ8q0ROr+U5MID797lmHCJhpE0HBiDuHqe67plAWXe9cxx7tZpmcvNQcnC+kc580BKOZ
	 N2aczRwZ54zY0hqmiT4knwUqfwIO1iWpAn/zCfy3ABz3oEJJRN0IgCUMbvZuWnrN/CiCa
	 8MCvaaij+evr0fC/ew+5hp23OabOOQro+6+9Ja57STAeinuwsMobRIlYw98cJhrKxBtuf
	 m11h3HVoX53/uvSJq6NIj8DI47tdoJDEmRw1JLr3D0MZ126nHT30rDghi5QYA3pAAy0bG
	 7SUJu6jL5SKRLHVaANYuBsF+/jfwlx8G1EC5fM896DLjif2HFU8gunhRLVIOcshiBNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gquvO9Wj;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E0BE606A333;
	Mon, 21 Dec 2026 15:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0BE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gquvO9Wj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=/5KNXLShDdMjZyGdB2TAI
	7ZVMSxWWYWiimhI+8IQ/6k=; b=gquvO9WjWBcxICYjiRRQfVQNb6As8UB3Km22m
	Wa10EsQqak2YWULba0Hh2kQ1wV1VTjshG+weDIn+/88qgUoixZSkRBmLSBYHjqHo
	5KeZ3k5pS7jGKW4PK8vCsaRZm6Rcrq4GnLj/lAJLlK2UgtH3Y3yW+ywQYkIia4tu
	KoQoqo=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgDXDxvWQylrym2LAA--.47406S2;
	Mon, 21 Dec 2026 23:20:54 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAXxFnHQylrcPYxAQ--.47360S4;
	Mon, 21 Dec 2026 23:20:52 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG 2/2] media: uvcvideo: status_lock self-deadlock in uvc_status
Date: Mon, 21 Dec 2026 23:20:39 +0800
Message-ID: <179786643922.243262.11387946957289602640@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgDXDxvWQylrym2LAA--.47406S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWF1kCw1UXFW3tr1ftr1UWrg_yoWrWw1rp3
	43Gr43J34DJa18ZF1qyw1q9F1ruw10qr9xJr9rKrWfW3W5A3WYyFW8Gry09rWUXry7Ar1D
	ZayFvrZ8ta1jkwUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUk2b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8x
	CEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0U
	Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4AY6r
	1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AG
	Y7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2
	IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI
	42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42
	IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUT5fHDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcICGsn9OU-2AAAs8

Hi,

In Linux v7.4-rc4 (7cd8495c0f16), in addition to the AB-BA inversion with
chain->ctrl_mutex described in report 1/2, there is a direct self-deadlock
on dev->status_lock between uvc_status_stop() / uvc_status_start() and
uvc_ctrl_status_event_work() (as well as an inline recursive lock
acquisition on the same thread when cancel_work_sync() cancels queued
work).

1. Two-thread self-deadlock on dev->status_lock
-----------------------------------------------
uvc_status_stop() checks `if (current_work() == &w->work) return;` at
drivers/media/usb/uvc/uvc_status.c:355 to avoid deadlocking when
uvc_ctrl_status_event_work() itself drops the last status user via
uvc_ctrl_clear_handle() -> uvc_pm_put() -> uvc_status_put().

However, this check does not protect against another thread calling
uvc_status_stop() (or uvc_status_start()) while
uvc_ctrl_status_event_work() is running or queued:

  Thread 1 (e.g. uvc_status_suspend() or uvc_status_put()):
  uvc_status_suspend() (uvc_status.c:388)
      (or uvc_status_put() at uvc_status.c:413 when status_users == 1)
  -> guard(mutex)(&dev->status_lock) (uvc_status.c:390 or :415)
  -> uvc_status_stop(dev) (uvc_status.c:332, :393 or :418)
    -> current_work() != &w->work
    -> cancel_work_sync(&w->work) (uvc_status.c:362, :374)

  Thread 2 (workqueue executing uvc_ctrl_status_event_work):
  uvc_ctrl_status_event_work()
      (drivers/media/usb/uvc/uvc_ctrl.c:2185)
  -> uvc_ctrl_status_event() (uvc_ctrl.c:2142, :2192)
    -> uvc_ctrl_clear_handle(ctrl) (uvc_ctrl.c:2127, :2156)
      -> uvc_pm_put(ctrl->handle->chain->dev) (uvc_ctrl.c:2137)
        -> uvc_status_put(dev) (drivers/media/usb/uvc/uvc_v4l2.c:46)
          -> guard(mutex)(&dev->status_lock) (uvc_status.c:415)

Thread 1 holds dev->status_lock and blocks in cancel_work_sync(&w->work)
waiting for Thread 2, while Thread 2 blocks trying to acquire
dev->status_lock inside uvc_status_put().

The same two-thread deadlock can also happen in uvc_status_start()
(uvc_status.c:324), which calls flush_work(&dev->async_ctrl.work) while
uvc_status_get() (:400) or uvc_status_resume() (:380) holds
dev->status_lock.

2. Single-thread recursive self-deadlock on dev->status_lock
------------------------------------------------------------
Additionally, if cancel_work_sync(&w->work) at uvc_status.c:362 or :374
cancels a queued (not yet running) work item and returns true,
uvc_status_stop() immediately calls:

  uvc_ctrl_status_event(w->chain, w->ctrl, w->data)
      (uvc_status.c:363, :375)

on the same thread while still holding dev->status_lock. If an async
control handle is pending on ctrl (ctrl->handle != NULL),
uvc_ctrl_status_event() calls uvc_ctrl_clear_handle() -> uvc_pm_put() ->
uvc_status_put() (uvc_status.c:415), which attempts to acquire
dev->status_lock recursively in the same task.

3. Possible fix directions
--------------------------
Because this interacts closely with the status_lock / ctrl_mutex
ordering in 1/2 and with URB/work serialization in uvc_status_start() /
uvc_status_stop(), maintainer feedback on the preferred architecture
would be helpful:

1) Do not hold dev->status_lock across flush_work(&dev->async_ctrl.work),
   cancel_work_sync(&w->work), or synchronous uvc_ctrl_status_event()
   calls. Instead, update status_users / flush_status state under
   dev->status_lock, release dev->status_lock, and then synchronize with
   the work item and URB (with appropriate serialization against
   concurrent uvc_status_start() / uvc_status_stop()).
2) Alternatively, avoid calling uvc_pm_put() -> uvc_status_put() from
   inside uvc_ctrl_status_event() / uvc_ctrl_clear_handle() (or defer
   the uvc_status_put() / handle cleanup so async_ctrl.work and
   uvc_status_stop()'s inline fallback never re-acquire status_lock).

I have not reproduced this on hardware; it was found by code
inspection against v7.4-rc4.

Thanks.

