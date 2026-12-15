Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374452;
	b=DMU4G+lRFffWPTrQVcz5JcAM8wwhs20I5B/YnZNevGQWHAJ15BMneT9mN8i5bhbGwxkI
	 8x8IBLggtXOJRIdd0H3LXRgA492ND8Vqini2WiVMLa6lSYw000SVhaIWmkdT9PxCytAc4
	 YdJkcjPVs5NagcS4d0KHdWrbZA1uGAFAFiE6SNSx0zwayaZvGAJdq/4KK4hrEz+gUHki/
	 6W+BoQJvckG4qSU9viTOMpmtdePoDDC/k1JZ5z8ucFC11q07iDVUpsR8yfRbmbj6Zzh07
	 /bh2zkFUcoWwEPw7qeXhcjcwZVx0igVl8j9o1c8r2L/tPk/cRbYPIETZmXALndoRhrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xIKZd/qATcH3nrHqnB09YugMCVmTSe6vyrdlQY/A2UI=;
	b=JfbJwXpuAiq7NvS4RDTrXIwXmVcm+zXKCWC+BYMvazEcOgx4Hn33LbFw/o2ijzIXPfJT
	 6HaNBYaq3Bof5ytEl8EOwc4Tf93L0nkDWBgX2xXtnRu07uz+WAoPoCIOwCIukXxo5Q+IC
	 4H4kuJH/mIMY+5mAkEEs12NizCE5DHrqMhnnjl0Xn0P/7oYMIYAS2ejGrmlH26276q61a
	 E6ss2gnEEXnerYJNrMhKtgjBnqnR6xmQczeipjzxgykS0ITYbHYbrnj0RQQVQnl+VLoyV
	 /BIGg8mZ2WFzMb4mmv9cS1LZiG/tXFtnibTydbTWDsvVxlg6ZiSyqEGUyys82fQZWFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1EoTFhn;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13AB606A329
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1EoTFhn
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so1853203eec.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374451; x=1797979251; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIKZd/qATcH3nrHqnB09YugMCVmTSe6vyrdlQY/A2UI=;
        b=j1EoTFhnCOwv5+aUBRE44Y7UqcRZ5FeFGDWEZM9Zej3L/qVTjgtkRD3/F0BVcYhd6b
         a3IOfex5arJPyoUFm4wA5fdzVdwolvyYOalvi7MAcpVx/BAipvW6dhFvMgsw23rMsMIK
         ZUGCoioA5YdVN2dUhNiyKiED6Hf31X2109a9u6pgcXKbvliF3xu9XRbp+yxa9jq9i1Ae
         jp1tzrdYO5ma2ZPb9QTPZM7g85yd+O3e3ssxJYCaTzakPCE5VD+tXQhrd5gIqyKRd2er
         H9+pAyPs3UMcHeEusx4jxiXhH/LqjtYy145b0GsqkTqJ+T5MTn/3VYljuDHMIy32QjbE
         WxKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374451; x=1797979251;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xIKZd/qATcH3nrHqnB09YugMCVmTSe6vyrdlQY/A2UI=;
        b=qBzGM5t6LJULPJYY8UCRBsgd027e+v08CTZvqhiw6VgMc4iU/TWkTHxZIj6JQ4hHRV
         vgokbF+qfIV1/NWK0/c96EDw6eaP7QJeQR6CSWG6XyXM589c+a84sYsB6QHT+l1uSFmH
         l5VXQstUlxUTCWPjFtxdgYWjL5F45UTN7dX8wRw/OdXCajq7tqFO8LTcKbFq0vT6NVgd
         NfGZVzRfKuQ4c4EpOlrgjwdeQXCQMtQGbOH4C3KK4Rf1QhCPeOMzkoQUrqcRy/Zwvvya
         PmRIW2TPxgPC2vfsqoX635Q6TTiYpWsJe804CJ6puQ2pN/SFtuSpjZ6FGiA5kE8/A2uj
         qfvQ==
X-Forwarded-Encrypted: i=1; AL+hErH0qaME1KoSDQln6CTB8x8X8zuGYnlCcn7GNSXevfYrQx802xUmeWwSWekIK/tPIDHTySRFa0Dh/Lx4HA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEc26VjeuVv60DTpFQC707dSxEf1UUbaJE9Z7MRc7W2tGJ5P4s7
	+WXjpyeeB9bgQoCeXBeY8IjRolSWLNMRKXaC9z/3jKz8mUhxBcHpejUCpRLQaEv4QNuUmOG8v5i
	3HYZIJDxLMA==
X-Received: from dled11-n2.prod.google.com ([2002:a05:701b:42cb:20b0:1b7:7295:9234])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:221c:b0:1b3:af3a:e78f
 with SMTP id a92af1059eb24-1b85a57795cmr876172c88.27.1797374450642; Tue, 15
 Dec 2026 14:40:50 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:39 -0800
In-Reply-To: <20261215224040.2178750-1-irogers@google.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215224040.2178750-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224040.2178750-3-irogers@google.com>
Subject: [PATCH 2/2] media: ddbridge: Set .owner = THIS_MODULE in dvb_ca_en50221
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Jasmin Jessich <jasmin@anw.at>, Ralph Metzler <rjkm@metzlerbros.de>, 
	Oliver Endriss <o.endriss@gmx.de>, Daniel Scheller <d.scheller@gmx.net>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

dvb_ca_en50221_io_open() calls try_module_get(ca->pub->owner) to pin
the CA driver module while the /dev/dvb/adapterX/caY character device
is open. Because en_templ and en_xo2_templ omit .owner,
try_module_get(NULL) succeeds without taking a reference on
ddbridge.ko, allowing the module to be unloaded while userspace holds
the CA device open.

Set .owner = THIS_MODULE in both en_templ and en_xo2_templ to match
other dvb_ca_en50221 drivers.

Fixes: 22e743898dcd ("media: ddbridge: bump ddbridge code to version 0.9.29")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/media/pci/ddbridge/ddbridge-ci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/pci/ddbridge/ddbridge-ci.c b/drivers/media/pci/ddbridge/ddbridge-ci.c
index e1d1f277fa9d..657c1d98308c 100644
--- a/drivers/media/pci/ddbridge/ddbridge-ci.c
+++ b/drivers/media/pci/ddbridge/ddbridge-ci.c
@@ -141,6 +141,7 @@ static int poll_slot_status(struct dvb_ca_en50221 *ca, int slot, int open)
 }
 
 static struct dvb_ca_en50221 en_templ = {
+	.owner               = THIS_MODULE,
 	.read_attribute_mem  = read_attribute_mem,
 	.write_attribute_mem = write_attribute_mem,
 	.read_cam_control    = read_cam_control,
@@ -274,6 +275,7 @@ static int poll_slot_status_xo2(struct dvb_ca_en50221 *ca, int slot, int open)
 }
 
 static struct dvb_ca_en50221 en_xo2_templ = {
+	.owner               = THIS_MODULE,
 	.read_attribute_mem  = read_attribute_mem_xo2,
 	.write_attribute_mem = write_attribute_mem_xo2,
 	.read_cam_control    = read_cam_control_xo2,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

