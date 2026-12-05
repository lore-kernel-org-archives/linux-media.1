Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476682;
	b=yX39QeNLMsQPPG1UVYqbXZgdU0c5PwAl56DzdI785JSi9t2xof9XQDKGxavWGYJ+qe95
	 QSFhS6qNanPhpABSHe70JjoTsxL6LgCFEDPEbtLC3ApISRceEN4q71XbMbY7SXpqZ6VXm
	 wEJT6oS9NURKJIGXFXM1GZwJ91RNIFYwR/jNfxiHNnh724KquoV/MjqrngC8ZAjRXW9wr
	 evbxElaEu3HeFluJ4yiDfoiGNvduBCCYJl4UpOLcqbN341auZGkCqDKHB6cTWmIPdnQi/
	 LTthqfZrC1Tfaf9DSj4pzkIrd3De4DfcvChQ7XHdrvyCsmE5SKfSsZFZFWtp6GH90OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476682;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RRtFp//JDdJ0NekYiurv2gFBWSAVG9yBnsDvLql2FmI=;
	b=gzrz43tcRDunPKT+G2if1n7haI3WTB2d9RaVQNGNghGfSz1MTYPgbzycvC2fwBp7JdjL
	 WnSWsuVRHnB2169b8RZTTzDLVaVECOtEzZA/ZZzu31pnfVXfD2EDoNXUE5Leu8E0C/+9e
	 e2mpEIOwRXZ76GXkxabnWljcKv+f57NTIjM04jtAEF3A3vflmS4jb4+t3RhmF8vpd0oBq
	 H1ZLoz3x+6COuCbJkS74bWMm4hHk8R0V1su42Ze2YyyN2TuRSgVyEUQiEsd1DBwHwfrl7
	 LWJNgZQDmR20ECIktBGo9XI3jIx7VEDFbeVRa7uvxTNx3iZDcO8ohpGo+wNYqifj9Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=mcZOhJLw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DzJgfuZm;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B388C606A32F
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 13:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B388C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=mcZOhJLw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DzJgfuZm
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 050DD7A013C
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 08:18:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Sat, 05 Dec 2026 08:18:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796476676;
	 x=1796563076; bh=RRtFp//JDdJ0NekYiurv2gFBWSAVG9yBnsDvLql2FmI=; b=
	mcZOhJLwFZ1pzumiZRxF8yc/8hKu3uDsCmPoawMBU/QTWo5m5ubtanqZ8hL8+Xlb
	d/wI2jJoX+wQKm8uPKuThNPZPh5/mEYg8v4zNZam0TTIvmbdTzqt5G0G2bmZ+BRy
	MGnek4948RgajaDmTX+1kbnsRvFmsOLkos/M/E1KrZLNDpb2qTFb8sdzU1heaY75
	O1oZOymIXbPzcJkBuDdydspy/YL0NCqfsK9DMu1zEksgtu+uxPlR8ioHVt8ZsvIX
	0cvRiyXHpdfWdR0uWsb8sUfLNMaizV3gCtqvxTb6NjjgCx9CEHUw6hP29DNRiNBc
	I8ytJN/LnIe0E6p0ItI+1Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796476676; x=
	1796563076; bh=RRtFp//JDdJ0NekYiurv2gFBWSAVG9yBnsDvLql2FmI=; b=D
	zJgfuZm5TPwhOPhWaqtu+vpoY1qa2kVKNJBW2rZrNM6KzuvSNowbm9eHgI5Sd4bC
	FakvA5jl06xhHkv8oqCLGu7S4h0dOZC0qJYeixMDQPn2X4zuvnbldz4aCHZ6uBA4
	sq4sCigXG5gdJqWCy0kHepBrYHl0VbzVH8iIuGHHylPjMwmZcenzEILVWF6dV2KF
	5rhQZ6Fs7ToTSbeylwp2u34/+ezXttSUmYcvJDhn4dgxD0sd72FO5AjBvvD3joI4
	AFRqKCi77LD2kU8LPk+RzdI7puxZyJu+361AoiFKqjjnmc8vXedyDyIkWr4eTBya
	FJFLbz7kBH0EbXB6Q03nQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796476676; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:3pnAIU1hcQSHXorwGLVIT6EfOILUaJ9MCr1tVDMEXZ3HzRB
	ubOzC8r14NruMDYgmQx4DMh0O4Xa2UylqvtxVxBc4h69eSd1iFIIUJVpHyY04AtR
	Rq7z6cl/xX2phbE4Fv4BfpIQ8CudsVMsXVns65QU3SyQjuzeKkXeSQwX3lwtuB9F
	EugvOd58ZHUeEmooNl6i/U4MMy7ujh2wxol0BvW0dj8DCv2LHmJGvnEmdhbGQgJi
	2bDaQDmuGyKlLFB/YmDWHc/z78bRxNyt+jWjPK5cfYdvLi9S0/DywGkTV6v3ivJ+
	Y72ABoVf4PRP9HEEI78Osci41IFE+247Kxe3AXw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JCOwLQ3db0q3S/n/FjDWw3Pl746u5wArPOSiOi6iLdI=:pjixOCtYTtf9w/nOSzR9HpC8cZP4jRXOXAnQ6kp56BI=;
