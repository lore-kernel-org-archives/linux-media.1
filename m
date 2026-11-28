Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795898915;
	b=iNUhvo84Jx6N1f3b8fEfI2N4CBY3wmufR1Pyk+hqrWlW5Rw6zvxcX6CpUxdJA02jvg89
	 UABEtT+nKOqaKvAHgFXtzbvmjSRqh4xXo56NQ3qpuVfPVdzG6buQPF7syfPTUIfGFZ/TV
	 kZB6DjQXmnTxiQcmlTlAs2wKBnnGN4G+gWIv7qZ9nEWSmaQFenr2E/CBmBOOTHD5GCs2V
	 xINEMds+qKGz9lmPsSCckIn+TtBrLDaJLEpgpcKqkqG/UWcXXD4ZF2SAvim6HbNrHJhde
	 fK+spv9a4TIqzNzi5DFg0zCCZ8ZnwtAl5kzMoUY9y0m5td6R5NaONoDowkLxAq3/IoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XVztpYI+IAxHS20TnkitbBDyDx4NOgpmM8N+fLMfxko=;
	b=Qt6nsNxbeP3pRk1djC+0ymvdSCzsOyCWptIkkg7U94Wxovb0ypYbivGUtlWJR50QtTVY
	 vunQWAQe++JOws12eY6ouQSdemvp4a8ZMNSQkmndU/o8sw7oP0miOcwib8TeabiSpanRI
	 TDqddEB19T0guezcaqGuf3KX74o6Gu06xpljozphvkJ+zPC9gJS+J9f0c17g77k39QKHf
	 ZXFCpjXe6P0A1y5nx1VNBdceBrUyC2iiJ/vscsr7o+0/HkyGNbkzTNut/UczpIN+/cVhS
	 w0tE9ICKVt+s6gNt72V0SVbmza1a2TnBSVs2k+v89lqJc6hLGOx0Xi7kQbLzlF7y/Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyagCw6e;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5AF606A31C
	for <linux-media@vger.kernel.org>; Sat, 28 Nov 2026 20:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5AF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyagCw6e
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7347321a12.1
        for <linux-media@vger.kernel.org>; Sat, 28 Nov 2026 12:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898913; x=1796503713; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XVztpYI+IAxHS20TnkitbBDyDx4NOgpmM8N+fLMfxko=;
        b=RyagCw6e50AUN1ez11I28oJHQqqmg/XNWM5Mrs0tgC+nNKQEFQMbXloz2ct0U+CscG
         qH7vH5ZOXqhlsANZr2qXC8qCB/MDB2Owr8rea4ulCqQ2bExnWM18AjZM8xUEPVHQuMZj
         +V3RojeIBO9WeVoYHq/kvEnNwvl1WBmMKjQFYV09Hsfwe4M82bS/mqvu0hTTltprwibz
         /L0Nxo5xEYuYERghtX7mhoJkTjWzcQ48kmTj0ZjLaw7IOUuD4JrdocgKxdvh0wXvaRid
         VVzani5qesUUgR701jePqbhXSVwChLJzLerEYejGrmjAvRAfdJSjcZ4x2u1ZV9pdISVY
         zx8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898913; x=1796503713;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XVztpYI+IAxHS20TnkitbBDyDx4NOgpmM8N+fLMfxko=;
        b=O2o4ZWFf8SRlj7Uv2RmdkiMW5WCAZtTo+nRPlG5NnI6LQ3wTUjoBVQpNTiuw60lhVS
         k8Qrb15RNPjEzDah2sqaNaCJndl6ZKCspc6gNGUSYIJ6XkgRltJeErfgdZ83PDGQsqlu
         ZOEEis4P7+lcS9ZWqh3TG+uvFp51s/zCn27iXFpaYwhu8uAutD/gO4J2LbesjFh4OP6D
         szYm50iT5SE4DUeccyMNwm4U0T3BO/FNR+xzgkpM2q6MQEPp1O8qBjGp53lJ+66mpalT
         byvgpdW8JQ4ObWQKO9n3mbWL8pOxkH1DDGgvqLRHbCT8MKkd82msttRdpW9781+6/174
         R+xQ==
