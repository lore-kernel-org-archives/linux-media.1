Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747116;
	b=gDY9yQ3krqM6aqEMG6mkBcKSY3u2YanQbLeJP1fxElT1fLudxmf0mzcRjTOtz5Kg69zT
	 P6DcENkLgbI+LFGpDlmHgr6GzLs/iXZoI42KesESpzufLk8euVOpbUE8NZPaC9WSiaYDU
	 crPjrXaPZCo9fXZYWxS0a7Smu5YO2xQyG7UGkHCD+V/SC0vuKPAUk7J3cyFjB4MX/ZbTl
	 RHNu3jiNJru9g4CLfAQGIj06XWUpVQGTpqRHiRm9npdWtP5tNc1Q/vOZcrLZ2K/YiHtIu
	 YG4yCCYO17blfp7gAA8lagGjTzVh41z/h+x7D+aHFcWjVUziMLVOYpw9jn7T0Vudcdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747116;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=xO4ap32tVECa1o2IQFOVfJdvHCapxTHIx8meJ3tXzO0=;
	b=NjwCI6CZvKQYDvNjIf70WZxuvCv7Y6S1o8H0KBKhyXaHJmwLlszBzmhOP9e+DjXTf9i2
	 Hy2GM7bUlQtUOzR5uH5T5hVoCiF62fiL+kxYbZYcxnEiNYb/AD9fEmV5O+zdnzBnB6G5K
	 ZWYRwNsyGQVRpUE/PrcwVxOOLZ49HrV9hOeTy9f+snFaozicztnaUhFu0GM/DGzpZ8qm4
	 UZJnBEPrPLG+0G5hXaD3+2fKHO47r9ntcGUzdqjoe2HA3NkZfn2IARlGU92uFs84UKsK6
	 joFS9XqMzlw0Pu2xdSDcrVS1IfHPBBdkdPKEQd6Y4EcYWCa/YcheBK6FCtb3rC9OCVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=QtsOrlK9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8598F606A330;
	Tue,  8 Dec 2026 16:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8598F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=QtsOrlK9
ARC-Seal: i=1; a=rsa-sha256; t=1796747093; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=nwOSHmWqE7rnM8r8QbbOx4qF7P164kKlo/6btXZA+gKKSRaLpCleEqXZVOXcc96f1q+V/hHZ9+RaKO1r8Oq/Dp0Bv1jDX7/spN59PgMYzHCMv9uzjemwTgUNTBa8v1cxsoP333JD/6S7rgaSmeHSodi0/0zbSQtUM47L6el+pMM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796747093; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=xO4ap32tVECa1o2IQFOVfJdvHCapxTHIx8meJ3tXzO0=; 
	b=HFogmhoR1OnmA7TwoPtsYXsdj+rSuJKh1zOqDry0uDiW/Zcjw2TkZmfsfA+i/RlQAwhy5dMln+4as7jI9TRNWK4Ya1jpT+3d+UYm+KhfZ3991qoN66+BskJ2ruIPepqSENs3WZ9jWFpa2rLFntbRtvIJcYNqyp0lPp9SvjfOtuE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=QtsOrlK9fc1SKyixigQ1yUJvQFFTnIsjga2/75H7u1XaHLcYGnXudOtfVCGzc8JHInRPmKutmCYEp+6lJgCMpw1fMWg5J/qO1vkxKM49jdutc2zk5XCWw8H8JDlGHLP8OUPj9lIlWzqe8GcsU9NGuJfbL6IxhuqYRO8/z6eTGRw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=xO4ap32tVECa1o2IQFOVfJdvHCapxTHIx8meJ3tXzO0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796747088070577.0723967124311;
	Tue, 8 Dec 2026 08:24:48 -0800 (PST)
Message-ID: <2ebd4d2a-cbf9-4516-9399-f81304357a4d@collabora.com>
Date: Tue, 8 Dec 2026 17:24:44 +0100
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
Subject: Re: [PATCH v2 2/2] media: rockchip: rkcif: Honour the requested
 bytesperline
To: Faizel K B <faizel.kb@gmail.com>
Cc: Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, libcamera-devel@lists.libcamera.org,
 Robert Mader <robert.mader@collabora.com>
References: <20261118203134.315591-1-faizel.kb@gmail.com>
 <20261118203134.315591-3-faizel.kb@gmail.com>
 <5f21a764-41f3-4515-871d-64e83bb44f89@collabora.com>
 <xf3wywxva4ogx7zn4urfkdgoldaamo673v2l5qm74trf6tjofx@g3gksm7mv2yr>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <xf3wywxva4ogx7zn4urfkdgoldaamo673v2l5qm74trf6tjofx@g3gksm7mv2yr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

Hi Faizel,

Sorry for the late response :-/

On 11/26/26 21:33, Faizel K B wrote:
> [...]
>> In summary: I think this is a common problem, so there should be a
>> common solution. Reuse helpers, or extend them if required.
>>
> 
> Agreed. I noticed that some other drivers, e.g. rkisp1, also handle the
> requested bytesperline in the driver itself. For v3 I'll add a helper to
> v4l2-common that fills the format like v4l2_fill_pixfmt_mp_aligned(),
> but keeps a larger bytesperline requested by userspace, up to a maximum.
> It computes sizeimage with v4l2_format_plane_height(), so rkcif doesn't
> need total_lines and only calls this helper. Does that sound good?

Yes, that does sound good. Looking forward to it!

Thanks and best regards,
Michael

> 
> Regards,
> Faizel

