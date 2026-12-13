Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121270;
	b=s42fHh++cDF10rF5/d9JwzfedMMZHy0Fm4s8pWYovFvKHE3uFDpYFlgvE6GlBREujOJf
	 FbUm9Iw+GVY9kW+fDtOqAZQrK28lqeiT6fAIksweLOHg0satM6hHuSNX54/tWWilbTSd+
	 oNSTjt8hucPO43zS1/EYwLkVhTL6w21a43eAyC+lyz7EOwOSelMZN8Fgi+l9ri5ia7M66
	 Lry2gxjXAtcsd7bGanQMRQFrt/+4sL1L6RRXHnNL8p9tG659P5xipgPUplr7VdPmtibNF
	 dkyw+cRsN0gNzbHVge3qFNjL4arRm6H/FGr1VbIxgZvg9ZulvbffqWTK6KbaS3r/5Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
	b=mX44//1W2jVpTpw532Gb0M9udQrZS9AKU4YsrZrDf679rWrR69GTQ7yqAN0XBggAUNDT
	 tru/cX/tXrEexKzrFnylk0ZKzIsLc7pRm5gNKvHONDdznIMUekqfG+LkLB0gtXV3mseeE
	 4A6JOicoSep1Du8es26wxftRAPq/nEcYlagNOFtU/Z79TNBzK30n/5bHl2QcuKPgI8+YA
	 FT190Op2FjINmQDVloR7GzRl8Id9OvvKCtSF/XtmOGaRM53hl/I4OPgbdQK+7EzDQ4Prn
	 xO325Kj+6d7bnXE1d7D8U6/G1qxOJC4WGecKDADx8xACp79z1yX1maDBWNtWak/a2IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SpNdVuZP;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E82606A31A
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 00:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SpNdVuZP
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so1240742f8f.3
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 16:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797121268; x=1797726068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
        b=SpNdVuZPxYLoUkkmCY5RvereNQVHurS2hK8l2zGZCCJRlYOKsuA7AHaKyymCMVxdit
         CK1MvMXZmLtldO2AH/YoTp2V/2imGiC5ywL5eNUGVpU5HHARj5hlRWUjkV1DqtfhxNey
         eyg9c6Ph2y6dOMHe/+6xnm82lp3qKdaGKQvchpr/QkEFYfxkO+YapcmStqLCIYQI2ACA
         HYyuvp5PjlWx72GBOz22CKU5B6LZUIAYNzGYN5daamRyZVlKeZBhK0YEgYkZcOlGiBsR
         QKtJcoXqh7XPuDoL8+2JJLGbaJEhUWqrmI6EA7b9xQy9K1hSGAAXl8b9B9l/TAn10h/0
         5fsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121268; x=1797726068;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3ywSfQvtO8K3cm9D1RM5pxEwPmG/c8YhcnhagH5NBg=;
        b=t5JxQzGxp6w30odGSw97QC0mZJH9xBEA64RWjbkTI/BcRycFljvJWCObcpp16ck3+q
         EhoXkFHDAbKZ0oCtGVgO/SIGW65bnVDLxpwP3c2VUPqdaw7Q6f+mLm3zKZXWTv7Zit7o
         oxJ58m/MRvdVQBVcukkQW7awa1Y+xY3jF8YU/S7h5pV1p8UyyPzJOGRGRMYMY4sQ7Pmu
         nrRyuA/p+0xBohlRIEpZ2l3xMt46B9y1dxhvOa9q/giiEXIkBBiq5Zg8nCLM4ivJTs2q
         P64CkLUYtUH4AVgRfobC6NBX5ocQOGNMyiILD62hHVSvtEfTCvLB50lg1Rd/+b33r/lV
         zRRQ==
X-Forwarded-Encrypted: i=1; AL+hErFJFWYgjZHREGSsuhDHZUBm350Zb6dMyZMijXeRNk6y9dKJsIOLEB0Ht/kLHA/JkJlLEdx8AcH0sRx83Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbwz+4C4ufumTXr/kP7wGW45CX2w74Wedr9rugJ1/V0K93BwLW
	B+qaKnPTgOVqMVeQ3wR6WHyrX/1Lyy3BEtFMsv3ESiQ1JIDmp+Exotk+oY0zEOJXOFqRtVmrE1Y
	49n2e8B4=
X-Gm-Gg: AZFdTZe4TZDvyRPY34aQFdBGkpxKtaDEJJT/3W4ClQe/Yc0rv+8evLMs1AMfkD8kgbY
	Vy5nrcfOSOuA4mC0V3RXLcNXZ249/f1UyTwiAmFU/kn3rVhPlg58CT4ZYdJtEGrzMAMDqRm9+96
	xQto/gsizsoWx4CcMKjXfzOdDltZRkA5kgA2fgnMl4Q2FJTvb/wdFYHYRcPZmOk9azHxAe74J3i
	NtJhh/otHCSLkjEwWwsMGgFJCTZpucFWgrHYIO1KYLXrM7BGpCiMdLwXsMjchltqDMHmwrodVE/
	txMPEk/1a9lEqZz4J5Wqg8hYPvNEhS0BRo9UmyskifSj//MLZ2WzTRNy5U1ZrPe+jZbiHY9PlOZ
	upFIqEf9AlcsJm0DyBWT+venwNc5PGCa0waG3AS7oxuCzZU9FEhCQThVoPWvRWKJI0WPldEZTs5
	HU5uWo0rMcO+RWM3uo2uY/kdZMHjHHwofnMeQiGVZsHV5HK0ckl6HNSsc5w8xZDhbkxGCr+Sw/+
	MhR0UKTWZSS9kgsHXUu2Hx4lijpyvOYjM9hsvsiwV6Av+ZJWbuQSTTwNxhMgXmCUMtmO5aYIRBA
	7M/Q6axanbpCcbHBW4Qy4dZ5gNZ58VCzSkh1WvfeoNnA9lhHCalTuY+5WFNreu8=
X-Received: by 2002:a05:6000:2389:b0:4b7:760c:71ac with SMTP id ffacd0b85a97d-4e55ad9a073mr3845400f8f.24.1797121267770;
        Sat, 12 Dec 2026 16:21:07 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm572026f8f.27.2026.12.12.16.21.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 16:21:07 -0800 (PST)
Message-ID: <466d2ddc-2526-49ba-acc4-d60ba37f6062@linaro.org>
Date: Sun, 13 Dec 2026 00:21:03 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
 <202f1240-87e7-4f6d-b594-172248c2eebf@linaro.org>
 <20261213010653.78eb7817@foz.lan>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213010653.78eb7817@foz.lan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 13/12/2026 00:06, Mauro Carvalho Chehab wrote:
> Hi Bryan,
> 
> On Sat, 12 Dec 2026 23:02:19 +0000
> Bryan O'Donoghue <bryan.odonoghue@linaro.org> wrote:
> 
>> On 12/12/2026 16:41, David Heidelberg wrote:
>>> I'm afraid this commit made a slideshow from imx519 and imx363
> 
>>> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
> There's something broken you your e-mailer.
> 
> See, the above line was actually:
> 
> 	> > (downstream code, thou still, not shiny ccs driver yet :) ).
> 
> But you ended replacing :) by something that causes Patchwork to reject
> your message:
I clicked "Terminate" on a prompt when composing a reply wasn't 
intentional to send an email yet.

I wonder if this response is mangled ? I assume not.

---
bod
