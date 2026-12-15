Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344387;
	b=z5sIRmjIKoABl7ifyhFQWwcCs1sWBz5Y8mjlIS40jQxf1luoKIp2IKecCvw5k5kccB19
	 8leL3GiIp3/0dvPr4aUWxRTho9gpAYaa89vdL5LLjbn5T9ToZ3aYZTlB7NS/WiApf0Io/
	 QENrEPbCEwf4EajmKVJA6sIKsTU2aLngHLNJqR4ZTCbgzMXzibGUKHNWbeLFSZDwTfrWP
	 2vKoDpWDEpWQn3Mo71y9nPcQpPENrwr6EvnCoNl6zk21M84S/4oimeFN8Xen+gr6HsLeM
	 j5qLzZn/sPd+myno2JQpx8WEsxNOLJcNwd4A9uq4gcHEiooQ/O2Cbqa6aHU6VC8Mqfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
	b=eRAMclj18b/8D7nfORcf8qqm30sglmfjxLiBUGRJxwsG1wskZrTuPKQ5x8al/WlCJSqI
	 nx1Iz85/VV5cuoTUpXss9W5IQ46Bc1NEdjmzdeBpNmAoKoiAspKcc6gnfbi0v30tOlmQv
	 slD7V4QftXhHfPqgFqJIFffKg8zIFYOs9ONsK2C8SNkUrhOmmsF5fvgDdAfx7LIrlcVHp
	 tFMXKVaxhDRJVemvlxtUeFhFu33Wag9MTQ5jtQ44AwXUEDRQrtz6/joPBY4TH8NvI25qd
	 1/UEIpKwhASu2k2nP13xHCpKbSLctbWCo2JOAYcDkaUCMeGPw/hKSorZ3Gykk5nh4sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyhdU1LS;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D106E606A321
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D106E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyhdU1LS
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so403776a12.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344386; x=1797949186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
        b=zyhdU1LSXD8d+6kf48e42sXTB9OIWlKSU4G296l1s4+zovn/KLrV6g0UfhNhdpObhf
         KNPDIB/yZ079YaGb1lkMKMRYqX4/h7WV4M6MjPWx1EFBoGKkKWyncynnkYlyBKrWs+fu
         JwLHgKwt4IBiu7+/uwi27OrVs6uaU8DDE0l+6kW6chkI2qfbjP2CQ5H+sPPra0oC3YyE
         mXst3tOcq/xBh6RYKnMsxSaDCr3EHXYpZmca5GlJQca9Hbc+Ex7tNkqu5eCtCH5rNP9k
         68ZR44Nm9KNXekmnHQjix0fa9WXr3pGPKnKCyFDyXWu59XON51whYi/TFbYNLO8Adh8u
         v7Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344386; x=1797949186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
        b=ieqG7bhPy/kvS/XBrW/EUFPpMJMAcrwq+GTqZC9IeHGvNgucrbjvLXbHLosyMfbngH
         eAJ+/OB4YXAfbyJO3//bEhZehpcfGKCkwmiXT9Jq7J9Gvkqwpf7uBR0c0V0ETwzO02qQ
         zmrpz1AEF38ADlRu4dRBxlTm5Qahe3Pk0ey7lV0EQodRr+sKBL6mpYXSbACAveJOuc/G
         3LEQBuqvsTU4w9Ah4qwwlKDM0e6/cMGmzXKpc73TUanQwCVd0Unsv2FCHX7yKRDGjffl
         1BPTCmvSxr32SClLPB7Hdz2vRmqS1B6YQ0qc1pPQaf7tHsmJYn94vB58zM4x2sw9vBRA
         EAwA==
X-Forwarded-Encrypted: i=1; AL+hErGmUfQ44mYTaGeSzwvNOfTzKIsv+bgls54hmT6cUMTDQ0ezKA77hXNnfYuhmAnV33b+HUfthqm4c4F0yQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFJYR8JbC2NotkVlPMtc2H/wy4lDH4bK9yJeNi0BCocuqUB3i69
	5fgbDbzssIQNVkz+fPJgKwZBmnwp01rRBBQKwwQUA8WOCvowHT6gM0oe
