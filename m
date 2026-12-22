Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906699;
	b=iyo1eEGBrFBqRh9NSmz5bmx/F6UrxjdoSMM98fKBaJkCPDAM73S21MN+0EKjTPvTnXG6
	 iJeV2iQTkU9CSF2uqKPGWZrBrz5oESSgdORO6Xw0QcrXsCzOcErplcfcFMYqA63Z94M94
	 +JXDUR2Rgn0QNl4F830C1K5X+//7V2GYCe9wTyutahZh2osg1NWJXlDMODjgmaIAM2Z4Q
	 7UnPKQS4T+UbATRCvEzgafHVp1Blwk595nJFtYfDp5XuLvEjmjZBCbrR0PhzC6lHGKkPR
	 +B5fOS+lRiOlPXjuhd0cbHz6ooDOw3vED8DTJcEXVVzC5psw1/Hlek1Q1Y+ZKRwdXWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906699;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=V47uDWISW0sqZy3aaOl5pT7IJndJxOOoxX8n7wudHN0=;
	b=rM4+fWHDIPspcQ+sHMXAkmHe/FyfiClzzrs6xVO4wlqx1wVnqhY2Y/8dfUXVbvKOYF3P
	 AzD8+JGIWyE/Jk1rf0Ih2puME1g/ufhcc8vjbjfg1MzTI9sfgP+s78DsTVjUdsh3nlrGB
	 Lh/QceFESagTbRYQYcSL4MZusE3GBOWpMO2atWAvyVPDhxZI5TM/fbO7DX8vI2dtkE1zo
	 4MWJ/IewPtz72sKdrXFYYV3R+LDIMsoWAWJuV2BDOSU8drqrNz84mMpPLUPnvU4AznPaF
	 LoAe/21osM6WfHLNi58p8vjd/KTD0WAo8SpJeEGipj/de2O2chjIt4ZqGYfEDbkRSAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43196606A31A;
	Tue, 22 Dec 2026 02:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43196606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=V47uDWISW0
	sqZy3aaOl5pT7IJndJxOOoxX8n7wudHN0=; b=USDGSL7YQy4i5orRDDRhEsNKQc
	hk34SbEKRhBu3reVz/ELMN9fa9yLPTc0bobKbvkbnCbjeqlC5nDMgLBhZ+71z6Sm
	P1i7K9DZNNnU3BwuSCwq8Jp4NzPT7zsEIoZCPulEhN9NjFNYpvd0n8rQ9stkJ69A
	iQk+4kXqMhM6rFxDI=
Received: from stu.xidian.edu.cn (unknown [113.200.174.124])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkB2HOkB4SlrYAUYAA--.36809S2;
	Tue, 22 Dec 2026 10:31:30 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Akihiro Tsukada <tskd08@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH v2] media: pt3: fix I2C command buffer overflow and copy size
Date: Tue, 22 Dec 2026 10:31:28 +0800
Message-Id: <20261222023128.22640-1-26031212453@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkB2HOkB4SlrYAUYAA--.36809S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGrW7Cr4fWr45AF1rZw18Xwb_yoW5tr1UpF
	W5uw15uFyDt3W0grsFkw45uF45Aan3trZ2k3y3K3ZakrnrtrnYva4Yq345tF17KrW8C342
	yF4qvrZrWF4IqaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_
	Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8Jr
	UvcSsGvfC2KfnxnUUI43ZEXa7IU8g6pDUUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAQUPBWspPAJGNgABsD

struct pt3_i2cbuf holds PT3_I2C_MAX (4091) bytes, with cmdbuf_add()
packing two 4-bit commands per byte (buf_idx = cbuf->num_cmds / 2) and
put_end() padding cbuf->num_cmds to an even count. When buf_idx reaches
ARRAY_SIZE(cbuf->data), cmdbuf_add() stops writing to cbuf->data[] but
still increments cbuf->num_cmds unconditionally without returning an
error.

pt3_i2c_master_xfer() then calls memcpy_toio() passing cbuf->num_cmds
(the 4-bit command count) instead of cbuf->num_cmds / 2 (the byte count),
and without checking whether the translated command stream fit inside
cbuf->data[]. This copies twice as many bytes as written on normal
transfers, and on large transfers (for example via i2c-dev) reads past
cbuf->data[] and writes past the BAR2 MMIO mapping, causing a kernel
page fault Oops.

Return -EOPNOTSUPP from translate() if the translated commands exceed
ARRAY_SIZE(cbuf->data), and copy cbuf->num_cmds / 2 bytes in
memcpy_toio().

Found while testing with syzkaller in QEMU. Compile-tested on x86-64
with W=1 (no physical hardware).

Fixes: f5a98f37a535 ("[media] pt3: add support for Earthsoft PT3 ISDB-S/T receiver card")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
Changes in v2:
- Drop the redundant per-message overflow check inside translate(),
  keeping only the final check after put_end(), as suggested by
  Akihiro Tsukada.
- Drop the unnecessary `if (!num)` check in pt3_i2c_master_xfer(),
  since __i2c_transfer() already rejects num < 1, as pointed out by
  Akihiro Tsukada.

v1: https://lore.kernel.org/linux-media/20261219121728.307697-1-26031212453@stu.xidian.edu.cn/

 drivers/media/pci/pt3/pt3_i2c.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/media/pci/pt3/pt3_i2c.c b/drivers/media/pci/pt3/pt3_i2c.c
index b02be789a..a0e436887 100644
--- a/drivers/media/pci/pt3/pt3_i2c.c
+++ b/drivers/media/pci/pt3/pt3_i2c.c
@@ -101,7 +101,7 @@ static void put_stop(struct pt3_i2cbuf *cbuf)
 
 
 /* translates msgs to internal commands for bit-banging */
-static void translate(struct pt3_i2cbuf *cbuf, struct i2c_msg *msgs, int num)
+static int translate(struct pt3_i2cbuf *cbuf, struct i2c_msg *msgs, int num)
 {
 	int i, j;
 	bool rd;
@@ -121,6 +121,9 @@ static void translate(struct pt3_i2cbuf *cbuf, struct i2c_msg *msgs, int num)
 		put_stop(cbuf);
 		put_end(cbuf);
 	}
+	if (cbuf->num_cmds / 2 > ARRAY_SIZE(cbuf->data))
+		return -EOPNOTSUPP;
+	return 0;
 }
 
 static int wait_i2c_result(struct pt3_board *pt3, u32 *result, int max_wait)
@@ -193,7 +196,7 @@ pt3_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs, int num)
 {
 	struct pt3_board *pt3;
 	struct pt3_i2cbuf *cbuf;
-	int i;
+	int i, ret;
 	void __iomem *p;
 
 	pt3 = i2c_get_adapdata(adap);
@@ -207,9 +210,11 @@ pt3_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs, int num)
 			return -EINVAL;
 		}
 
-	translate(cbuf, msgs, num);
+	ret = translate(cbuf, msgs, num);
+	if (ret < 0)
+		return ret;
 	memcpy_toio(pt3->regs[1] + PT3_I2C_BASE + PT3_CMD_ADDR_NORMAL / 2,
-			cbuf->data, cbuf->num_cmds);
+			cbuf->data, cbuf->num_cmds / 2);
 
 	if (send_i2c_cmd(pt3, PT3_CMD_ADDR_NORMAL) < 0)
 		return -EIO;
-- 
2.34.1

