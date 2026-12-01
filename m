Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796129572;
	b=V41xuJ0mNOgiyR68Z+UC8lnE5l5Ag5JFqGrI++g6AXtccjiXL6TBIYMZvEfRH3HezF/U
	 e/V0zGXPwF6RgskzQgQXXzvNiv3rwAcdB0c1GpbAxZ3j32LBLO6MxmPco78+BmOV21ckD
	 4phgqS7fFMEpVaI+IIIYysd4S44+syt5gyDCPsXTRwjJnSG/F6EECgW7x+lYdDqCVJ0oU
	 NmP8t8uL6oAxkxKyQOeB57w0jVfw7CLqupSFxwCDuyvAcqzQUi/lNwReKqXpx1Hpi00ba
	 PsmX3KosLcM9Rg8D8PfmiC3r2piiR2668eQs9hp4wdqPkj6rB3wJS7nVXtjmKI2GpcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=y2ERGzG9F9l3zQTsVtC6dMIOge6kipj8aEFGmlLR86Y=;
	b=qwL07OOxB0XF/BDOMbWwIVjZuUOXQQcvwkPA1gdjh5F+4qHyh9Jj5UOIWFoXZ3eWU/bZ
	 svndzQm02FzilhMAOGk17kOFvPn3gZ6ier63UH8D25Ojs3LeVDm1M2H8QHvjMrZB5JTmL
	 SMEL7Pzc/hjwWdMx/3ix4MWB0UUSMBL6QpH/auy6c/FOTWNd46BI68IibxvNpb2DIHT9B
	 050SabxAZtrH4exohgcG1w/4te7o4xgS8d7nRJ4RWTS0rTxdrDyi0RCUkROIxyvyfuKdk
	 tVRbU0uQtRhOz9wYit6dLqpJNrrxzK4x9BhXaWU1yOv82Qq4hvfa2/Z6Q4aA2fPRUdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFBffdEz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C992606A681
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 12:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C992606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFBffdEz
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5495d549924so122930581cf.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 04:52:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796129571; cv=none;
        d=google.com; s=arc-20260327;
        b=cafwS8j+tYXGGzhDS1lF6I1ez0LH1koSCGguMy7BQsnoM8eKG6sPwnfOmkQlzxC9Ye
         AzAR9Na+TABJLbe0mkmNKqP/tK0Tq6bgH0uxbhJ7DjMArFWzq5pZwLZ7/E2A+lM0bw/T
         zsb1frRuHzv6z3NyeV3b3Nk+LAOPUAurE67xxA7dPX7BOWqPaNoTDNH5JguU3n2BT9wF
         JT/BN1wpiy7l7httyfsxXn/YLOj/zlOC3X3UXjq7uWYQfJyzfxEKCx6FZSdA58RPy3oV
         HLHvQGUFRCWvt6DzLjNOd8omdqZGEOBc1InkP8QX4klS4YBYY9suRPDvw60Ba5EOx9Og
         IDaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y2ERGzG9F9l3zQTsVtC6dMIOge6kipj8aEFGmlLR86Y=;
        fh=WNnpakOhH4VMFPJwd/Hql7lPK28ookjacYLBsT0kZkw=;
        b=GtUzDImw3caXlMOYesA6t+s0ScGDVAYyMnrwJh9TJyfKghUkmvGQK6NE7yiUySya2L
         uZLXzBfpNbcoBy6cKFfUzwx1qJxxJY7OYQHhT3G1bHrl+1QUISkBci/GwzCDRz7DxEOd
         +Oh/taiD7j3aOkqreqjWSOYAICFlCuSR/NMTFqPFI7DlDuPePKLcEllh6SuXTshooa9s
         Bs8VGxdgfS+lp58KzASHzcHbaLVombsBzO150oj0WghTrR7rN6PA1ySFrReXMV9ffPxw
         6+10bFO3us3RF0CfPH0txp9e4oj/NqQDVVm5A9u/4HXL7JRfOF3NIhea0jzwir82pMtz
         WuxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129571; x=1796734371; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2ERGzG9F9l3zQTsVtC6dMIOge6kipj8aEFGmlLR86Y=;
        b=VFBffdEzcCEmQghPdtF13d0Vg7f6khp6yuTAssLglVMQ49jiWCXboi0iIWc5VGqwWy
         vFeW5PugwCd01HJXaTgMHg14gddyVXr4K73Ap401IoQb4C9MurlN5iX7hq9LhvVOmsgH
         ycmp+rrHb9pJKXK+hFm8Ty95NBkr2EuQrJwgrQqBIVDGRG/IF89zoy+AuRk+CgEGw+X2
         MiA9iMmnTrd/fL8GrXB92Vt/t/EBXhNwK5fSdUj/9X9aicueHHzqzEfurVIazUAcF4Db
         lBVAoOAzbZ2WHtCKrtLYQWQo+Ld6h5zx44db2HLQKOWHEXkznkacpgJC1nBUVQpOx/gX
         mnlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129571; x=1796734371;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y2ERGzG9F9l3zQTsVtC6dMIOge6kipj8aEFGmlLR86Y=;
        b=ErvclRotKatc/EIZNTGTHo2pt5N1pqoLIuDQXR0UlAt06w/7VktUVbbL2eOsJ6yLAc
         HtVx5+MC8PYrIkPVwb2cd3d0tl6yAbnnWmKuj8TXSaErVMKFL5Bs7O6Mha/eCtP7G1UI
         q6qTjzSOlXRW1Pd8dIyGMF64RgGX52nKJ1HFWCRQzrchLd4YJlpkVAFDJrlX+rbp+h+S
         33ZSHUlQzCAa4jPNdfH68ytn+OGJtPwyVs7QvfQ3zqtJXvc0xe/0huoOGIX38OOBPqtb
         l5OMwrA9/OYE0bN9qkr5svQa4zG09UU8N8rs3jB9G1y4JbPauL3xJMyMWLQkswDegd+t
         0q6w==
