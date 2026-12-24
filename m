Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101976;
	b=d/6xBBca2UEMuQ4crHg2a8WPMqbODBYuoFOD3+li3WZ7tNv2s4Qad86DYDBZCctQvG22
	 W3cxdfiDc3i0K6so7f3vkvCzh8xcIk9iEu2Pe20Ffm3xKj5l1QzsuIpzqnSTWiBIQmOXW
	 ecSxilTO7MeFo/OMWWdcxX01rIhw5v2+UlZU6iDUZ6Bo7KF+gjHuRgJSaLs9rErMC2Sk2
	 RqO15/L489cVhQQoi/Bapo2YjJD/ZggN1cTc9okU0TXHYCvriIB4r7mNKlem/nPENQPZy
	 T/KB8bHwN5PECXH18q10pBz/r2dplFKNhGrlijRjDeD4UIIc6jmRoJgsVa0l0gc6Bgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101976;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=eBZXVFcn4jOnqRqO0VGyGPq2TO1K2K4S9J0Lfrop7fgErhxgeUtFkZk1l/Bl+ey4+/g4
	 JwiryRwzzSSbajvdiyvbDT2uIrnGRKkCBeGI+IBBllKwu3oxwMO5lgzpm4pDAZp23/2Gl
	 Esbklslkmgu2SIuVQhOyW3A3uVbfO7Aqo/ssSJ6gdznQXCxh24lkofrTYCjwF5qjL23Z+
	 hwMYky9mIn326M0EPcBNPBJqgOLluM+UBHrMNUsw6SWFx02r/RiRyTq1Bk+Jd+aCVEjK1
	 XRYRzgqTNAZZ9soZ6piB6QuBzXBIFIhz193M6b7wlQtk+AeFlQRespMB2csimO/sG7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Jy/Vi2Fi";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KzSd10cM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D800C606A326
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 08:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D800C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jy/Vi2Fi;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KzSd10cM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798101974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=Jy/Vi2FieMiIQ+j8FhcEX53k/j2ccA1X3w3g339Gdh0H+niVzZ6L/by3UOMfdJlMgmJjgX
	0h2vP48kyB9EyTcuv9aCIdqcvRHkYmqzZE2Bqjjp1SzU7uPIk+d4YZ/6pudUM/ZExDWaOW
	ujXpK8kJTLyA4qmDy+mLnVDxDYggXR8=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-653-2TMJds1YPtqDp-IlfdUvlA-1; Thu, 24 Dec 2026 08:46:12 +0000
X-MC-Unique: 2TMJds1YPtqDp-IlfdUvlA-1
X-Mimecast-MFC-AGG-ID: 2TMJds1YPtqDp-IlfdUvlA_1798101971
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso23783605e9.3
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 00:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798101971; x=1798706771; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
        b=KzSd10cMA5nUKptXUIZ2HDVE1w+Rb4Y0m/P6VR5grBrYy/UAD0QNAr/mbEQjJVHXtE
         mpHYX/6ZmGihh6ViKGbTkG8PNA197OCSuwXdNMIxIf9YXqqIhEO262h574+sS2YYpjep
         HeuXQK9uy5+nvgDwa36YgZarvktTEDTkC515XzZjPr7iK8eWsQEok03OLEPcyNLacsUO
         d1gPf0FPjZguIGC3JsJBIgrgnSzzlh9TShqIaKVrmh3pGCUpb8uOZVpFTx6pEexvy4Ec
         VgPqMplnS5G7LLusx3iep/qu6HN5NtT9w1Wz9bSN7N7/9ciPixzbq49Ypu1fAWNBL4zr
         ekKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101971; x=1798706771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
        b=RGZ4iCgKN4EMGpSeRG+mXiEo+U75p6a/lroxduIm0xEjUinOI1gKsI0frXwLXDkBkW
         iEHS9ugzc2kNFdFJVUHKMdOK2Uz5WIfsqHtPHO5vtzfjha0EVFci6C6QwdanTa/NRBNE
         +5uO2znibbcSmBKes1pqPWGwxvRkWdSa++7IeGyF+r4MqeKKewDahm18QW1FMRhBcgXN
         DWT7Sq4qlGWAcwgClTAyO53DCl/+BYmwOPlLxGdlR4JLRU9iUzyqU9Vk/pHojyz3Ffo9
         rACGQXtiEOLUbWGZMEL/GzV+tkJup9bjsowy56TcZ9c9pKtN/g7GMMLdTeHfGJp1y0BD
         gBEw==
