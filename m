Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298298;
	b=QyPv2BvcW7dO2ouPOj8Sa6SmOTHCN0hIDQoOpK9lkQeBYkO6ObtaigMK0gKV56i5zkus
	 9Ni591kh38/jL3QMfp7ilW7X7PIPdixxfvC1otKEwhThIyDTH/Sx+sbuI6nWzUVqZvGUc
	 TeXKeXAnabHpZ/yKt4o5wezCqtsfHtUNpDRsNR/ZknuGzvhbps3xtAuyLLiql7ps75ecQ
	 IPY2BWOPEYb7eInbob/aZvH5Oi5lNQcnuqC4t4OMvO9pRWbxjg3h5C9myWjRU/lYr6vP0
	 MLdVBwEyTOU+cFksJ7q3/K41OJSWbekLJXoTcmx7CImQUX/B2pTn+F/0n5JMQCW6Vww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XbLWH+VBd8uEE4tXPsCaw4yZudspcvI1edbxllAV1Zo=;
	b=gGDnIYp94kXEM7V2ftT6PLgeEITyCLF5pL82IntcxUs00nUqHBY0/LwQoqCzEjkfKWuW
	 2n3J8iwNCeld7+sat4FlfMRNIFpsJJtwHD5Q9NiMdpvbdLCtTH4OCqjoIxTaRqdksxtmf
	 0EDlQiQlFVteiKnltgby/9Blt8gLnLywjSuckHFTPCuS8inR72Lqs6MN8dHrl8VnmAJQH
	 /9M7jNEpLr7Vaxp5mW3yLCgwPe7k+bH/uD+DIo5h9eURpJNqOCkRjTrhNFTCY9Q2p3zFS
	 PeJFFV6vowyBRTHle22oQDSQV4DLSJNR+0x/fZM3fORxU25Qhakur0DC2gHwLcKg/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqA3tM21;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D32B606A31F
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 15:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D32B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqA3tM21
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so28849385e9.2
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 07:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298296; x=1798903096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XbLWH+VBd8uEE4tXPsCaw4yZudspcvI1edbxllAV1Zo=;
        b=OqA3tM21tQ2EaSItJrBMe/Bk9uhzrMKymtm+4iDdJS6PzADafxSMZt+t+i5HA16eRm
         qHS8lu00ax+F7lLO3cWdTtsrGkxezc4JNGd7Yyy9GEF3D3mD7s+nzqyJaR6ugCqF41i2
         im/GCd64/lgTATBVnWWa02zmA+EApQqiW51+YagO5+QRozio5e4xzWIaKGqivCqnmlyE
         4Wjyry9nFZJHJKmFovIViX744EuMxctQW3xOsxru9GTHdhcM0060iEZB+ZhPCyDetBNz
         piKa3btexPbfMW7X+RJ8NdLXeF4jc4hnYwrB++m4hy5sewwIAV+v5VJhUYV5JLdYLKLz
         O84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298296; x=1798903096;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XbLWH+VBd8uEE4tXPsCaw4yZudspcvI1edbxllAV1Zo=;
        b=hWJGradVRhwm5NXCReje5L0eWx3gLPNRAb+wKZCDn509NmCewBiCxMkoEwDZCYlMZl
         4NyzZ7NCI5C2BqW8I+81Gk7KHoDY7D5OkFYT5RVSv6YoLscnK+g/mWekXnzUc/VYF6vY
         c7gpTSINSO3fKpU4rLSj9p7LsRtyr14YAXoeH+YBPnhXAV9UUREexdd/3R7/UW8ioMU9
         0z5zcyZuUMv8mpDkFN0OGS6W+jifKQDTiszvuJSHrKHKxJjsTfBmjcRJSmbosM72Lw7H
         xlxmhHyHqHBFHTXYREg25LitnCl/sY++dj3+Hrk8EkOvVsNaAGReS5oDv74vEGOL6wMY
         WVkA==
X-Forwarded-Encrypted: i=1; AL+hErE6FlWhv/QWNVfAESomVbAGiULAiImKiZRntawKY+yOrFJS3p7sFLXxQTeydrBgzoV654vHaIUm64ZEqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEQiUh86z8hu357nBUY+Ef9R6HvLP55kV9jFmT5aCKQvpkYyiB
	ghY+REsw5tGuS2fcul2jnMnNW17fWalSH9+R+C7tKFmyD2+h4u/nRMV0
X-Gm-Gg: AZFdTZdnD+fbW9sFaqS/HlRJdsm0GVCAQJ33iOOx+cUd4DyOpWzIYByP2a9JlMnHIcp
	BDQ967MhqDWjNFlKSALdhMNpMTfb4TBHqCwtidvhH1y96L19xxTBSJ1GBYwZ+DASzoqEzKvgjGd
	psLeaGP1i8lYI702M/B37bVJ3rVI+khO4Zv6wXE/vVogvQntFUXVfhQNTLXKo02L1HKuaQtfRIu
	VqKGigEOjB9AFwfqhhG8rbF2LiCKGQjihsR15aC3jNLVrvj1J75klMIH+FAhzSs+EqYmfbIOuhr
	s31qU+IHnkqBLTt6ehclU53zkBQZW394uIrHJ6f5eDZ6lTDzKvPAzppsD2rBsS9V3NSrOrpB08p
	zydkvfoT97rIN+eDrMMR0oqikkQ2wx5Iddvf8LYXVfgwC8LiZdhhOdF4h4/aQojPxKEWZqufvo6
	lKvhB0QArPPqwzoKzsNe9a3dZYPcmG9G6No0e/lTbD+B6yBhJXFeDuhu8JQ5is0Wtewlf89R0II
	ohlOi6lcoE4vHZA1yX264somYB4EsS44h/tslIs5DsA59u2+D4vFMKjH4IHIzBnR1lsmFg4OyLA
	3WQr/G66zi3HDrVys0LtP/z4xsQGa2atNBQchppPbRQlpfQpA2t/E0IooDFT1WykZc+6POopKd/
	VY1Zl+jiRmBU4Zp/31XFuckPiRW8xVGnfrL5n
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr209644625e9.4.1798298296493;
        Sat, 26 Dec 2026 07:18:16 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:18:15 -0800 (PST)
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
Subject: [PATCH bpf 0/2] bpf: Fix retries of the first buffer in the dmabuf iterator
Date: Sat, 26 Dec 2026 15:17:59 +0000
Message-ID: <20261226151801.371978-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When read() fails for the first buffer and user space tries again, the
dmabuf iterator can leak that buffer or output all buffers twice.

Patch 1 fixes the iterator. Patch 2 adds a test.

Aaron Lloyd (2):
  bpf: Fix reference leak in the dmabuf iterator
  selftests/bpf: Test a retry in the dmabuf iterator

 kernel/bpf/dmabuf_iter.c                      |  1 +
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
 3 files changed, 30 insertions(+)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

