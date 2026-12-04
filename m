Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405874;
	b=R+k7hq296AYTFhXh4DGhS7ldfbWDa90glPdL3yMObYwZqBGsx5sfNd9aD9DiRrYNR3V+
	 1vXpYJ149u9os3voSb8r+o1LZDvuSqdqQmyBgFKOOXg7zvl0e6yWq8U/1p/uiQDLGrR20
	 ovJTjfzrTj7+MQiMrIy3IikMj6ptq/LFRPiYj4dvoQzQUSYr0w/mMyoW/K9DC5T7auRVC
	 /WXcFnxiC5FWemIGEp57P5Qfdqyun4weJ43TFhnIKePXXjimFnZ41y2LHwSxx2LnH4nNu
	 yV6L7dJaGrJHj7DsrvK9YhvSRnS3k9xNzqrZa6tX9EZdrEKh9UYNbHeiSKFkMqvaW5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3QXGc086xcmIWcd3tqFZv++RaGuJibjb1p/Zh6nCp6o=;
	b=g+rGyBPyKqDNd/AnFtn37IE+AS0Rtz1xg8WnCtubLhdO+X4S4W6+djsgP5YARctvtfOo
	 R0k0KICBaopc4vUzZprAdPN8wAu8128qbS7cx34bGZiJXAnGeFp54KONHru2hoh9OhnCK
	 2XdI9YkdClf1qTKRwHUmgMNvrOW2DI41k01ZLyrYAPMkHeaEJwaUlsFwyUNyVTS6BAvF8
	 MVOR55Bi4s/J6EAuSdi9ANK0R/iH34QUzjfw2EFTiB/rH76WcDjRZiyGVsNuO1EuGoDnw
	 BZRBaQQeFqornkM3dLPvrgZFfRUwXPdq/qz2E6Ndq6Tq4MvVYNBUkTKByt9tgwY+7eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OFk71930;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32080606A322
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 17:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32080606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OFk71930
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6860f867so65685e9.1
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 09:37:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405873; cv=none;
        d=google.com; s=arc-20260327;
        b=T0QO8yAHjk9CxTH04iaLDDtBH6ukzxjEP0wFarqnYo30acJ5nVkDEIWh5Ioi1lEcjF
         hhzdyRdrwWOy2BxXxK3U9FJGulzOroQ9/adspiTtjVvOI5NfVnnGO/vF8/H5A4faZcEk
         rSd+4MBQCFNBwxqpu8K8rKF3Ar+PzxEo9I2oR9Ig6bCX5C7XbjUSLtlEIc1VBsSwEDpJ
         v69M8rv55aJ8FhZ2Jg6XHV1OeUoCqMdGSw7qRmWRINDPAgqcHFleffB9H4wTviZ73q6C
         pQtalkbZGfD3cF15bH+C6Sd10lghucA4IjbNrJV2oDlzAfjSDDZTRlKv9HumzNwBtBKo
         OtMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3QXGc086xcmIWcd3tqFZv++RaGuJibjb1p/Zh6nCp6o=;
        fh=LJ98BfHlgoqFm2v4sK6v45hSEGOQtCZINYsglhvCXrI=;
        b=qTIwOTGZKpfMAu/skGJpvhZuZyE7DfI/ZwNE5QONKZj+6QQ10vG+iIK30FL2m/npHa
         geAd2SrrtUANGBdwVM5W5IPMw7i5oj8pZYNQ68DP1pIodwks9a3msLuVja+j3N2NuVpi
         M1zMf+THNQZmHh8SccEPnWjs2+0mk+MLlDsOjYcHqqqiExF3ViH3yLkLRrcW/tvwtn3d
         Qxc4BxOj5I7Gik0IJDcDyt5jf+wc0ofgk/brYlvsXK4YglLsW+6Nbbm7RfjcZ0m1ZEsu
         Ujg8S4f+/tGJrT+JNsP8vqqup5S/wmYRWCD1kADFAIe0WugD146CCBeovM3XR/gIb2gP
         GIHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796405873; x=1797010673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3QXGc086xcmIWcd3tqFZv++RaGuJibjb1p/Zh6nCp6o=;
        b=OFk71930o8GmLimrQCaHdUPzSvDfZbNT7eAMIGkNGGf4WIIL92xb5dJTydiLtqj2ml
         Bsa9+Gn7MIFXcRHFzdEwPbtA6jigyT5Rd4KnOF6BsEw/Uovq5d+jb5nrX+udKhZn8enD
         cYQDzSHMvJZa5xZ+ZliXmlxEh4XXcdrkLM3EzgL572xymWK+twx8if9UTnuTW0gQFnKs
         BSTxfRcNZU1BIzb5YFSh/0onn/fXOxFrNkQG5H50HutQayoF53cdNkmw29JLhFSkoVe5
         wVUUeNdjGa9SaoADpQ0R9hqrVgxup7U3UBbVmOyYA8RfTX6nBCKh1RcX4D2j+EORt/Vd
         /gXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405873; x=1797010673;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QXGc086xcmIWcd3tqFZv++RaGuJibjb1p/Zh6nCp6o=;
        b=z67d2OusWOFFWs35xptGLHWkArG6FXMAelb+h7rG/CopW19Wh9FzlcdmTXszQuyks/
         tL7/py+vIMfxxAMWunMqojfl8yBePBwiqgbir+lL44qqvuFCCP+CfqxxxuZ151XvpUpI
         MPfI+jEOQQowhQCd3GGLMDLaFtqVf1ckUn8voc9yqp9z3TPO3eb/YVF31c05PhtuM+Sh
         /bNvmU+8nhUk6y4w3/0ZF7Js/y8UEJjjuHsBj3HvYg86K8A0XBTr8oUsA0+tQKlx8yTx
         ehFtXjWhLmuPRIafPRkU3ebNSTUtfNn86FLmwSj6bESDM1Y6FsS/junlof6KChv+df5H
         TcTA==
