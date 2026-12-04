Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373800;
	b=5UesJZY8YaRv0tMMzUMcbAt44tbPDivTXG4lEhGyebQB1WwjSDGauCzyHKzR2+6Mje7h
	 AHDTq5Nqr99KkxifzFl1E8bTUeYd9t5f0pWyVEI4hAFzmfaZaibZ2ZNW9Oqj7c0F1HvlI
	 Ah4LmzPuYcRHz/DXAmZU5yey2L3vY88pRRUjYjx5PK9Bq29bEvOmp2e8/Ua1xNweC4ZQ1
	 sor3V22FMGFx2gQX1phoC0xb5mLo6JI37JoiY/VjrOIGql6cPPXuTG1PmMhja9SrNNto1
	 sADRMFTsrsZbMj4XFVYE5GFNIJKxAUbzTqfHXx2qDFGclJC4SGnb5m6AfBp5a7jzQuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kxAmz+cOk/55XaCqkAyhXSXYXFTMYbPheJyDbj6JxMk=;
	b=EfYHCZaUPQs4a36PzvfcAECHB+gg37oJqzo69jnr9QEqXnI4f6CFV9RQCH85BneivJo1
	 /FJB3chpgVqY4NZ9YmR/+EoXPSEJiUe+H15PN4Op+eFNiPCmorQZwJFafooNdbh4/LYa5
	 yVFArlmkWd3nRNqJQADkxaWzhKzzerMxOyzXXo1zEFRYgeCOZ+brKn5l+Pb4XDn9WsQjk
	 czqy7xr5E8Iz8TG76Gxlm/yJzOd67MJwzK4eDEGTYzvyNHlvmHz2Qj6TmZ9NdXWPiTkzK
	 Q/xre0T54+9xmY2b9HiX47vsBx+HHvyRWZYaUFr5X5UrpjD6fpZC32uiNCQ4GEvQfZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZuEABJ50;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FCD606A32C
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 08:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FCD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZuEABJ50
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f01f296937so4348145ad.3
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 00:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373799; x=1796978599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxAmz+cOk/55XaCqkAyhXSXYXFTMYbPheJyDbj6JxMk=;
        b=ZuEABJ50vl8G60YWKmYZQfAEuasyhx3muwJ61pC08Vv3OKC4i4wfBHkhIOhyoWPdkb
         +nYrc31a1X99QG3ykwo8ErxV40LKkKxa3dEUmf+KICtgA9eB5O3Lfx7+Z+jyNho2t5xQ
         XISJ9EJbj3s3/GKkfcHQ9hVDqfZJc01W7NYR9e9hWK8L1pvgLUSYGL/hAw8gAPPiI00i
         fBqghuaiEgXkB01svuL52pzXq6lhjSKbRIBMtMxpupE9+0jdrrFu7SKHRgteOx4O46sb
         F4drGUgsxvsKeKf8/qjcPTteaKyHTge5+SoF4+vH7FKrqnnI9RF5cM3MDqrJx19hRnaQ
         cUEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373799; x=1796978599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kxAmz+cOk/55XaCqkAyhXSXYXFTMYbPheJyDbj6JxMk=;
        b=WuRQhGGneo82a7GcVULcLaMnIJ+htOEyTP1BUpiqSqrsjV+rfDMqKTxWXa4JS2GEKw
         z8wUM4b6yRnBy+TnN48WSXFi29hWiXtJ2CyoH554O/0Ksc2NdFxi10cSIzrwjiEfWPyO
         y3j6d1mKIxXdROkzciQVAacvmE/OYldfAsvTes+lURtz5duw2+BS+ncBMl7iBv/UZQ5S
         P8XyzEY+gxuLWFEPX5eusWFaQQ3KXiuFhb8U8ETh9c8RUruOg5KF/7DO7c30tw5etKj9
         fHLYZeQJJ55YbnVlI3f6PLlhgFTX3SIqrR6XXgDJgKbqIovU3IUuujCycIgXntNsd3tX
         LQdw==
X-Forwarded-Encrypted: i=1; AL+hErHZedGPldUtdyAn46zq494R8q57smQWssNwzaJtygyueB9ZzyiyGnPNLF3y9cNAVaktChzzc7jLD0Skeg==@vger.kernel.org
X-Gm-Message-State: APuU4Z89PiF0j2v8l+3Md7sLrqAYNqCAIpp48nZu4oXwkLuJKKj7Jvg6
	5gSNfT+NC9XFTnRnOKsQfWKIu3NY2dgg0bJBHDgoxPLsa7115s42l76s
