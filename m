Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952254;
	b=EmfcFy/Ex3cw0LwCYxxeq9j42IvUyZqVqyg1EEuIQ1ls+MdQdYx5vsexhePPA36G4jvS
	 WgWDVbdnel/ZThZ11HMgLKOGm8OOP4jM76v5xq6OvvaSsvfCLOoy7S/civzWbz85W3XEc
	 30r/ZtcJSWgmut0xmYZRU1rI7ytPJiumHSoxqc+j5TAN9e7fKVa78cPHPrV/BwhFPE+74
	 UoG/db0Udj49W5hjGePLhMFi40CyeO+sxzWq/FPFyeiq1HK1TvlZlxegqARRX1ZsbFuqB
	 UzlHBTOnWh94aOQjBzRWAxQwHexH8xnTtXpT/JwQ1XH/ll5yf4jMHEfpQ/6KuCK/1Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
	b=Ur03epUyJNNNBWtBMxERUJas9MOcuqsBlruIhluo6G3AhmuWagrIOv7/PcHB1go4Ck/r
	 TxnZcdXmzntO6QZ/uXGc7AILg+KHD6NtjJQ8w5H9Bg3O+27QF9/K1cZVvQJG099KjJ6b/
	 y5jTTHcTWP39LaW++xzN05SUIQzNfhxr886C+r8RI1lEA6wqW2gnl1C3v9dWAQG5RtPO8
	 MIxhzPTliGanahGrQBHs9sRtdX6Nd69TcL3o8H/08EQdYRYXHQGcWjNlCvKwv2WKLVPPM
	 hU/FsKWwNk067+BN+hc1ZUCkpCKM0+0E1zw+H742BK1EcmVXNGq2XzI98OMg8iexKQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CAAvV3YW;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C53160A263C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 11:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C53160A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CAAvV3YW
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so89791205e9.2
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 03:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952248; x=1796557048; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
        b=CAAvV3YWgLn4YPcCKkGPz6WrS7eCyHbHkElLInLksjIcni6FznMawSmXg+Aie+NzCY
         /nS8SvC55H5KnmOZ8qktGYccHOcSDWcGHARRhdaIaTc5Q5phtIU72yBbUt7bR2dmbxrf
         SE/DL0DBb9gFK6l4EOR3Y1NRAcHflrdPNNSBKHyqZtAOrjJKDME4dXjz32h2O75+hg9W
         1p3D6ZssoeHX0gDfKql8jJhJnCy7xyKAndvAdOjp5IUQiTk9CM1ORtli8TlPPmJtzBCS
         NP+iZm3SDsUw2p0X+5SOcHhAijm/F1/3oTrHt0L3LPek2z9VwvzWpVR5+n+h+WgGoFom
         tuMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952248; x=1796557048;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
        b=2JM6CMBXHHR2/89fzkTp6LpaTK1mDX+ZMiq5LX8skWJ39a77id+NQyIOsnlRH5iS1V
         MaG0MZ8GeWS6P+gOLmV6Xbb/5Lqn06mqwm+UdGdzQ3SuCkNCoRYeYWpHdBnrFyLw0zdc
         np6d57Zzg5JFx4qshQNGQDnhKJI9URY4zxKoOPQ925Zu+MrnRpsgaKZr0mauTAXLtgFQ
         J3zZzQAUzT5HaetlW0Us36yaUdPGrhBwz9UAJF6M89Sg2UkSil+YiPMaLU3+bMoG10dR
         DqQKzl0/8fA88fdUtx6au1c43Fb7lYwFNorV3Ce34YBeKsmoLDW/b47vJGamn4S7JgkV
         cSnQ==
X-Forwarded-Encrypted: i=1; AL+hErGhsLz1sDVxVgeaTPj5qhTwbVL8zcfePVURG+Y51e0HcbCmuSAKpeWnz0Jhm4CMykttlUt4esagyAwhJQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/DaZKFpOpgpZfkw3Pt7DCV6IrW4RSCsDtsfxHZnAxkRbdEom0b
	uz7tPFUfb4srTVe0VwKgk/1ysoi3AD+2ljFu2hVZeGy9XLIBYkjMZm62LSOj8l25uvEoMus2EUp
	9KYWRMXKyDA==
