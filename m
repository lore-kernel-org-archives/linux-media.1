Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797523925;
	b=2PGJHcqSy9QumwNi6julChSFY4RBppdwJdlfFi7llFN3ky3w1MTCELZuoVqOQMwBSUDa
	 avxNxuMtMuyvvYESL3aCSFW1VE8NYjvYpvdxszOAr45P4QAWRT2ANUIS0Bs9/mWu5dTAS
	 n5S/KW1B2F9IX7PrKZWQGhr2LiPbxsvwIl9tuxjRF/7Fw0Z3kwCGoZGk625/4sazvzgM0
	 v+XgQJY7ksQ0GXjIFm2tfz0a9UO+LS1sPWdNHugNJgtUtB6CLwsjk2397Z9q//dwYR5M9
	 uWsFETtHzo1zEMcdxo66aitYbhOED3SBs/cdUsoJScomkXRTfGUvnJVJpJx19TAX2mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
	b=4oBa1LaG17vd0U/HmrK52svhgFxcjleSNZaZaSg6AFwDs3taBcV0J5ZC2Gstki/A+pfq
	 LhZP0J2Tpg7QH4k5JZOcLP5r14BwIyxigZePk1leW+V3NauExqNvF/jrRr0JOAa32/4m/
	 8gsfGr5GaSyTE1v7oIVzndwlRy2H3AvO0DLstMLw9MJxn/z5yzoydYI2aoUTXutX6doWg
	 vZ5AR2Ufwuamrk+X+ulxRI8x5EAg6X0x2uY3jxEZ17UXlLg7S02/VBM2lXQo7C/4KEju2
	 bxpJEWzAphnKY9/+TeNSx/pbPDMsJIaC/eE0KFZKKulzTbC/10Q0YsNoWauDmNiqA5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C+0BghPU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE553606A323
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE553606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C+0BghPU
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92446832f5cso7353446d6.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 08:12:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797523923; cv=none;
        d=google.com; s=arc-20260327;
        b=YRZtcSHA4w5l0qOK2ipwkTC+yL9n9+JTUnPLdBPdhIJptNBDbUi4IrF7X5OGEd11gN
         Y8PcQ54BdSiauiWm9BUje011Ud5O73ITimF3Mryx0hq6GUd3Z4uNjSV4cqIO1+i5YB7N
         h1A3UEexbXYv6j8xUZjy4VR1zsaaVY//gpsePFKE1SK0MRGZ536K4z+zt6iGvoHlhHdX
         bdQXAoJv3DM3EvuPHvku8eWLYrT7NCWUIZ8ycFxUdCWHC63iI0EEVC/cVHfNJG0MzPF1
         +U9C+oqPjT8lkU7TW2pb77MtvdVimi6PNmhVIkU60yOvY/fcua+PGjK6WPqZri8Rtidl
         2cXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        fh=bQ3ThMYmN/WR62GnT4Cm2hLPHkZk53JT2TJI4YiTcns=;
        b=AE1xhtvndw9HpGQdQrHfJTFNGDuwtchh60z8+P+ZosRgJ2bR1DczpYmlS72OQWsR/R
         Bad6egdYKa44XamwzWEIJ+Kya/pmsebCeanPruUfZiyDoi2++h4feF49kWWUncet/MVf
         80t9Izpc2YdLv23k0BOo+YNvqSosRZldzCsNRIxsgpVotHNsihnJGeRNIkgFl8z/czbl
         LA2P8LM6wrA77pKSmRaFNPcyynApntyOyDUASCWo3eWZM8PZy5mNCu8n5QJxpB70TDcu
         YXSvNhxMWQGTb4tIIAzdSKltjpAH3Ny69LcnUZYUzP3PQv+dY3BQjEdl4Iv84+ZNriZe
         e2kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523923; x=1798128723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        b=C+0BghPUWQu6My3Iml+GQVyVEQO2f6WstIDG03GMH0re2g9sfURKhIX0tvUaAxkrMk
         OhCxPWlefGEhN5UTAvmiUM5/3VrJzhV0h09gSFsK0tW4L/oksq9D1tmYXaHz9xo4/97k
         T+BD7e9JL+Kx6vob4Lm2h6zrY2gxecPLpRxTlv0lLwcow4xj+DNqFO12Bd432Mp2LltF
         xcCf/UTe5BNMJspt+GTjRfd5KB0QnP/D9Ke9PtUlmmBp+tsIGqRetK3Jk+90REXmorTY
         JG3+6Ja5NRanXYtIKH9zK2Ml8/RyxQg+21ckpsueiRjiA5FQrjap77hA0rw9qL3psYq1
         TbQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523923; x=1798128723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        b=fl94wdHRPKvCLSSTl6ue8ZL6RVBSJDqhsQHIm/ltjOayPfEvi8jZV3IRVzE0+eOwK9
         2xaoVGAHLqUmb36TK3Zs3c7IavPqxeVDJW5KPrL4r9WUZkd42aWOpOMvsad8Sc+Ffbku
         bvx3Bm8s5BE8JHGAEhA0IZRAywF4A9iHtOEKgeGyIBmaIa5VahNrj96uEijQiA9Ek4GA
         RGQ/qFqz1RV0gXaveultbgyrql2LH27rAUyE4MwH2iVGW1+zubYFH98kviG1LUPiFJSh
         59XZdtNk+tnoWtq/x2MxhvQH6nhNU6fqv42wEO+/ITeCTidm2Qugnswi+D+1G84EOCyz
         Zlxg==
