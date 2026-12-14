Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251520;
	b=cTb0tCmtelTJW+Q+KYwAPVuCQFM95Qb3EeJiXZJsM+M7N7WuSXzVHOgry9swOU5PdfnD
	 FmUoBP0XCAgZB7Wj0Qu42H0iWEw2379PbJTYVtvZu8IiqMjf7f+5dA0MGjLw7PLEHk6tG
	 DnFnONQD7h5dmDBD2D8g1kENReEKMQk3KmXduZVSLIWHTXiIuVBGUyhvLSGiHwh/kqOSM
	 P6VV5N1f1TTmJK2VJ0h+uCavLfVQ2q//frhSo2q1pS1lrS0VLmVpTt3td9B39wgjUK2G1
	 v3Ux/zDvn98ehDiCfvpzZ0FLaKZ0HI+LpQoNmAi8bMWvNfTbiziyk1sLgEyx+5aU1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
	b=3lVayJiGYoPcFQmV7xP4MHA9CbzLgqvlqPYr5oHEQPfCoImKjaeOfRnLLOP4KNCc86nB
	 POIhK9cyRfu3tfQFM25DwzAXvLvSTw7lKqliKRA4JXZlnJH20eL5dqlEeoqZASAXRf32K
	 iC/NXFpLVMM7ysH/fXNDVn2xiGBdTk6+SzUbCbMTwmmpqprnpl+tZVBEr0nkoVOXM+w/M
	 024ZfMgIQG3BXfpv8LilU8z7vSORe0yZ4nnlc0B1bX+Pw2c4K+oCupCPk67RYcQ9IGOH+
	 3/bK6iXTv+UVXHYD18gsf14Orq+FlLAwvdGtjA2V0YT4o48Sl30eC/YKXHGCxBNrZHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKyWRjAI;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B417A606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B417A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKyWRjAI
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so4767192c88.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 04:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251519; x=1797856319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=LKyWRjAIUaJX6RA/shzri3IecK/+tvYp+eKGZ4Mz5e7FuHX7mm4a8BCMizDeN7AUis
         oG9JWNkLfgUbxL7ZklR5GKrebSXHrQCVtz4z708bg/72iNw00nlS+AFyODAY/DiVfSxN
         qy2o0YNzK5l3CybdUS5pw6AUZL9gRawBhSIptsyKLBq22L76+Q+EyZ7ZvD/6EwrkGyxv
         hytq+yBtpfmgmSrji6XtZaDCAXJNrSKuvigv8UKMeMQRAnMzBwUyAQEHYb5M/t7gMpdV
         YuhdiqCBoWjiCoPgQbmpjvfeLlG+FORsPQM+HzmH0W81zZtYqRor1++RvRpKtwisoXSB
         eQgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251519; x=1797856319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=pni6wcyPFhqxJGcT6J23MHZFz2dUnV9sjZ9SvFh2Gqp6y5AAsQZbzrt+ecMfQhiXgB
         ylmTcriX6rWCFZBIJdEFM4ew9gnvDLYKk958KQbBFAQ5qCeSUifakoLUiOzMn+YGZcl4
         oM+37SI3cYLxAuLqOlQLgOGjyJDJPhhUfRcecKmecitZ9ymVVBnENIyemw67/m9/mkYK
         +2n99tFLgzUrxvmgWG+hoQ7uzghtI9KFh8G07ULj2D1YydkGKOZiLjNXz4163k8G7pSv
         mbgktkBNnXHCF5yqK78b+j0575ROFY3DPgZBOSErRya2WCjjSPGo/+TB5KplixoaVaC/
         bPJA==
X-Forwarded-Encrypted: i=1; AL+hErHVQYipwkCNL3A3S9Hqvgg4EPiRoXPhbjsPPufJAkMigHSHKEW2jFY8Lsd8ELJHvEwRQUnYb4xEzdtbVw==@vger.kernel.org
X-Gm-Message-State: APuU4Z++ajC+hJJ3aa7HMktJGd+r3UzHCeHndBLPLG58j7Q9tGxs5dsf
	6LWt1Om/IiPPrXwch2inzQqRF2MepVcm9NgCXffPhvHWve5RQZNMPib7
X-Gm-Gg: AZFdTZdJJO45lhmHYXYIgouOXNk2wggmn6GMCEFBHCXzjZbEndxKb6KA3caMnEPSdFf
	Wl2N9UZ78A9MjSPzQRKdyVYy+XyZjDC3o2mppWSx8ULAW02te8TcN4Z2vFkgcazd4VdKilS3i6A
	Kk9gsDC66huXcCdJOMk6IMd+CevXOk/n1iUEa8OuArbIDTA3WSloMO5sNoHQlVgTavwcXkfgYot
	mvjXMG7L7KGC2TE4NboJOZz1FIH/llSRVr9eUqsXd1+ammUiWeiGrtFzPMlghpFBJY1Bic7yb31
	ZPwHBqBtabOrJe6ISREvIpq/ECJANQEzapnbjNyHViISISrczcyFJOsRXT31c8e5xmN9sKFmWbp
	YBAU9x1KvnIkFtpJ4WaeaZVvaQq8HYer3S4jF3pt8oJz/w1zCb9elMCa/zn2Z9wueuz9QBu2AJu
	mmDd6ye/ZHhRvZJnguTk94D/sTxhmdOaORjBPrJPp4mTtKULL17wSgJYFm5hyNUXUggBSitpqVr
	pWHtjSZV9TwIQhR0Bv37A1h6eZIDwdiEGT/yq19+GcsQi2VShU/gxdLkcR2Pi0JbdiuhEzTjDvT
	y/MNZBfDmar2lsXiZRLkN8wiGws1v03jRmLogKCIMBaDlIs6BqTCmk3GQpEAfQhJbgRhdwEIcS4
	=
X-Received: by 2002:a05:701b:2415:b0:1b6:1656:5104 with SMTP id a92af1059eb24-1b621b93687mr4792979c88.41.1797251518650;
        Mon, 14 Dec 2026 04:31:58 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:58 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/7] accel/rocket: Wait for in-flight jobs before releasing the file's BOs
Date: Mon, 14 Dec 2026 12:31:22 +0000
Message-ID: <20261214123125.1896111-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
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

Hi Arun,

SIGKILL during MobileNetV1 inference on an RK3588 laptop, v7.4-rc6
with the whole series: 40 kills with no job timeout, no IOMMU stall and
no iommu.c:157 warning (without the series: 8 timeouts and 7 warnings
in 10 kills). Details in my reply to the cover.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, SIGKILL during inference

Thanks,
Weihong
