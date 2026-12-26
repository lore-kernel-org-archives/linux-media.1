Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312764;
	b=n7p6TQ3OL6TQV3nBLlHvEZA38l8K4fKY1PjNlb+CpRQs74IVdMTH5nKo9yFrxDZZgYCF
	 lUPLBLchoM5b9PeyMEgyJNZCaqMj9uQ9wn0nvMB81P6myyZxnHg4EhwYNAx/ElYqYU8/q
	 5/Zki6Urun4wrNgI+w5R6ej5+x8MQsa/f+j9gCe4DBM+i9pUQAXPW0OZjMwL5ippqh1OW
	 bPPPPn6HxNjZxg1wjnHhrJVi0uS8PJ7E7nbaP9pbkijsSvgB4E/36R2DLNPSGHLDGIvYI
	 FnNPuM6yGOGHWWHebDcEGxf8RUbDGtlcOb3qfo7aDdnDroSxb7klRbjgx91Tbm1+LwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hPskjxUG1/wO+AO27jqqSF/ILhvMwP9Tjg1/Kp9Nug=;
	b=STvZugg6kIi0/F2CJEiUtfJM2U4vkxvOzHarHBBu7xD/7uvaYRzjwyTSxcy5COoBPPJ5
	 sJD8lbWkBZdQWoh/V+pUdQxZdMYEAm5GnaNweWiK6aj8Uk6XzoTcYCfesEMgj2ikTeFWj
	 MeDF0r3llTYFu9x1Fwm/4t9U69Gq/m7IKuPAjh71mcl1ZsPTnOW9WeIIT6+pHu3/PyhZn
	 a9+bTu8givC1R9KXqyzSJ13ljCvc5lejIVWPmxJFVx6APL/k5FoGfDuLsMhctnpVSuSPq
	 Bg1rpfAAk3FcE75CaxYZ9DzzHlTKRaAJlyZRqct0t5r752HsdxNLIcQPnWV1qm4KfJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvxQAHd6;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899BF606A320
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 19:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 899BF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvxQAHd6
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so2579353f8f.0
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312763; x=1798917563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hPskjxUG1/wO+AO27jqqSF/ILhvMwP9Tjg1/Kp9Nug=;
        b=CvxQAHd6fcLBw3KPoNJ1PIil30qf5M2QzYD8mimwyPIS/fzS3tUf0HP3jlqmkbIEWn
         tbMZr69SaRGpOcoFmTdNfYvzzf0PLJWtspQJhLrWrsylFzNjtsoyP4L/99FmL2FXEfOO
         LbjxPlh77H5M/A8FWAv8j9mpuLBZUGTgDKD9exAglcGmFEXCHf0+aL3yP35pf0CAfeFg
         4UiNO2dKwcOrZ9nwwBRQ1z2Q4M/ZhuKhfZm6VfBCH5zy+9s/tWRsWZ+qKteYvLmzXgLP
         Cs7B652EHQfd1wcXsCivga2U7XoT/8EF7l/wnKINused3hWNSITjCpj7fPM+BPpI0H3d
         YPQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312763; x=1798917563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hPskjxUG1/wO+AO27jqqSF/ILhvMwP9Tjg1/Kp9Nug=;
        b=bp+7O2wVJBlIg3zN8++r830MzvxzFzIgsKZePeyN/qVIiKi2KIud4N7nsNG76QNBU/
         JKPG4GPyFc7J3dn8wlNKmYFFURC0OnZG5Pu2ifHUpw/Aypc+poaTHoYNxzw7kcnS4ho9
         Wbq9lvVt8gQfzB1YjzyAAyu99MXDx7KEijxr25KvF/ck4W3RNeKfrSuVsH7j86LXFbrI
         NYI8MALFhyDIsLisqVcWHw2g2hge46UzFQgZl/rL5RFMuHWCnMeBT9aOHpQJZlZ/Toad
         ExpPBGC0g2cuIdnSPS9Pxj7ZIwbS1qshu8V/0cefX9WWCE9hCDF6ZgTQuNrJc2jCID+W
         t/fA==
X-Forwarded-Encrypted: i=1; AL+hErFw6quY0tL8/CR437luEPhfaoSpLr1/iUGiC/VjBn0Sf+RBrAJZc22D7Fdr7O4G1Bsp+rsNwU34ev6w+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFv5jdNCr7DAYacHcjiW7IZxQoqHdLqvi7DP7kCuVrC3xv0ng+u
	hHQGkgjsoBpvK6O6DGb/cAoZa1Ta97llyn7dtlfvu5BaKVFg9iESV+zJ
X-Gm-Gg: AZFdTZdbXw1v37fO4MNzSWlWlBUhlsRmLySarcH8WXJB7D0+XuKHGicR5RWUOc6NC3n
	hM3mVojsfREyJuvt8bilZjr6pIrOLTKYsFwOMWtmNvmC6EYItugsQjwUQicKsSvky8FRIitYWgy
	jTBMSYNKhMTaIcRZ57K9Qn9K2o2OCGsS5OGdFfTMZUe8Si+TMy9Qs8Krfbqt0HcBNL02zN6hQ91
	2+kLb5CfMVPGmlRpV7T0Imx/b7JCpLcoUS5rk7KuDk9mF0FuVrSLvtczpk0qPqk5n2h5nR9d8IM
	AdxFF6zXG3N6x3+MQpxfwAm2qvDk0+DroonmiEsfyWp7mcphCH1mdOePpj0litQjs7Pw+NzVEbv
	TTw8gbljWz1ELlJhU5SjRo4vTItfrl6D8f2xnijj6DUZBxIBR3qdM5O1ptJZTujdUV/hm06WVgC
	uwJ2b1nZvXwR9in1BHMFM4Hh2nOW+HG+/Dss7NSz6p8/Ce9uETZtAJg2WmrYXiT5ho4xh8VAA1w
	jJXFh8Nmjn5LYeUSOUuFZBfUUpgJs6GtWMgp4+BaaMIsCGX294VxtITIBFFX2EFZc6i1kF0OCzx
	axaMoiSbyjjkm88juxE9uv4GXiaXixmySqIz6ecZo88gv7SF/u0vccgS+lRSBeaaLHU2EvGOVag
	IUnuXpNsVkRv2nE60Cxr9wJ1P328TyFJiyMPaTGAdlBDgsKgF8soAr1G9
X-Received: by 2002:a05:6000:2403:b0:4f1:5df5:4801 with SMTP id ffacd0b85a97d-4f15df54a37mr6358231f8f.17.1798312762845;
        Sat, 26 Dec 2026 11:19:22 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:19:21 -0800 (PST)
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
Subject: [PATCH bpf v2 0/2] bpf: Fix retries of the first buffer in the dmabuf iterator
Date: Sat, 26 Dec 2026 19:19:04 +0000
Message-ID: <20261226191906.37326-1-aaron.ilift@gmail.com>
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

v1 -> v2:
 - Patch 2: Check that the retry reaches all test buffers (T.J. Mercier)
 - Patch 1: Add T.J.'s Reviewed-by, no code changes

v1: https://lore.kernel.org/bpf/20261226151801.371978-1-aaron.ilift@gmail.com/

Aaron Lloyd (2):
  bpf: Fix reference leak in the dmabuf iterator
  selftests/bpf: Test a retry in the dmabuf iterator

 kernel/bpf/dmabuf_iter.c                      |  1 +
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 23 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 ++++++++
 3 files changed, 33 insertions(+)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