X-ME-Sender: <xms:BA8UawlkIedjYnYajyLnvhOIVsa9kC7rGi57YvJqrJxtbDwy60CqKA>
    <xme:BA8Ua5iQ8EzRIufIHlTbHshrA73msgkjOE4zNZyX6my0Mvbqdgl-OvLi5H-ISTXJM
    tziXBr1mvH0iyCn1hxAsBS88P57Yt8zZcpLXdS-RXhIdtoKd1qQRT0>
X-ME-Received: <xmr:BA8Ua99h1_-irTZTy4nCssp0_MsWCkYf2T7aNN7-cWBsTX1UrkZ_oGZxyg8kN2oESTdsnUJvNG6_flj1c6eapuZs13pzTZ3cHwn9YQ>
X-ME-Proxy-Cause: dmFkZTFamwjzkXpZGPWv8jat5OtU4ZwBYmwtMmipsaMLOBn9sKAyLVzqJE9Uz7TGfcclQb
    i6kmIiA9smMyqp+V5JfIVd1MC2a3EgywSE7KsV1AID/GuvH9EmtiMty9CS7XYRLWDVB/26
    SnVIXMdEpuK+xVcavS56VyivQIgVRdNx0DyRa7z2f8XEzBFvBbF+PRuz/ePajdRClPaPyd
    O3ISzADmWAljGmY0MOX6O5we0SxuYzOKic7k22TRcjj19v83Q3IYoI/VSTxYatQI+axnj6
    /fExUElWQUSk3JhWRRwmAK2b8acc8UFgTrPujUSezq/MzkRU5VehWP/7CnRSN0aOSNExep
    8/NVYFJgKf2sowE5H/MLnad0ClAAI3wJ1J/69SQe4bpZxT8NSxUqKJKlRcXJCgh82HRmaV
    B6eZOG3GRbYMPau+IMfqEUXPQnkD+JvjS2KajQKc8TiHyF4Ly2rxaR63Ct5Tri/DVG8vS0
    KQriKah98X27PNvVf12p/ddrTw8BOrP5qBRM088qjKQAT+8q+Sl3fyhEneiYHRLh18bkGY
    f75bptAhMJD8R74bauxTVDhQxl32TSjZnRf2a9IogabHkAuSc27R9nSlndb+08wOdUJeGn
    9g5hbcXcaVu2xH8zUr3iyZYMggK9hqTUS4gAiyxd2IyDwgqfUwfNq1M7/Kow
X-ME-Proxy: <xmx:BA8Ua0okOBzBW3TKllram0Kw04sPXfdu9lHfv_aN8f2i4nI9nqsBaA>
    <xmx:BA8UazNEgnEZ8o55U2Wdjl5PnyDwfSJt8rjyfcc65_kIYotxYIKzmw>
    <xmx:BA8UawSAuhPfJsQyyD-M-VMCB9Xt63ZgouqlbB2AZTKjKJHslgR-3w>
    <xmx:BA8Uaw93742OZwUGexLKX_EGXe5jq8kYOFaP1i9ZLi9Crc8Sr3HChw>
    <xmx:BA8Ua2xZbhW0jj9kn_hGCAhG__vYGCq7o0l93uz6aT0hd97pNeqb9LEV>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 08:17:55 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Sat, 05 Dec 2026 14:17:09 +0100
Subject: [PATCH v4 4/5] drm/gem/shmem: Initialize private objects via
 drm_gem_shmem_init() too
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
Message-Id: <20261205-rust-drm-gem-shmem-imported-sgt-v4-4-f6ccbdafbb76@jannau.net>
References: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
In-Reply-To: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Janne Grunau <j@jannau.net>, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4487; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=pjixOCtYTtf9w/nOSzR9HpC8cZP4jRXOXAnQ6kp56BI=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmwRvod3fCdZJf1s21y3MmvqlsO5u7Yf3njfQK1jS5P71
 z2td3OtOkpZGMS4GGTFFFmStF92MKyuUYypfRAGM4eVCWQIAxenAEzk92qG/7WL9Zae93s406Jh
 R0PhCSP2nh/OT3RZRYLTDetrvmceE2X4zf5+x6HjMW1+p1dOfsGeIVTwdrpQWM3luzqXWTQUv8x
 N4gIA
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