X-Forwarded-Encrypted: i=1; AL+hErEdKNyhJthSHpc33v28wQxkx5EMa44aCn4JR/YIy0FgpwRwas2XgzDUp+kWDMtsO6S5r8YelnsNlfNkTg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+2187TJyBmRnNhc3q4Nd+8RZ/CmgTj/GebapinOx8QJh0iPi02
	yWWpJ+Ma++6hhbVRxm5w4z+SDWvEDoNY5XOPnFItrKSFjZREATp02qARh7M1jM4Mo1mtXPl/GEo
	W3G+JfST3tm3JTmJurfxApUyJFX+Ums8q6l9tJrkR
X-Gm-Gg: AZFdTZdq6RWK1VrqBZM7jAzCn/Y5cwbiK1EKLGy1dXNCN5T9BRk6zCZVya9C13rlBFH
	LSQP+H86SHwQDaDZrZcJzl3wrwzfX/JsvQSvNtsIarOREbAwWQJcaiWckrq97mg7dDPX6uNt+J2
	Dz6DdM7iUUStImkps8l4y2LknD2eLSATacfQ7OENlBAnJ3+papfimlM5Jp4kHycGZZYihWgVn8k
	D7WTL90eruMT/MliCH6sLa/rdgE4gJYW26Mm8J2J4fnP0b3hCsOZPYIX1ygtrJroApzht/1A6SO
	5n/PWMW1JKseU4zNVEb9lBOALn9FxiJNjFD+Fb0qOzyTCJrrTtOhZ07jC1Wh0QmMsbWxAiRlmCZ
	pLiZdooMR4kEOt3rmnGpAU3r3Ukd+cdcHq+Im9V3BRbxG1VO9Wva/sotNEj2hhnQ1MCUxxg==
X-Received: by 2002:a05:600c:214e:b0:4a1:eb02:37c with SMTP id
 5b1f17b1804b1-4bbf1093384mr36425e9.6.1796405871973; Fri, 04 Dec 2026 09:37:51
 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev> <20261201-feat-udmabuf-huge-pfnmap-v3-2-144cc7a48f09@linux.dev>
