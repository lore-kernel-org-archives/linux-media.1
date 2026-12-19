Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702811;
	b=ey1ZWBlzCoyM6z1Wn0mQgSoaWS/QtQj/CoqmmSE0zDAeyyBpNMwwzPqJ/rBD3kwU2jXA
	 crnEfv12ifFJMlfw9/2p9Xxu9/bBDorG1m53WqmK8vpbQ181825xWlmbYGXMODY/gyuhV
	 Q6s7hcUDFrNcC6rOj04YiuTgDSyESQGoOOS6Ocs02eFvX9nshiOiBKqleivRN+9p6mz63
	 S9JXdoba3PnT2GX2LkjIUBFfzuA78UoPIM10llL5BLv4HhFT8Fr96pZ8h73FLTXZA0yJb
	 CV2YAHchkISJHQPgcZ794q6gR254bjZVXpXTq18bP4I4rKPTRCZNe1eBb0/tPbUKjDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Fv0RI2vw2qpTGnuy+RLDO39AsV063RXcyyItMLH7JYU=;
	b=k5XIskWh61nK9ElpPLyvJzLlNdSJQWd6/VKA/Au3UPf6CD45RIcHs9aIW0v5pqgm0kWt
	 /BIdf7u0Q2mkT1N0ct1PH9W4lkAht1KMXbk/Unazm+LEEuyRSHxYyF9mV2DQNjPZfotGb
	 zv9nSZOcw9rmBVlhYSN4z/HVi67m6JX9TZQV++iLRwTZIJvmbB0tKh+HvuIS1rV2oBidO
	 Tvtf1q41PpibzFb1urYZUkGHM0vT6JxZhb6uTMEh0/ym30BhcGm6lterfqu/m2XY9pxOE
	 7hL+0CNvo/SXUb/jJETahGopZGYbnoa0Tjoxge/0rdBY5L2KjIv96fJZ5zbg20GrJng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMuUNQom;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594B1606A332
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 17:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594B1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMuUNQom
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b931543721so1818765a91.3
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 09:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702811; x=1798307611; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fv0RI2vw2qpTGnuy+RLDO39AsV063RXcyyItMLH7JYU=;
        b=yMuUNQomY5YgVgyWa6Ho106Xc/FwJQiCb+qhokMOTRfhNMYpVVMlcHkkdJmlQ59q/D
         YfI58lB35jEl2gUcMttuRD9xqpCq8slXbXPT5WGXbNfezzTemKTUf+F9SMIhlkPbwu00
         iiPOI319vP/USFFaeHesA2IBBHs/V/fdoSLm9JK4XSb8iBhSHFb6CrUkxF3EeJmc2pyO
         bmTFMnTXxQv/364aG9nA52Cu9CteqYTZDzBIfYNtk44GhAg4xKE51KquaFyLRehUwKtw
         sIxQhm3jhaGVWLgadtrZLNU2EBUdHcQlrQ2+4ht14auUYgs8SGkShUThJ6gkj5OM003A
         bphw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702811; x=1798307611;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fv0RI2vw2qpTGnuy+RLDO39AsV063RXcyyItMLH7JYU=;
        b=VKbtlynPNx3pCyEa+pAikPzMHTh/Z26hckMBO2rIXvIDjlnfvtJQFvEG2QE4z4NSRQ
         ZOvavm7okg7wMesjYyuhZ6qcMJ5KCcrrBI4ymokiU5azcX2NBsVHzOESOMmJRw1e5WZR
         /Z+aul5Tw+yA7BCAhpY9e/M1vujolC4R1VYYJvMBN6ow44nyXJ1pQ4EUnkU0cmGiljsR
         7tXlHXQ3UNQkEOp9vlnDlaGrUScRzOI18zZRdRP8TcTL5XLuYmzOGWx1D7dUYOm5ZSqs
         bBfs3XDIKQOYNAYGciuiGWeCEyku323ckbIKVy13AL0vcYRP54VNvUf5f6udoOYbLx2n
         8iqg==
X-Forwarded-Encrypted: i=1; AL+hErFN2HuNl2d0RzcKJGlhZezjLihvPxv4fFF6cwhL3VIx+secL29o24rP6G7Dnb1C1lBDVmq1dVTBrZrL9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uG91HbPuuYYeQRuMhuDh9sXsJPq+72HY2UvOrmSnzeCJCfsn2ZX
	Z6wKk1Ghub+Q/6WPKblfXrss5R8eYhfp2SjNKMGx/Z+EoEmInqa8QYbq
