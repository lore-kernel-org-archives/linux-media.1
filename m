Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578612;
	b=uLH2Xl7V59bXFORE8GU/V9fTl+NdWBDnV26WlzLoJ+pNtJyNfNn+yTnny0sippne8TjW
	 oMeaXdaJDNQq2AhWSE0qDwzHSbkLaMA/ff87SkC7pkC2Q7Q0wJ2HFHJlsGhm7/K9VwCYn
	 79FjRSJkaqC5AUQ22yuXzUlzWQdZNDhllZ9jdrvMaPcT0B3CNkfbAlqJvdDU1dfg2L/VV
	 cAlHouY9myZ0/Ln+OzaLcTZrEdzX+vkhxmQsDdFMQVSk/B7aOzyfzGhyrdK5oMmqRKzW7
	 Mx5hoviALiTSxghzbNWPSVgad5Lnni+NSXQP6evEgICy5U4j7i9x8wj06toxZMSFVFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=j7klKhy8RbVtQ2BH+odWG22mAyk5ra15PNSLNktcazs=;
	b=S7COr50ohwMOsRG2yHzfDYZZrsARvbz4DNq18QMWfzGwov4AFxVSSgpqaa8mPfCnzBkw
	 fb8ffo4OcbCvpOaN9eCb6gJIYELtl6tMf1ajcUib98W4F/FDInS5C+afiRAsPcp8S6YRL
	 lIOo3QJKrjpw0qK/50odg7UtsFbUnKxapOVnCfuWGdmM4B3p3KlYvinO7nWh7vghEaC6S
	 BxKmXUxg3rsq15AfotN7Z3ZNoNRqxf/306SSmTy8B5YnB4ZeZOxZOs1+p54K529FKZ8sI
	 Uukh5Wy1ySSkhiOgzhcDBsR6hZMYw8aYh1YQOog/JQzq4ibu3w1aipOMddTdkmjhAPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDRAMIXl;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92789606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 07:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92789606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDRAMIXl
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso674141a12.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 23:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578612; x=1798183412; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7klKhy8RbVtQ2BH+odWG22mAyk5ra15PNSLNktcazs=;
        b=jDRAMIXlD/awyV0vhRImJZzl9vEFicmFY34cGtwS7nhSQbyibFrMqble+tvWb+fyLL
         DcNF32bCp/G4pwJOKrY5Ny5IOMJYoeiux7HYcqO5mF/jKDPaZXtXVv5sn2fl9XhIl+NK
         pVK3/6ILGRxxUbbBrI3DofdfnqxICWbS5bwt98KSel796Gjrgz0aMnei5Ui5ifvX7kTT
         pR3x3l97CwywMiWGIFLYASr4jAPNCwtBeEV+VHiN8AxojtYIq6+/UJrNqFbAJPCOHgdO
         mk934FDY1JVUKHw21+6s13y/IWe3gwf0uWHXFltvKpBuxh9CNZgUsp+yqiF4RHuHGWMC
         E/FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578612; x=1798183412;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j7klKhy8RbVtQ2BH+odWG22mAyk5ra15PNSLNktcazs=;
        b=aR2A0svHtUQjNZv4wLDxwc59DHqh6MZMOyn4mkoneiKWBsufe1LEqBzYK1DuTVylmq
         fpC+vtO9h+BSZa6unjztjCimzFulVr4H1JCpQJqCwbjT6JdxQAl6zK2VPuUAHSQBAHl5
         bBrVdKRiUE/MYYmHLIU88MrqMhZjNfjXlgbyx4S6MVP5T2JuZnMkmb9JRvza3KHL8p95
         2mGnMdVS5jifk50SuKCcRTTMmCMenBH685mAS4JPqKHJK8isWKHDrN41jtFFQf56LfQJ
         bPYexxIysho3qfEsCoWJyy2Gkz1gzlINTwWovcwnsuBrtKI3xhPrdxJtfIUigIVQYtN7
         l8Ig==
X-Forwarded-Encrypted: i=1; AL+hErHnN3FJOFHn/FcpUhO1+ArlHssxdouWsicZHRmUbmVnpW6gdUi9t8o0yDCAn8xozbZz4p4AVKDc+6dQVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9ko2odiaKLqbbJVuZJIh2xW4Q3mTo4LR5H/shuTWi/7aSGgfW
	RTZUBSTzE0Ylu42C7/BBfx5nRpXlECnCBDzoo2xZ5lCNu1yUTmnM+fIk