Rust drivers need to initialize private gem objects when importing
DMA-bufs. As with regular objects the ideal way is to allocate the
object in Rust and initialize it via the DRM gem shmem helper. Expose
the `private` parameter to the exported drm_gem_shmem_init() function.

Link: https://lore.kernel.org/rust-for-linux/20261118114102.490384-1-aliceryhl@google.com/ [1]
Suggested-by: Alice Ryhl <aliceryhl@google.com>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Signed-off-by: Janne Grunau <j@jannau.net>
---
 drivers/gpu/drm/drm_gem_shmem_helper.c | 34 +++++++++++++++-------------------
 include/drm/drm_gem_shmem_helper.h     |  3 ++-
 rust/kernel/drm/gem/shmem.rs           |  4 +++-
 3 files changed, 20 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/drm_gem_shmem_helper.c b/drivers/gpu/drm/drm_gem_shmem_helper.c
index d654a22a30de..7042d59ef86d 100644
--- a/drivers/gpu/drm/drm_gem_shmem_helper.c
+++ b/drivers/gpu/drm/drm_gem_shmem_helper.c
@@ -51,8 +51,20 @@ static const struct drm_gem_object_funcs drm_gem_shmem_funcs = {
 	.vm_ops = &drm_gem_shmem_vm_ops,
 };
 
-static int __drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_object *shmem,
-				size_t size, bool private)
+/**
+ * drm_gem_shmem_init - Initialize an allocated object.
+ * @dev: DRM device
+ * @shmem: shmem GEM object to initialize
+ * @size: Buffer size in bytes
+ * @private: Object w/o GEM backing store if true, for example dma-buf
+ *
+ * This function initializes an allocated shmem GEM object.
+ *
+ * Returns:
+ * 0 on success, or a negative error code on failure.
+ */
+int drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_object *shmem,
+		       size_t size, bool private)
 {
 	struct drm_gem_object *obj = &shmem->base;
 	int ret = 0;
@@ -94,22 +106,6 @@ static int __drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_obj
 	drm_gem_object_release(obj);
 	return ret;
 }
-
-/**
- * drm_gem_shmem_init - Initialize an allocated object.
- * @dev: DRM device
- * @shmem: shmem GEM object to initialize
- * @size: Buffer size in bytes
- *
- * This function initializes an allocated shmem GEM object.
- *
- * Returns:
- * 0 on success, or a negative error code on failure.
- */
-int drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_object *shmem, size_t size)
-{
-	return __drm_gem_shmem_init(dev, shmem, size, false);
-}
 EXPORT_SYMBOL_GPL(drm_gem_shmem_init);
 
 static struct drm_gem_shmem_object *
@@ -133,7 +129,7 @@ __drm_gem_shmem_create(struct drm_device *dev, size_t size, bool private)
 		obj = &shmem->base;
 	}
 
-	ret = __drm_gem_shmem_init(dev, shmem, size, private);
+	ret = drm_gem_shmem_init(dev, shmem, size, private);
 	if (ret) {
 		kfree(obj);
 		return ERR_PTR(ret);
diff --git a/include/drm/drm_gem_shmem_helper.h b/include/drm/drm_gem_shmem_helper.h
index bcbb92f3fe9b..60a09a3289a7 100644
--- a/include/drm/drm_gem_shmem_helper.h
+++ b/include/drm/drm_gem_shmem_helper.h
@@ -107,7 +107,8 @@ struct drm_gem_shmem_object {
 #define to_drm_gem_shmem_obj(obj) \
 	container_of(obj, struct drm_gem_shmem_object, base)
 
-int drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_object *shmem, size_t size);
+int drm_gem_shmem_init(struct drm_device *dev, struct drm_gem_shmem_object *shmem,
+		       size_t size, bool private);
 struct drm_gem_shmem_object *drm_gem_shmem_create(struct drm_device *dev, size_t size);
 void drm_gem_shmem_release(struct drm_gem_shmem_object *shmem);
 void drm_gem_shmem_free(struct drm_gem_shmem_object *shmem);
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index bb96b8ab5196..41f31adb2371 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -321,7 +321,9 @@ pub fn new(
         unsafe { (*new.as_raw()).funcs = &Self::VTABLE };
 
         // SAFETY: The arguments are all valid via the type invariants.
-        to_result(unsafe { bindings::drm_gem_shmem_init(dev.as_raw(), new.as_raw_shmem(), size) })?;
+        to_result(unsafe {
+            bindings::drm_gem_shmem_init(dev.as_raw(), new.as_raw_shmem(), size, false)
+        })?;
 
         // SAFETY: We never move out of `self`.
         let new = KBox::into_raw(unsafe { Pin::into_inner_unchecked(new) });

-- 
2.56.1

