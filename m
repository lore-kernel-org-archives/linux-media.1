Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580279;
	b=m6ohM0KNZlaE0kJHCKH/hOHp3+Q666OUD+GrZlYyRV+MI7z5vngd7HKc9d3mElBKzDlf
	 WsC25rfJrj03qRnxiRjIUTotdat6aW6rGgRYVdKmGl9Gp1QjCbiAuACUzqDPrViq6XZjB
	 xeue6dMgM+r2ZgVbGC7PSeStB5xTfpBcMqCLxp/dcMnWSDqER/TmYPmOu9BEYc4u1uWpH
	 uqOr+sLinHqH69GhwGCJI51/Zo+o0YEjgKeCKNgMiJNJYV21dEDcDdUmwl1DgnnQxWHMw
	 WkTX+3aJj+BzqTT6OobDQMNs7kfRpe2XN92Cc3EGHN3sX6fOFm8gI32cKhy8MHY8+ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9SsTxHZE5WgeHHevGWImJd9IGBxJd+diHFxeH5IP+yQ=;
	b=KiG7o/bhEft5fX4NS55NnKfwKh+IPlcI4s814mS+fCnmTsYjr5QaVKS69uSHe88XO6qe
	 2peUMi4dAEG+y9/P6u4zAPHWHX+xRAEFdh2zbOVmxxJdA/AFV2RdUOaWXkkX7Bq9dvz9g
	 IPAlExBee69b4QBm5qCodSHKyS6eoLXoYBQQEzDZu0/PZIwGTLHFMKc1wzGOHGL5wt4Pt
	 3eqRC8BLb3wKWwvcGVM7yd6UwaqKJfyCFw3swi/lHYa72zpBKNIYFXUdMrOsZxY1ZBW3H
	 xpbv6A8NnKHsaLy9nTfPlzph4jmYp8fsipUKcC15eT12lNzzWDuSk1Pseb466maGg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuO1uicN;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA29606A336
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 07:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA29606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuO1uicN
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1180260b3a.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 23:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580278; x=1798185078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9SsTxHZE5WgeHHevGWImJd9IGBxJd+diHFxeH5IP+yQ=;
        b=PuO1uicNsruRx8SxeibZ7XrWFf5G+LQP9mv7y8IIrS1hW3c9pd52gadkSL+jo1Mfdl
         ciRoNBXF/m4hOwSSRV7hb1jA6cFMC2uCPU7QHjjWnzobl3+bpXSF2aUaasZ2XseuRnPO
         aFyzkoqa1lLke/13raE2UbQhCoELcruk0NEp1Gi5lba5oUdfEkkTJMNt6KoiSmmWB9+a
         KA6XLM9Gmv0qN/dc5oFeAPHjHqicYEFd/IZBn6yoHijtC7ieU06O7xokQ70uXBq79MAa
         xK8bRwDItdX8/PLEmmsUNZrtC8d1mwJ37vCOVNOwe/5EInsHTwYophRM1Iyd1tZOeQUx
         Epdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580278; x=1798185078;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9SsTxHZE5WgeHHevGWImJd9IGBxJd+diHFxeH5IP+yQ=;
        b=TAkc9LLq+sEmjdmQaLzGqi3hzR4GI5cbhxrqOiyEODjyf6abPSZLF7yD9PTG6mPPb3
         TkjhKP5ulu57usL8MI8JcW4SRS40OqbaOdpXDJQdPPmMADcAQpAA9EbDa7E4jBSJ7dAz
         qegOedr3kSN+4ICfemxlHz/ONwPby40pyeBnd5OVlw0OdKMdd4806aJ/2s5Iqx9O1ZtZ
         /pE92z5IZ7TQk7dJMYO72ILHzzJ7Xjyk5DbihvzwtZuQNfNmy+qcMDdYvyRAyD/OQqUv
         MClhs/NpK6pbYOfKLKEO0Fgueaspqljdk5+UB2AQJzuudZXS+l6aESs9TAo22JeKFdZc
         A2ow==
X-Forwarded-Encrypted: i=1; AL+hErE+uNwyrY328v8EWMCZLtuDUEZEaT4YOFS/c/CMn4DbV25Kjz6cN85DSqA5m8MhcshcNH7V9KC13GKHjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPt0MIzUPJCTlbdKiiXSSrdRdJZh1nxLuePVJKc8ziQH6lIjuI
	SvznvQo4QGoyOAuxB2+vTvvvn31sybq5zPM7VuCJkBDTSrL6Fq91Ly6y
X-Gm-Gg: AZFdTZdY5osquScfhjk/9zM0dBDcHG9oibnoUqhtaI8tWmHkAoQz1YHt1t1dJph+RzR
	VMdawk0Z5fXfOthK75cD3iR+fztQvXFEXwrCcc5Rl/MD07cFix9XY/Rkc2uKlC5tzLjYNq60BIW
	zJQH5OSTJqFDsb+H9scZQO/bYhqkdreTHQwsVmdu3KPIF5Vo9HIJsbq4aKbCeRuY9qF2NziZhMU
	E8o3Vc1akOFV+6BKus81aK/k68oEjrKtHCTwaNv6b/Rz5TUImJEYRsCiV8wyE982CHgXORdOe8J
	wCwFfoxuJ6epgEjbtmKBTfKZxTG16c7By/3f7T6d6s1M4HRgTUOWXCxykk0MtaAIHYayCeCQhiW
	U9yHgC317FakocpOOc98U8M+kaM3oM8CXRBCjuCeDz1pqlEAVra4prFQk0Hj/5OUw6aIVggK4bT
	F+IPM9rKezJqpf0MUL90Uyg1w5zdRvj90BC1qjI1VuHDgWT4W1jldi1Tp+lDcG0AfXQxvZ1//FK
	LTnYK1eLu1K3uEjiiYxvxv4jMZCWJyc9kf1pPMYx9BjigtitgHjzWLHm1aG/Io/oLpKexoAKU1i
	IbYLEfCH7uxT/CpgnZlgY1PdQqV3ORNm5d50r4tzRp63GqRieNxBs2oahNZ1dL5pPdCp2Mo=
X-Received: by 2002:a05:6a00:22cc:b0:8e2:75e1:4799 with SMTP id d2e1a72fcca58-8f21308678amr3579572b3a.47.1797580277810;
        Thu, 17 Dec 2026 23:51:17 -0800 (PST)
Received: from [10.11.17.178] ([165.85.203.123])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm10548842b3a.21.2026.12.17.23.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:51:17 -0800 (PST)
Message-ID: <95758186-21e6-4cba-a18e-7a16a67ba42f@gmail.com>
Date: Fri, 18 Dec 2026 15:51:09 +0800
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] media: amphion: Restore VPU setup after power loss
To: Ming Qian <ming.qian@oss.nxp.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
Content-Language: en-US
From: Chancel Liu <chancel.liu@gmail.com>
In-Reply-To: <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> @@ -708,6 +726,7 @@ static int vpu_core_probe(struct platform_device *pdev)
>  	pm_runtime_put_sync(dev);
>  err_runtime_disable:
>  	pm_runtime_disable(dev);
> +	vpu_core_release_active_resources(core);
>  
>  	return ret;
>  }
> @@ -721,6 +740,7 @@ static void vpu_core_remove(struct platform_device *pdev)
>  
>  	vpu_core_remove_dbgfs_file(core);
>  	pm_runtime_disable(dev);

You can use devm_pm_runtime_enable() to simplify code in probe/remove.

Regards,
Chancel Liu

