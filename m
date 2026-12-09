Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853549;
	b=r3DZjQ1ymjn8MQAwS1FfBzNlKX0RlxRwMt9ook+sivJ9RJxJsxODv6d8RN1yBAFrc9f9
	 CLej3fjdI41SD7NPZaZ0ovVVqw51HeffCta264KJUGZeOFLRt6fFlRoN0I2Y4Oxf82auo
	 /UZmSSkhR0BSD774W7vsTzshySisdqzj+pGAeUaZ8gHSwpiajfwO/6nBVVV+I9lmjFlEh
	 VKc79kKOjYsg4PlH+JXPUMinWh+kMUCcGD6IJRkJ0hbIL8RmST9q3fpkasXniy5JlhuBF
	 RSbgmSjf/1LlmYKb2Rd6JoeBl9conE7LRmtD1wXAis4OC+SEj0xAOHIgcWQ2GsT+rhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CbTZhORTDbVaKUHhMxjyiF0F7pOtBkAeZoHD6r8xkQE=;
	b=zFnqa2LDhhbLwlE01CQvopZQ8VZBKcu+Yk6KPiLoQeFfdL7zY9Bh66dHxaEnHX9q4vD4
	 1Z4cGf4+Rx5VDpU71yhdjP7ZgfSBgrf7cqvE8IbL2r1cqi0QDYATFsWqA6eKdYNhMknXa
	 rvA0gDN2Zo0c1nXb9swvuH6BXqJlVonTAMkl1jdcXiDeuS8fltNal2m52D+MmM6GnSmPb
	 3eMAU9+XdjgbuAe0S7meRSz+xmpLYd9Yotnn1YK2orvmGONbAULhKYm1QNUoZ919ouFvf
	 e95YJS9w00VYaSUv6utA+dy2RlSZPD2eEVAinR5PhoAO5hIC3yc9mcbycUIBMh2lPaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EoKF4HnH;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88180606A327
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 21:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88180606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EoKF4HnH
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so11913711fa.3
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 13:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853548; x=1797458348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CbTZhORTDbVaKUHhMxjyiF0F7pOtBkAeZoHD6r8xkQE=;
        b=EoKF4HnHm44uVqUE8Ov6MocBksjaY3MS9TAn3K1YBmu3vpvNLUP18ab+ru8j2lAiG2
         gFdP6aLUyz0J05LSfkfH/u2cq62wR0fkTrvGbzzMlVX0BH52WegGXTNx07pJN2k/77eO
         jjOlchF0Pwv+TcxLFCXM0hZeZtqzHHCQgGxekNbGPT3iV6qVMyUS5l82ve55mmkVQd/O
         0UnHrRVGpPRZJW0Ck98G/gqdZ4nrePUo6CzVTIen+j/Y/g8hoyZ7e5SLIvyrdd1iXCi/
         C5NL3ExtcIQjt8MsSOVUN1PjERxW9zltdklLuxcXmNY/o+ezZ28eR2C/tPlCmb6OxEci
         XMsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853548; x=1797458348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CbTZhORTDbVaKUHhMxjyiF0F7pOtBkAeZoHD6r8xkQE=;
        b=1/Ki2BQOEsEueC83THNV6NxYv+cKmT7XQ24c++/UJSOD7WuV84s6iDkBM5MHPbXGEx
         wuHJPBzHERlM6pxX4iSYU/XAB6sXidLzwB3fLfM+XwDqnsMq18YDwngjrHEuDhI/7PP8
         Ohzbx/kwgWa2s4swQV96tmvGq8cDJj5U+6i/bgTMM7qmE+O5tRxW8ob2g3D/C+e0XLpj
         lqONGOB467J3Ibgy9NoUbJjzhlaJZdPzb4C8qb54gU6m14DxMOdU/7fpr1zRPrNiPjx8
         uzRnLXp76K4LaOHk890WuKFEgBVnRrAIcPd3lMBf9n1K8Akx3KmTK7cZtIA/zzmpRjEW
         0BDg==
X-Forwarded-Encrypted: i=1; AL+hErEVPTgdlUfP4uC9//1qGu/jZvJoiwoc+f2RkZUoX6H/jvLBkWPlgX8san76B3iRm3kjP2UhcKpZlOP5BA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1L9W9AI4Of5lPv61MR0ZbZC/GXTCqgqqMO7K/eZniyJEkaEXU
	Nyd4WrzywrhQ1WXpaKL3TFCg8ocRtxZLIw9wEIBqJJqOqoyuf0gDiMkJ