X-Gm-Gg: AZFdTZdRacTn66il66ZIj3VsCmhbEIl1TrKA9fNZOlxc74gALlSfYZuiFt29uzWQyDU
	SnR8+AyY7bMr71zrXGyIjIqLcuB7Ic2J7jCX1zLKstZB4gnsvfIWBmbsgZ3PoEyR2bRrH6UYZup
	JC2fMFolk6mTrEzLqObXTqzpKutgrhbZ8Y+9eDn6qAxlIUI6nF18U5mT4R0OS0k7uXrc4GnqWPB
	29rPYg2H4MDZ4ic5OwoR/7Dya77Zo2a7ZUCVK5sZxJ68yxZYw0vnbIxHi0E9sCKGvDCpLjChtcf
	C/3H5Hp8KSzF6UyYnPCAxfTUi64djRsjq2UztHWAm7ATkHZ8REHRxeJRv/vjxj3zteHwEnk3r4+
	6rWBrskljP6JJZnEfwfvvZXW3WhOQcgPrZWV49vlsTDk5saafAlPbkSrERmJyDnnKbdYz5b+BQL
	QF/eUDI0ubLLiPpBJ0/6+5RO+eW3xq1H/deZtyK6YK27/qJo7jrN+oHt6G9on1KlusGnCIapGdQ
	XqzXdjxGd6Tnbp+2nf3kWMGjzkvrjnalF0RGkeRPE+9305SdMUaPZlIpDgopzdD/Y0ZYrGPF3CH
	ZMsjmcFw+Ir1DsOZaJPiZJZ8ViZQeRrazy2JRx8eCONRl7Roth6xvnILxdGSkmN/fWCuSRy4N+l
	1ruSnJIvBmm7lxnrZ4h75STD/Dv5lEbSzo56VtPTSFaoyTytPx9VPi3my4SbOmliUxUA=
X-Received: by 2002:a05:6a21:8a92:b0:3fb:2086:9060 with SMTP id adf61e73a8af0-429e85a8b97mr5051646637.12.1797578611750;
        Thu, 17 Dec 2026 23:23:31 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm7945754a12.7.2026.12.17.23.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:23:31 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>
Cc: Tiffany Lin <tiffany.lin@mediatek.com>,
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
 Yunfei Dong <yunfei.dong@mediatek.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] media: mediatek: vcodec: avoid dereferencing
 unvalidated vpu pointers in IPI handlers
In-Reply-To: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
References: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
Date: Fri, 18 Dec 2026 15:23:26 +0800
Message-ID: <179757860666.3168229.969475411157155499@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Juntao,

I was looking at the same IPI handlers and saw your series on the list.
Your two patches cleanly fix the immediate unvalidated-pointer
dereference and the missing common header length check, so I am holding
off on sending a duplicate series.

While reading vdec_vpu_if.c and venc_vpu_if.c on top of your v1 patches
and testing them in QEMU (KASAN + lockdep, using a virtual firmware shim
injecting late IPIs via irq_work; no physical MediaTek hardware), two
related lifetime gaps still remain in the driver:

1. Stale ctx->vpu_inst on init failure and deinit:
   Both vpu_dec_init() and vpu_enc_init() set vpu->ctx->vpu_inst = vpu
   early, before mtk_vcodec_fw_ipi_register(), vcodec/vpu send, and
   vpu->vsi validation, and never clear ctx->vpu_inst on error paths or
   in vpu_dec_deinit() / vpu_enc_deinit(), while codec callers kfree()
   the containing instance.  Because ctx can remain on dev->ctx_list
   (while the V4L2 fd stays open after an init failure, or during
   fops_vcodec_release() before list_del_init(&ctx->list)), a stale
   pointer still matches ctx->vpu_inst == vpu in
   vpu_{dec,enc}_check_ap_inst().  Under our QEMU harness with an
   injected late IPI after failed init, KASAN still reports a
   slab-use-after-free in both vpu_dec_ipi_handler() and
   vpu_enc_ipi_handler() with v1 applied.  This demonstrates a gap under
   the injected late-IPI model; I have not established whether physical
   MediaTek firmware can deliver that sequence after failed
   initialization.

2. Validation-to-use TOCTOU after dev_ctx_lock is released:
   vpu_{dec,enc}_check_ap_inst() drops dev->dev_ctx_lock before
   returning, so a concurrent vpu_{dec,enc}_deinit() + kfree(inst) can
   free vpu while vpu_{dec,enc}_ipi_handler() is still accessing it.

Because mtk_vcodec_fw_ipi_register() and mtk_vcodec_fw_ipi_send() can
sleep/wait for firmware responses, a spinlock cannot simply be held
across initialization or deinit sends.  Closing both windows cleanly
means coordinating four pieces together:
- publishing the instance before sending INIT;
- synchronizing lookup/validation with full IPI handler use (both VPU
  and SCP map_dm_addr() implementations only do non-sleeping pointer
  arithmetic, and the handler runs in IRQ context on MT8173);
- revoking/clearing the published reference on every init error path and
  during deinit; and
- ensuring any in-flight IPI handler has finished before the instance is
  freed.

I also noticed your recent MDP patch replacing the raw ap_inst pointer
with an XArray handle and holding the XArray IRQ lock across callback
lookup and access [1].  Either a similar handle/IRQ-lock scheme or
short dev_ctx_lock-synchronized publish/revoke paired with holding the
lock across handler lookup and use would satisfy these constraints.

Two small side notes while looking at the error paths:
- Using dev_err_ratelimited() (or pr_err_ratelimited()) for invalid
  length / invalid instance logs avoids console flooding in IRQ context
  if firmware misbehaves.
- handle_init_ack_msg(), handle_get_param_msg_ack(),
  handle_enc_init_msg(), and handle_enc_encode_msg() cast data to
  larger message structs than sizeof(*msg), so checking per-msg_id
  lengths may also be worth considering if you spin a v2.

Would you like to fold the instance lifetime synchronization into a v2
of your series, or would you prefer a follow-up patch once your v1 is
picked up?

[1] https://lore.kernel.org/r/20261215155953.95829-1-hujt25@mail2.sysu.edu.cn

(Note: analysis and QEMU harness assisted by AI; all code and results
reviewed by the author.)

Regards,
Yaohan Li
