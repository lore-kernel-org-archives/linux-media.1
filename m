Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163957;
	b=GGR4HaHs6yb+DRgzemXdErqMr+CpZzg55Fsn/KrS+AbSL57IRIpOw/jOALX4G5cyopUX
	 /P4w6X6IQl3efqTFm/G80cjA7aRrQi36Zm20DRXVhCmWVU6TmVabe48XvmrmYIj5HhedA
	 JpEKmmXHOS+5bxbyc8wm+CwmtWxkVJfPbxyCTMMlNcJ315xUHuZrnv+cSDTbiRnpsHQkX
	 7vuq/4HiEYddPNV/NewJkEajiT2UMUpuwnRvUVUbdbWe4nlYDn4wbAi8Z4D8Z/gQV1zOS
	 aFNhx2GcNA42d/+EAFPu5lQpmxBPUlIPkcXz45CyK3NMOLyLUEplxM36kkrdh9k3qOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wMMRc69l5dnY3hbM0yq5qLBkHdRsYCuTrchXJ2YFV6Y=;
	b=KybaAZ9CK66pyB7sUeQNfe9qAhvKVEyan7bnCc+6MlxW4SbyK5sJmlSeo2j7BaaZaE97
	 vX+5d7arumH/VjQ0waor9BwKSYSuNQBTYV5f3sOja0JIimlnlKQbSEe5r1ArJkw89ebAG
	 H7vvN2PZBy7C5pa2OVgYCJT2hOD0d3Q0D6VlRn4iMvvuFptSuhs65RkqqEd65JjR+g02W
	 JAyyZHsxSN/EgLxm+2gV+GrWS2PkJr9l69oI45e07h9xJLFzkgyVB5wJfmfuPO9oYs4sX
	 lHa2XegNb5RZdY75/VlJzV3GcqoRxJpiLPXq+e4NKbOC8IZs06li3lvWsFCgZr/4yzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVVmRn0l;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B978606A31F
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 01:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B978606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVVmRn0l
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d01d7e090so2503679eec.1
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 17:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798163956; x=1798768756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wMMRc69l5dnY3hbM0yq5qLBkHdRsYCuTrchXJ2YFV6Y=;
        b=CVVmRn0lq2zH3GNaKWYRydyi6kmeWVh63oDEIQJaiGTB10UvU5j/ktXdwVxBRHM4IX
         iS8Yubr2xiGa+IR03MExM+7UHOA4W0Y8H88Ka44/wpOT0e1c6TPrMY3fXN321Js3obNU
         5/2flVMJh5ZQbUCAuuq5WKsJZ3vjY+heIexJS/dzivz1OZhnKFPC6O2JJZYoCorGrdgO
         9VyQcnZeuHz0Llw8K27ggL3sjRSnxItWRbJC+dCaPHAkhhhSI+x208/bxqR7BIBmXRqp
         Bx3EFGekSnsSmze/im+/eoCaCP5QigMw2y46X/v6Ct/2vX941o8ptgVyMBaChEPP22BA
         qTBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798163956; x=1798768756;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wMMRc69l5dnY3hbM0yq5qLBkHdRsYCuTrchXJ2YFV6Y=;
        b=Wmz9m6m0nrl6pxmBxOXhkFeUB84Oa+hQj9Eilhizva1frPZQIU5nWMiGpsnpv8Y7E3
         smgMg9edFojJVty8cOF12gC0Ylbbrp19TY0sR6Y1FvM2yKT/nAwG3ndpskrs70RN79x0
         V44s8Ra+tgv8ZXdw3rl+o8p4xuM4ip3wgRS4UFL/kpHEVJUfvv1sramDQg0w9FIKI+rS
         SvjhsPpy6X74jX9pv1wz7aDyH+6qUDeG8c3EXukg6nsbf0c49OlmwVCVxLV9efLtfaUt
         dTUbC2HP7SJJI5GHAcFc5wwCy3dMTC+OPyC1/4sQag/ZodfX+FRAXFgICFVbP92jxknU
         nkzg==
X-Forwarded-Encrypted: i=1; AL+hErH2/5AxzeFFJ11/UqNAPl/K2jb1ygoL4k+1vDTRQ4TgVGQSVGkeyUPEKqbuBf4+rGkMUKAiyFvJs+jJ+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBJ4n3XcBHqkXPzjyU6RdeMr9GZX5gAsk0RfX9as6Gv5P1cBsL
	yYa434WSQzHcGoeIozzQ3n7L5PZWLHExY8fW1DE4lU9M+nhMSKGKyOIPzqM0mv/zDNez9A==