X-Gm-Gg: AZFdTZfJMy7r/vi4Q7OZPTnrMINLFULGVIYS767/u/w7R8X9rE1+LGVPhX4onihZRl9
	JzIA3obUM1ahJOa86bcm7B9CLt3v8/7YFv2s4prWlqvDXLrUkkUKMmh8OhYXwXQlolx5wwCGBeV
	sveNrcbWt0wBpirWda8t7qI5P5cAQkPGAbAwSSwXCYnyq6n10ul8Zo9DavARmU26IcU91hcwzFB
	Luy6aV6qS7Gq3m2Bb4Ws3seEpEpoqsI/EjwLPcnQ0WioTxnLMjK0lOrqpvD5UAXkLm7KwMIxfjG
	fUC+j3YF3VSmeBqCxVg5/dLL4hNKlXGIZDwXGWXTSTwC76QRuMeTSyGQfb8PEQAnJDG75oL/Ad9
	CHK2d2L60wC+sqQwBaxIbazAC9lv69eqcg8Hi0dzqCzp+xIiQ4xnAcfjdfAZEsLvFTOldR8mhPS
	RYssvU+O8XY2ATetEMHMq9K86rTyrCBwLg5akdezM5TlPmhh9wvSJ92/oac5Allw0BZqrVyioRZ
	Vexx6hSeFrYepZgeAq0IbK25THzPxVNMfKYfWGQCrwB3qZy2Z1iQw79m/QX2GgtYJtx5IQ2ta8K
	oXR5zbpWx11d64a3Y2rGXkY9LtFZ4CswxfE8uzf+bvCC/nnDhUciuiOvFV8o0bML2csBcvpvFjE
	=
X-Received: by 2002:a17:90b:3c87:b0:3b9:9252:b42f with SMTP id 98e67ed59e1d1-3b9b34b7c29mr1953001a91.1.1797702810509;
        Sat, 19 Dec 2026 09:53:30 -0800 (PST)
Received: from [127.0.1.1] ([155.69.199.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a9a72c6dsm4378041a91.11.2026.12.19.09.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:53:30 -0800 (PST)
From: Kaixuan Li <kaixuanli0131@gmail.com>
To: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] media: am437x-vpfe: treat input index as unsigned
Date: Sun, 20 Dec 2026 01:53:26 +0800
Message-ID: <179770280630.4150581.930344196122258826@gmail.com>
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

VIDIOC_ENUMINPUT passes the u32 index from userspace to
vpfe_get_subdev_input_index(), which takes it as an int. An index of
0x80000000 or above becomes negative, passes the
"app_input_index < (j + 1)" check, and is returned as the input index.
vpfe_enum_input() then copies sdinfo->inputs[index] to userspace,
reading 80 bytes from before the inputs array.

On the 32-bit SoCs this driver runs on, index * sizeof(struct
v4l2_input) wraps, so the read can land far from the array and can
oops if that address is not mapped. VIDIOC_S_INPUT calls the same
function. There, the negative index is not used to index memory, but
it is stored in current_input, after which VIDIOC_G_INPUT fails.

Take the index as unsigned int so these values are rejected with
-EINVAL.

Found by a static analysis tool; the patch was written with an AI
coding assistant. No AM437x hardware was available: the out-of-bounds
read was reproduced, and the fix checked, by running the driver's
index lookup in a userspace AddressSanitizer harness.

Fixes: 417d2e507edc ("[media] media: platform: add VPFE capture driver support for AM437X")
Cc: stable@vger.kernel.org
Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>

---
Found by Facet, a static analysis tool we are developing. Claude wrote
the patch, and I reviewed and tested it. I do not have AM437x hardware,
so the driver itself was not run. Instead, I ran a userspace harness
with vpfe_get_subdev_input_index() copied unchanged from v7.3.9 and the
body of vpfe_enum_input() copied without its debug message, under
AddressSanitizer on x86_64:

	index        stock                            patched
	0            ok                               ok
	1            -EINVAL                          -EINVAL
	0xffffffff   heap-buffer-overflow, 80-byte    -EINVAL
	             read before the array
	0x80000000   SEGV, wild read                  -EINVAL

The driver builds without warnings with W=1 (clang 21, x86_64) before
and after the patch. am437x-vpfe.c in v7.3.9 differs from current
mainline only in unrelated lines.

I can send the harness if it is useful.
---
 drivers/media/platform/ti/am437x/am437x-vpfe.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/ti/am437x/am437x-vpfe.c b/drivers/media/platform/ti/am437x/am437x-vpfe.c
index 83450f1..a225a98 100644
--- a/drivers/media/platform/ti/am437x/am437x-vpfe.c
+++ b/drivers/media/platform/ti/am437x/am437x-vpfe.c
@@ -1544,7 +1544,7 @@ static int
 vpfe_get_subdev_input_index(struct vpfe_device *vpfe,
 			    int *subdev_index,
 			    int *subdev_input_index,
-			    int app_input_index)
+			    unsigned int app_input_index)
 {
 	int i, j = 0;
 