X-Forwarded-Encrypted: i=1; AL+hErEnZAjTTXdDfqq1+nNQgPhKuxdxgskDHN7+UYirM74TTCqKt81M9MLio9sOppNhYiON81nTNXX3XVYVIg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WqTmpvI4TtQzWN+5XnFQDzKGqOPa2anmZfK6OGD+jcIw3HUTU
	C41Ysjh7xvlMk/5XEBaAJb5owh/aDP49kJT+SJUsy2qeKA514qf8fWLI
X-Gm-Gg: AZFdTZdLNXyR5Olf1dJiY8RfYelXdiVcm2/zZTmJhQRGJTT6JC29uLmPrOLtaSweR0s
	moLsa73KBiA7GwDCz/tLIOU3L27N/XRFCfmduH6FdAvDdTSTwlw4K9MnFjWylgOz6WX5YjdeFaZ
	Zu/E79tivNTpwEk5SZTOl91DvT5cEKmGe1QbVs8EFjTbL8cwTxzgcWFD0vB3ipiJxMJMWb0u1WP
	fgui5uiqfYrdgriS9RdoGQw4OhsSfEDqqD547WeFu9tvM6wUW4DFs5Nq5JXM5AHxvzXyBc/dVfq
	4/fFX0WpPxIVvK5gF974YMLVBC26kyI+GoIGmjVd+ydmNjxt/+Tnq/6TgJ76UWkMs0THDhpDRYy
	Ffy0LHvsO8rI6Qkjs8OKYEYqNUSR4qtJ8XDk9tmgx01+yIuNXlWgFJ4QDoJ3SIDAhDvcNGcBFGx
	iugSWXZg1zAn5GozYUIDUpvY8IbJ8H9I+N2JiBDRkBK+xKEwKObC1qHMPJejkqo/QtIhVRhLqVc
	UVxiuOAk3kqmo4QKxUVu2kaD7CVvCYN0isBvsTmj73rLd+D93pqF/1fW+2apY1qrxWlNyU/xU0d
	GK9HgrPmYH1zpI6Mxv90W/uK40wdzI2tk0Y14MqWLkMIhtfsUwCS2Uce/5Ph3g==
X-Received: by 2002:a05:6402:1e8a:b0:6ba:b1fd:6e6e with SMTP id 4fb4d7f45d1cf-6bab1fd70a4mr14686626a12.31.1795898912726;
        Sat, 28 Nov 2026 12:48:32 -0800 (PST)
