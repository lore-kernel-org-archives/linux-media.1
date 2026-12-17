Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525477;
	b=Rlgt+qvXgMDF8Dgb3kxrpaF5G6h5BUFEGsvhdNe0fjjJiEtsYzOUhgrPlHVPJiQtNFx6
	 m9XzVuaFbN13ITVEBUwYWIAOJWoElNDKAn2dnFAjdJpGqkxuZ4w1p5hkRLJhocEWQF/vT
	 xG8Wmix04YT82PLtESQ9hrQ3dwpjpz/qhgB9zpCs2Xu75d0Gmke3dZN6dIA/qmF1PRT6o
	 9StN8GZN1XI1Mvpww1GsuA8zMspPLKHnS/pEWp8uVaXuelxiNnF98bKp/961b8+1ygbtP
	 oY4pVg/nTb/jeiKTAMtlLqGVjI/iqGttKuREM8JPkTXKnjpSldRyHxh48Bfd5cGR4Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3HlkMBhhHLuWj+/8C3ZHrDotFku+72Vxef5WXHJ/XQM=;
	b=wK5vvVP6xuDEj7gFRbhBsNC+gqOndPcb5H3ZkXjSKISVOILtwsbV4v0IQ0UqhvkRt3nD
	 /ggCrPYIn+zzq5egjnu5Z1E1ponE5lUSVdw/sKYHjjbNWTc18c2jJVxoyd9zUYqDd7471
	 wTzYr4ulhQkSCqAleQCRcg40qhTmshyW/Y2vRLbzTDsEuGQql/i326DygdO36ZwNaEmSm
	 40wwUsvbLFd856A1GKbtP5Zdx6e/GVfAaRZo3HTQaY5xvZ2NMqO00zQDXZKDNDQrSa7Lu
	 xwmSxxKZmIZSnsjBMCMywCXjnhXmR02/mvZagoJ94LS+okY2FjHKlvmBzdlMjPwe6/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7AcnYyf;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D8A6606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D8A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7AcnYyf
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1473027eec.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 08:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797525476; x=1798130276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3HlkMBhhHLuWj+/8C3ZHrDotFku+72Vxef5WXHJ/XQM=;
        b=k7AcnYyfRtR7ZZzYxEeD6CpPACTGuRnXCeFDGkz4Nyj18beveBZN+ItByzfZg4PwXA
         Y2VEUYhC2yxvVzd6/FmVTv8ORxCoSDZ6TgAwpumrdXa+sOL0GASdFHr+ZVF6HGra03x5
         zAWamqGnNl/Tp/HNMDFAsT4FYeYkVuINcGTXe1ClMf4Xt6lEiVBqq5GmVkLPse3DrtAI
         3CFZv2LwpPSblYn5IEuF5AkH0lCWnpXisQFagD7mJemr3HwvLXw15t1v7i29ejfn5AhA
         28hkIrriF7sjsf+0e6KpBw/D/+L/l3h+IRBIyevjoRhq7BQ3YHc/hPnO4VNRWcn6iMxR
         mCKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525476; x=1798130276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3HlkMBhhHLuWj+/8C3ZHrDotFku+72Vxef5WXHJ/XQM=;
        b=URoERABEZN29M/VI6AQ6+eBVKzappjGGMS3gtL5mrUZsv0aG6lrmQnLVXk6FjMNEss
         Rgjx7TiQdoHJ4Sh1UnVZ1E985cGc9CjXVtzfsj56D5q57oH8tV+hvW/Uj/yBPKJ5WmXH
         cOWxfRFMomaVmX8/Dh7W/BQFG6/31eR4kH4INy8+WaSNoaZilYPcW7ssT+gPUvI8/OpC
         cZ58BvfPKBBx/FlfklSUejfSDT5cL6t6UNjHk0DyW3jfZAELZv9XsurFiu18uc1hWusx
         UiOPzXVtSfreejLMYPCDNH5nIHGTXyxCknKeZBbxiPRrZtjwCnrUt2L+38B1OyQxwFTw
         7uhw==