X-Gm-Gg: AZFdTZdHQu0Itqx/qTP2Yhu3PMU6TxozTioxIKmKU3mWw/YMMoJnHuWVWo5HfOQ7WMO
	LB1u1YHaK87NFBYvi4pIq4AssSf8fE4eGCbcvNGojAyBXABmtBzXj6MLiTaWADnJ/bAmuoKyQC6
	6yvqHFK8gLFe2rlvChur1GStkmu8a4V1vbAW8nsbzv2S9gFvEGq/IN9iZuO42wAn3xNE9QCwFeF
	3aTLp0wz22dykUsSNv5pmwBSBwaRiQstqjRBdjzsLAxO/MpNkoTupBUbzO6REL/U4q2Nn2/R8OT
	eWf2POEhQSL2Fmgbh43IyEr0xjElSoKZ+6zdB3XIrifJKfqD6KQR5Qh6s4zbCXtzohyVSiUysuj
	xmQr0Ss3cCgSenA8kp/B+fZLPUkgUCKWXuCiOLwXNTafzreZZuj18mvqoTOd/2lyU6UwsYUTFbi
	5UKnEKcQderO9UaYAhhQaJtC9yUvqun+CYYlnAKhQE8/rdYf3nPvznuNcDSktMhrRqAyQAa3ck0
	d7j21UMe8UO3CqhM+btgpDyZXrI7qR22xwV1M0ao8HRj7+LS66Fibcs5WvM4JEK3CR8Uqs1dV/b
	Ips+P7h+b22qJMmOU2sd6DAKCiuKknZIVFgoFZ//a0fxFjzneRfznjYy2brPa0f/BQp0BcDysgZ
	rXwS8zesyxkd60Dnhq5YfZLrBmjHFo1eN0jTWAXm39zXagSU+v6FveG5DiDKfqE58UXFDW3HFfH
	5e99ZbpDea2VwZOUb7BpH95fCua1V48zjw
X-Received: by 2002:a05:651c:1b08:b0:3ac:dc93:c82f with SMTP id 38308e7fff4ca-3b0446cd6f5mr10006131fa.11.1796853547428;
        Wed, 09 Dec 2026 13:59:07 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04589a6f7sm6787721fa.38.2026.12.09.13.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:59:07 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
	Gray David <3059305632@qq.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in dma_buf release
Date: Wed,  9 Dec 2026 23:58:55 +0200
Message-ID: <20261209215855.4142856-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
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

On Tue, Oct 27, 2026 at 02:42:13PM +0100, Loic Poulain wrote:
> However, any dma_buf exported via fastrpc_dmabuf_alloc() stores a raw
> buf->fl pointer without holding a reference on fl. If the dma_buf
> outlives the device fd (e.g. passed to another process, or simply
> released later via delayed_fput), the dma_buf .release callback fires
> after fl is already freed.

I hit this on an SDM712 phone (Xiaomi Mi 9 SE), on 7.3.7 with Srini's
"misc: fastrpc: fixes for v7.4" and Shawn's "misc: fastrpc: Keep
compute-cb devices across channel removal" backported. Stopping the
ADSP while a FastCV client waits in an invoke with exported dma-bufs:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  Internal error: Oops: 0000000096000004 [#1]  SMP
  CPU: 2 UID: 0 PID: 6785 Comm: kworker/2:7 Tainted: G           O        7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
  Hardware name: Xiaomi Mi 9 SE (DT)
  Workqueue: events delayed_fput
  pc : fastrpc_release+0x30/0x6c [fastrpc]
  lr : dma_buf_release+0x40/0x9c
  Call trace:
   fastrpc_release+0x30/0x6c [fastrpc] (P)
   dma_buf_release+0x40/0x9c
   dentry_kill+0x118/0x278
   finish_dput+0x14/0xa8
   dput+0x38/0x3c
   __fput+0x18c/0x2dc
   delayed_fput+0x44/0x58
   process_scheduled_works+0x1a0/0x308
   worker_thread+0x29c/0x3c8
   kthread+0x10c/0x12c
   ret_from_fork+0x10/0x20

The faulting load is buf->fl->cctx->soc_data in the inlined
fastrpc_buf_free(): by then both the fastrpc_user and the removed
channel are gone. In this test the stock 7.3.7 driver leaks the
in-flight context and the user with it, which hides the bug; it shows
up once the v7.4 fixes free them.

Your patch fixes the oops, but the reference cycle that sashiko-bot
pointed out is real. hexagonrpcd loads the PD shell into a buffer from
FASTRPC_IOCTL_ALLOC_DMA_BUFF and passes it as init.filefd, so
fastrpc_init_create_process() keeps that dma-buf on fl->maps until the
user is freed, and with the patch the dma-buf keeps the user. Every
user PD leaks again, about 30 MB each here (MemAvailable -36, -68, -98
and -128 MB after four CDSP runs; flat without your patch). Gray
David's "misc: fastrpc: hold fastrpc_user reference for exported
dma_buf" takes the same reference, so it should leak the same way.

The direction sashiko-bot suggested works here. buf->fl is only used to
reach the channel (fastrpc_buf_free(), fastrpc_dma_buf_attach() and
fastrpc_mmap()), and with a fastrpc_buf that holds a channel reference
from allocation to free instead, two ADSP restarts with invokes in
flight pass without an oops and the leak test stays flat (0, +3, +1
and +2 MB).

Could you do a v2 along those lines? I'll test it.

Thanks,
Andrey