Received: from [192.168.0.15] ([2a02:a312:c59b:a180:251a:f25f:80fa:af1d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba7b9570e9sm10798524a12.36.2026.11.28.12.48.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:48:31 -0800 (PST)
From: Artur Kowalski <arturkow2000@gmail.com>
Date: Sat, 28 Nov 2026 21:48:21 +0100
Subject: [PATCH] drm/tegra: gem: Fix mmap of arbitrary physical memory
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
Message-Id: <20261128-tegra-drm-sec-fix-v1-1-81b9ef6d3185@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrCMBAF0KuEv+6AiVpqriIu0mRSR7DKTJVC6
 d3Fdvk2b4GxChuiW6D8FZPXiOh845DvaRyYpCA6hENovQ8dTTxooqJPMs5UZabj+dKlXNuT7ws
 ah7dylXk7r7fd9ukfnKd/hHX9AZQa8zR1AAAA
X-Change-ID: 20261128-tegra-drm-sec-fix-3598acf641bd
To: Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>
Cc: Thierry Reding <treding@nvidia.com>, 
 Simona Vetter <simona.vetter@ffwll.ch>, dri-devel@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, stable@vger.kernel.org, 
 Artur Kowalski <arturkow2000@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2770;
 i=arturkow2000@gmail.com; s=default; h=from:subject:message-id;
 bh=E1/Nc4IBmGC0o3h8MMbqBqavlkcy2FhQqp6eK0QTzMc=;
 b=owGbwMvMwCVmYeTc/TaVxZzxtFoSQza3nWSR7m5j65qHQmanVLPWLy7xd79kxRZef1o7QuvOG
 ym7RruOEhYGMS4GWTFFFrOHQl945nm93/ByayfMHFYmkCEMXJwCMJG6q4wMvZst/nu8ehwnY2H5
 xSk2ZGlG5vk5R38kazHcP3l6UXnDM4bvTn7rNczt9//yiHZqNSkw26bZGpT5NMY8z3nrOZmybfw A
X-Developer-Key: i=arturkow2000@gmail.com; a=openpgp;
 fpr=F60710C8D69E03A01A2801CD87A47D20C2709637

__tegra_gem_mmap() has no handling for imported dma-bufs: this driver owns
no pages array and no CPU mapping of it (bo->pages and bo->vaddr are
NULL), and on a platform where the Tegra DRM device is not behind a
driver-managed IOMMU domain, bo->iova is left at 0.

Such a buffer falls into the !bo->pages branch and is passed to
dma_mmap_wc() with a NULL CPU address and iova 0. On a no-IOMMU
configuration this maps physical address 0, and the following gem->size
bytes of unrelated physical memory, into the calling process. The
mapping is created writable, so a local user able to open the Tegra
render node and import a dma-buf (for example one exported from
/dev/video* by tegra-vde) can read and corrupt arbitrary physical
memory. On Tegra20 RAM starts at 0x0, so kernel memory is easily
accessible using moderately large buffers.

drm_gem_is_imported() must not be used to detect the import here: it
tests gem->import_attach, which this driver only sets when the buffer is
mapped into a driver-managed IOMMU domain, so it is false for imports on
no-IOMMU platforms -- exactly the vulnerable case. Test the
driver-private bo->dma_buf instead, which is set for every import.

Cc: stable@vger.kernel.org
Fixes: 49f821919bb9 ("drm/tegra: gem: Remove premature import restrictions")
Signed-off-by: Artur Kowalski <arturkow2000@gmail.com>
---
I've seen drivers handling this case by forwarding mmap call to the
exporter, but its non-trivial so I'm leaving it out of security patch.

Patch has been made with help of AI, hence, per security-bugs.rst I send
it as public. I have working reproducers.
---
 drivers/gpu/drm/tegra/gem.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/tegra/gem.c b/drivers/gpu/drm/tegra/gem.c
index f76af733ea79..3ed9e8918e57 100644
--- a/drivers/gpu/drm/tegra/gem.c
+++ b/drivers/gpu/drm/tegra/gem.c
@@ -581,6 +581,19 @@ int __tegra_gem_mmap(struct drm_gem_object *gem, struct vm_area_struct *vma)
 {
 	struct tegra_bo *bo = to_tegra_bo(gem);
 
+	/*
+	 * Reject mmap of imported buffers. Don't use drm_gem_is_imported, it
+	 * always returns false on platforms without IOMMU (e.g. Tegra20).
+	 * Without this check such a request reaches dma_mmap_wc() below
+	 * with a NULL CPU address and bo->iova, which is 0 on platforms without
+	 * a Tegra IOMMU domain, mapping unrelated physical memory into user
+	 * space.
+	 */
+	if (bo->dma_buf) {
+		drm_gem_vm_close(vma);
+		return -EINVAL;
+	}
+
 	if (!bo->pages) {
 		unsigned long vm_pgoff = vma->vm_pgoff;
 		int err;

---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261128-tegra-drm-sec-fix-3598acf641bd

Best regards,
--  
Artur Kowalski <arturkow2000@gmail.com>

