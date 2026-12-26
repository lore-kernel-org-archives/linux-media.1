Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312768;
	b=tf7KJ+XU8SIstcuR8gUt4MQ8FD4p21vaQMnz/TbBKA1k1KOeWrYyjTlINto09lbG4gz6
	 bE5LFFZzeCyXqt6volS2MqHrnz3FqQZs0B6A9l2Ww14QctES3g44TfIEKR3mWoxheMxj5
	 30tBGP9y5Lb8UIuxsgaTudzLtfhBcvHKLuk21TP/tc9vi5XmWGPyGNvj7xuEfR6Fb/wTG
	 i3cf1LntHIOkrvJakRN2fYqhsvm88i+kD+sf394MDB9gPJx/6H4q3msAO2hInHhs4M185
	 qk3KhxFhw5z+I6+x88HgMbGN1hdLseOERGKJhSFMXlYzN3V7uT9Hv/49pq3Mg7SwMag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swDOW1kNwRWCGqF+fjz8HVQxk/+Ih7dhq7DXFAtGzEQ=;
	b=34LsgCXVbmu2Y2Jnp4wkyXNSb2XYrIqxlVjDZeUwV41tMOhkw3E+Jvj88c1lJ16LLi/a
	 RlMhJ1KpbZaNNVO0BrGA59VrIRVuKIp0x23qdyZYQ4Xqzh+iInXFT3NmNGAQFROQTtpFu
	 N3P65U56OgtQYuU+q4YZ2ve9AUw6NH6aRSpUe0LbfMgnwWYmGSokPT64hZffLIOD8G71f
	 0a//zFLaaOKqRvpWm4w7PPuW5yst6BhwiG8KBXoZb1fcGI8eVbxzKVH0OyGBejq2SAPyI
	 NW70EzgX+zg6Q4WKJ+LaA5BiTNnS2L2dsJ442KLgJrarkSubahTPPG2+zAfV5MKqJvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlGNOEJd;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B18606A33E
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 19:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B18606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlGNOEJd
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so2598974f8f.1
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312766; x=1798917566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swDOW1kNwRWCGqF+fjz8HVQxk/+Ih7dhq7DXFAtGzEQ=;
        b=wlGNOEJdGvF43q2ejiMdefsDePC6H3s+ZgOJkCZYuYFGxZkt2DjxWUDUm8Rliu1ukG
         dQZFVedK8i9cADsqLQ/cg2UZFcQWlczHDkenGdK+eaqSMfJVGeyPWtcIddkDrHG0MXB3
         a0Wc02L+ogdHyaec1g6L/TpQ2cUNMUUnIs8Go3J6yByQcqr4AZGxgBjlzszQrz1VNCNF
         STf1ev6+NvB0sVSuRkqKJhkeLasmJnlicGgTG4CDCNmoHQXeJEEUu8/TFuMetpKCboTN
         sSMo1vzLxxfvkS4/8pVbt5FGcg2IjQtn1QfP+TiwlMw0uiGnkghdDFn1+R3EXL0Iy/Uj
         Imcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312766; x=1798917566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swDOW1kNwRWCGqF+fjz8HVQxk/+Ih7dhq7DXFAtGzEQ=;
        b=D0iH2qtKHE+TEMnXtKzfnOX6kE6ypwkHozedMXUvZivrIDZFjw2WIzQnYnc1dsuoEX
         CWNFx9H8qCzrUJP0357RiMOHtZ3tyeYv55Gb8dHSW8/DTK9YNKwt/RLCrW2l1lQfyI6Q
         35PykHhjnPPJLpd4+OfDPv/mHJHpKNInNoKoNLqnNJqq2C+um1iM0JFCCIJ7eyaSsJxF
         X7g49ZXwWg58Ck9xOX/ozuKCP31g+9y6qeItpDYEVoD1DKgOI6xIjD8CXYCkUpSvoBil
         R0SIwryc5wDOKbzr8LFN4bybLj51qGeiM4QNr1FgN+7msEzoV2HTtIym+0X0PBG5HJJz
         pvcA==
