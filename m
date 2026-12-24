Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076159;
	b=KUbQa+eIzoDfOTkM/ot/8STuwW2eEYr3RSfOm0BbrWK/6jqpgMBdlO2BpwNWlVty++Tl
	 9BdHicKz5w56pQU5b6pN4O7+7AfG2TrYGsW8ABfdZSg6MUR3xU1PwLngU8nghRTANWc5C
	 MjhhIIACiIvyRag6N09k0rn9pDFtZkdj1+WiM+WwoCwEnV2ipf8i3fZgf0Du4b9Nbql3T
	 v58PLwRFqyngUkbzXsSwSJIOnTN80DSSaUknXxEhf46tSnz/rYT1zwxyVIVGfgIk+8qZi
	 OFIS0VqiOyjZKFkDR/W8FGsGeQPz8dWSWuAXkKKcbGd+sxgDof5UkLJ9FHNSSCeUgQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pIuCSs6wmnAAuBM8jDUJV3C4vtclq7a/9h6A+NejAlI=;
	b=w4rUi3U4HhkdtENMsUFW2ZxSMwPOtVQUuV/exQziuN8P07/xZv4ciu/C8Oss9dz8N+wg
	 N5IpQvMoIrKkxFTa6Sk+rw/ALIEG0ZTQHWvio4dXFEHegw6lACLHPNxqcpfgO5Wll6Q6B
	 fFJonQguawoHkeHl3IV7BrMGBgT+7aaruwc5Gb71llnnlxHN2dXSA/fQoR89ZhV6PGwsz
	 YNnb5eEiJ+scSQzIBoKdYNcwPxz5iAUmGL1WVnKQ+8WBuhplhSP2frmUi1LlaCizSbaQh
	 baim6lY5ckEqNlGkvWzjGvU/fEHiu9zUaw0sPa/NFJrA7dxcFw7OQZmbf5OiCbaSCKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=haltvY3F;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5539C606A680
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 01:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5539C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=haltvY3F
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so3313045eec.1
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 17:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076158; x=1798680958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pIuCSs6wmnAAuBM8jDUJV3C4vtclq7a/9h6A+NejAlI=;
        b=haltvY3F/yX+l2HYGSU/yw8HZOiFQoTgnkeOUZdG0scOL5pfjMo5Lic+73WAeYZK8k
         HQj0L3B0wr7av4jkGfrFBANtm1pXFTv/oDoXxXQZ+ZbhbtFWZUtM0R0VVFOaXsRBf0JM
         lJYZ/WCGGAaFAoMdwKJgMFzDPw0Ty0JjwemmSKJjggIxTXMgYa4D2xv4NtbHLp6XG1mT
         ehKbP/r5zpIyH10PuF/AOK31aWJS4Nbwthov3irPkj4EcByK+mU2FAsTSxyYHbMabgiD
         Y5Bw3Yj3D7ZpYpsDZWCwUvJT6zkaUA1SKkm8/NIhMldjhmJqnLC3o1W88w6Di8CHGEHE
         CRGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076158; x=1798680958;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIuCSs6wmnAAuBM8jDUJV3C4vtclq7a/9h6A+NejAlI=;
        b=brarq43hvy4JZaCngtE3X/khQzkYZ4opKSSV98hwmDCYJJtR0YcrJLI1zZg0YO436r
         +YSva9mkeU+vJYDrsTdUUoStOIVVm1sIN5Wtj5SKM7pJRwktV3vFpsPxovStEDUQg+lS
         gKcs1ANHxCoF32768kxe112C1GSUxNDo6Z5PTkQnGMbaFG2KV34YbqpEvd4nXggVJF5x
         jo9B4aHSE4S+xXa+i2Tew4AoMfKtRYDUkxSbUXFMIbhONz9SiCXHyzRVmGACu99N6fif
         VyjMBzeHBrsvj3i1zx/w2ksGOzk4vztII+z9ViMTwu4FxPkj1WPA7Ep99t3wqwNRR4g1
         SiAw==
X-Forwarded-Encrypted: i=1; AL+hErHwedJxYqWB8LvkN9f1+iLw8lBZXD5ni4Rs3F7+uqXAMjHz2wIvP86iT1bTAcooMi8babOhlfnu+sVcZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBeJpbtEclrseko8cepghYwr6J8DY2WoXlqmzo7LgdUw9dPavd
	FVnq8jo2PRLhLLi3M7lNZnkT/t6R91jSLFR76IHJhENNtB/GnjI6ZEl4
