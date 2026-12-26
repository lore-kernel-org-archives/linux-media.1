Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298302;
	b=Uwby9R4NcdX+QHfRm8bcdqYZV0+8YI97s/0wDRs9xA2B205Z8RVdUNtiHMXM71NojJpM
	 oVLIjTZPIYVIgn3+A2ju+PBjZOOFLHR1kkeqw4ECbhWLE6kdB1ilXm4mdOHZZmMfpl6cQ
	 4am3SK5OlsrCyeTY8WljA19Jzq2RPIWvlF81EXdI+Xitb5NPuuVbsJkrTFmBQHWObi1rR
	 VFE/R66BHRD1Mit85p1qwX45jr+qURQKuFQ4lrWXdNI+khPB1n6ZJZxSzimpZC7QNlQLd
	 nj4Wbl81bXg5q6TcInPmpcqVJXKm8QIZPH3NjrqlyFZYz5aM0J+/VJV9evm+/XJC6hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yzvpG1OTgpylyB+xWAPB3VJ8W/LT/Gojjf9SU529NRo=;
	b=lbqJXgu62yVAf7a52bQqNojSd3kuvpb/oAPfynQ52XR/qWA3XYoXHOgJ7K0hsmhrsLIo
	 ywrOc4CmCrBYcKDK8A0COHuvkY+dhbN+m8GaD04WBm1ttM+qOmnwmhtw0z0tHtH59LYe9
	 4UUqo7Ovzh6+1KXN70Sb7E6DMks88ujMAc9kIuSAX4C4kJH9iwWUqkI7BK/oSxuaiiTAW
	 nUTZapJSrMREq8bJMDbTLcAE4ZmzqL+tEucNNKe7K7XVxknoAJtpxWDGAEoBVecdlHFav
	 HNSTJQz9W31Y0Ad73T91AftUkenrJrzyB3dCnUCt0pD/xF2QNlPoIj94V54U/m3gR8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03UIDzvw;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D46606A31F
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 15:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03UIDzvw
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso35359405e9.0
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 07:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298300; x=1798903100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzvpG1OTgpylyB+xWAPB3VJ8W/LT/Gojjf9SU529NRo=;
        b=03UIDzvwp4yV2S80x4Y6KzlL3a7fJklvKbe5ySbGnNriZlrHBNi2P8HQqFGzK5swjk
         BqPfQJPPykHD2mpkIZkVNaFyX3g8LH4hwwijkmdbeDynigS/AUTWWJNQ6/FQf756Zb2G
         KdxfYxyiWnCqP085P/zSSoEBa7nGkFs2A/kTfUoT2JidV5Q6KTqHDdQNu4ZtT6kU9Wha
         wH9pRt9dgfB/cTiejhwfpADrxOhfJN4kVs4OjiuVOrGdgtDVEII9TGiNBvMBIC3B4Vk9
         0pvsOs4H7LuFTBKa3/7lcyIuiY9SeDsmGuLUEiRlm7JNUpTxr5J/IbSDMTWttUxxXSer
         TM6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298300; x=1798903100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzvpG1OTgpylyB+xWAPB3VJ8W/LT/Gojjf9SU529NRo=;
        b=eD7PwNyzUID/6wAh1aXyuDvZZuGQwf/GlGHdYs4Fgd9JXW9F1cN9s/wl4XUf/1/Hox
         g4tnqz8B4LSE5Wg4ppik9Uoq6FAs6XbCJQOmbkB9oMCghvWl5bnFlxom6zC2h0+jfwOM
         T9oSwbkVb+nbNsNXoH1k1ToHkaawtZNqjEtWjLb7OVFhpOaEOIzJ2hdwhWxZB7yV3tgk
         IsHZmwuT4Clbn/nNBmmLvR/m7iCy/c4VnEdaKtM3ayjS+592kAz/uPQo5nGbwlK4TCQX
         bvvqojNi9q68L6B/q6+BK/PBL3xupn9zZigN0ZQ6W8LngbNNw6Lt3//R+gxMH3CxJmZJ
         4fuA==
X-Forwarded-Encrypted: i=1; AL+hErGYwIZyrvna5NkB/WzZEJe2sJWW2PbDeK/xL5wlxgbWp1MA/2XXwGoKpP+b86MZrjgnQGRK0mJKO4k0Cg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHKksrfZr++kGJqliYOsqM16+/YFj7hPy2sporlrJ5EEFloqJjK
	e8ayYLgEBizVcE4iZtH1FuKsS6uYlRYYdMBxUuAXcyhYzEN8DHVH04pP
