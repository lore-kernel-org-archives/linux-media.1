Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591787;
	b=O63Y9RBYXJiqU6XLQSPGROsrcJ5mDrEQK+Q0cbWwb0tLpXWNThF+/xXUDWqhkDGB8ihh
	 JI0E0qcAna94Vz7wUC4XFwnPaFrujzIJ2Sr+4QN9cH6eg6qy6SrDRDfgVURo4mLYtpKmO
	 a8tg/40T/onYmXS+WopWiNb5da8aPLGDfOAAOm4Dcht4/jnEilb6B4Y045/AUa+2nJJ3D
	 L6S3FNbyvYWgMrd32ta1lgKjHopebHUsbWFAL3TLv+43lzVzDDQGVXVZZW1FsJ3UstytT
	 7Hqo0QShkn9vqnMxmC98Tm2KUVeAjHKoCFjXXHzfDSATfpr7d9QIs2idZ46BT67EmRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=a5a+vwCNvgkCYZcz/LbBcRi5XGj6zLYWIIQUmRWU8TM=;
	b=yva8MIVFi+rVs0ACoL0/6CJNjB1wmcMPp9t1slCts7ruQRm2kycJNq1/fV0GrWxvVQqq
	 93PXqXU0Fd8UwiKPo8WDijZlMGLXRxG1eqTjjLRv4uR/6qITZC3+jHO8Cy9zPqrKgkDnQ
	 iuiKy4+2q4Rex5zOH9zzHD97mGL/ZkbYqGDu5wiFxn1cEdLa/vaoCX6hbmBxYInsigq2O
	 SkAfQapYE4BvPR6VsKrqhteaZ5U4A7+vevPygPV1VqtwiOmal46kOhdlhizQlAfo9wjYO
	 umCVOU8uHLJ0Nho06huzkEIpMigVIy8DOuKxQCYWKZPqTj/RCexAMBb95nMrKzsIBHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mbl8MgUc;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92484606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92484606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mbl8MgUc
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so1373575e87.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797591785; x=1798196585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a5a+vwCNvgkCYZcz/LbBcRi5XGj6zLYWIIQUmRWU8TM=;
        b=mbl8MgUcNkVms0WlY7BGYhmMWLHpja2S3wgCVB0tE7V71OWzS+CQiwfRnM7fVPPgui
         rzRaAEVbefW/9xZrX5Jh8BiBIH2vGK6IsnfjFF/DwMQmM/OJ01YX0dt4jO/p+USGb0uy
         IOjOQj4MOU5PWjocTHvns9mHBnBG3KqT1d8IFjnMGNZsPgtjNvl7/fbdRroDHAvjYQwy
         QqXclgLtRwUG5bH53AhV7awHoMo3mD+NrPUya7nrn3yX53FColDIcg61b9GCCet0opmA
         EIE1dzjZZtNmgX5B/M/5f8C1PHRg9q68jHeQtAIaiRGOjsh/Fgb1iGY/14nEJyKn8W18
         Bmkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591785; x=1798196585;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a5a+vwCNvgkCYZcz/LbBcRi5XGj6zLYWIIQUmRWU8TM=;
        b=2NLONwEfm8ydQimXZyKoxJwkFZUkuBP8gaHxtg37rZDxWuPf9DqXfW218WeOWqgvw2
         hH9gnWksGiLRR+gVsHP40PVWWjpskyjw244nTh8G+40Xu/RTZPB7Rp0t8KPmrCKC+d9p
         I1XF2AZYf3hqjgEa5O7cCWz6JxYY5dBrPvl56Ggr1dAdnxCs9S5gNvdKq/c7BSsIV+eW
         9NQmxEWO+EOhJfFiwNDy/it7/J4TANqLi8DJni84J5dLzUiZR+8cmq/lS3V6sGHUfvZh
         r/LskSxiLFGCnzE7tGx5/QJwDNENbzfTf79hQw2lR4CMxUdrIQFQQZO0N9dSLKNFXhkY
         tcAw==
X-Gm-Message-State: AB4q+uGwM9ySqz0AaDpIYF0WUL0iH/UIzv7JGh+uu6HWSm7l0KaUiHij
	cLYWOgc/fri9vL0xCnJCtF3CSq9qT8k6yFs8D8+uyeXjV6QQFVSbHk383rU0d69TU2CYiy8OQmw
	F7HDK74c=
X-Gm-Gg: AZFdTZedtViIromjNZHHZmg5DV58V7WjA5+BGRIIT6BUb71+/KTMp7yBAcvXCINcfi8
	x8pTxU9Zff29u38XkFBonZGvxRGDVLIisYPNqyx9rb0oQB6mnSaP8DPn4zS8y9MrjptVQZFABQu
	YXp+FlTnbeiK7qUvgJRBjekypR9txc+J+12rqehbn7ymVnR7dJR9ngotBk72f1DIZuTnnhxhlpp
	hjgUM9jLgfykJ9SI3IbtUnE0TjZAXYPq9iOEfp75WOZDIRCiuoxJ+PX8W0CHsFJsZLOBIZZUV3h
	DQgMFfZH8lBpBnLU6wk2zfwqS/HLw3yaYCGZFBOKJo6wFtSkIC3F8lmMxn3EyaxRJ2FgJZWEpu9
	4DxAlthbSf9wQq+cqWEGYnNhzIKjB/kd9M2Pxz1mPmBhDRG1M1mx6AqtprBVOtMF06kyVeFBP2S
	mcAt3PN1ei9RCmYjkrwaLky0wb+JPCJkHlHIaMe1GBwsVWoxPFDCIEOddmlF5+z5FeJ3h0V8OpT
	ZfO4WhXCj439huOsocMpjzF3xOIJHMAM8uDMEfCHW+XvM9KG5iFIt5Zez6YGCHSGgdkyu4Mjf8d
	v7mf4gr59nI3ngHN6uAd4TqwiSXNyIXxOLQHCMhIyWLp+5Uy0uFhhZjEz5j6g34=
X-Received: by 2002:a05:6512:2507:b0:5c5:6eb4:2464 with SMTP id 2adb3069b0e04-5c56eb42563mr395666e87.32.1797591784639;
        Fri, 18 Dec 2026 03:03:04 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm18041803f8f.0.2026.12.18.03.03.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:03:04 -0800 (PST)
Message-ID: <fb16ca63-f49e-481d-a336-6340111c4ff5@linaro.org>
Date: Fri, 18 Dec 2026 11:03:02 +0000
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
Subject: Re: [PATCH RFC 1/2] media: uapi: Add an entity function for test
 pattern generators
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
 <20261217-tpg-compliance-v1-1-847ea066ea04@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261217-tpg-compliance-v1-1-847ea066ea04@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 10:53, Loic Poulain wrote:
> Several camera subsystems integrate a test pattern generator (TPG) that
> feeds synthetic frames into the capture pipeline. There is no entity
> function describing such a block. Drivers either leave the function
> unset, which is reported as MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN and flagged
> as a bug by v4l2-compliance, or use MEDIA_ENT_F_CAM_SENSOR.
> 
> Neither is right. A TPG is not a camera sensor, it may not support or
> emulate sensor controls such as exposure, gain or blanking, and
> userspace may want to tell it apart from a regular sensor, for instance
> to decide whether it should be exposed to the user as a camera.
> 
> Add MEDIA_ENT_F_TEST_PATTERN_GEN for entities that generate test
> frames and have no sink pad.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
