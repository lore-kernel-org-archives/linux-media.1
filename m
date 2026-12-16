Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385635;
	b=EKDlAARI3smdSMr6gtiAQocRAcrr/G8hHagMuqcYgoRhk7ABrpwqigbC2SL7MPRIlMHK
	 8GK9whRsNiK0nnMtelkWPXWZlkKIk3ow5l1vAxotxP7c2n/iXIoouspEatgMrtt5NseYt
	 6fjfflwaU0Wca3qpElL3s4jzPUfwpdYFtNGDH21ckwpm/fLJTshD/lvE6wOuGEWIefsZJ
	 xPXIEnXfUjEhJF/QmAkVNrXzYc0RPhl0TNNs3imvgdGz0uyW5ysI64tVVE+9vcC+7mlCL
	 T3TXp+tBHomPW29JsitLogyW2HW/KcZUi5VpHHxX9CSnrHoWXLitmgKLR2S4Ib843Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M2ALotoRyetl5BzvPqRV7R8ykooFzr8CLMHpD25K0mE=;
	b=mVfFv9n1O3rc/e/9R9tNYa9j6i/MryMLKHvjc1ZKUzQW73w30KaVsabsmRrE9ZCNT6KT
	 9JsumPkWftUDbaOLE7yXWOBcmvPyTlFZ3M4TTF/va+1l2aGVNHC0rslkJZdC1eH5313bS
	 IBO/qqCnHu/87q8CXazO+mngLwI8dUnYLaqHpe3iONojnyrvJ1l528Xrn7zY7NwPRRW4D
	 MGcRtBv+5FeUb3wc43qjdognH/ouguqV+H9Jls5XArlYmSRGTDJz1VakP5GjtpZ48fu0n
	 zS1GaeW3X7UjCKuZXgAVSjlFFNpX1YMtiffvov2Zoa7Km3jFIx09yRDvzPI39iq7lGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPokM5U6;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2CB606A321
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 01:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2CB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPokM5U6
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1430eec0070so69233c88.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 17:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385633; x=1797990433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M2ALotoRyetl5BzvPqRV7R8ykooFzr8CLMHpD25K0mE=;
        b=TPokM5U6znyUsZF8XYR9s3t6uzF4IdcZN+XI+XWdc7Z2kNnZbB0YOikun4pSshpFAe
         gi3kdJ9X0juQ7jCXA36g8VSMsOk/K3f8UD2ULtxaDZGKvaO326tTB2mwgw5a01RtE/My
         /FnSLLbShck1ojM9YIU0vHl+0lEMNfO4UhF6/W34C30ctHGOziHhKqA8fC932EsDpY9k
         0CPcYR7qChfboVGVrjPyMNm0HcZjvTOBRjU8IJ/Ip3pDUfhW+np/wxZAbHcSrzc+IByW
         wsuAOq1Vm+NKxpD5SBLrw2P9kpqLYbTvEjUMHmXXG5BJuMMMm/2NBqbQELWE8TRlbiyd
         7RSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385633; x=1797990433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M2ALotoRyetl5BzvPqRV7R8ykooFzr8CLMHpD25K0mE=;
        b=1kVYq1sHKuA2ilqoY0m3lE1qzZ+K1Qes1R5g/CJU6EgjUNIKh0RjXW6J7caeitkcny
         uBUPjIMecG+JuDjMnkCztmv0oPavQvT1EImphuY1qg4fvIyqfRai2lV4Fn/wnk5j2T52
         ojVxa1SuHNisALLV3MFyhrxIxe+VhYjQwAgysQ97gmnot4pOiWM4X7u2d6oLtY1nA4Eb
         +MYJ3JQl7s0+y+K5xMEU1/6scWbOiZiiKzkd5roJP4NEISwNYvwuVPbPnO+Tcbq1wFZV
         GQ4NWlzXHwWw82KRFQ9C+2NYPjsrPVJ6pDhKsNEwZiescvG/8ZJ+4QAWYdd7LR0Eer7m
         cKcQ==
