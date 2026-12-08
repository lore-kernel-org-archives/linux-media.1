Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706653;
	b=46FU/LE12vwpknOTMMpOxdXiEoB7SaCl/z7ZqEwEMbx80Y6YYiIOEjDGQ6WoUqCF8+Uq
	 xzL/eRSm74LUTmVYVCrrgz/wERg3vtN85zJs1foufVIXRP5+6B8r5HQEmHDMYEwsNHFBz
	 759tYLJN7xWoXyYexA+duqxIkNEWLEHDpkpkIqix2qDx5p2KTLL9mehwQH+Gp5EwLRT0W
	 cedQr8OmrLVZoUHvtZAz9NEpMoqHSPzGYV8VrGgCxrNIdhPLTyRdmTtU+aTKkwEatqCgq
	 NCIXtimzJY0z/Ibb116jjaVof2nsQ3WS+1gg++8SJ24P8iqLVyGZwJpB9mlXsqlhfWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=//1A6ue0v2/oWf/nJY457lqX/D3gl/p/Q7VV3jWypBM=;
	b=EWF7V+pXgCJmYjSTGtT/M+ayoWZmNXYKuSJMfnwrDCgshoHbTxLvXBcVU9Cg5iMlLDVR
	 kduSs52GU97mRh76wB7/uw1gl4RtszHuNCOpSzcm37vDGDLEyxIp92VWHEE7lO/alT/3t
	 HrtBpqQqvfRD1X/2yv7jWF+n4diPK8L2zTeBItvMxNgTZvN/JqXAWSopTHK46a49SVRW9
	 VoOKsywMiTVjT9ngjrKtaHL12LVrVQj8lUAlnv4r6Jxz4/m0gUgNSIwavQps0MyZ5iY5L
	 M1oEo5bPYqLquc5NA/q7QVxWnjlPUzDqW0NEgdR9t54CnKJhAhUrLRJAZQXozwOeo3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbf3T7Ly;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEF5606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 05:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EEF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbf3T7Ly
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1829379a91.0
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 21:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706652; x=1797311452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=//1A6ue0v2/oWf/nJY457lqX/D3gl/p/Q7VV3jWypBM=;
        b=mbf3T7Ly0ziN7V44mnYYo0OThyHmzQ/NhSQswG6Aghu9KLyKQVIQldbivsg8EBQn4u
         uVqYF9ZHnYzPMDBjEPZka85ZenlIP/DnWhCnNk1ByqkPz7Bd3QmuD6qdQuarMrCTr3d2
         krQMmOqzvG88HESjRIq6ItBOu320wxsOG00yu6LXHZCedZykCOjg8x4Jho4eZh4dSHEt
         ULbE+d1EKD1aLV2flhjHI4iBQfCDfzo7zVwEygFBiAXuQ12chK3E19AzURxwwj6PBWea
         3215Kc36ggNV4T0KCF5M5LSmKzvt6x5bpM4KzGyFnRoNsmnG064RxKTZWGePgAPgFsoD
         3lUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706652; x=1797311452;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//1A6ue0v2/oWf/nJY457lqX/D3gl/p/Q7VV3jWypBM=;
        b=fAvUCNIH/u1iEGErTRCW5gMnW3sLgF759fT60p7vidh9a7IKM3xwwSHzNY7kB14TrU
         kvUd2PkpdiX7T9wRs5AbhM67uoSBtxhfyQN7ziMRIeBVCmYVNrzneI3JvmW44ogWD2tO
         H/rPp2qpVZU4W/AlCIXyvIO+dUbazikeDAkgxX/+/HDKTo06lWabG7oWKTWev4W++fbH
         lhu6Sn9gdIrpCNslXK4WSnQ2Z6rZlp/yDFDcRKMDaSyS7EOIn9dNkbyCIGlGjerRqC1U
         HTyxhfi+PdOOpA0hzj2Po7uVabgiUVZmleOB6Sk5+g0NdUmLYJ9SPfBIhQtRazsvG5n8
         BoIQ==
X-Forwarded-Encrypted: i=1; AL+hErGNQ+RmfsxBrZVjwMxYf959Sr7rxl1jzt1vA1PZZSu6/HyDPctfPY/b0MpLsgN+4PwNeLNoWyON2lPCTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMFpZE/sG62o5fEPbtm6zmQsvhS1JjUz7oCNIFsbVkQcLku/VB
	EBqPqkhYupHFPgKJQwpcmxom2rIi8WWl4Oi7Vh340SM5BsMb4temJIQ=
