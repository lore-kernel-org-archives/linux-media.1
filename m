Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818608;
	b=vI8Zw8OgQt3PyT7HTfaSAFm5d6cFWndvILBXfrh0UxfMoSem7ug7hslWruI2f+jobkcS
	 4IvPrJ/W+LKqZZ4Dnn9OOvamhp3eHO3Fx8fwNTUREmwkPmZ62e+XOO91NeUXQNF8WFoST
	 VCCUonU73xardA757hIqcE9DypFqUbHpv6IugIBnGQjhX8m7XZVmSjVPvPGaydKcYZZmy
	 MIro+BKu3Y023wkh11/j912qC7R8GhlljtXuX1Iql+QuYRpYsWro2Tl7C4L6LwSOeDlik
	 EB6L/i3xkL7c6Azd4R2pkkO+Ar1PmpUFGQuSPRzCpmiUevcr1yxz0JIoVw/uZfMCiyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
	b=tgl/cYScKMGpBn4FaE2dWJ0EAMX8W/ggP4XObZbbR0WKlnQ9vFOWeHxLrp3MT8tvXQtT
	 hC34EK1u4Czj8wEHkbP4Z4m3wVelbAx38jQ6gcAiVeCPEYsXlhqEl31nlgcrtoIa4NzNy
	 59BvwfQcCq4lfzw29EFQBw6SmkV9/YM5uFP3v2RwEkNbI/SgkaoklP3j37ow9EapP7sRq
	 iymnEMuIkAUj3fOSHJ2xsGsMqB7EyOBQY2Y6t2HOcYsPy2uvCdhhbRVM1PsK2Ee28/PXt
	 jFRlSrFG7RmauntcYKT7YhSEeI8CQ7Q4AWH+2CH+AgGXDKwnY4x1RHzV4Ae8FdTL4Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=cNHn3hd+;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD412606A32F
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 12:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD412606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=cNHn3hd+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so1906842eec.1
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 04:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818607; x=1797423407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
        b=cNHn3hd+55scGX9rOVRImFqkF8CLNE4sIdmJfWuUls65OCLI9R6pr/uvdtk9zS8qMN
         0bzwPQfrq4jX9bBGrmVX74zxel4LQGta6/GhXRs+QDeLlMjgc1fTYuozHD3kbmMEzDtk
         4IxGyEwXU8LsCX0ZEH91BkNjwcV71eh7/rhAI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818607; x=1797423407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
        b=qPE42+Yz3b10oUDgDgfktcPIMK30WEMSYqCvAmM/zAhne0Gf4vRpvpxiGZnvTi/AMk
         03wKQwttxTDxdmlW2hBMm8SqFrO99V8OT542AqxfJNrSRYzGu03ryVc46bsDWbd6yYmN
         lXSvDOkv9B1Uv1jTJgmCm8Cvgjf9pksUWCiYtj+mFD5OPAWLp582dM8EA9rk75+v729k
         LdMDqyHCaBGzyojDJ/6Ctoy7lLPFqjCMuELPnanP4qEkfxcGxfHHza2CUQf8zaTA0nos
         ovFolx4DnuNc9CEuNBdn4cizLUuTiM/yiAiYJdOiBEJOHXMXNpKOuN9gIRGYzvj8X28d
         jqEQ==
X-Forwarded-Encrypted: i=1; AL+hErGSh3cWBMz3UR/3AifgQCsYkhD323TwbOz63ZqUdqzyrnGNB1s24hJT4Frcl6QvRnCn9v7QLGdaeNjfQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMoc1grXc9KO7PfWLTZbZow1eAiFITc2FemekRxFrf1vOl+dXu
	y1K5pV49q49xG2JJmMkHKa9AnSBPqMhUJePiyh1qGO/I44dxB8bDwqKXf50XvRFLEwI=
X-Gm-Gg: AZFdTZdZpvr1TUV6J0+e2TNCAy20AVrSNl9BWOKnAbKdm9TvPqlb9fipRiRnLHebilM
	6lCK1W8tKSP+GxI4wMKK7DSj8oNOmKkSbdy4kR1y8dKR8aDnL9gKzDT6dCRSqldOjHxiujrgu3O
	y6R1EtwDr+ZUzqjefK5gZcM9oDCiMVSulSvRbfqTdapHJ1q4TFwJLJBBqjVA08mibjj6VXRIAHH
	8QfrWZ0gNXm1Qw7NUQ1FEZntapXAasPXXpY9KY7Fk8ZQ7vdNy3z1R2Xtyq9QN8vCgUinInxvOK+
	QVg9K6cPxjFrljRc8ABZL3D3U3cRf6gBw2KdgEGI2JJwvMps/eWCrDP0eul/fZin5uQr7FI3Tg/
	M3FvBzGgcAtOGhm7FbqEeVwr08qo384daNH2Pz8I4Vfw/kKlAmY4iBZ3cfDpmZx+Ynr2CcmxYxq
	dwieyjbxGX7cZbAD71Js8E7NcYJkri09K/qFCTgX3WMfpbWGRJS1i2/vFuR/LTcPF+oXcAjbk+P
	YmAqZeOxkSbPaX77mYK9rVyVNpqoEG1e8hqrJsRj8s+QpryUXqujf7NheJEpS+2jk4Hswua8HTC
	SjoMfhbTEeNAj5EC+jpKIklPDTwbQsijvB3X0KN7/vJM8kp8VoAFueyI6+PjOzyX1Ckm5eV9GTU
	sqcZKuVwE8Z1i
X-Received: by 2002:a05:693c:894b:20b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389bc3bcec9mr2422833eec.41.1796818607025;
        Wed, 09 Dec 2026 04:16:47 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:46 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 2/7] accel/rocket: Reset the core before detaching its IOMMU
Date: Wed,  9 Dec 2026 21:16:17 +0900
Message-ID: <20261209121618.432800-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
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

On Sun, Dec 06, 2026 at 07:17:13AM +0000, Arun Iyengar wrote:
>  	rocket_core_reset(core);
>  
> +	iommu_detach_group(NULL, core->iommu_group);
> +

The detach is now outside job_lock, which is fine: the scheduler is
stopped, the interrupt is masked and synchronised, and in_flight_job is
already NULL, so nothing else can attach or detach here.

On a ROCK 5B+ (RK3588), backported to 7.2, with jobs that time out
because their client was killed: 34 "Enable stall request timed out" and
9 of the iommu.c:157 warnings in 12 job timeouts before, none of either
in 23 job timeouts with this patch.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong
