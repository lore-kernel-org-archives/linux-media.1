Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298306;
	b=2WPpLHbTkjv75ilcs7EzYOH8m8Zky0CHkBohgEVTl0CW4T6nKSoVebrxXUhbX39u46iv
	 2Jn0V5nKUnx2FFjWCCSbIHHSXOjxhiLsT7YUDNvw5g23cAr12+xP6UedhhnfGf8141nLB
	 /XCBglgC80fJSsjXV21W+9coiQfZP9Kn5zxuV8VGwR140gg57vadh9dX9JSr/kuz32ItL
	 9lxSA3QuleEr3bR9nH035JSpQ37Y6XvI6ZqR9Ip73senlwUE/rGfdK5gHV85eWo0KSKn3
	 gs8SA6D0LxRxRbMiFQOnxnGZuqvvVunmFnb34hw/p5TcDDwGepNGZcq5tRA1JKSwgQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yceWTYATR9LdGJ6lfOdleQrVSP8gjFmdZv/Ri/Mp8DI=;
	b=5mzTj2PbO8iOrOR944OW/dldP4gHgol7bA0M5W1DWQt8plWhSqSiFqAicwdrWX/a1GMt
	 Lj/By4YcWBw/nRVaklXbspJ9nIIET4FPCv1XAhApLpvdNvZ4nhqKuUrCjH9gciJKtn+ag
	 H7YSEuQ4MdyN/LDyTa97MNAyZGqHK2i3pWC/rusDrNmnNV2C0/bPHg7IOrgQhPkFghsoT
	 IvHyWrKLKpVEYdfem5zI+6KZyZDgAehKajHE6FDo3fzuJh5lZAA2pNUEM3zQiDu7B/Qhw
	 vIvnT3KRcc/LEO8TzT11aq7h78ZJp6nMtjBdejZ2fDK4ntWOcHpALFVeBBS4TRnYRkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFgReAe8;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED81606A321
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 15:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED81606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFgReAe8
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so28849845e9.2
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 07:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298305; x=1798903105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yceWTYATR9LdGJ6lfOdleQrVSP8gjFmdZv/Ri/Mp8DI=;
        b=BFgReAe8uYmXcVlXy02uzMSODQQOMXTRL0PfGry8+EzzMLgL43bYJrox+S3V/mJuYY
         dqNmX92xtDVfhXRAAzZbjXeLVVzFtNGC1HxLW6FVuFJelGmpNnxAAY3JwZw+k6QhEMrG
         QWpjLaTVpHB1x0VVdd0VP+bP8HsECxD9fHXi5djohrCyyHuPR+Yum9qTC5bwzzb9b+un
         BpfjficEHnsHo7WQfYbdGd+XmJpQlU/5l+LaXYVOdQyUTPaN8N6Og0yjDKJKDyNNt2uo
         4wmhX6z1rwvY85nIFgInIaqJBkiSz0enNU402U8yuypJUEPfz/oQJ3+3Ddf+vdLSpW7f
         gzlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298305; x=1798903105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yceWTYATR9LdGJ6lfOdleQrVSP8gjFmdZv/Ri/Mp8DI=;
        b=PD///e+LwxiZLvcSGgaxruQB2kwjNOLYz/NwNhWV2cmxqeEgeWoj49ugH11I+JttHh
         Qg3xiS7cFXIM6pCNat8WmNMYUbMh+IRT/MvMN851JFT0Jn5ZgYtmIO+ah4Ek9Sc9cQGb
         S1HEF2hN/RGj5tedl/X7YxaIrHHvEk2T2HMneGj604KhN0ZcN9zbZm5NFh+a2/QN8tAg
         DFRq3Puh7KMqhDz73GVvinbjxtEzPI/8nqJJtr+AYO4wOIYIOwHRj/NkZphmbcqPVdHA
         FJj/PEXrg/bpJLIzkGtNX09Yn4nxq4UCpaLKJIAeMmeUPLsX+fcpeV19u17ahK39jiKw
         JzhQ==
X-Forwarded-Encrypted: i=1; AL+hErEy0V6q8W9jWIf5NfUAYJQ6hybNhfromjf/F9HWzVEHVpj4TKpX02Vnvl34iKtx0CtR/3idyKWNo9/MYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHd+hKAd99Zg4L3cZsrt0BS6iFiQ63oqpn3HHPNJwJTx/9HSQiM
	ZdfpiFBhKkxmux/arC73KE5Yg5vagprf/WzRYtznT3tET0fP4I++aQiO