In-Reply-To: <20261201-feat-udmabuf-huge-pfnmap-v3-2-144cc7a48f09@linux.dev>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Fri, 4 Dec 2026 09:37:40 -0800
X-Gm-Features: Aa3M54rW6Wkj9awabJLrJNoWuV0idq6c3P_N2gvv_WQk9gXGHdkFaQZotn0RGos
Message-ID: <CABdmKX1wU79BVY8+YUYY2rJMwitxUzqtnLLdGzT0MNWSk33_dw@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] udmabuf: map huge page backed ranges with PMDs
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Philip Yang <Philip.Yang@amd.com>, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Natalie Vock <nat@pixelcluster.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:16=E2=80=AFAM Qiliang Yuan <qiliang.yuan@linux.dev=
> wrote:
>
> QEMU and crosvm hand guest memory to the host renderer and display as
> udmabufs for virtio-gpu blob resources. The guest memory is a memfd that
> is often backed by 2 MiB huge pages, and the host process mmap()s the
> dma-buf to access it with the CPU.
>
> udmabuf maps every page with its own PTE: the first fault inserts a PFN
> for each 4 KiB page of the whole VMA. Mapping and touching 4 GiB this way
> takes over 200 ms and a million PTEs, although the memory behind it is
> 2048 huge pages.
>
> Add a ->huge_fault() handler that maps a PMD-sized range with one PMD whe=
n
> it is backed by an aligned run of contiguous PFNs, and falls back to PTEs
> otherwise. Limit the pre-mapping on a fault to the PMD-sized range of the
> fault, so that it stays within one page table and never covers a range th=
at
> is mapped with a PMD. Buffers backed by 4 KiB pages now take a fault for
> each PMD-sized range rather than one for the whole VMA, about 1.5 us each=
,
> or under 1 ms per GiB. The THP settings in sysfs don't apply to VM_PFNMAP
> mappings, so only MADV_NOHUGEPAGE and PR_SET_THP_DISABLE stop the PMD
> mappings.
>
> This depends on the series "mm: fix races between huge and non-huge
> faults in PFN mappings", which keeps a PTE fault that races with a PMD
> fault on the same range, after THP was disabled, from hitting a
> VM_BUG_ON or failing with VM_FAULT_OOM.
>
> Mapping a udmabuf over a memfd filled with data and reading a byte of
> each 4 KiB page through the mapping, base and patched kernels alternating
> over 6 rounds of 5 runs (7 runs for shmem 4K), median of the per-round
> medians and range in parentheses; nothp marks a task with
> PR_SET_THP_DISABLE set:
>
>   backing         size         before (ms)         after (ms)   change
>   hugetlb         256M    12.7 (12.6-13.9)      0.9 (0.9-0.9)     -93%
>   hugetlb           1G    50.5 (50.5-50.9)      3.7 (3.6-3.7)     -93%
>   hugetlb           4G       201 (201-202)   13.8 (13.5-13.9)     -93%
>   hugetlb           8G       402 (402-403)   26.8 (26.3-27.0)     -93%
>   shmem THP         1G    50.6 (50.6-50.8)      3.7 (3.6-3.7)     -93%
>   shmem THP         4G       201 (199-203)   13.7 (13.3-13.8)     -93%
>   shmem 4K          1G    50.5 (50.0-50.6)   51.4 (51.2-52.1)      +2%
>   shmem 4K nothp    1G    50.5 (50.2-50.7)   51.4 (51.1-51.5)      +2%
>   shmem 4K          4G       202 (201-202)      204 (204-205)      +1%
>
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  drivers/dma-buf/udmabuf.c | 73 +++++++++++++++++++++++++++++++++++++++++=
++----
>  1 file changed, 68 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
> index 018937435356e..dd98d5a1b69fc 100644
> --- a/drivers/dma-buf/udmabuf.c
> +++ b/drivers/dma-buf/udmabuf.c
> @@ -44,12 +44,67 @@ struct udmabuf {
>         struct miscdevice *device;
>  };
>
> +#ifdef CONFIG_ARCH_SUPPORTS_HUGE_PFNMAP