X-Gm-Gg: AZFdTZeYw5372PhQs/AthQu3iR5+wMirw1scal8uqFegZyzOgJNtdbHnuCMZ4C2qYOe
	rpEXuf+XQnpvm1gqdDLwQSoPcDxj83EDXwrj4mPoP5w09GZlT8I68S/ECOapJgocK93mQJyupJJ
	Kf0/nK2b1VWdgjmlUCcNOLlOw11PajWPbYOs/PFx3NuY1cKY01jX5hsu6DzsanLl2JCuBaMfS+O
	43aFpA8V7JYGpiK27x66NpneawLeKNExeI/3BC7XtMiDVZAJSk6UsgO3Xes566fCRWmFVB6VwD3
	P5Blr53SBo8dUj4vlVxeFG4bA2/y/yAiOa8Zb48pteu4FxErVHO3I46v2C/3P8LQV6/Xo0uxlLD
	4XEuXk8p/1IGEgDVPeMR746qyQjntUdfD7jjHVB03XRC5977VI11s5wzYTX/1X8zIMeoJkv0PBi
	+6TD2ewmoP3v3kj7CZwhOuYgpfbbKJiOWfSyyR2XjCby5TwVNRyNAgsa18MSshsifTETaP10kEe
	AC9dKJyYftekyR9RmHJMtoPwveDGKUiTX9fohWVU2CueqIwnACAwiJusLjXyakB16nOPSfuNApe
	XYrVEm6w19dIhHuDaohngXN20HkhaRa4DyntdB2Gt62jkeyic1I278n7fr8=
X-Received: by 2002:a05:7301:4195:b0:375:50d9:474e with SMTP id 5a478bee46e88-38b148088dbmr11459448eec.4.1798076158432;
        Wed, 23 Dec 2026 17:35:58 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:21a0:c046:b8ee:b921])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm46071250eec.17.2026.12.23.17.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:35:58 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: sumit.semwal@linaro.org,
	christian.koenig@amd.com,
	phasta@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>,
	syzbot+cba1a1f459230395a076@syzkaller.appspotmail.com
Subject: [PATCH] dma-buf/sw_sync: Use dma_fence_get_rcu() when signaling timeline
Date: Wed, 23 Dec 2026 22:35:52 -0300
Message-ID: <20261224013552.137142-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A thread dropping the last reference to a sync_pt decrements
pt->base.refcount to zero and enters timeline_fence_release(), where it
waits to acquire obj->lock before removing the point from obj->pt_list.

If sync_timeline_signal() (or sw_sync_debugfs_release()) acquires
obj->lock first, it still sees the dead sync_pt on obj->pt_list.
Calling dma_fence_get() unconditionally triggers a refcount_t
addition-on-zero / use-after-free warning and crash.

Use dma_fence_get_rcu() in sync_timeline_signal() and
sw_sync_debugfs_release() to skip points whose refcount has already
reached zero, and release the acquired references outside obj->lock.

Verified with the syzbot reproducer under KASAN in QEMU/KVM (crashed in
0.006s unpatched; completed 100/100 epochs / 100,000 rounds with zero
errors after the fix).

Reported-by: syzbot+cba1a1f459230395a076@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cba1a1f459230395a076
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/dma-buf/sw_sync.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/dma-buf/sw_sync.c b/drivers/dma-buf/sw_sync.c
index 8df20b0218a9ee..dc93494a7eaa8f 100644
--- a/drivers/dma-buf/sw_sync.c
+++ b/drivers/dma-buf/sw_sync.c
@@ -221,7 +221,8 @@ static void sync_timeline_signal(struct sync_timeline *obj, unsigned int inc)
 		if (!timeline_fence_signaled(&pt->base))
 			break;
 
-		dma_fence_get(&pt->base);
+		if (!dma_fence_get_rcu(&pt->base))
+			continue;
 
 		list_move_tail(&pt->link, &signalled);
 		rb_erase(&pt->node, &obj->pt_tree);
@@ -326,17 +327,29 @@ static int sw_sync_debugfs_open(struct inode *inode, struct file *file)
 static int sw_sync_debugfs_release(struct inode *inode, struct file *file)
 {
 	struct sync_timeline *obj = file->private_data;
+	LIST_HEAD(signalled);
 	struct sync_pt *pt, *next;
 
 	spin_lock_irq(&obj->lock);
 
 	list_for_each_entry_safe(pt, next, &obj->pt_list, link) {
+		if (!dma_fence_get_rcu(&pt->base))
+			continue;
+
+		list_move_tail(&pt->link, &signalled);
+		rb_erase(&pt->node, &obj->pt_tree);
+
 		dma_fence_set_error(&pt->base, -ENOENT);
 		dma_fence_signal_locked(&pt->base);
 	}
 
 	spin_unlock_irq(&obj->lock);
 
+	list_for_each_entry_safe(pt, next, &signalled, link) {
+		list_del_init(&pt->link);
+		dma_fence_put(&pt->base);
+	}
+
 	sync_timeline_put(obj);
 	return 0;
 }
-- 
2.56.1

