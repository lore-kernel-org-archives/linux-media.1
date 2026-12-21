Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881921;
	b=Jb1J7goMRMjZDQFrb19icnF8aE641mJxut2ezcbBYqgVGTrsOYHlNXJvPeJPki83kVoc
	 WRnqsiIrwvuJcde23oQcyLwNO4OAt8WtvNdQ2MqVJMVfpuUfwsby3bYs2BUV0aO4MYFo8
	 aBVtQ3PaQCNUzqCNM7DpmsfROk++JwGv47vpQ1++Y5lwNz/Ao7z7OV78RmHVsJpD4De5J
	 jC8uPv2Nq4uSuZElP6r4BqZQEqtvcg/F6NoN9NyUTDO5+ZEYFK7VkrcCyMqUHOQVZ1x4l
	 8s79IT7GjqRDhcZA+Ns1Xn1oY3bezmOjCleuXr9KR+Gm2IZeSOW9IEE10I2CuGuAuCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cz7oSw9n69SeA+2nP0kl7zFlGyE9L/vYDLqwS760I0s=;
	b=CeHBCErkuo+5rk/AUu7mirT2/muK8amFDpNYqaVM0bpOgT0DDtTfXaBD8wDqw2pQnvUJ
	 QP5A9X1aSO/JR72UE3pCfq125gTDQeG06Y9MPskjvpUCTCPfNGqDfh47tKkZJcWyRbrCZ
	 bXTCLWtynT7OXCJYrY4kSQvvCmUOgam5cs8dIg9jSoBh8ZoMbkN2MmX8x+xgYN9jMBMN/
	 U9uzLg+BAhlSgs8TWIySSx6X+/0rzik3TBi+ce+NP40AIAxPfU+luw2UsbOuEZP3lfO/i
	 5Y+RPOhfWSL0+Fr6dVqMVbK7TAYB8vCIWVo/WrLtmlmo21/ovCZaGpn5OSTpp2fkRMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTT0dv9w;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EA3606A690
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 19:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99EA3606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTT0dv9w
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598d65ffddso21767266b.2
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 11:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881919; x=1798486719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cz7oSw9n69SeA+2nP0kl7zFlGyE9L/vYDLqwS760I0s=;
        b=HTT0dv9wrTU17DIT3og9kKoMLk7TNJSTiEXtfM5I0IbTsJl8U9nSuSf9MFGN/06XsX
         jT+ESwuJykxY64uKtS3bcx2hOUaoUMerg1ver08e/KcaCPTyVX1pHumc8xHjvVbXYIjB
         uKUPI6IsJ8EUzUUwL8JGbskSF7SOZXUChmv7M7brTesXgepG2RvmanvSS5IDezx9Kl6a
         1aJoB4V+0nmc/pvNljoiWTkaaueTcV8MPEMKsmKWT/J/VD7xflet3lwmODmRKASRxREa
         sM3MdW85yaqs0J0xggsah8J2E58LiJ5IytHk/MNjF4SEGP8nmK5xrFBm/ZQMmlltH1+l
         sPDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881919; x=1798486719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cz7oSw9n69SeA+2nP0kl7zFlGyE9L/vYDLqwS760I0s=;
        b=m5fbBv2rp1JTEHHkx0zBX5cpUtBz1+mi+Csp6WDCyAr6YhQs23xHvOHQtrHXItuLuV
         o/EK/1TbLbfjXD3KSo8/yBem6M+W77Ic91E6sg/ON+APVbEsugqxgKp4YRlC1dkuaQbF
         LJnLqMclz0aUGTP2Df94fYXpGo2ZO7IbkAZQaKvotdYF6kEb5AMvignXQCae0ohHJCUy
         6ZAG8S81OD8ZBno/6D3QGSkPrLGB58rBix/l38tbA6m3tx3fMTznTvbCStHzoJp7HU6z
         5ru+XFptBEwHi06V5dt1Y/MxXctcgUPu0mFVhkSynUKPwJ4iEVBOFQByenGTb/siAWo0
         nLgQ==