I think you can switch both guards to CONFIG_ARCH_SUPPORTS_PMD_PFNMAP
and drop the if (!IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP)) below.
(That's also what the DRM helper does in drm_gem_shmem_helper.c.)

> +/*
> + * Return whether the PMD-sized range of @vma at @addr is backed by one =
aligned
> + * run of contiguous PFNs, which can then be mapped with a single PMD.
> + */
> +static bool udmabuf_pmd_mappable(struct vm_area_struct *vma, unsigned lo=
ng addr,
> +                                unsigned long *pfn)
> +{
> +       struct udmabuf *ubuf =3D vma->vm_private_data;
> +       const pgoff_t nr =3D PMD_SIZE >> PAGE_SHIFT;
> +       unsigned long first;
> +       pgoff_t pgoff, i;
> +
> +       if (!IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP))
> +               return false;
> +
> +       if (!IS_ALIGNED(addr, PMD_SIZE) || addr < vma->vm_start ||
> +           vma->vm_end - addr < PMD_SIZE)
> +               return false;
> +
> +       pgoff =3D vma->vm_pgoff + ((addr - vma->vm_start) >> PAGE_SHIFT);

You can use linear_page_index(vma, addr) here and below in udmabuf_vm_fault=
().

> +       if (pgoff >=3D ubuf->pagecount || ubuf->pagecount - pgoff < nr)
> +               return false;
> +
> +       first =3D page_to_pfn(ubuf->pages[pgoff]);
> +       if (!IS_ALIGNED(first, nr))
> +               return false;
> +
> +       for (i =3D 1; i < nr; i++) {
> +               if (page_to_pfn(ubuf->pages[pgoff + i]) !=3D first + i)
> +                       return false;
> +       }
> +
> +       *pfn =3D first;
> +       return true;
> +}
> +
> +/*
> + * The THP settings in /sys/kernel/mm/transparent_hugepage/ don't apply =
to
> + * VM_PFNMAP mappings, so this is called even when THP is set to "never"=
.
> + * Only MADV_NOHUGEPAGE or PR_SET_THP_DISABLE keep it from being called.
> + */
> +static vm_fault_t udmabuf_vm_huge_fault(struct vm_fault *vmf,
> +                                       unsigned int order)
> +{
> +       unsigned long pfn;
> +
> +       if (order !=3D PMD_ORDER ||
> +           !udmabuf_pmd_mappable(vmf->vma, vmf->address & PMD_MASK, &pfn=
))
> +               return VM_FAULT_FALLBACK;
> +
> +       return vmf_insert_pfn_pmd(vmf, pfn, vmf->flags & FAULT_FLAG_WRITE=
);
> +}
> +#endif
> +
>  static vm_fault_t udmabuf_vm_fault(struct vm_fault *vmf)
>  {
>         struct vm_area_struct *vma =3D vmf->vma;
>         struct udmabuf *ubuf =3D vma->vm_private_data;
>         pgoff_t pgoff =3D vmf->pgoff;
> -       unsigned long addr, pfn;
> +       unsigned long addr, end, pfn;
>         vm_fault_t ret;
>
>         if (pgoff >=3D ubuf->pagecount)
> @@ -61,11 +116,16 @@ static vm_fault_t udmabuf_vm_fault(struct vm_fault *=
vmf)
>         if (ret & VM_FAULT_ERROR)
>                 return ret;
>
> -       /* pre fault */
> -       pgoff =3D vma->vm_pgoff;
> -       addr =3D vma->vm_start;
> +       /*
> +        * Pre-fault the rest of the PMD-sized range of the fault. Stayin=
g
> +        * within its page table keeps the walk off the ranges that
> +        * udmabuf_vm_huge_fault() maps with a PMD.
> +        */
> +       addr =3D max(vma->vm_start, vmf->address & PMD_MASK);
> +       end =3D pmd_addr_end(vmf->address, vma->vm_end);
> +       pgoff =3D vma->vm_pgoff + ((addr - vma->vm_start) >> PAGE_SHIFT);

I saw your reply to sashiko. Kind of too bad we can't use
pte_table_clamped_end(vmf->address, vma->vm_end) (commit 169169e26ab4)
here yet since drm-misc-next is based on 7.4-rc2 and doesn't have it
yet. I guess we have to wait on Lorenzo's series anyway.

> -       for (; addr < vma->vm_end; pgoff++, addr +=3D PAGE_SIZE) {
> +       for (; addr < end; pgoff++, addr +=3D PAGE_SIZE) {
>                 if (addr =3D=3D vmf->address)
>                         continue;
>
> @@ -89,6 +149,9 @@ static vm_fault_t udmabuf_vm_fault(struct vm_fault *vm=
f)
>
>  static const struct vm_operations_struct udmabuf_vm_ops =3D {
>         .fault =3D udmabuf_vm_fault,
> +#ifdef CONFIG_ARCH_SUPPORTS_HUGE_PFNMAP
> +       .huge_fault =3D udmabuf_vm_huge_fault,
> +#endif
>  };
>
>  static int mmap_udmabuf(struct dma_buf *buf, struct vm_area_struct *vma)
>
> --
> 2.43.0
>