X-Forwarded-Encrypted: i=1; AL+hErEb0bzZWV1kQfvSDYqw4ZGpUz3XYiiY0Ej3QD7JPY8kPWxTHkxUISN2wx9DKnm3AnmAex5glNnIL+MRqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFc8jDqo39/NouadJ4wTfbXNv2Rjos3O1ARcXY68+Dvr4LgYUBz
	MKVkl+Y7U0PbN8rkjrAuxIHHT1pUzwEt60oHAYCjwF6N55m7WVfrB0aPwT29R2ac32c6OF/OlIr
	vJNHW3cXgcfouCyUCWzASp/TkhgBiO2GjFxM5eOUpGwSZBvhNQNX71F2Ci3bgz1g0
X-Gm-Gg: AZFdTZf+pKhx7c009W5tK8lNx8ru+2vPtdkyGk89zOUT4LPtZc9WbuspQ87YzBSlKNq
	HFnen1Gv1wgvEXjbe0TMstlqTMkVsUFyRm5qPvYbM5A2wLlQu2jD+EJBGDBOtbjfU3SO+uWlmch
	OJMYfRliO3cLLAhUvlLkWLohUYAu6MWYrgxyZPlYjsjeXoUmAjwNCKng353jI7MDsw8/vLgwSrY
	sKNDYVIZmvIPy68oprD51NGcJyO39sRzcDAGa2O5fK9fk5LjIR2wWhKy1tiaGyKjw7oVnWgBd6t
	8I1wtkJ01LTlVugXsLL3fopdnk8GUmeoMIb7JwUwX1iywwQRw7Eu9+4J+M6VXAPJR/9LfUw0CGK
	mhtGg9Mc9CNZimqacnwi6Evxq+xMuj9KhTkIhN8lRXSuaY9WpeTYC7g==
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675495e9.20.1798101971357;
        Thu, 24 Dec 2026 00:46:11 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675305e9.20.1798101970907;
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm26556868f8f.42.2026.12.24.00.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Date: Thu, 24 Dec 2026 03:46:05 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	Sumit Semwal <sumits@kernel.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH v4 01/25] virtio: Add vendor-specific device ID
Message-ID: <20261224034535-mutt-send-email-mst@kernel.org>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>

On Thu, Dec 24, 2026 at 11:27:01AM +0530, Jayant Shekhar wrote:
> Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
> vendor-specific VirtIO devices. This allows vendor-specific functions to
> share one VirtIO device ID and be distinguished using their vendor ID and
> platform description.
> 
> The value is proposed for VirtIO TC allocation and must not be merged
> until the ID is formally allocated. The DCP function driver should match
> the generic device ID together with Qualcomm vendor identification and
> the DT-described transport.
> 
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

Right. This needs to wait a bit more.


> ---
>  include/uapi/linux/virtio_ids.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
> index f9056af0c622..9a8b6a6a03a4 100644
> --- a/include/uapi/linux/virtio_ids.h
> +++ b/include/uapi/linux/virtio_ids.h
> @@ -70,6 +70,7 @@
>  #define VIRTIO_ID_GPIO			41 /* virtio gpio */
>  #define VIRTIO_ID_SPI			45 /* virtio spi */
>  #define VIRTIO_ID_MEDIA			48 /* virtio media */
> +#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
>  
>  /*
>   * Virtio Transitional IDs
> 
> -- 
> 2.43.0