X-Forwarded-Encrypted: i=1; AL+hErE1f0m101hYqRMVRbS8/1mKwp1Erlx7MhI91OMK2sXQ286zqGoi4Nv3k8oSIPFBGw/95fN+kE2xblWURw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHoo08mZiXZ1XdrAt09Fn2GW/dKviqM40X1eVF9ktEA85erbAe
	VMAZvjnZvJ3qp8MZMkOfiYc6TgchyNwY9qBViZN0F2WkkCM8nTEF9srE
X-Gm-Gg: AZFdTZcJQFTbzJTPJLwUk6wDvTv21cszf28BwocNI8WuwkyxkXNaVmv+oxx6P0838Xu
	rTyOJ5/4sklV8RFWPJGrMAeyNx3NELZmF0K0jCA7lN26sY+ulVECoqDfjgF7HsorjMCqNzr/bnW
	zL2lJYRH/lKxXTjQn6nO7njmivXAPxyKxu5Z18bWVCiiHaxTDr3Ly8FBnNG6OKY0u8EGinLOkDo
	MCKimQuxhOMP1/Nasw1eWDIJEOZDf7OjMcvmLf2QMdftOCJq3ShAJ94xtdWKsRGOz4GudY0gFhI
	LSH9XgtrnMPqqM7g/ZmwHz+yg5oVjAsDvQVd7b2PDuIZGJNyiUiQ6J57c/lXmNet6JA99JawEmG
	gVTXCn/d8F2oTlj0VqXjXVAOzQAMdGRNoHI/qiyCmnqdHd0Lq8tqswEjI4ubWk2df8zSD86iPS6
	6fW1tRk71pd0ALgpJbxzI0ZYnr5U+GyeBsVBkF344/JZaL8tLfQJT7Ggfy0sI51swlE3+Qy0DJv
	q68x1uN5zFz8g0ys++/n4N4Y1/YsGzxjk+XDZnQ8JzNOOO4J9C5/P7m9L8z5MfmF6i5+kzUMOsz
	JvSCVT0uGFlcuC7OhqSVRxJpvFTPEQY121LnAJ1mW6HuDmC06EpVvC0yTk2PCYd1u5TPBzYmn2F
	5sYqKmVLpHw+S6BwuiI3lqT2g
X-Received: by 2002:a05:7023:e58:10b0:1b7:7c8a:233b with SMTP id a92af1059eb24-1b855475878mr1990956c88.1.1797385632938;
        Tue, 15 Dec 2026 17:47:12 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm7452146c88.6.2026.12.15.17.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:47:12 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	Connor Abbott <cwabbott0@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
Date: Wed, 16 Dec 2026 10:47:05 +0900
Message-ID: <20261216014705.759-1-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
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

On Tue, Dec 15, 2026 at 2:37 PM Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> Use the existing job fence to detect if an unmap on a different queue
> races ahead of a map job.  This way, any failed unmap is legitimately
> a kernel bug.

[...]

> @@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job *job)
>  		dma_resv_add_fence(obj->resv, job->fence,
>  				   DMA_RESV_USAGE_KERNEL);
>  	}
> +
> +	list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
> +		/*
> +		 * A VMA created by a remap step splitting an existing VMA
> +		 * will already hold a fence from the original VMA
> +		 */
> +		if (vma->map_fence)
> +			continue;
> +		vma->map_fence = dma_fence_get(job->fence);
> +	}
>  }

The original VMA only holds a fence until the job that created it is
freed, as msm_vma_job_free() clears map_fence then. After that, the
prev/next VMAs of a remap start with a NULL map_fence and get the
remap job's fence here, although that job does not map them: their
pages were mapped by the earlier job.

For example, with V mapped by a job that has since been freed: J1 on
queue 1 unmaps the middle of V and waits for an in-fence, then J2 on
queue 2 unmaps the prev VMA that J1 left. The two do not overlap, but
J2's unmap op takes J1's fence as its map_fence, so if J2 runs first,
it fails with "out of order unmap!" and the VM is marked unusable. The
same happens when a map on one queue replaces part of V, and the rest
of V is unmapped on another queue.

Maybe prev/next could take over the original VMA's map_fence as it is,
NULL or not, and only get the job's fence when the original VMA was
created by the same job?

This is from reading the code; I haven't reproduced it.

Thanks,
Jiwoo Kim