X-Gm-Gg: AZFdTZdH0zxjl/PadvWyx/c0oBsWCgUscpz9epSZga/HKIKvcQo8WbUyW3QTQx7t86u
	T3bOdtYS0XYTuwsi5at11iY6+6r6kW2/kTQ4Qlzs5VqjxaOtzWVPnCSBHcbXfkM2GUkRZ0qdwj3
	Pn3MjcO/G5GAF3K9Me/YgVS0FmJJJDbAKx+vItKs8m1r+D3meSpoGl/bUhztOeAQItkOJt5fzZg
	iuTdJxXfOrMxkxQD7SUjMp5z7V9Jbgs38vqsZMigv72ArGVS75AT/pJx5Pn16p97Ivs7jMzsCVF
	cW114WF5EEliV1BsQFjM0mk6gPOlv6MutzEitAfoqxLzSO1Wr13ChnpSygi2R/UArgBE8ZjUtbu
	Fs19q7XRzjnUqhAFWq1X/NX3mtpUyeF8MZavMqzS4x5LkahTJJaRi8R5ZVSR676CTfZUoMpW6X3
	UY3ro9Pi4rS6HLCr5zx3WkonaqloLOi3U/OZPP9b/nMm5HwXsSK0y/YZwjZ2/M4EmWPDNXX9lWg
	YASaIHsNJvI0FHZ8nD+yJH+BPx7+NcA6uRt3kk2zRqgenW+Mqts9L4rR+WmAahR2V1PQK02JJUM
	wJvES9cgzKXIhdMpW+nL9E+3WHqSp2gkcVRXrdYpyOkslToByg==
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3b93147a250mr1972311a91.20.1797344386119;
        Tue, 15 Dec 2026 06:19:46 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:137d::1f1:1d1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc43a4b3sm14301244a91.4.2026.12.15.06.19.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 06:19:45 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
	Keenan Dong <keenanat2000@gmail.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-mm@kvack.org,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: check write access in memfd_pin_folios()
Date: Tue, 15 Dec 2026 22:19:24 +0800
Message-ID: <20261215141926.23005-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
References: <20261213005548.9685-1-dingf3ng@gmail.com> <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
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

On 12/14/26 21:54, David Hildenbrand (Arm) wrote:
> Do both of these interfaces allow for passing in a read-only file?

Yes. udmabuf checks the seals of the memfd but not its access mode, and
exports the dma-buf O_RDWR. With an fd opened O_RDONLY, for example
through /proc/self/fd, UDMABUF_CREATE succeeds, and a shared writable
mmap() of the dma-buf stores into the file. iommufd accepts an O_RDONLY
fd for IOMMU_IOAS_MAP_FILE with IOMMU_IOAS_MAP_WRITEABLE, and the device
can then write to the file.

> I don't quite like the WRITE indication, because it gives users the
> opportunity to mess up :)

> Ideally we'd just not support read-only pinning ...

The one user is iommufd: IOMMU_IOAS_MAP_FILE with only
IOMMU_IOAS_MAP_READABLE accepts a file that is open read-only today. If
Jason is fine with requiring a writable file for every
IOMMU_IOAS_MAP_FILE, the flag can go away.

> I assume memfd_luo_preserve_folios() doesn't need care (read-only)? Worth
> spelling that out.

It does not call memfd_pin_folios(). It takes its own references to hand
the contents to the next kernel, and nothing writes to the file through
them. v2 says so in the commit message.

> s/will/may/ ?

Done.

> But also, why do we have to specify that only this flag is for
> memfd_pin_folios?

The comment meant that the flag goes to memfd_pin_folios() and not into
gup_flags. The type says that now, so in v2 the comment only says what
the flag means.

> We should probably have a dedicated __bitwise type for that. See
> fop_flags_t as an example.

Done: memfd_pin_flags_t.

> This function is getting ever longer and uglier :(
>
> Any chance we can move that into a helper?

v2 leaves the pinning code as it was, renamed to __memfd_pin_folios().
memfd_pin_folios() is now a short wrapper: memfd_pin_writable() does the
two checks and raises i_mmap_writable, and the wrapper lowers it after
the pins are taken. The kernel-doc moves down to the wrapper.

Thanks for the review. v2 follows.

Ding Feng