X-Gm-Gg: AZFdTZez0lcntlDqcvMQHI+2b0MTU5P4mDvY43biyTHWCOZoVGLfS4ktj6US/I+Jcn0
	TLaADoBMicFlIIL06dgVrHRfid+5duxrAcBztjHAh8thWMa/6dQMATqySz8H3gZEE0tk24/c3Mc
	+dXIPQh0KAoB2V+JC4Zv8W1qgfpw8tiMekmQCWWCBDe0ECNecvfuFnlY7FFb9NWI8XFw83dBWVk
	b8wrUJLidOMKirb47wfhgpYu04RNyXWj7e/0oG3r/LMlUCnnCLDkV3H5CGbZcCr1EaWXiBTBq5l
	CIt6iA1Kp5nIhHER4Gmd/lV7K2G+2tcQUJrh2+qxzR5VW7O/zq8VxhE0PQ/2k2RxndC59tI6VUV
	+edFKikyETOTEy9wEQ/k0EIvT8P4QqlVBgz76i1d0DwdLaHpCkFAgHBSfGmX4lPM9V5aYHapDPd
	2/fTRl3rUowyBiiznhMqbRZsIXej4euFOWVS9msKe2oiyUyN3gSA9r52WvxUoYqorZkR8RoLfM5
	fuGSrP756l/mRjY+gAzEN60C72AKC5IbYw2tMz5Re13m1dg669vzRahjkfebvkmYDadbURppQKK
	xxMN+uTkdKmT4q4doBS+WezD0fzXq7anJSF6FOScT9qt6narfdQBHTgnDI3F+jnuWdb1teayfgq
	akNz3irGT4MOkR1+nLbSq0X6oQHhHKrYbioAV
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr257561875e9.17.1798298304918;
        Sat, 26 Dec 2026 07:18:24 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:18:23 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: "T.J. Mercier" <tjmercier@google.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sumit Semwal <sumits@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Qiliang Yuan <odys.yuan@gmail.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
Date: Sat, 26 Dec 2026 15:18:01 +0000
Message-ID: <20261226151801.371978-3-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226151801.371978-1-aaron.ilift@gmail.com>
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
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

From: Aaron Lloyd <aaron@iterationlab.io>

Ask for one retry of the first buffer, read to the end and check that the
next read() doesn't run the program again. Without the fix, the iterator
starts over from the first buffer:

  subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
      runs after the end: actual 5 != expected 3
  #135/5   dmabuf_iter/retry:FAIL

Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
 2 files changed, 29 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
index 1a5dc1adae73..f6f1acb1623c 100644
--- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
@@ -265,6 +265,24 @@ static void subtest_dmabuf_iter_check_open_coded(struct dmabuf_iter *skel, int m
 	} while (bpf_map_get_next_key(map_fd, key, key));
 }
 
+static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
+{
+	int iter_fd, runs;
+	char buf;
+
+	iter_fd = bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry));
+	if (!ASSERT_OK_FD(iter_fd, "iter_create"))
+		return;
+
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry");
+	ASSERT_EQ(errno, EAGAIN, "errno");
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end");
+	runs = skel->bss->runs;
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the end");
+	ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
+	close(iter_fd);
+}
+
 void test_dmabuf_iter(void)
 {
 	struct dmabuf_iter *skel = NULL;
@@ -315,6 +333,8 @@ void test_dmabuf_iter(void)
 	}
 	if (test__start_subtest("open_coded"))
 		subtest_dmabuf_iter_check_open_coded(skel, map_fd);
+	if (test__start_subtest("retry"))
+		subtest_dmabuf_iter_check_retry(skel);
 
 destroy:
 	destroy_test_buffers();
diff --git a/tools/testing/selftests/bpf/progs/dmabuf_iter.c b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
index 9cbb7442646e..d4da81d52478 100644
--- a/tools/testing/selftests/bpf/progs/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
@@ -59,6 +59,15 @@ int dmabuf_collector(struct bpf_iter__dmabuf *ctx)
 	return 0;
 }
 
+int runs;
+
+SEC("iter/dmabuf")
+int dmabuf_retry(struct bpf_iter__dmabuf *ctx)
+{
+	/* Ask for one retry of the first buffer */
+	return runs++ == 0;
+}
+
 SEC("syscall")
 int iter_dmabuf_for_each(const void *ctx)
 {
-- 
2.53.0