X-Gm-Gg: AZFdTZdjGgWGh5rKGAUUX+88lF9nwMZ3rs/OB6PAs37umh+baqPZxNidPWERRlxweVE
	wFaB9KvOgNtldjsL+fFVCzJuluxViivO7ESF3XNqa8mvrLxGB1kdGX1bWsYzi2/VZuOozQsUGpC
	ldBxrH5jWLkB9VEguAjB6shbvn7JlAHnm4awHpZAD1u151htiWhOzqNNz74HfNcEEO5HXOujen7
	yCpk4OU9jz6Sa1ihlyyX+1rBTf/Q21jvnHfOCLaGjnVDLIK/rFiBwzIb05T7WAxgRe5Pbrd9DM2
	Uef5hcl8JAnsJY22cQJh4iaVu2krfRVZZKmmUsGRI7cdx0Hvqb5/w9zGEpdREUcPjTNqFfc/ivd
	1CkWHevKWK5A6ACody8KPX2N+g7Nd0eNGnOWK5oThoDBFKbvQ6Wq+12wg3xnOIZO2sSW1tYOVWe
	oMXz8B41eb9piqc++yy3RdxQH7DNcK6D2MdzvcPmbQvnyMUna2uvIhkMmaMtef9/Cj/AuMV1wOA
	vCRK2SGxRi6KV1SQzwyMneyJiIqlRRJbPSL6WcZoiBgF8otQkxi9JefIVpMLHezOhry4TEtPoMp
	TEg18jFawgi70WNmoLHazotaowOJypHDJDu5X+r7A0Ot3vXvoOpj/LC9rj2vCpYSBX1SrZkNbov
	U4ENDaGu7Jg+/khceHeevvUHWlNxCjps+MaD/BKwj14JeuRtchQ==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr633843655e9.31.1795952247989;
        Sun, 29 Nov 2026 03:37:27 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:27 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:44 +0100
Subject: [PATCH v4 11/14] accel/thames: Install memory mappings populated
 and dirty
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-11-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

The GEM shmem helper maps by page fault, one at each page's first touch
and another at its first write, which its write-notify needs. The driver
installs the pages of a page-backed buffer itself with
remap_pfn_range(), writable and dirty: the A53 in the J722S has no
hardware dirty-bit management, so a clean page would still fault on its
first write. Contiguous buffers keep the GEM DMA helper's mapping.

This saves those faults in the first invoke of a model.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- Install only the pages of page-backed buffers; contiguous buffers keep
  the GEM DMA helper's mapping.
---
 drivers/accel/thames/thames_gem.c | 48 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/thames/thames_gem.c b/drivers/accel/thames/thames_gem.c
index 3c2846bb5297..930444a732e7 100644
--- a/drivers/accel/thames/thames_gem.c
+++ b/drivers/accel/thames/thames_gem.c
@@ -834,6 +834,50 @@ static void thames_gem_shmem_bo_free(struct drm_gem_object *obj)
 	drm_gem_shmem_free(&bo->shmem);
 }
 
+/*
+ * Every page installed now, dirty and writable: they are pinned for the
+ * object's life, and the helper would take two faults on each.
+ */
+static int thames_gem_shmem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
+{
+	struct thames_gem_object *bo = to_thames_bo(obj);
+	unsigned long addr = vma->vm_start;
+	struct scatterlist *sg;
+	pgprot_t prot;
+	unsigned int i;
+	int ret;
+
+	if (vma_is_cow_mapping(vma))
+		return -EINVAL;
+
+	vm_flags_set(vma, VM_PFNMAP | VM_DONTEXPAND | VM_DONTDUMP);
+
+	prot = vm_get_page_prot(vma->vm_flags);
+	if (vma->vm_flags & VM_WRITE)
+		prot = pte_pgprot(pte_mkdirty(pte_mkwrite_novma(pfn_pte(0, prot))));
+	vma->vm_page_prot = prot;
+
+	for_each_sgtable_sg(bo->shmem.sgt, sg, i) {
+		unsigned long len = min_t(unsigned long, sg->length, vma->vm_end - addr);
+
+		ret = remap_pfn_range(vma, addr, page_to_pfn(sg_page(sg)), len, prot);
+		if (ret)
+			return ret;
+
+		addr += len;
+		if (addr == vma->vm_end)
+			break;
+	}
+
+	return 0;
+}
+
+/* Only the GEM reference: the pages are pinned for the object's life. */
+static const struct vm_operations_struct thames_gem_shmem_vm_ops = {
+	.open = drm_gem_vm_open,
+	.close = drm_gem_vm_close,
+};
+
 static const struct drm_gem_object_funcs thames_gem_funcs = {
 	.free = thames_gem_bo_free,
 	.close = thames_gem_close,
@@ -853,8 +897,8 @@ static const struct drm_gem_object_funcs thames_gem_shmem_funcs = {
 	.get_sg_table = drm_gem_shmem_object_get_sg_table,
 	.vmap = drm_gem_shmem_object_vmap,
 	.vunmap = drm_gem_shmem_object_vunmap,
-	.mmap = drm_gem_shmem_object_mmap,
-	.vm_ops = &drm_gem_shmem_vm_ops,
+	.mmap = thames_gem_shmem_mmap,
+	.vm_ops = &thames_gem_shmem_vm_ops,
 };
 
 int thames_ioctl_bo_create(struct drm_device *ddev, void *data, struct drm_file *file)

-- 
2.54.0