X-Forwarded-Encrypted: i=1; AL+hErEPzuVT0HZRWA+vSl6g6JeJzxIZTWnjxDOwvODCDHBNXWCJp508WDGcH1IQ8i+lNBhxZKVuecBVEZgviA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkyENUrFivAguh5VH39hA76wyWrfnmvAPBFdZPBQ9peUx67d4k
	gyiW7E5MEiCRghiDnXwqL8QH9+ZNG44VXgnhXInbGIPTnYmeq6G2qbxD
X-Gm-Gg: AZFdTZeMfpVq1dep7V4HJ96SDdSYqYf8VLZQewebtETZErq090FfQbM7gUu4cfDOX/+
	t1dSfan77u8IV9h34yneOiB4qcVKdRBS6ADPTkvsb+oFA2YC3zE0QJPGHJohdjE+YyAs+XwjZmN
	KysDB+RJMLMYJDYb/YT4XuD5Ral+GgHl4n0MIhbh1zd7Quv2PEC3e3O8lLXVdOlyHCRPIwB7gGK
	BQkG8ycbWVz2w/k2GDYTXV8ni7Fph0+Fq8MQQuY5Ayh9cymiq329f4Pt2OQIxIxt9iuWGRmxZ8i
	F/ZyhV380VD6rVeT+BCUPgV5FMKeeAMFxtVuYvUa/AiluhC0oMrGh5IsWkzY0NYblkjzbyS98JI
	5Zlxy+NPMLUqO5eI7H8zXUOm1CP3CjvG4cdLDmFCQ6jmSjej1UvqYHhSzvHedj7cB2OOk2CCE5s
	rSdtctANy+X6j671WUzVs+nCyfoLGRWQ/zYYOlx0HkBbNCeDAGCq1QA9//NPJOxTgnTIpDNVMhs
	0kw21rHPVf18UuremqPvFdnmS6fu9KloI12MSrSYi7l975kSzByZ2jbKjjClA5hzFWzTQ3YQgSK
	lbrIfrp00hJpXvPg/ivOwU0N0cVXvZy3Gb51BJD89yCbKlS8NNgYX1PIDLk=
X-Received: by 2002:a05:7300:7247:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a725b2caamr3096092eec.9.1797525475248;
        Thu, 17 Dec 2026 08:37:55 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm18799135c88.2.2026.12.17.08.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:37:54 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ricardo Ribalda <ribalda@chromium.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: Re: [PATCH] media: uvcvideo: Fix lock order inversion in uvc_ctrl_add_event()
Date: Fri, 18 Dec 2026 00:37:48 +0800
Message-Id: <20261217163748.3968953-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217162948.GD3225@killaraus.ideasonboard.com>
References: <20261217153434.3949054-1-xyangxi5@gmail.com> <20261217162948.GD3225@killaraus.ideasonboard.com>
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

On Thu, Dec 17, 2026 at 04:29:48PM +0000, Laurent Pinchart wrote:
> How have you tested this (on real hardware) ?

Dear Laurent,

I have not tested this on physical UVC hardware. I tested it on mainline
7.4.0-rc7 (with CONFIG_PROVE_LOCKING=y) in QEMU/KVM using the in-tree
dummy_hcd and raw_gadget drivers to emulate a UVC 1.10 device exposing a
Processing Unit Brightness control and a status interrupt IN endpoint.

On the host side, one thread loops VIDIOC_SUBSCRIBE_EVENT (with
V4L2_EVENT_SUB_FL_SEND_INITIAL), VIDIOC_DQEVENT, and
VIDIOC_UNSUBSCRIBE_EVENT on V4L2_CID_BRIGHTNESS, while a second thread
loops VIDIOC_G_EXT_CTRLS and the emulated device streams valid control
status change interrupt packets (with a 30 ms delay on GET_CUR).

Before the patch, this triggers the lockdep circular locking warning and
deadlocks after 5 status events (0 subscribe iterations completed). With
the patch applied, the same test completes 476 subscribe/unsubscribe
iterations across 796+ status events in 25 seconds with no lockdep
warnings and no hang.

Best regards,
Yangxi