X-Forwarded-Encrypted: i=1; AL+hErHm91YwEsdEKYlMqi9hROkyFHmOPHnB5lMvrXGLKl2p9fol94qhPxkeXjTk5oqY1l0xHHXan59Tg6OOsg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXJU4/5hUB/Q8D5MdjbPeAcMixmhYyQ/l/GANLQ52p7scCNidq
	e5jEV64gl4Hs2VZxC72f3gWTZYBUCMPKZ5AJxDJc0ZdFOs2SDjxL7lbX
X-Gm-Gg: AZFdTZcAKlqemf1c7Q5u2g9TJbGlIVhgS/ywlrcizAL5ZU75077qLFUutMuqMrDahAr
	geNnTmt0baYtAyPR82FZ5RodF9CSBvX0tHqQp4r0SqHQ2XJD9gpmEIMqsNicACrJd746ivLtJtH
	eRoTel/sfg7DJXKLbYBjJJZYQctQWUCz/ss2QwvlMHQHe7nOtVQX1FFTNc9J2M3858fxa6ReG0G
	QFsauft9BgA3wS24CWXkuSDg/H6beH9oo2UA7mLa3Yt9rbymEvsqxaIiSy8RTfaB+dPjaY7XK8v
	76BaSzUVT0Fv/SnaQe6wUH8+taqKAz3D6yYi39XioAbgUkUDHtiXvbJf6SAch++rsgV0Ow2lGzH
	/7ucpTVi9GPYEbwJG6yLZLl+fmXEFizL2Rgh0vPR5mU5FJCTM3mt+SuHNJxvadRkxd1shyc/trs
	MrnsJhumLAvqnRwkEdUwoMZ7lF96rs90vvyq53e9MzeVWfxcssMHvg7zTSK/x9JQRCN8a8ilhzz
	6JXMa+DiXg26ZvJTYuzflRAb6YojCBY15qZ+qqiyAFaT8kkc2xamxkCL1bS/xQzuujDvy0o5O2k
	dbBneWD3c1fHMnKQEE2h5p0g7Ef6D1a75ktBpChQfSJKDT+Mj8nfehtBN007h3sQiEbFUCVEsVP
	Z0REBp+1W5GLyjbK5qnLnc6uBM6HPhXADyh1ZvyTdg3GxC/g=
X-Received: by 2002:a17:906:5193:20b0:c59:a6fe:73f9 with SMTP id a640c23a62f3a-c59a6fe7529mr282767466b.33.1797881918571;
        Mon, 21 Dec 2026 11:38:38 -0800 (PST)
Received: from localhost ([178.214.243.78])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm186874266b.19.2026.12.21.11.38.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:38:37 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: christian.koenig@amd.com
Cc: alexander.deucher@amd.com,
	phasta@kernel.org,
	sumit.semwal@linaro.org,
	Chong.Li@amd.com,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org
Subject: [RFC PATCH 1/2] dma-buf: Add dma_fence_chain_prune() for batched cleanup
Date: Tue, 22 Dec 2026 00:38:32 +0500
Message-ID: <20261221193833.208416-2-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221193833.208416-1-mikhail.v.gavrilov@gmail.com>
References: <20261221193833.208416-1-mikhail.v.gavrilov@gmail.com>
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

AMDGPU can accumulate a long list of completed page table updates
behind a busy fence. To spread the cleanup over several workqueue
invocations, the worker needs to limit how much of the list it walks.
A single call to dma_fence_chain_walk() can unlink the entire list.

Factor the unlink loop out of dma_fence_chain_walk() and share it with
dma_fence_chain_prune(). The new helper borrows a reference to the
starting node so that the caller can resume from that same node.
Both paths stop at the first unsignaled predecessor.

Charge each cmpxchg attempt against the budget, including attempts
that lose a race with another walker. Report budget exhaustion even
when the last attempt removed the last link. This allows one extra
pass and avoids another lookup just to test for the end of the chain.

The existing iterator still consumes its reference and walks without
a budget. The new budget limits unlink attempts only. Releasing a
reference can itself take an unbounded amount of time.

Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
---
 drivers/dma-buf/dma-fence-chain.c | 64 +++++++++++++++++++++++--------
 include/linux/dma-fence-chain.h   |  1 +
 2 files changed, 49 insertions(+), 16 deletions(-)