X-Forwarded-Encrypted: i=1; AL+hErG5idJVhAQCmMsmehoaiZtTgogFHOJ/QX2q7GC3lYXWVnNxDmFDE24PJmvHBQcj1G6nQj8dJKMcfC6fgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0eaaGjUgy0Ck4ag8G0GM9a4P7t6obc+cs3C3goVXywQF02Lp1
	45DcAuigDssDHwUzgMytsS4uoS8X2eXXTMu14N9jJTFf2J2xpNCFAPPmJu4LoXt2BML11FgnYvJ
	7fzvr3ZqjzFwHA4ylGJkX6m2NSn9gz/oxQo7YQ/81
X-Gm-Gg: AZFdTZfk2CV3ff62tRoYR5fbghztax5mjJl5KD6bOhsmyzrqBFtnOw1HGnAFNccVjm9
	j09YD4ckEJOIHYV3v+Fgoc7t8ccMmonwwDrHdTOcoGybr+09Q8gXS8sgxVoA1LJ0LsJCrrRQXbz
	eSU9nyUddzqkLtXYNWSM/Jr4NqOCj0gOu/LjoF2eudknlbJlF6xxCMt+ADGHPhSIn+p//7zOmaB
	pWkHB4gvoMjuSTc0eZN8a3b1N0RpGcLtTPCQxePqGx5lzdunCYDZGKoLFd+WLKuyWkRCohyg4jA
	aomtAZbQrixJVdHE26HOYf8T7SQH62MQPhmeFUJdAGGIFr+YVLTV/MNSl4/f9oWtizCn7JdhaK3
	3kMXeXqTnywXUU0xNXMvbTP1lBSvKhgBjBiheSKU131B12kK5b10IZ+bpN1v+kmlCIC0uDTUuBG
	75piXutj2Jb4k=
X-Received: by 2002:a05:6214:428f:b0:923:eb8e:ac27 with SMTP id
 6a1803df08f44-92453389733mr41643716d6.39.1797523922802; Thu, 17 Dec 2026
 08:12:02 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:12:01 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <ayPy3eSzEWcAfZCw@kernel.org>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org> <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
 <31673a10-a223-40c4-8800-fa4ffaca0741@kernel.org> <ayPy3eSzEWcAfZCw@kernel.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:12:01 -0800
X-Gm-Features: Aa3M54opDRC95X4m46Y5cQ1Nuqcy0vYuIrCiwbZRyFAjv-6gCADK-FxxbpGg9cU
Message-ID: <CAEvNRgF_rv2-bd2fQK7a+UP+fp60tqCOHFP=9E+KvkdKwD4wqQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's cgroups
To: Mike Rapoport <rppt@kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hongfu Li <hongfu.li@linux.dev>, Gerd Hoffmann <kraxel@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, "Gregory Price (Meta)" <gourry@gourry.net>, 
	Dave Airlie <airlied@redhat.com>, dri-devel@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>, 
	Luca Boccassi <luca.boccassi@gmail.com>, jackyli@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Mike Rapoport <rppt@kernel.org> writes:

