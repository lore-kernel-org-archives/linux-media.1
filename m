Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170435;
	b=J/mUz9sknyXVfGxOW1O98BLVifkto2jiuAFAflhSc65bD4s5SeJrb7Dbsu+gCY4nlnXR
	 ucKocTlTgEDEu/CNL2IYvIqqtkn4W8KKXlgghnxXS53ysRMUWFNtlsJKhijTojPUzdvEw
	 Xnn11ANIwbu9/fpAggGPLjvV4dPgrQbtNFVTxuCLLNtv8bRDB/ay+XHMvNBlp5PmAMkA0
	 yB1R6s2uiyuo+NGkpLpJu5+y2nbD0Q/5Fpd8trXkxf9kNGtLdnLnYkbPf4DaSdllqzOqD
	 XAz5MxgJ6EdE0qVvBm2NjZHOTBReymHjEtwTEjh6Z+MZ7RcnLdG/anBpiPDNY7LjNEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170435;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=psLQWWUvUYKJfXm2H8bW6v9xIZk1Ut+eLT69lyw5FBc=;
	b=oIfQRSyrve34IotjrvXqVXkWDBHjhkGfCDvfDNWXLxdaRzM8zKRafFV8ARPEsb2vIED7
	 WiTuuATrSZ4RVCG/23pH5qCgXBLm8CmdGaN0BF3uaAYa6ydIVZAxrmyqO5BxQXqU/MgnQ
	 mkgfFR0WIu3y65Ve00VwX0z0HYL0NGH/qRulfFoL6MJLX4gDiAx6sogj6wl0u1cjG2lBI
	 UvUcCeAsfur2Mx0mbf4XCX/eCW3QgS/I7PtEfKeEGJdcejuYofwALQRjd2UNprgVpHWAk
	 oclkru0KWwvd7IPpqkG/xDkxfxR/5V/MwPt0oDOjV/PEzvAD8EUPma9IB4ikxS5aBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lr2n2YOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED383606A31A;
	Wed,  2 Dec 2026 00:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lr2n2YOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 984061F00893;
	Wed,  2 Dec 2026 00:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796170433;
	bh=psLQWWUvUYKJfXm2H8bW6v9xIZk1Ut+eLT69lyw5FBc=;
	h=Date:From:To:Cc:Subject;
	b=lr2n2YOcat8gv72rxXcd8oNAApzs5tY42rQHWZ7H0l0PwaupWRvoBZ1WHj4F1+HMH
	 1LRDg3o5kcMDPimR7hONJSxJl4SypgZy4EPqmM96zjVI1B+HFxjR/oFzzkGT1SdbXl
	 Fnx3c9OyRNfy49Xa16CFlZKT83BQ2nlHCfnUy3PWzkkj46xObaZbn9wcdG56WwSkCn
	 El0LFmm8Q+aNI8GyXeydPlzUDr5xMRcvGs3cYSEDiWCqcAzoekUb0sp2pMWMXrEhTg
	 G39jf0ofKWCiMnzzLpXHQjzBHcJDkrYBVJ23vQyFniVR+8DYH7oQ4yWtM7JVttbhUd
	 Eyc9M+CNgP1Cg==
Date: Wed, 2 Dec 2026 01:13:49 +0100
From: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andrew Morton
 <akpm@linux-foundation.org>, Linux Media Mailing List
 <linux-media@vger.kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>
Subject: [GIT PULL for v7.4-rc6] media fixes
Message-ID: <20261202011349.24f97ac0@foz.lan>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Linus,

Please pull from:

	git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git media/v7.4-3

For:

- two videobuf2 core fixes related to finish prepared buffers on mmap lock
  and at VIDIOC_REMOVE_BUFS ioctl;
- driver fixes for Intel iPU6:
  - fix image height calculus;
  - address a race contition at ipu6-isys-video;
  - fix a return condition and print an error at klog if frame
    descriptior is not found;
  - Check if firmware is started before close on suspend;
- driver fixes for AMD ISP4:
  - fix API mmap dequeue of progressive-only framebuffers;
  - fix bad lock issues affecting stream start logic;
- driver fix at ivsc csi driver, addressing an issue afecting camera
  support on Dell XPS 13 9340 when used with libcamera.

Regards,
Mauro

---

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git tags/media/v7.4-3

for you to fetch changes up to 37760be5a04b538bbd25099000e37d3208c27efe:

  media: amd: isp4: return capture buffers with V4L2_FIELD_NONE (2026-11-16 09:25:30 +0100)

----------------------------------------------------------------
[GIT PULL for v7.4-rc6] media fixes

----------------------------------------------------------------
Arpith Alexander (2):
      media: ipu6: Check firmware is started before close
      media: ivsc: csi: Add sensor node in bound callback

Caspar Adriani (1):
      media: amd: isp4: fix self-deadlock in isp4sd_start_stream() error path

Karl Mehltretter (1):
      media: videobuf2: finish prepared buffers in VIDIOC_REMOVE_BUFS

Ricardo Ribalda (1):
      media: videobuf2: publish buffers in bufs_bitmap under mmap_lock

Sakari Ailus (1):
      media: ipu6: Tell about not being able to obtain frame descriptor

Seifelden Abdelmonem (2):
      media: amd: isp4: hold buf_list_lock while sending buffers at stream start
      media: amd: isp4: return capture buffers with V4L2_FIELD_NONE

Valerii Sokolov (2):
      media: intel/ipu6: move busy check to ipu6_isys_vidioc_s_fmt_vid_cap()
      media: intel/ipu6: clamp crop top offset in ipu6_isys_csi2_set_sel()

 drivers/media/common/videobuf2/videobuf2-core.c | 154 ++++++++++++++++--------
 drivers/media/pci/intel/ipu6/ipu6-isys-csi2.c   |   8 +-
 drivers/media/pci/intel/ipu6/ipu6-isys-video.c  |   6 +-
 drivers/media/pci/intel/ipu6/ipu6-isys.c        |  14 ++-
 drivers/media/pci/intel/ivsc/mei_csi.c          |  15 ++-
 drivers/media/platform/amd/isp4/isp4_subdev.c   |  15 ++-
 drivers/media/platform/amd/isp4/isp4_video.c    |  10 +-
 include/media/videobuf2-core.h                  |   8 +-
 8 files changed, 155 insertions(+), 75 deletions(-)