diff --git a/drivers/dma-buf/dma-fence-chain.c b/drivers/dma-buf/dma-fence-chain.c
index a588f55ea4d3..e5f4b33f91ee 100644
--- a/drivers/dma-buf/dma-fence-chain.c
+++ b/drivers/dma-buf/dma-fence-chain.c
@@ -28,25 +28,12 @@ static struct dma_fence *dma_fence_chain_get_prev(struct dma_fence_chain *chain)
 	return prev;
 }
 
-/**
- * dma_fence_chain_walk - chain walking function
- * @fence: current chain node
- *
- * Walk the chain to the next node. Returns the next fence or NULL if we are at
- * the end of the chain. Garbage collects chain nodes which are already
- * signaled.
- */
-struct dma_fence *dma_fence_chain_walk(struct dma_fence *fence)
+static __always_inline struct dma_fence *
+dma_fence_chain_skip_signaled(struct dma_fence_chain *chain, unsigned int *budget)
 {
-	struct dma_fence_chain *chain, *prev_chain;
+	struct dma_fence_chain *prev_chain;
 	struct dma_fence *prev, *replacement, *tmp;
 
-	chain = to_dma_fence_chain(fence);
-	if (!chain) {
-		dma_fence_put(fence);
-		return NULL;
-	}
-
 	while ((prev = dma_fence_chain_get_prev(chain))) {
 
 		prev_chain = to_dma_fence_chain(prev);
@@ -69,8 +56,53 @@ struct dma_fence *dma_fence_chain_walk(struct dma_fence *fence)
 		else
 			dma_fence_put(replacement);
 		dma_fence_put(prev);
+
+		if (budget && --(*budget) == 0)
+			return NULL;
 	}
 
+	return prev;
+}
+
+/**
+ * dma_fence_chain_prune - prune a batch of completed predecessors
+ * @fence: chain head, referenced by the caller
+ * @budget: maximum number of unlink attempts
+ *
+ * Stop at the first unsignaled predecessor. Count failed exchanges against
+ * the budget too, since another walker may be pruning the same chain.
+ * Unlike dma_fence_chain_walk(), this does not consume the reference.
+ *
+ * Return: true if the budget was exhausted and another pass may be useful.
+ * A zero budget or a non-chain fence does nothing and returns false.
+ */
+bool dma_fence_chain_prune(struct dma_fence *fence, unsigned int budget)
+{
+	struct dma_fence_chain *chain = to_dma_fence_chain(fence);
+
+	if (!chain || !budget)
+		return false;
+
+	dma_fence_put(dma_fence_chain_skip_signaled(chain, &budget));
+	return !budget;
+}
+EXPORT_SYMBOL_GPL(dma_fence_chain_prune);
+
+/**
+ * dma_fence_chain_walk - chain walking function
+ * @fence: current chain node
+ *
+ * Walk the chain to the next node. Returns the next fence or NULL if we are at
+ * the end of the chain. Garbage collects chain nodes which are already
+ * signaled.
+ */
+struct dma_fence *dma_fence_chain_walk(struct dma_fence *fence)
+{
+	struct dma_fence_chain *chain = to_dma_fence_chain(fence);
+	struct dma_fence *prev = NULL;
+
+	if (chain)
+		prev = dma_fence_chain_skip_signaled(chain, NULL);
 	dma_fence_put(fence);
 	return prev;
 }
diff --git a/include/linux/dma-fence-chain.h b/include/linux/dma-fence-chain.h
index 705c4394ac0d..f1ad4c8b057b 100644
--- a/include/linux/dma-fence-chain.h
+++ b/include/linux/dma-fence-chain.h
@@ -120,6 +120,7 @@ static inline void dma_fence_chain_free(struct dma_fence_chain *chain)
 	     iter = dma_fence_chain_walk(iter))
 
 struct dma_fence *dma_fence_chain_walk(struct dma_fence *fence);
+bool dma_fence_chain_prune(struct dma_fence *fence, unsigned int budget);
 int dma_fence_chain_find_seqno(struct dma_fence **pfence, uint64_t seqno);
 void dma_fence_chain_init(struct dma_fence_chain *chain,
 			  struct dma_fence *prev,
-- 
2.56.1