> On Thu, Dec 17, 2026 at 10:33:28AM +0100, David Hildenbrand (Arm) wrote:
>> On 12/17/26 09:36, Hongfu Li wrote:
>> >
>> > =E5=9C=A8 12/17/26 16:05, David Hildenbrand (Arm) =E5=86=99=E9=81=93:
>> >> On 12/15/26 11:29, Hongfu Li wrote:
>> >>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
>> >>> IOAS has no iommu_domain attached. An IOAS that only serves emulated=
-IOMMU
>> >>> devices, such as an mdev, has no such domain, so the first access ca=
n come
>> >>> from a kernel thread instead, for example vfio_dma_rw() in the i915 =
GVT-g
>> >>> worker.
>> >>>
>> >>> memfd_alloc_folio() then allocates the missing folios, and the huget=
lb
>> >>> reservation and folio charges resolve their target cgroups from
>> >>> current->mm. For a kernel thread current->mm is NULL, so the memcg c=
harge
>> >>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker=
's own
>> >>> hugetlb cgroup (usually root), instead of the mapping owner's cgroup=
s. A
>> >>> process confined to a hugetlb or memory cgroup can then bypass
>> >>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
>> >>>
>> >>> The series makes the folio charges use the mm that owns the mapping:
>> >> Is that only a hugetlb problem or also an ordinary memfd->shmem probl=
em?
>> >
>> > It is also an ordinary shmem memfd problem. Patch 1 handles the hugetl=
b
>> > case, and patch 2 handles the shmem memfd case.
>>
>> Ah, I missed that piece, thanks.
>>
>> >
>> >> Charging to the owner is just like what we do during ordinary GUP, ri=
ght?
>> >
>> > Yes, charging to the owner is what ordinary GUP/faults do: when a
>> > fault or GUP faults in a page for an mm, the charge is resolved from t=
hat
>> > mm (vma->vm_mm / mm->owner), not from the task that triggers it.
>> >
>> > The memfd folios are populated without going through a VMA fault, so t=
he
>> > series uses the mapping owner's mm recorded in iopt_pages->source_mm:
>> > patch 1 passes it down for the hugetlb charge, and patch 2 sets the ac=
tive
>> > memcg to the memcg of its owner for the shmem charge.
>>
>> Ok, so the general idea of not charging the caller makes sense to me.
>>
>> ... but passing in an MM to memfd_pin_folios for charging purposes? That=
 looks a
>> bit odd to me. Why not pass in a memcg?
>>
>> But I also wonder: shouldn't we have a different mechanism to set/rememb=
er who
>> the memcg of a memfd is?
>
> It gets even more interested if memfd is sent with SCM_RIGHTS. The memcg
> charge remains behind which is an issue for systemd's fdstore AFAIU.
> Adding Luca as well.
>

+1 Google does have this issue too, in the context of guest_memfd (or
guest memory in general).

>> I have the faint recollection that this was raised before by Ackerley re=
garding
>> guest_memfd. Let me CC him if he remembers what I have in mind.
>>

Yes, thanks for reaching out! Jacky and I raised a subset of this
issue.

=3D=3D How we had this issue with guest_memfd

* guest_memfd is used for guest (VM) memory
* We want allocations to be charged to the guest's memcg instead of the
  VMM's memcg
* We initially did the allocations in thread configured with the guest
  memcg, only to find that it still gets charged to the thread group
  leader's memcg (in our case the VMM's memcg)
* Why: all threads share the same mm, filemap_get_folio() charges
  current->mm's memcg, which is the VMM's memcg

=3D=3D Why I think this issue exists

I agree with David, I think memfd_pin_folios()'s oddness begins with
mem_cgroup_charge(), which accepts mm instead of the memcg directly.

This nudges callers to make allocations in the entire thread group to go
to the thread leader's memcg. filemap_get_folio() also got nudged to do
charge to the thread leader's memcg. guest_memfd uses
filemap_get_folio() so gmem also charges the thread leader's memcg.

set_active_memcg() could be a workaround but that seems awkward.
(Looking at get_mem_cgroup_from_mm(), maybe the part that considers the
active memcg should be refactored out of get_mem_cgroup_from_mm().)

For shmem, is charging the thread leader and ignoring the configured
memcg a bug or feature? Now that shmem has already been charging the
thread leader, is changing that okay or is it a userspace breaking
change?

=3D=3D Sending fds is a problem for us too

We have exactly the issue wrt sent fds that Mike raised. Continuing the
scenario from above, we always want the guest to be charged for the
allocations even if the other process (a little like virtio-vsock),
touches the memory first.

I think for IOMMU_IOAS_MAP_FILE it is a bit more obvious that the file
being mapped by IOMMU_IOAS_MAP_FILE doesn't really belong to the
mapper. When the fd is sent, it isn't that clear to the kernel who the
owner is.

=3D=3D Fixing this...

I would prefer all fds (memfd, tmpfs, HugeTLB, guest_memfd, etc), to
have the same way to handle this charging.

Jacky (IIRC) had the idea of storing the memcg at fd creation time.

When this was discussed at the guest_memfd biweekly, David raised the
issue that if we were to track the memcg, there will be extra complexity
since coming from memcg offlining.

>> --
>> Cheers,
>>
>> David
>
> --
> Sincerely yours,
> Mike.