X-Gm-Gg: AZFdTZf8ePWY4X2Qq/JJBQRohtaa5JXAedg5F2iiw+c3UvY8FS5CpZHTR++bXL0nd/z
	EJD47xBwOyeJLIdxLCkPEDdzqcmvwIizjpYELg8q4bI09ojoCgh+gPAFVEyrTDzLpAoSegEw5d3
	ufwQezaexXA279ppqcGFMTiKigZnXIO9ryNEL33ODp33fp7LrED5A8ML42GiaHNyZIzVivcBLyq
	Ct9R0RuRLQYCTOEkSdHnO2+2qSWYR3oe+iXCxpQKtdh8/YwR2TPJAVflP+ZtGkoGb8HLw/+gPEG
	/40uWY+HQcGpCeXlmG5tSUBsnra+8idFZCndqX5Tpy1oLnPv48niYu9fcMq4WqT9id2ez99rR70
	TkPf8UTwz7+UWa1me4npeRTCQVXiRHoolRK0gsLlhBGqXXZMB2QSym0jSK9dKJalEdFOA8vpG3W
	veO0a+oyngNvuFtxnj7Xs1Do2NS9QfVKTMqORvHt3mKNWuOe7lzHKfuGFW1xUmZr30KxElXeVnt
	L5LVUW723NnKe6YgVTvZeTWEBgXPOmoYpRNM7um6fzMSmUbWtde49aR1Zb6lPYLaYOBSRMxCkGW
	eZSM2PBi0wyYaIwOfqMMTzgLIkAPLe+1W/V0qiDxa4gUYPBzj3M3TS6wREQ2/5d77LmiLtlVbdE
	vdNnhmKvPqUe0XaB5SkE2JJ/pzQhTiG9PBvmGAS+TRYurq1YcHarASH4YCQ==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr256794565e9.13.1798298300643;
        Sat, 26 Dec 2026 07:18:20 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:18:20 -0800 (PST)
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
Subject: [PATCH bpf 1/2] bpf: Fix reference leak in the dmabuf iterator
Date: Sat, 26 Dec 2026 15:18:00 +0000
Message-ID: <20261226151801.371978-2-aaron.ilift@gmail.com>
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

If a dmabuf iterator program returns 1 to retry the first buffer, or its
output for that buffer overflows the seq_file buffer, read() fails and user
space can try again. dmabuf_iter_seq_stop() has saved the buffer and its
reference in p->dmabuf, but *pos is still 0, so dmabuf_iter_seq_start()
ignores p->dmabuf and takes a new reference.

If a later read() stops before the end, the saved reference is overwritten
and the buffer is never freed. Otherwise the read() after the end resumes
from p->dmabuf and outputs all buffers again.

Advance *pos before dma_buf_iter_begin(), as cgroup_iter_seq_start() does.
If the list is empty, later reads now stay at the end too.

Loading the program needs CAP_BPF and CAP_PERFMON.

Fixes: 234483565dbb ("bpf: Fix truncated dmabuf iterator reads")
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---

Please queue this for stable.

Tested on x86-64 in QEMU. With four buffers and 8-byte reads, each failed
read() of the first buffer left one more reference to that buffer. With the
fix, none are left, also with KASAN and lockdep. With the BPF CI config,
test_progs, test_maps, test_sockmap and test_verifier show no new failures.

Kang Chen's series for the open-coded dmabuf iterator [1] fixes a different
bug.

[1] https://lore.kernel.org/bpf/20261113035640.948458-1-k.chen@smail.nju.edu.cn/

 kernel/bpf/dmabuf_iter.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/dmabuf_iter.c b/kernel/bpf/dmabuf_iter.c
index cd500248abd9..d3c1733e0530 100644
--- a/kernel/bpf/dmabuf_iter.c
+++ b/kernel/bpf/dmabuf_iter.c
@@ -34,6 +34,7 @@ static void *dmabuf_iter_seq_start(struct seq_file *seq, loff_t *pos)
 		return dmabuf;
 	}
 
+	++*pos;
 	return dma_buf_iter_begin();
 }
 
-- 
2.53.0

