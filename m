Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312766;
	b=lRwRK2qKJ89oqEav6IsPixAcUNxE4BWdc9L6zmX/3BcDlYC3EGTxq+tEfd7P3ZgqQlfD
	 o/OFCBi3/5/r0A47Epbw8EbWXYc862Fi79vbAFMzmnEWKj2aTQpQX3lnrLIfP5vSuv/Mj
	 /UXfqygaHFP2WJ5w0glozjqvPZQRvsK/3yUXi/+jceVE2i6BsOErNaxOHHEcXdH4pHCOl
	 hUgnga4CyFr+SR9GYw8S2B0klF+uxt7Ymx716a8TKy8u+AcSKUFgcRoax0nFtg7Wi1tli
	 Ltpek9oT5AtPjfm/Qi8w3E5BNNDIaZPPvhda87krI4gX4Ny9jHzUz73qWkFlt9raBcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c6/JzYzedABD7LUMMMj8g0Q9qR2K/d5XYNAvqJ0OsLI=;
	b=IWY2ckuU/hrkJlT7owkGKZM78zV6cJyC3qrSIvHOmVxl4iSimYenM1coFxajVw1I+4Y5
	 7Xx7FXS4n2TlPN8BctZdQVC/NOeYiGoKNwcgLYeMHOTwRnJHXP4MeSUZPmQwWEPNDYYJT
	 71M6ssdDmyFiGX+zQtaWjJTgQqhw5SmqTL5O7VhVzfC6g86Syeq0AvMD8C0IMHaPa5rM+
	 VWf0FkT4xmywP08zbpZ/LGBRYTuDpW0qdk06c0yIFXxog8Q/muH78Uop+ZgIKlduESWek
	 hVvf4FiZtSen4fq/raNvcm03EbeNIyh39Updb/dNKcpkE61b7nQ504hbz417LWVC84g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhchhKlO;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F319606A32E
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 19:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F319606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhchhKlO
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so2050157f8f.2
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312765; x=1798917565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6/JzYzedABD7LUMMMj8g0Q9qR2K/d5XYNAvqJ0OsLI=;
        b=MhchhKlOj8sh+oPTipY9wvg5yjoNAlLgn/IbNSsafpywTm6C5yd/Wde1qrWiAhmbVp
         hUi91M8pAQdcWcX8elqpoUJAm9v/wEe9Rdq17vfH/aHeBXFWpI8/YnJeHxVsMpkTZo/B
         uE0xfQNvzeX/HYRm34Yn8i5ejPy9nf1GwMbUWhwIqGCORxNyjOjnl1eVK6YunMbSgrUe
         atnA4Vw3F03CKl6WlS2C5H8jVVv916Ka88uYkNRw5u7eCsg+4+++OhRDc17cw168C+Kh
         i/MfjXQ4yWtWJ+ZjcWiCWmEnyOWIgTN94C+EuKsVv4BOQ5sqPr3iaCKS0MgyLgjGZhPJ
         zEpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312765; x=1798917565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c6/JzYzedABD7LUMMMj8g0Q9qR2K/d5XYNAvqJ0OsLI=;
        b=ZRaGXfON5rck4ALT/oHZ3UMjAYmvOXk4L3NWb4q3iaUQoiHeAGSB1msqzOz38bVQqL
         wv1dxZorouezNqUhyMIFfjNGLz3y3N0DBzprG3PmOYapRHPgeXqh1eLVk2VB3yHDOdCI
         iiPoybbDm3kmQeoIoLtEpe14cOYMCnC1PGuaNiRbBtpYzpacN3xjqCtih1BAYDitQ3FF
         ut1/Tp9nj6GHGWurUtyraNk9O+rDngHj78ojt0IuyulvOclmODASwhgdGdI6TE4p6QoA
         0C4JsPgzaDQm+1GR94pk3nuJMqWwq+h8hRyH2Dh/WKyQY8ekxLPUrIkzdKKO6mCNIEpu
         K/WQ==
X-Forwarded-Encrypted: i=1; AL+hErGhwcZFJHGCy1WgcWTBo7VDIwWcGbOB4a3HKdRmZ07y3wi6ibo+HGbpQSPYY/8ZFksedfLIFFrvskg1xg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZrptSdXnfAhtnHLX0ihmmg8PXv6uupjNP3sLEtXgoErXg10hH
	VscRmeNsTzgASbJ35CU8eh9SnZLS7QbnrXMP7BS5DHAURh8UWbQIbr3F
X-Gm-Gg: AZFdTZc1oiH7A9LV1XY2YT0eGqhyDmrnfWmAxv3ThzE3Minza86eGlhfVlcLQmMB92a
	zjptMCsPUZo/hMkDwIUYS1h3fpgoKj9YdOIgENYebT5tkOU95/WROR3PLKKIVGgdcy19yQeu5mJ
	U8OraQ0yRUQ+cI7+3fUIqcfY/hk5ffvqNuAf0A0TVWSHLTIq9BL1Znxg1VvnhYayFiZSXyJzjZS
	tLFzH3hsdDEYBQnlNAqEtP7UEGKFQcxpRPiecZqMcMhRwsZmdSiG7EMnyWE4HB1ENy2h0shVTsO
	VVfjBcsfZuzR7nQTCtmOpOZMls5vt1A3hcrLFnmNfdy2NBCuWMW+DQX7XyFEHcKudhjT9KT72ip
	OHu3bf6bXuN9CoRRn6j4RaON+zzuTu0b1QdHm2bwDMonno8D8JwxZ4S6bJJqDJy0KJ27RjMGscp
	OLzUBuWWzNZ0+srmAtlS5ARgQnoiN1LDXsIzwn+5wlB6VAzVY/BGIgUsKt8fNNFgLZDYucVxdI/
	/hFTeQx0lp/ijpjLMIrp7CYqi7B93xnKzij62ArkJ4FJYbuHhtp23fYmgtD+Q5LhyYYFAPZO6em
	h16Z6MN9u4CAV48s18Z1wjseFDMWWcSALjxCVLriQDK46SBxCoA3xFsYuXywJ8FpVAy3jYJ6yD1
	/KKIeSBYjA2KEDRDwLmDJoNl5sQ0AvTi4g10=
X-Received: by 2002:a05:6000:1868:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4effe8b8ab0mr25955580f8f.35.1798312764647;
        Sat, 26 Dec 2026 11:19:24 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:19:24 -0800 (PST)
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
Subject: [PATCH bpf v2 1/2] bpf: Fix reference leak in the dmabuf iterator
Date: Sat, 26 Dec 2026 19:19:05 +0000
Message-ID: <20261226191906.37326-2-aaron.ilift@gmail.com>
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
Reviewed-by: T.J. Mercier <tjmercier@google.com>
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