X-Gm-Gg: AZFdTZc19Tpln4+swh/GenKRmAA37hK+BY9kzE7TWX1j7Yr2bKQDqQJvK3gysCu9XDh
	xbv0Fj3DsG+9z2hB9wPA2cmTHSvb+dfwbj5dZ7KnXSgDvmfWszmxkt5oVy0UuEmRE28EzpqEMiV
	Tyylc1tFQlDOeCsaoOPmMoyL/sAE1sE8/+SU015Tcj64FOt/HGyLQvPUHSzt7U/QHvZGn0owamn
	SRVBLt4T2cV2I9eefn3GyVZJRuc1REQQkLNtVZNG2vZmz/8wD5aEZd5PodtaHyvYjPz2M/yMj0a
	rcqjZ2tECmIBYqZqUhO6IwoqAr3+F0b/XFiKGurvxgfHSVKs5ZKK7ijyA32FBTZf+nsWk1XO7Gv
	fl9KE2cge4dyo9iT66X9wiLZcnMxpPCkvPZBOij3OOv1+aXjcMgoefnnVVyyLfOewpNqj3Vbe04
	Lgetl3X/kERLVR665b+zAYJYNSoEsyQDUWJx1phjHC8c69TekYNrHDJep9XVwGWcG0cKHAtNAD1
	oA9SKe8x3xsjFPJbpWuOmfHxySFJVuRdvAz1BX9jD3EkL/ww8yoh3mjpFnBHleV24SSI3ovPfbr
	7K2u7k4pIIVHnOa5iMNzBls+ZQiTEJOBW0xnEb487vYbOgCyQI7reXy6Q1NFNUtt5952z61t1t5
	6EWDp1Yz/mFCyCg==
X-Received: by 2002:a17:90b:1648:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b5e062264cmr11244433a91.25.1796706652340;
        Mon, 07 Dec 2026 21:10:52 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm2183224a91.14.2026.12.07.21.10.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:10:52 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Tomasz Figa <tfiga@chromium.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: videobuf2-core: fix dma-buf leak on __prepare_dmabuf() failure
Date: Tue,  8 Dec 2026 13:10:46 +0800
Message-ID: <20261208051046.18219-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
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

__prepare_dmabuf() takes a reference on the dma-buf of each plane with
dma_buf_get() and keeps it in the local planes[] array until the plane
is attached and stored in vb->planes[].

Commit 95af7c00f35b ("media: videobuf2-core: release all planes first in
__prepare_dmabuf()") made a failure of attach_dmabuf or map_dmabuf jump
to err_put_vb2_buf, which only releases the planes already stored in
vb->planes[]. The references still held in planes[] (for the plane whose
attach failed and the planes after it, or for the planes after the one
whose map failed) are never dropped, so those dma-bufs, and the memory
behind them, can no longer be freed.

attach_dmabuf can fail for arguments under userspace control, so a
process with access to a video device can repeat this at will.

Clear the local pointer once a plane's reference has been handed over to
vb->planes[] (including the dbuf_duplicated case, where only the
attachment is shared), and go through err_put_planes on these failures,
so that the remaining references are dropped before the acquired planes
are released.

This was found by an LLM-assisted static analysis tool under
development. A reproducer using the vim2m test driver under QEMU, with
no kernel change, confirmed that each failed VIDIOC_QBUF left a dma-buf
alive after all file descriptors were closed, and that none is left with
this patch.

Fixes: 95af7c00f35b ("media: videobuf2-core: release all planes first in __prepare_dmabuf()")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed and tested them.
    
    A reproducer is available and will be sent to the maintainers
    privately, per Documentation/process/security-bugs.rst; it is not
    posted here.
    
    Testing (arm64, QEMU virt, v7.4-rc6 292ac9b693fa, vim2m, 256 failing
    VIDIOC_QBUF calls from an unprivileged process):
      without this patch: 256 dma-bufs still alive after every fd is
        closed, VmallocUsed +153616 kB
      with this patch: no dma-buf left, VmallocUsed +16 kB
      control run (same buffers exported and freed, no failing QBUF): no
        dma-buf left on either kernel
    W=1 build of videobuf2-core.c: no new warnings.

 drivers/media/common/videobuf2/videobuf2-core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
index 66d5cf1e1aea..40a23b70f090 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -1487,6 +1487,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 					vb->planes[plane].dbuf_duplicated = true;
 					vb->planes[plane].dbuf = vb->planes[i].dbuf;
 					vb->planes[plane].mem_priv = vb->planes[i].mem_priv;
+					planes[plane].dbuf = NULL;
 					break;
 				}
 			}
@@ -1503,11 +1504,12 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 			if (IS_ERR(mem_priv)) {
 				dprintk(q, 1, "failed to attach dmabuf\n");
 				ret = PTR_ERR(mem_priv);
-				goto err_put_vb2_buf;
+				goto err_put_planes;
 			}
 
 			vb->planes[plane].dbuf = planes[plane].dbuf;
 			vb->planes[plane].mem_priv = mem_priv;
+			planes[plane].dbuf = NULL;
 
 			/*
 			 * This pins the buffer(s) with dma_buf_map_attachment()). It's done
@@ -1518,7 +1520,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 			if (ret) {
 				dprintk(q, 1, "failed to map dmabuf for plane %d\n",
 					plane);
-				goto err_put_vb2_buf;
+				goto err_put_planes;
 			}
 			vb->planes[plane].dbuf_mapped = 1;
 		}

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

