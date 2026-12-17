Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530404;
	b=Tii4Fdm82WYzsQRU+HEaAsBEH5/oa2scwnecQkiQneScl4bBh6sHhd/oov3f8EbWlhfq
	 QLlOyjLzTRB4v7+0kgR96PbdaaP44B4Wg9zr+Cr1SJlrD93BUc4VhTtMEbdjv9wGB1msl
	 +eBS4XQkpRteCMHms78eiVfOSIrwQjN4BYyuPkhJ7B5P2eOTzkh44FF6bs7qMz1z9ZL9U
	 Umjl4fByoSiCrVkZgsBWa9Cp3KfD20LypJSAQP3kRGLSyIbDRJZPc+AqpWoZxAmxkyraG
	 CXGUr+xK22nxDJBJTV3sEQPmBHCvkqQYQqTsc2aWqeGYwk5FrIfRugHBsrA3bPczzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R6Hzbh47l403TriOuVCLdA4lWu8hso8eToruy7agJ5U=;
	b=LNYvNMRo3dSh0+tyOxsbLi3jO5Ttakgjk8V+aUIjPvKjYw442ivrdJUeFypi6mHl9suw
	 48BVKG8wU/DQEX5ZE2uCAOKhaM/gdTSPT6h89UWY4OEWykf9Pag3/E0EaSvT41T0zaJRL
	 XLn/XdRW1zZkrHeZumGh+AFqhrGz9i9gavq0IR4i6ptMelrT+La+LgM5Ix9GUVpMbPIiF
	 ZNzvgEc8jZfE4ATGsD5VhxkujmS/7XkFo3MBw2zQYMEzZ8jZKpMOoyBCFkPTUU+oP++o7
	 Uy0P3TBtAII/CFdKhVDR/qUM1EaGmgataUiRO80/xFtDiNXEhJ8Tz4wl0P98yCjM8Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iF+KeGNb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRhSNehh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96562606A323
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96562606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iF+KeGNb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRhSNehh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8jHQ045889
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=R6Hzbh47l403TriOuVCLdA
	4lWu8hso8eToruy7agJ5U=; b=iF+KeGNbTRIi/6z5kf6fdFGtt+f2oIAZE5QRKK
	ZYmcvWDRKRUd15s4HaFIlg27Ykdjw3tNc578YanS+gRmKh7+qLEaG7AGDDR0Husf
	InADtjt0ttb5Zu/qEwFBr9/MgJ5MbAlPV6XtNENjiCAHt6rz2UEwOnw6eCwVrbNs
	n3td1sKL6BzdhXyTbo3fUAy6/+K4YLSum5h0mykUwos8R4V1X/lH1tTChm3dDyDk
	lbArnQbVDyyW+63J6MA2duImEEI5MaXq0qBJtS+cZ5c198GF2We28MqoWCnurkER
	wepd2kTcDBKB5CLvxtSLAsxzoxcnqiLdjq8iG87Yw9wuI2ng==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgke3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0717e54b0so8797795ad.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530401; x=1798135201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6Hzbh47l403TriOuVCLdA4lWu8hso8eToruy7agJ5U=;
        b=KRhSNehh0EcXOxNELCe3fNMZ0uh6miO76dak3C4g29hWVeP/MhS0dgb1CquH0SkJ/p
         8cpPQWFXC0SLHQPG36oF6RbNJfBquGKSa9f3EYnrF68ktc8lgnfGGC2fwKa8mp4+HdGJ
         0SD0LcQPmapByr1I4vcQdBVr5ElxlBXKLjHPlBGM5R2h3+HYjIJUAbTpicdgTjNyV3mp
         gMPQp0Shknv89+1A2HYqr19rRaLgtXJ2ktMmj2GXj7CZWS5+KyMOTTK8UBK3l+njUUdO
         cBpNYrhDk4ATFAfU/PVzzjKj2F1qW+keUrp5s6ITfF+ZPDuIKR1tFodES4Nis9nUMJ4c
         rrrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530401; x=1798135201;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R6Hzbh47l403TriOuVCLdA4lWu8hso8eToruy7agJ5U=;
        b=H0AA47tBSIbSkxUrurxj0nzwVxknI7TmPsWlD/ac9X56z/Fp3S7fR9ifkyp//4tFtu
         i4VGpvFafJFcCE9wEGP2LS9pItVKs2ynVWaoEdTDBv4KxVEt87878OYO+BBLg9r/qVVB
         Ky5edtjn9XevQz5EO+HXcS9PvEALcAM/ArQO2BxtwLuDYS9B1W4lOaMuqLFik8PIq/V/
         ickOi3xRen3nn2JBUhrgBss2HOdAWPznRqjej0PwmHdIDfMSPQt+K+8CZ6fLqsLf9tRt
         CHmiGbXDz/EsQ+FFj4n+rEhMxRlO9RPlTM983MhBT1cGwaBgkYNEW4i1kI/MeuLOzfdf
         3Psg==
