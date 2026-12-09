Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818604;
	b=34k+OF3eOwoFWw9gqQMzY9nes8SJZBy8TLfrmRc9TRH5BipzBHYQvnD0uhI91fX8WKRI
	 nsooA4dr7Rims/81fty3affawNb1VDgSCi9aQyp1pltdY99oVojM6FJ52v7TwnJkbaaEp
	 NOm9NEz/OHrUzPtSjvyvDd79yPpNnh5VlESe1ot28nAMcbEHh/FYRg9P6NwSPuVEtgAdf
	 A0evzLDSO2ZpsySSH3DAojtMaKBLSSUu1b2YgXcl0LYvdZ1bCX0qnrFPsWXjjTfVzCtrB
	 +5aFPSn4n1XeP4jLWO5qvN3dXwMVe3qdtdipxo5fpIbPNgIUF0yRnCpuuLacNNCfrXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
	b=QBQhVnp2iSp/+PzxzgadFLk8NlhsXEjRKXXdyMXJYynoGb+GMjxnh2P0ITsRCOSM6ZCv
	 VcCY7xGS8mD8+Dr8+C25CtZiOyWbCE7tpljFSSHzI8G2nxVoushHuW7mosm5cLB8gVeF1
	 586XltfR9JRr9RCvXkkopbEHkBQB9Mx7VeNLzUW167/Tj+36qlQ8Zz7KaB3eGMvSDWrl3
	 4I79h53XLYFRaHwuWahcUz6MoMIAA/AVaoOXll8LzR3Ui4D997dOhMzX1uAAh8YJIbjiU
	 iKcRkpXOStoX24QIZeUXcdoMfXZtm2uThsqknFQ4PfleWJqe1UWlIemkoybdehGb6tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=BTlsyo5m;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E3F606A33F
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 12:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70E3F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=BTlsyo5m
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so1283253eec.1
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 04:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818603; x=1797423403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
        b=BTlsyo5mH2JBfR5SwQXCdZV+ZUe6ByPsrPI4uOaolfLJdnHyVveDSdlzqtXR8lwVDJ
         govNVp2QTr5Hd8/XqEZc+JevQHlBXt1w55/aEbZYucoAc97yF6Tv2qlrNySHD8V3S0oH
         dhcTLmF+eEPM8jyesq73n73UzLzvBibAw60Ss=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818603; x=1797423403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
        b=zeCWbTZLaKAvZ2Qza9iptRZNEW4P4y9IVXp+zB9FiYLLIh3uh5zKFNA3bK7dSAsYyh
         +D9fWj+fVfGGNcv0W/DBRSsG7bNvB94ianTq7ZIL7fO7iXD3x36chprS51hGcKGh+NhM
         smZ+BFfLAi1OpgIPpjX6jab6KN1fs/KuoNQWt/82xAM+tF8SoJLRien9dCZB3WmmW04I
         dwWcVRgvgHTQklBfPSywzDxnJs3aMQ+nViqGWXjkEw0j7Y+/2GYxx/QdH+QAUnAE4QTA
         oAurxaPykbge0RRlrrlAoeuHpvVfg8BFTfO3ypskXbmwR/Jfox/q7zhcXzUSEwjSqf95
         T6Wg==
X-Forwarded-Encrypted: i=1; AL+hErG0TQAhZxDbAW0o4GKxuTTAsRhW4gR8/i+cfcYitdCoTTQjV5MG2jDYYDO3teFWYovrJUSBB//pnD2tmg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFdvC5Mvioe4OnzYPtiEAFWKs6mr2fEyakINM4FwdLJqJVvku7Z
	KbsqKyudaJr9KU7QJ2DCFO7vQ85xm4nBRIBH09VvMs6ZlBrGhXzq6SGejhWiCK0aFRE=
X-Gm-Gg: AZFdTZeeookGJX/1NszgeSkQ4izTME+/WPDWCqWrCHfLv35Im3jpnOCjFZRzdqmasRm
	QGYxly4zwbc14rcL2uSrQ/6Gkyp7MGWT9VlHgJnTNLht1zNbaEDAb1WaujYr8gRfj1tVjicbeEz
	/M4+fmrpqwAQhOBG2/g5O9MTD3jDudVIGiX09kWExGueLied7u/sn3+IaD5DRweZ4T4QrQAZ5Qi
	t3BHZIA5Ef4nzcaMnu6eOQDyIP/VaiwyspvtLEy2fWKrHObHcUXSGiX0J6ZSSXH2aZxnqtCQblP
	diHhIvVkW73FuJH3j3WizglvvQoO2BXZptBQA6F9p19TzhNOohnF5UwuDRLia9FQIcC+xbPnxLB
	J8F5c1bZt4TfqE+g07oSYNJz6MKP+xpWYjaWODO8a0OBieT57O+jSe1UXRVhrgKCZTyL4cjfglP
	iyJgqhavygn0TDbIOIxnoFL9RYgy+8zzfnbYrCR5yBsFRA2s5JjvGWk9YDXMofdeBZijsirfPmb
	+bWTkSWTf5pEm/n2PltOZn4SdMybc9hJhAnWnsmBOXCyIQhLG8J0kU+H8KptEAgSe7pxCBv9FYa
	5sLxpBxz0McqnUvPtZuJ6JZhWmQe8kzCNUATMzhImyEKTAVuNKN5wG8tmodKtM/Jr4kRGXbRQXS
	WMd4P5iJJLIOu
X-Received: by 2002:a05:7300:c7cb:b0:387:4c27:ccf4 with SMTP id 5a478bee46e88-389bc42bb82mr2297823eec.4.1796818603276;
        Wed, 09 Dec 2026 04:16:43 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:42 -0800 (PST)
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
Subject: Re: [PATCH v4 1/7] accel/rocket: Wait for in-flight jobs before releasing the file's BOs
Date: Wed,  9 Dec 2026 21:16:16 +0900
Message-ID: <20261209121618.432800-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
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

On Sun, Dec 06, 2026 at 07:17:12AM +0000, Arun Iyengar wrote:
> +static const struct file_operations rocket_accel_driver_fops = {
> +	.owner		= THIS_MODULE,
> +	.open		= accel_open,
> +	.release	= rocket_release,

This conflicts with the fdinfo patch [1], which adds .show_fdinfo to the
same fops. The resolution is trivial, whichever lands second can rebase.

> +	if (rocket_priv->last_job_fence) {
> +		dma_fence_wait(rocket_priv->last_job_fence, false);

run_job() cannot run for this entity once drm_sched_entity_destroy() has
returned, so reading last_job_fence without a lock is fine.

I also ran it on a ROCK 5B+ (RK3588), backported to 7.2: SIGKILL during
MobileNet inference gave 12 job timeouts in 10 kills before, and none in
30 kills with this patch.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

[1] https://lore.kernel.org/r/20261120141225.789350-3-sidong.yang@furiosa.ai

Thanks,
Sidong