X-Gm-Gg: AZFdTZc5i+VUHEeLtxhjeKUVlbQIeb5kKXzFPml+W88EgsyzVzsaxsvOfh88/imt69b
	Ea+Nn8XTWcQjZnEZ0KVRNA6Jbx+B/A8aRGS/SpzWi/RZ9kWQLWaOzkgg1OFGBnd3OySkeuOXwhb
	VIBzaKRV0PcZKZXKKmO1RVlCUbXZJRrnKf9M5SfDja6+YUImniAiFzoc6z/6wnjA27jfS6hUR5n
	clRcw5ZElA50vW1a0AJBXOuY38Nbs1l09s9bgKd1udcOZyjzK7ub04VS4IJJ/GKLp7bP+pgcL5N
	Jy/Mp/tkx86o2pFJhqWdR9GGjbYlH/1LendweDySpM8SIzyjaA6SYlSB+vZsubBy2ZPnww22reK
	iSgB+qcPAi+v+175amJsHmgyrtQHysR1aI1PYVbQA4+O3XlI5L7HbzDmsdwYS+YisS6bhkZzME3
	A9EhccsUQEYT23wUzq88NE4q/3tDRER4t3ctX1TC5pa/4TBGb7AtcUICw+7YChyUROicMEBqw2i
	+86w8lWnHIshsg4oURkDS+lZs9RKOsv8UB0VrZ8whDhJY6dUf6Wmdn6PicE/dqp3UxjyyPZI/8c
	XplNo1APpHk0hyyzuXZyepJD2lQpY7IcVxAtI3Bs1eINQybjBeN11g==
X-Received: by 2002:a17:903:2b0d:b0:2f0:b586:1945 with SMTP id d9443c01a7336-2f1ba16a277mr11117145ad.22.1796373799148;
        Fri, 04 Dec 2026 00:43:19 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967c19sm7834905ad.69.2026.12.04.00.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:43:18 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH 1/3] media: saa7164: check the ring positions before using them
Date: Fri,  4 Dec 2026 16:43:10 +0800
Message-Id: <20261204084312.3053621-2-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204084312.3053621-1-maoyixie.tju@gmail.com>
References: <20261204084312.3053621-1-maoyixie.tju@gmail.com>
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

saa7164_bus_set() and saa7164_bus_get() read the ring positions again
after saa7164_bus_verify() checked them. They use the new values without
a check. A position above the ring size makes space_rem wrap around.
memcpy_toio() in saa7164_bus_set() then writes past the 4 KiB command
ring and reads up to 4 GiB from the caller's buffer. memcpy_fromio() in
saa7164_bus_get() copies up to 4 GiB into the 11-byte msg_tmp on the
stack.

Check the positions after they are read.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 443c1228d505 ("V4L/DVB (12923): SAA7164: Add support for the NXP SAA7164 silicon")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/media/pci/saa7164/saa7164-bus.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/media/pci/saa7164/saa7164-bus.c b/drivers/media/pci/saa7164/saa7164-bus.c
index 16739895af75..3d5ef6694e3b 100644
--- a/drivers/media/pci/saa7164/saa7164-bus.c
+++ b/drivers/media/pci/saa7164/saa7164-bus.c
@@ -154,6 +154,11 @@ int saa7164_bus_set(struct saa7164_dev *dev, struct tmComResInfo* msg,
 	timeout = SAA_BUS_TIMEOUT;
 	curr_srp = saa7164_readl(bus->m_dwSetReadPos);
 	curr_swp = saa7164_readl(bus->m_dwSetWritePos);
+	if (curr_srp > bus->m_dwSizeSetRing ||
+	    curr_swp > bus->m_dwSizeSetRing) {
+		ret = SAA_ERR_INVALID_COMMAND;
+		goto out;
+	}
 
 	/* Deal with ring wrapping issues */
 	if (curr_srp > curr_swp)
@@ -336,6 +341,11 @@ int saa7164_bus_get(struct saa7164_dev *dev, struct tmComResInfo* msg,
 	 */
 	curr_gwp = saa7164_readl(bus->m_dwGetWritePos);
 	curr_grp = saa7164_readl(bus->m_dwGetReadPos);
+	if (curr_gwp > bus->m_dwSizeGetRing ||
+	    curr_grp > bus->m_dwSizeGetRing) {
+		ret = SAA_ERR_INVALID_COMMAND;
+		goto out;
+	}
 
 	if (curr_gwp == curr_grp) {
 		ret = SAA_ERR_EMPTY;
-- 
2.34.1

