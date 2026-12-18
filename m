Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600652;
	b=UTo9yF23oy+mFeB72KdznhoBNqDB2nTXFNe4KLyIZN6+CBhMbIM98jdUAMeSr9B0cUze
	 G7/x45hYuL4VzWMSzmDnOu7+Spc3fPGSRQty8rxk62ibRdCPuY2Nwx5ECPZF9Ok2TZuqF
	 BeIDDBneq5adjxS2hx9ylqW4aWp99u5EilAwRrIMKb5F4PiU4Q2f8mm0K4qMxII240s7C
	 NRj9OzO3NxKQbyAg48UIGjgzjcHXFsJnXZ6eilGCetUaz55VURCfwPyJziDKdtYAuqN0Z
	 ZmowLXb1jVJsPwfjUJ7It4KLJRBE3FhUCY6X9dt2pM4fNO/ioPaPEimcQbBpIlYkaKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XtUkv11pZl96OSyCti3BkgdgJaQtA9hfJ3iqfaUbtVk=;
	b=JFj+Q1FcXwNp3jsnFizJiDHAKNUu590159erE5PBu83OSMMQczAzvow8JkIFuKVNKr0h
	 DsG8t84QW1OQpkkkQ4DAbuSW6ulaG+UW/ZjD8qz2wAzdSHcbOT4mcvau8NMJbC6LYlxCV
	 dXfPtC3TtVb/qguKciSsS6Lmq172Kw2nj9hMVx/Xt+l+N2kLI/nNCDfJZ+KPnTT3LxSl5
	 1iEH8q7fvQhEICo6MP2ByqdNhRS04dhKi/LTviek6Pjc73i7+IZm55kDcL8Hiuz1DU4bI
	 cP/QFKAC6maeKloRtKGOylm7ZjxSQWkOTxcOccKyJDMwCnmVRVF/TI6BHEXO/yVRQTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4Dg3dX9;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9958606A337
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 13:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9958606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4Dg3dX9
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1369964f8f.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 05:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600650; x=1798205450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtUkv11pZl96OSyCti3BkgdgJaQtA9hfJ3iqfaUbtVk=;
        b=M4Dg3dX95PUFZkFKYclsJ870YOPlkeb5pslTIbxh9Fuqm2qtoLV3P/mYwfcQxbVjzM
         +WwiMx5xL1lG1yMb0SoHxQ3tWf+hMSclL4JrTZCUaCj1sLIQzt3j2db6F7rVbIaNSDwG
         xlFAIOhwc/VKmJhcFco13TaRqs3I+eIbLFUpAMw5Wsyow+OaZE1t/5azfsfA7mOysru3
         vwSoOQw69DqdlI5PApQxC8kv0L54p7o0/F+DO9HFvCRsOKlXqcV2kgqJHIAZes09omUN
         AqONlarKNM7/rkzvg6rx5iu2UmD2X1DR8WH63ovutRt9qdbnRmrp1Rku8ApxIne6/ayy
         FFkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600650; x=1798205450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtUkv11pZl96OSyCti3BkgdgJaQtA9hfJ3iqfaUbtVk=;
        b=Kq89RS9DKjXqBv4Alvf/c4dpgOkb2eM4eZJyemK3tMR2gjrFdTJ6DU2M87NLQaiDst
         DacktYYQSHJT4+/zv96cpexsagLNv5j7Q8M7mS0A00V9ZP+7rpE/9vLXPQKTeYAsVIk0
         aNBhzomqpKRzH1OxKK9fHuIKyR8BCbmicrD7zaeDBVUShWV+5i721QK9ZzWwY8fkRR9b
         iwuFqczBY7MyNiFRXQJMfLSXXL0eTYACqCW/aDyAHS8U4C0HNO6MdQ2P/2JObRH/Qxvy
         jjSCnp7ioTmKUtDl4XBkMWm63OGUSFXoaFmvwkofZWkVeLilByc1yYVDSzTPOOMhtY7F
         mD8A==
X-Gm-Message-State: AB4q+uGm1Up39/FVpJKO3ENK5f0y88h2ZLqQoY0yX1j+UajLUJsRwpGZ
	sfibDHHVSJ8rlpXPDajsbgmIIqnWCHt03aHdZPf5yPXdQy8ljg7FBAYZ