X-Forwarded-Encrypted: i=1; AL+hErFbVwpnSEiL6VYGyEAUyNpmjiyWSk1Ct8ImZc+/SFqkLGnPvNuQQOyL4/IS7d1tpKBJfUBWimLYhK4UdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFERtg+8m2/wu2Ydb41AzN5tcAsxf1fAWXDw96di9qQzl/9AlKf
	lvQMm1EEcuoE7UB5oU7nRNHhkg9soBXJJ9PRpVsHL6NnvCfgzIya7dSggFk+YFLakL8vktThqna
	iuXRXELXdUbX3RCq0bSFwXsHA4gk+Nvc/85hEK7Xr6jRxr2jJhXNLuIYMfzuzGpXSdQ==
X-Gm-Gg: AZFdTZfXhpxr8aOna+nnAqdYO9bc2uFTsHkrFA7OYl26oGh9Ei2olthMwDA7dg4h/H8
	rZ9tf79dzj652YLMbWAogjPYK/id4mj+Oh58D4tN1jJQbY0QDWOZyFnB83EU8AoF0qPbmonb0yU
	VGU6PXHdJk8ilI8HXCkXgj+Nqs/XzGexQfoDso5plq5bMFQyYJUvaTWiQeb48op1Rks4m9kDpVH
	h0JsbPgBjJv14T0eSDWZ7/h3UtM3eGuIBKEhGJblSaOBSHEQqFMpy8oXM/vVpMjnWT0SnKkKS/O
	5h0gtPYBCvTC3lznSnzm18WYJMamweVf3VRQ/0hnsr5DO1GUwxlKDa61+uHm697DXwkOyDhtwz4
	T0bccBuAnCo4urN/nP7bTAwCSUYOWYgyW7Fu4zpDxcJoh7dzb3D9eefuc5yIDnkVUh1eIQmaxcY
	vqRc9zB/fN0mm2MxZGcUnTQSBUIes/572ETkaqs9Fum9HpZiMckp1J0PQptiklqAfuT/g9FDg=
X-Received: by 2002:a17:903:22ce:b0:2f5:33b1:95d7 with SMTP id d9443c01a7336-2f5490220e8mr24628245ad.41.1797530401331;
        Thu, 17 Dec 2026 10:00:01 -0800 (PST)
X-Received: by 2002:a17:903:22ce:b0:2f5:33b1:95d7 with SMTP id d9443c01a7336-2f5490220e8mr24627885ad.41.1797530400686;
        Thu, 17 Dec 2026 10:00:00 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b20sm83750415ad.20.2026.12.17.10.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:00 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        David Airlie <airlied@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v6 0/7] drm/gem: Add some cleanup
Date: Thu, 17 Dec 2026 09:59:46 -0800
Message-ID: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: II2I7zt7-psAdPEgvXvhZ3ySarf6E-lJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX6EssbsP+PMWW
 43hA+wgLyxjin7IRDL+5ONvJS4GZ+ma6iXnGyv4wJaWVumi22f00jytH818BEBp7s1F7P40JDdl
 kYaAc1Fp8riExzt8EdIEuUw4GkRRVBqFkiIVSy94bCwlSpTkBUBSYqmr0QkQDKE4C5KsHGqlahl
 V9nAeuNeiK/+hLxW1hEwwQilCavFBBYREJvK+gDas16u7dr6tL1ZlHhVmsP64hSY5P3gYoERYdn
 L9gjro1HOnEpotihbS97mRD7ms6uNfr9CrT9JYguIYUBOuvD/ySScFTEKjdVzMIEI+5ACrAJ0g6
 y0KevetxV9/csozioGJZjVN76eICUf26HnD8xqQphsepcEngrfJ0aLiilMtmwUxF5IHNioRSNZX
 MmWxJlaLjulRupRUQ7Dsg4UXzvtnkkOMS+uhfgKBnWRCUEVm2ZYu4PNiAdK1KB1iorgoBZkG3lZ
 Dxvi2OUeydXvZsuJxgw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX0RIxmvt4Kkle
 dmJ/7g+axvTVg6EOx8E3IAd3Z/w+09f4hdL3z2cAKQWUNdahiKzzZjWQR69MItU3ZzdGE3jlYOf
 zT1bZpIAr9BgEeKUryRqePg2mcCVyLo=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b242322 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VK4QIWsOcLTfjITZmJwA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: II2I7zt7-psAdPEgvXvhZ3ySarf6E-lJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

I've converted some parts of core GEM related bits to use the cleanup
helpers.  I also added __free(dma_buf) which was useful in some of
the prime code.

(only change in v6 is commit msg on the last patch)

Rob Clark (7):
  drm/gem: Add some cleanup
  dma-buf: Add some cleanup
  drm/gem: Use cleanup helpers
  drm/client: Use cleanup helpers
  drm/prime: drm_gem_prime_mmap() cleanup
  drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
  drm/prime: drm_gem_prime_fd_to_handle() cleanup

 drivers/gpu/drm/drm_client.c |  31 +++----
 drivers/gpu/drm/drm_gem.c    | 122 +++++++++-----------------
 drivers/gpu/drm/drm_prime.c  | 160 +++++++++++++----------------------
 include/drm/drm_gem.h        |   3 +
 include/linux/dma-buf.h      |   2 +
 5 files changed, 116 insertions(+), 202 deletions(-)

-- 
2.56.1

