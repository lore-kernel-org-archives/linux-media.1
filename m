Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866446;
	b=SV8LOozA75uO6MaVkQnYc2cePAGJskuW5glufX/NreZ/K9XhSI2I3Yhq05Nq4OULFWZt
	 i2tri+gQ+rmyP/xiOfoQlRq7MU0FPHdov8tUSIMJHZF9lUiJd+CSNTRG1zxsZ4YwHWa6q
	 gK27d+Bth/nsWmrRtk/Lf/mNlLIhHLmzm4cKXKfIq1zsh57zhEZmqsYkpnMj1+HnbTqnB
	 5rH9tPPRpBDrzDTQT5t22/luHVIrcmd+B0aY+0dibDqUzPLjnr+G7XZbKFphSY4ZAaBE5
	 I9ctLrNTRLZkVXEMpbYOpxIvoJ8FDiRVnEVorg+lCnE+OtoPz7/rXDxtED1aYzXBTyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866446;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xyvGmF70TluCPXznyp0Coe44xq8ECeLDN0p4J9LxvXo=;
	b=XrpPJBkoR9loZZuYcBT6gpysxYZ4AOrUQuBvQf5RA3gkDZSb6zp0yjHfmUj38Exi9Jez
	 SIE9WDTM4U16r7kzzWq3gkd0XFCCj7wWnwPqL21ai6OPdh9AaJ7HwYXBBZ/Bt/rrvbGwl
	 PndlhVRRFfR4RL+vCxtTzHvu/z2CIVTv+3S+V8ciffbSBiWmnbNBFUJXc/robLQ1N1WTc
	 JkApsgW2J/9asJBFDoh3YPoE+3wWBFgpqd62/ZbzDYqFcyJHypIJwcYi14tKa88LBqVmS
	 dwBGJ8QX8GVAMDKKC9QYwP5kBoH61GxJmNULhuuYVZoP8lpYu1V4t94Q9dty6id6vJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=J+S6sAna;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B95D2606A31A;
	Mon, 21 Dec 2026 15:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=J+S6sAna
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=xyvGmF70TluCPXznyp0Coe44xq8ECeLDN0p4J9LxvXo=;
	b=J+S6sAnaYDgcLFivCtRWhvPavHhk4h0V7JMZQIF26aE3zfXuRMOFOTmRr+8tQB
	udM9r3+oL+Hser2I2QXfo+gKJJLB1PF5/ktXdU7TKb50sBKgfjsuj4d2ExyePb6C
	7RnzqQ7TPnt+cceAeHG5HqhhTMrQXFB/Vbr9BuVAeOIk0=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgB3bRjJQylru22LAA--.35341S2;
	Mon, 21 Dec 2026 23:20:41 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAXxFnHQylrcPYxAQ--.47360S2;
	Mon, 21 Dec 2026 23:20:40 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG 0/2] media: uvcvideo: status_lock and ctrl_mutex deadlocks
Date: Mon, 21 Dec 2026 23:20:39 +0800
Message-ID: <179786643921.243262.16808429397441817259@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgB3bRjJQylru22LAA--.35341S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWrZw4UWw1UXr1UAF47Kw1rZwb_yoW8JF48pa
	sxWrW3ta4UZFs5XF4v9w1j9F95uw10grZxJr9rKF43C3W5t3WYvryYkFW09rW5Xry7Cwsr
	Zw4rArW5Ka1j93DanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGsn9bRAbQAAsk

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I found two
related locking bugs in drivers/media/usb/uvc/ involving
dev->status_lock, chain->ctrl_mutex, and dev->async_ctrl.work
(uvc_ctrl_status_event_work):

  1/2: AB-BA lock inversion between dev->status_lock and
       chain->ctrl_mutex (and flush_work / cancel_work_sync on
       dev->async_ctrl.work while holding dev->status_lock).
  2/2: Self-deadlock on dev->status_lock between uvc_status_stop()
       (called under dev->status_lock) and uvc_ctrl_status_event_work()
       (or inline uvc_ctrl_status_event() on cancel_work_sync()
       cancellation) calling uvc_ctrl_clear_handle() -> uvc_pm_put() ->
       uvc_status_put().

Both issues stem from holding dev->status_lock across synchronous
workqueue barriers (flush_work / cancel_work_sync) and synchronous
uvc_ctrl_status_event() execution, while async control completion
calls back into uvc_pm_put() -> uvc_status_put() to drop the PM/status
reference.

I am sending these as a 2-part bug report for maintainer input because
moving flush_work()/cancel_work_sync() outside dev->status_lock interacts
with uvc_status_start() / uvc_status_stop() state transitions and URB
lifetime.

Thanks.