X-Gm-Gg: AZFdTZeCl+WtPjjNhQHwoLqD+Fn6KFn5l0QUsItgNkuJxnCzYJQ6dlra95Ho/rErwMC
	g0wnfHgxefhMk0xQeoXaFSV/+GJ3VrmRXBbELSO9M0BIuc3DtAYwE3ZwZP1FYt5OcPlNzda4Y/i
	aLJsXtEbsWj10eVyolnzK6CkNWzHCG0O6yQ3G0oXBN3sEP9l32FMr/C36jf3eOwYC0V7HJr9bAZ
	gespiF8NzyubgELUmu8NvjyrI1ZPqvmZ0lsiXhCiyReADtmHayvkrwnsP0h/wmvKE656QhYHhPd
	xcz0VbfeBk7mihAOR0BOvPDdXx5h7RpMAPbhJ9FMhB1w0PpyGKlXCFSRIdcK4oYTDUihpRPZjB8
	0o3c0NB1yQfDOHe60ICxhqZUOTm8H5vYHYK1JmlVNnjfdMZd0tOKFCglqvPJ4c4MgyALdIojc8I
	wZOJqDc0Wt6hyCjklMvtBp04L+1T8FsyrE6qNEwRBL8EmmRCERZJZEyJoiDuqBlEmLZri9xafeN
	0htJBZhHNabdU0Fxu6+mPVf/BgF7lCDwqSWSjSZWRPC+4EDl2eNP3KlNvRqcIHyTCt9i8J3mdZT
	gQEDaZ8SaQHWgTX/NcURsmdZ1xhf0igvvVvHHukWUVZIFw==
X-Received: by 2002:a05:600c:a04:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bd9e0ced26mr99873855e9.24.1797600649919;
        Fri, 18 Dec 2026 05:30:49 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm321708455e9.8.2026.12.18.05.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:30:49 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Abylay Ospan <aospan@amazon.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 2/2] media: netup_unidvb: don't point dvb.name at an out-of-scope stack buffer
Date: Fri, 18 Dec 2026 14:30:24 +0100
Message-ID: <20261218133024.1839475-3-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261218133024.1839475-1-andrey.misyrov@gmail.com>
References: <20261218133024.1839475-1-andrey.misyrov@gmail.com>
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

netup_unidvb_dvb_init() sets fes[i]->dvb.name to a function-local
u8 fe_name[32]. The pointer is stored in the vb2 queue and read later,
when streaming starts, by vb2_thread_start() ->
kthread_run("vb2-%s", q->name). By then netup_unidvb_dvb_init() has
returned and fe_name is out of scope, so the kthread name is built from a
reused stack slot (observed as "vb2-" with the name lost; in general
arbitrary bytes).

The names depend only on the frontend index, so use string literals, as
the driver did before the stack buffer was introduced.

Fixes: e4c645f48a82 ("[media] New hw revision 1.4 of NetUP Universal DVB card added")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>

diff --git a/drivers/media/pci/netup_unidvb/netup_unidvb_core.c b/drivers/media/pci/netup_unidvb/netup_unidvb_core.c
index 882f5f2..868b9a7 100644
--- a/drivers/media/pci/netup_unidvb/netup_unidvb_core.c
+++ b/drivers/media/pci/netup_unidvb/netup_unidvb_core.c
@@ -386,7 +386,6 @@ static int netup_unidvb_dvb_init(struct netup_unidvb_dev *ndev,
 	int fe_count = 2;
 	int i = 0;
 	struct vb2_dvb_frontend *fes[2];
-	u8 fe_name[32];
 
 	if (ndev->rev == NETUP_HW_REV_1_3)
 		demod_config.xtal = SONY_XTAL_20500;
@@ -423,8 +422,7 @@ static int netup_unidvb_dvb_init(struct netup_unidvb_dev *ndev,
 
 	for (i = 0; i < fe_count; i++) {
 		netup_unidvb_queue_init(&ndev->dma[num], &fes[i]->dvb.dvbq);
-		snprintf(fe_name, sizeof(fe_name), "netup_fe%d", i);
-		fes[i]->dvb.name = fe_name;
+		fes[i]->dvb.name = i ? "netup_fe1" : "netup_fe0";
 	}
 
 	fes[0]->dvb.frontend = dvb_attach(cxd2841er_attach_s,
-- 
2.43.7