X-Gm-Gg: AZFdTZedZm5GpQN3VsEc6suIwmuQ3AMvTjZHJiWvn56ERFjgEUezx/a6VQT8HwbX4bs
	KdTF6WF95/5pbwcavpf2Y7zesMES7rf5jsd+p9mqkHrYemIS+bxJpImI7FxKe9VjgNvMX2SvDlB
	MHJrAkLY+AckPQ9GT63cI1+cHQxVax3lPWm6/pEx10QQ8agKaNCVOxNTYZfKNuNlnHN8QfJk8t5
	Ji6rEH9+op8m1uhb8OYltiq2mRw39HIeMFWSs9JcKq2Ba/FhY2hPW+QW5SjigqtN1uHu4L3XNjx
	2sOEEL75BqVIt/VD3WiWXiJQ9Acbr8BH71L/tsDaDCrj2xq9NpgTLsp1EeJRvdQtan1pUAvrqMk
	f8AFxf9P8ZL2epMnEp+8kWDhvIF1tNcMZ7EJHhpfeWbzbXcn5QxwpKX8PWkZHN4I/WYQPfTA1CC
	woPLhnIn23Wg3DhBZ7xrzQNmI4o2P92bImcpm+1BqosKBhf70ymJlXVqr8sBd9x4FAnWrEYjiTQ
	t5h+3/o5sNiF9xHdcTGtJeAE8ofcSZvWF9MrlkQi/4bc3zVjVGQ+uBIhuKZ5Xb6JRYuXF/oFRRZ
	L8LoYky2KA2EBPHydisjY8tOs3rQBzHdx945ws9KRG4d9Og3Eq+yKRd2xCAmjdvTR9xrH2SF0vC
	OyS10vnAv12o4o3sVDnHJpR8=
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38b27a7cd2dmr16116947eec.12.1798163956183;
        Thu, 24 Dec 2026 17:59:16 -0800 (PST)
Received: from [169.254.88.66] (172-235-44-97.ip.linodeusercontent.com. [172.235.44.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm52451972eec.4.2026.12.24.17.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:59:15 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Darron Broad <darron@kewl.org>, Steven Toth <stoth@linuxtv.org>, syzbot+de61d8634de82280b12d@syzkaller.appspotmail.com, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] media: ttusb-dec: zero-initialize ttusbdecfe_state on attach
Date: Fri, 25 Dec 2026 09:58:56 +0800
Message-ID: <179816393666.19768.17689438960042696057@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both TTUSB DEC attach functions set only ops and demodulator_priv
in the embedded dvb_frontend.  dvb_register_frontend() reads fe->id
when logging the frontend number, before anyone has set it.  With
SLUB poisoning enabled, both frontends register as frontend
1802201963 (0x6b6b6b6b) instead of frontend 0.

Allocate the state with kzalloc_obj() so the remaining frontend
fields start out zeroed.  Drop the now redundant initializations of
voltage and hi_band in the DVB-S path.

Fixes: 363c35fc4489 ("V4L/DVB (9222): S2API: Add Multiple-frontend on a single adapter support.")
Reported-by: syzbot+de61d8634de82280b12d@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2cd2cc.eb87b31e.378437.001b.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: OpenAI Codex (GPT-6) checked the reported issue,
applied the requested zero-initialization change, drafted the
changelog and prepared the QEMU attach/registration tests.

Tested on x86-64 with slub_debug=P. A test module
called both attach functions and registered each frontend with
the DVB core. No physical receiver or KMSAN run was involved.

 drivers/media/usb/ttusb-dec/ttusbdecfe.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/media/usb/ttusb-dec/ttusbdecfe.c b/drivers/media/usb/ttusb-dec/ttusbdecfe.c
index 215221370..8a46caf9a 100644
--- a/drivers/media/usb/ttusb-dec/ttusbdecfe.c
+++ b/drivers/media/usb/ttusb-dec/ttusbdecfe.c
@@ -198,7 +198,7 @@ struct dvb_frontend* ttusbdecfe_dvbt_attach(const struct ttusbdecfe_config* conf
 	struct ttusbdecfe_state* state = NULL;
 
 	/* allocate memory for the internal state */
-	state = kmalloc_obj(struct ttusbdecfe_state);
+	state = kzalloc_obj(struct ttusbdecfe_state);
 	if (state == NULL)
 		return NULL;
 
@@ -218,14 +218,12 @@ struct dvb_frontend* ttusbdecfe_dvbs_attach(const struct ttusbdecfe_config* conf
 	struct ttusbdecfe_state* state = NULL;
 
 	/* allocate memory for the internal state */
-	state = kmalloc_obj(struct ttusbdecfe_state);
+	state = kzalloc_obj(struct ttusbdecfe_state);
 	if (state == NULL)
 		return NULL;
 
 	/* setup the state */
 	state->config = config;
-	state->voltage = 0;
-	state->hi_band = 0;
 
 	/* create dvb_frontend */
 	memcpy(&state->frontend.ops, &ttusbdecfe_dvbs_ops, sizeof(struct dvb_frontend_ops));

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