X-Forwarded-Encrypted: i=1; AL+hErHVkbOkfgT1fx5awTR/xo1cseN6bRxLAtOhM0QswQahWN7Luc/iLKYhyKA1P+oFf4/9fC7+w9g9WG/UQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwxy458UgDQ6e5GuxSHrd1cR5nYzfmCKuz5/ncCSZDb9RUXeqg
	jJU0qCMskTutiMahSb40d1SD4Jbbr6B5f2pJ49mUNEsYSLyD/lQiDnTa
X-Gm-Gg: AZFdTZf8nYSA3u3uZp1lpE4E+Jowltz/4exYgULPfb/4svqPJBriPDg/TATJMsDvA5G
	tEGJlUmzHwFSo0Y1yINcSJFHkBVFUpw6fm6Lfw6jiERAbY9Po0of2bHpjDrNSEGNvZMM0O3yzZg
	pMFOImmQL0cIdOzNUlYHuftmnx7zUm3xOqyLuS/NNPH7HAbh3eciX+f2Zw8G6kyNMBpSFtv9igY
	8SqCQtjHkNmE/Aqb0cRbKVBS2rqTM1tia/sYimc9MHJx95E7sLYBdKEscGSPS7p0lJGOQLF+Fyh
	DhL0Xk9qEE01JUtDfhxUwzTo1oaDPdZo18NFcXsD+rfskHuvXVa4Jx3mnkIVPxWhjWJ1ZI1+HiI
	I94AeFR/3ldL803fwjRBmHYeMi02mlfhRxgHoTtTrYrFEBvGDtbWeI1RHhunRLCMgzZRpy1fbIA
	UJkRiT5IVE0d/VaLc38VaZot0VL0EEBYgEha18+1dxcoeEkoK11DvNuic/wYintGZCkA3cpGQ05
	Ul4FdtItWrdnW16ruQz5sjuxIZTddK+BQdO3pH/JIDtW7k43EbnYCtyKW7seD7y74Z3TlHKsSty
	Go7/CVeZa3NjgCKaXydWq+0PtMzo94A1SmvOrT7c7hf4nb3+IFj6qm4qFMKdhr7eRFQtbV2C8NO
	WEiRSJqS/XvtfXHxjctXkwzHc2wG8Z/kAnk0=
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr198516745e9.1.1798312766431;
        Sat, 26 Dec 2026 11:19:26 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:19:26 -0800 (PST)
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
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test a retry in the dmabuf iterator
Date: Sat, 26 Dec 2026 19:19:06 +0000
Message-ID: <20261226191906.37326-3-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226191906.37326-1-aaron.ilift@gmail.com>
References: <20261226191906.37326-1-aaron.ilift@gmail.com>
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
program ran for all test buffers. Then check that the next read() doesn't
run it again. Without the fix, the iterator starts over from the first
buffer:

  subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
      runs after the end: actual 5 != expected 3
  #135/5   dmabuf_iter/retry:FAIL

Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 23 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 ++++++++
 2 files changed, 32 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
index 1a5dc1adae73..0b552f6ef599 100644
--- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
@@ -105,6 +105,8 @@ static int create_sys_heap_dmabuf(size_t bytes)
 	return -1;
 }
 
+#define NUM_TEST_BUFFERS 2
+
 static int create_test_buffers(void)
 {
 	udmabuf = create_udmabuf();
@@ -265,6 +267,25 @@ static void subtest_dmabuf_iter_check_open_coded(struct dmabuf_iter *skel, int m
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
+	ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs");
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the end");
+	ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
+	close(iter_fd);
+}
+
 void test_dmabuf_iter(void)
 {
 	struct dmabuf_iter *skel = NULL;
@@ -315,6 +336,8 @@ void test_dmabuf_iter(void)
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