X-Gm-Message-State: APuU4Z/0j1D48E0vHMQF+iawv00EC17XZkLhwo0UehA4TJBPtO4wf1i8
	0T2yiqe/zqBHnsxtScYxs4BLkw172t7en1AKmWM539P3NgEUVCM8HfBRbnt6SAjNvA66Yurbh15
	D5TWF+jXr5fBMgJcCWOIm7bopBNFbdKk=
X-Gm-Gg: AZFdTZeDoDs/yDf/r9Q7NtUHRiakVxSAgNt9b8o/JlDD6vwjKG32YyKeCG82Gygom7i
	IrNJiQhQU5YS15j46pF5fQO4AlEKRgnS5gaPbPRHAgjZ1laEHjBj3os8Q53KISLNqrEGQ3N+NzO
	FfVhxLtLpvwL5q6M0tJnYFYVdYx0VR1p4uYWM/oLoq1ep0iArWIsAUmqyvQyioRdzV1VAVd4HV2
	UMOQcxJdO92yQKXD6itjzNHJGLnC3qMz5KJGSDiEjV8GmXZ6cWRUAYxSpwOEI4ZLtUJyzzacI4J
	eRD51M9KCQdkYNbVmx/p7EmrPujb8nYZTuW415Epu1Qmve2z0lHpLj4uk4ddJfMJl/BTfUBpr36
	NA5UFMIxejQ0Z5xIwyIcBp5WudfUYo4Mhv9XV35Zi2y8bu0zhZFTmCyHpf2pu
X-Received: by 2002:a05:622a:1f0c:b0:533:8b99:fcd2 with SMTP id
 d75a77b69052e-55d76a182d4mr683179451cf.40.1796129571317; Tue, 01 Dec 2026
 04:52:51 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com>
In-Reply-To: <20261201110235.3327189-1-huynhtuankiet33@gmail.com>
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Tue, 1 Dec 2026 19:52:39 +0700
X-Gm-Features: Aa3M54q-cBHP386kKQHfRJNH5Z6f_FLD9SuM0rPIErqyb7KBgOdlLiSQoO8UHlQ
Message-ID: <CADA=zOMiL_b=Um75022qghGtfhgY_Y0zm8irDk3cogH0JWZbyA@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] media: i2c: Add Samsung S5K5E8 camera sensor driver
To: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	sakari.ailus@linux.intel.com, mchehab@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, chernyav.a@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Tuan,

Thank you for reaching out and for your willingness to
coordinate.

I'm still testing the camera driver on the Xiaomi Mi A1
(tissot) with kernel v7.4.0-rc1 to validate the driver
and its integration before sending the next patch revision.

I'm happy to follow your preferred approach for combining
our work, whether that means rebasing your series onto my
driver or integrating your improvements into a common
implementation.

I'd be glad to collaborate on the integration and testing,
particularly for the MSM8953 platform.

I'm also happy to follow the maintainers' preference on
the common implementation.

Best regards,
Hikmah Gumelar
