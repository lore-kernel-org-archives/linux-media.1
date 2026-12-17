Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470361;
	b=UeCdXig1aNLNQ04Q5e0Im5AradpWKusrTesS7CjNUtKX6OKxP2a4Lux3UfABenyHDjWB
	 dTfYvYS76o1j7xapk/yHEFN3kPXuZkCoKjJA9Twnemz90BIdwIisV0vaAvfJ64JFYWb5u
	 dwXTywEc2C7l7b4fX1k+8nLWQ9WrWszV7YmhGGvibdgqfto49AGj48Z6dDDTjLXDXZd5R
	 qCVQP6lNl1bsIHjt6syTiyBJSz9OStbMcCvuX6BAR/OZV1d8Gfw123BHHgDi9qyK5IZ0I
	 jf+z6u99QhKVea0asjnL13gaHsVlwGrvqNKD9FDugpTYnq5lYexoZtGesbtpyW0gMpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470361;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=8FSjNSbT4MIv8uzfZJqKJD5jWFFJVbQ+OXXneuDVTJY=;
	b=2ltH/HMCADDWpMnjuRFlaSBhYIhfh9w/W219k0n2XE8C12oxU4LsNfr7iUi4UH6QPE1n
	 O2ruu74bk2kU6jkbd8C3X+KDbgnLeuHjx6+wJtTbQB7LSnobbpLDJYyoLvmysHCaLnbVm
	 Qye20AgScmZokd+bLlv9rwWV7CIFH0DTBRCcmt1m2NJuynED8lsXyZduQzj4LghzOqhsj
	 3gCLzBc5UmFtV9ljynlWHXJ69AjDiYv7vNc7V/1ASJCd5ed2D2Yv6KSht5p1n81KjYmoq
	 NEoNkQrfKabu2BqJ4QqiLljB3hDRnrAsXcLesf5oh5D5VeM7BUHcOd+GfWsbgAxXMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB6FE606A31D;
	Thu, 17 Dec 2026 01:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=8FSjNSbT4MIv8uzfZJqKJD5jWFFJVbQ+OXXneuDVTJY=; b=uLsX5+CXaaLu1
	XrRs/qMd2PLr38pcIMJpspQegiScYSSqFQC4rXlFF9kQStFDMnrYBFlKigsf5nZD
	e9KtFTVtKCmKnhhixYewirE5656Mz4eyf5miyENww3mzinzeEpOrsnLWJvXix30P
	xk037LYiEEpyBI/gdyMYxWlO6goH6o=
Received: from localhost.localdomain (unknown [113.200.174.23])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkA2X5VkOCNr+CxfAA--.7574S2;
	Thu, 17 Dec 2026 09:19:04 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Andy Walls <awalls@md.metrocast.net>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [BUG] media: cx18: kmemleak reports for V4L2 control allocations
Date: Thu, 17 Dec 2026 09:17:23 +0800
Message-Id: <179742132090.16192.4858346173448053119@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset="us-ascii"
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
X-CM-TRANSID:BbQMCkA2X5VkOCNr+CxfAA--.7574S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Aw1fCF4kWr13JF1xWrykKrg_yoW8Cr43pa
	y0qrySkrWktr4qgF4DZw1jkF95C3Z3GFWjgr13K34kWF15ur43Aa4vqa1jqrsIyF47Xa9x
	tr1UJr9ruFs5trJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU92b7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6w4l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYx
	BIdaVFxhVjvjDU0xZFpf9x07joApnUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUJCWshVOCrSgABsZ

Hi Andy and Mauro,

While testing cx18, we saw kmemleak reports for allocations in
v4l2_ctrl_handler_init_class() and v4l2_ctrl_new().

Environment:
  Kernel: Linux 7.3.1 #1
  Platform: QEMU (x86_64)
  Driver: cx18

The kernel version above comes from the control handler test log. The
second report has no independent version banner. Both reports appear to
involve the main control handler, but we have not verified a common
cause on current mainline.

Here are excerpts from the two kmemleak reports. Object addresses
and hex dumps have been omitted, and the backtraces are shortened.

BUG: memory leak
unreferenced object [address omitted] (size 64):
  [...]
  backtrace (crc 93162452):
    [...]
    v4l2_ctrl_handler_init_class+0x206/0x350 drivers/media/v4l2-core/v4l2-ctrls-core.c:1805
    cx2341x_handler_init+0xe1/0x10a0 drivers/media/common/cx2341x.c:1586 [cx2341x]
    cx18_init_struct1 drivers/media/pci/cx18/cx18-driver.c:738 [inline] [cx18]
    cx18_probe+0x110b/0x4c80 drivers/media/pci/cx18/cx18-driver.c:925 [cx18]
    [...]

BUG: memory leak
unreferenced object [address omitted] (size 256):
  [...]
  backtrace (crc 952a0b41):
    [...]
    v4l2_ctrl_new+0xbac/0x1ef0 drivers/media/v4l2-core/v4l2-ctrls-core.c:2216
    v4l2_ctrl_new_std_menu+0x276/0x300 drivers/media/v4l2-core/v4l2-ctrls-core.c:2404
    cx2341x_ctrl_new_menu drivers/media/common/cx2341x.c:1571 [inline] [cx2341x]
    cx2341x_handler_init+0x114/0x10a0 drivers/media/common/cx2341x.c:1590 [cx2341x]
    cx18_init_struct1 drivers/media/pci/cx18/cx18-driver.c:738 [inline] [cx18]
    cx18_probe+0x110b/0x4c80 drivers/media/pci/cx18/cx18-driver.c:925 [cx18]
    [...]

Thank you for your time.

Reported-by: Shuo Qin <23159100078@stu.xidian.edu.cn>

Best regards,
Shuo Qin

