Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798039251;
	b=FoIa87EG7mq7gNJTIJKwB73gCF5O/spFY37ndyE1LfBkAxgfAvC+RXn47RD8d9+pRT0b
	 srWtXNHelAvx6eL9xwa80ef+tO/rJ5pFO7SI3IemBaS2GKuDlkPucBThM13WU3oB3Qsr8
	 DQvL1wuMRNhmicoFkFn9iHyGygMwShuMqtiEdBEuma0OLSOR8gt+1a4cydVL18w7jZZTL
	 4JxIhTuBbQcNKRXUY9l3VHyTmUP0Wqj1s4B077EVBuucX7aYFwBhIm8n4iS4lSmms6q9r
	 goLtkgZGIeYnr4sbvdJKb56flylvuuitTcYCw6YmUFvOwYcHh67PuF4RibS9fccUWqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=TRCetoRaeRjh6IihMvmAuOOIjyBod2lC+fCAAaWzCNQ=;
	b=GUFd/MJiw488p+tHx96LjuVL4qFtwOwRGcmfbwbx4LgY1b2BT0ClPSPQMD1LwtlVMPde
	 8DyhmfPk6mHU/LJDyN1CprPOHyszelLIOHHXWw7MoTDaCT8igaPITvUlpwkwkNeajIOXV
	 uo7hBfwwt02UNy+I5buONxyOxbrppksOXtCpEPhMAgWBI+Xon80+BGAiqChB+08BECQRI
	 3Hz3UaogT60YczkIKpir00shd0worVsOjOViPnG524TtuSEWR5H9rueJiHz/3z8zG1Zvs
	 cZuzmEseQ4h8wJ8eCKpCOwjPC/r4xgXJUMegH6TK0CMiCXj7dLFgwNq0Yocl70h3zUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMkPv8fz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C5B606A31F
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 15:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMkPv8fz
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso2170085a12.1
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 07:20:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798039250; cv=none;
        d=google.com; s=arc-20260327;
        b=Zw67ECDF08o1NrHGvzQjysjiPSG4CKYEikFE+F7p+hiypOtO6bFW/bwCOQLiXlkgKH
         cJWzfEAlABDMbzGfuQLb5qE2iROWruvpfPQx/IS60D5vMEp1m+mzeK0tKr0enVX2m3NA
         lqZxfPEviMi1aESpMEIzURIIW3NReck5Af6DjGwo0/1i+0zaPa4rE2xJWTq0+SSpGbl6
         Qms5Wsn5DbnT+JZHCjEwZ54qZZM4bnOnci9Y+6s7/Sw2bnrNfGAEGDk0PQWwW5njbapa
         0IZ5phY/imG4YYSBc8XbDCIdHNIEM3W7ATiu+XkReePR+E2Ea+6IrKNTgFAMrmolsqqB
         sUUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TRCetoRaeRjh6IihMvmAuOOIjyBod2lC+fCAAaWzCNQ=;
        fh=XVNq6yuobdmL0/CbKmUc4bbsmOVtfod9/zvht8Q6WF0=;
        b=DPdrQp34YqyAQRLvu/olWdSuE2u06rMbmHxrTJdjl88hzqAcaheqJ9N4G+OzbHpoei
         tlDTs6WGrOBJGuUfVOoy9VqnippxNROd20poS6jkwUhX3wwX6Ai/I0FfCAshsTBMAbKc
         ildqbZSKYMOINCEq94RICohCF1VpXQUETjVXrABP0ONqNYoOZwkE0QzGPtTiv0+wfeQw
         h1fu/oPTLASomYGO2/lRHiytVXWutIgDL/Q/NWK65/VdMfnPnBS2/2Of+HKWiKAh5txy
         xLP+ngmXc0Qfb33GiUOKmo9431nKJglzSko3vip7PsMO8A3tzQE3u1IRYDqakJoqIDEf
         bdVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798039250; x=1798644050; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRCetoRaeRjh6IihMvmAuOOIjyBod2lC+fCAAaWzCNQ=;
        b=GMkPv8fzULuh6UKOCNEZr7kuXg8YNoClPR7IaESP4kwFhfKCHF2VhjC8Cw7MPaw7Yv
         noA0Q7PwHzcbGmSI1+limU6qRRua0nYjiCehrJOSuqFjMTUpXP9YnYcJxEfPTtuvT9yA
         UCY2ZblNc05iIQj4OuFiCkJpQaDiTDTw/bZAfsmqWaPdamrSvE0TUK5eMyoUoyVM/eMV
         5dCkmre55MhPqN6Ekqpm3vp9zEES318QK5qFAi5OaHyJ9xogBr8hhvZQNzUPWFd47cf+
         OYkSqb32tLklxoqQrtZz2tvpjDt4GSe2WBFoHvCH2jZ/DCnzYK1yo7ZGNZPx7dBezwRV
         lUcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039250; x=1798644050;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TRCetoRaeRjh6IihMvmAuOOIjyBod2lC+fCAAaWzCNQ=;
        b=MegJ8QGyLixTosZdHxE2BNK5OwazOEj9akYVbH8iSOH1xL59e0eiISExOY9FLcWk2u
         5Mf0jn7DkrxYj9OGI+Jc1XI9Vvi9zIIqUv2FcKbc+2M4Kb+H8LTQvrnGdwFagFIMr1oL
         idXLA8U9ECbSLzU99N1QYRf6kaA35LPPIuqO2qqT2QObsYwxLKm4skQdJ55i9y5DYNaE
         I6rAbo6xJzHnakPaiEd3UI60os0U1J4RAsC1InqUDTBx8gpvW7GIbSRu4MEmzR18tjjl
         L6xAKslpIXjA/kMi7fTRa1FY1rczLTMKcCrN3UjlTw6ZMprXOARsx75xfxZ9GWy3Cmrm
         oXWw==
X-Gm-Message-State: AB4q+uGtycsNILEpAErW329A97dKmS3lUFnm5g2SBgAlyYEU3gQQVaz3
	y+emhrYgx3Ial+tO7Bm/eMCJDnQ4wW4Tqr4otfQ3OIdy9UfRzquqNPYhEZOauT3TCYlntuGYI23
	eXaxsjWAAd1KGiSrE2tS2WoJSY0nQbK0=
X-Gm-Gg: AZFdTZesl53UxWVpDcspZjJaVdiPiqv25tl46HWP2ERnMwVLcXVOY4kSEsCUp32oA0v
	6ZQtu4AQyCpyeQH83Rh7dmf61O0kKj+IXd3NwscVpjjdGV6disReJmNXNzJOYo/+r+4/YGiaORp
	BUPlO190CwDwZNg5CX8y3ATscy3Sb/T1Ne1QOFG1G8mfmeLUjZiz9xTB+1dWnlewI19ghdQQ7V3
	9TI1FMl3JhZyCY54MpJBDHkWqvX9LqcvaZbe2vwcjPhSlD7zaIJmPfh+/rTt0wh7kFb8N2m3Gn+
	c+4YEQBLAVdB+YnrMPImFnZdKUoFkQfTD4gU7J6dEszP4nGI469TgGWSkNVoCvmaez0WK3rrEtI
	46gWhTe102dljBodjrNHLlw4VZOQ2VEXzRDpmoaDsPuGv/TAnaoD2cGirdOr9OFfEvwBygC3xW2
	Kpvlm0IAcwfzE2lMDRjfzdjASw9DYGlUTbtwnMCGli/732zHdqU2/34qfKkNm5NZL5G1h9/6dSe
	pI=
X-Received: by 2002:a17:907:60ce:b0:c55:8c17:3784 with SMTP id
 a640c23a62f3a-c59ea5fc8demr402176666b.4.1798039249589; Wed, 23 Dec 2026
 07:20:49 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert Fleming <fleminra@gmail.com>
Date: Wed, 23 Dec 2026 16:20:37 +0100
X-Gm-Features: Aa3M54pxKCA_bzsu0PVuMpIRdelr17-qIzos39-qGZeh7qVciwG_p5R7QSyJxVQ
Message-ID: <CABA-fbiXSE4x87FcjpF=r+RzH3dT1j=fv0q-ux9TU8a_eLhXBg@mail.gmail.com>
Subject: [BUG] media: ipu6: firmware authentication fails on every resume from hibernation
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Antti Laakso <antti.laakso@linux.intel.com>
Cc: linux-media@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000c3e24406634ea205"

--000000000000c3e24406634ea205
Content-Type: text/plain; charset="UTF-8"

[Resent again as plain text; my earlier copies were rejected. Sorry
for the duplicates!]

Hi,

On my ThinkPad X1 Carbon Gen 10 (Alder Lake-P, IPU6 "IPU6-v3[465d]",
ov2740 sensor) the IPU6 firmware never starts after resume from
hibernation, and every capture afterwards hangs:

  intel-ipu6 0000:00:05.0: IPU6 in secure mode
  intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
  intel-ipu6 0000:00:05.0: Unexpected magic number 0x15
  intel-ipu6 0000:00:05.0: FW authentication failed(-110)
  intel_ipu6_isys.isys intel_ipu6.isys.40: isys port open ready failed 0
  intel_ipu6_isys.isys intel_ipu6.isys.40: Device close failure: -16

It happened on all 11 hibernation resumes in one 13-day boot (Debian
kernels 7.2/7.3). Resume from suspend-to-idle is fine. Unbinding and
binding the intel-ipu6 PCI driver recovers it (sometimes only on the
second bind, the first failing with "CSE boot_load failed").

What I believe is the cause: ipu6_buttress_authenticate() gives the CSE
the IPU virtual address of the firmware package directory, which is
fetched through the PSYS MMU. Hibernation powers the IPU off, so the MMU
registers come back reset. ipu6_pci_probe() calls
ipu6_mmu_hw_init(isp->psys->mmu) before authenticating, but
ipu6_resume() does not. After s2idle the IPU is still authenticated, so
ipu6_buttress_auth_done() returns early and no BOOT_LOAD is sent, which
would explain why only hibernation is affected.

Doing in ipu6_resume() what probe does fixes it for me: with the attached
change (on a Debian 7.3.4 kernel), resume from hibernation logs "CSE
authenticate_run done" and the camera works without rebinding. The diff
is against media-committers next (fe39b5f05004); the code is unchanged
since the driver was added in 25fedc021985 ("media: intel/ipu6: add
Intel IPU6 PCI device driver").

This is a bug report, not a patch submission: I'm a user, not a kernel
developer, so the diff has no Signed-off-by and is only meant to show
what worked here. Please feel free to fix it differently, and I'm happy
to test a patch on this laptop.

In the interest of transparency: I tracked this down with the help of an
AI coding assistant (Claude), which also wrote the diff; I tested it on
my laptop.

Thanks,
Robert Fleming

--000000000000c3e24406634ea205
Content-Type: text/plain; charset="US-ASCII"; name="ipu6-resume.txt"
Content-Disposition: attachment; filename="ipu6-resume.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_my0a3cz30>
X-Attachment-Id: f_my0a3cz30

ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWVkaWEvcGNpL2ludGVsL2lwdTYvaXB1Ni5jIGIvZHJpdmVy
cy9tZWRpYS9wY2kvaW50ZWwvaXB1Ni9pcHU2LmMKaW5kZXggYjIwMDg4YWNhMDkyLi5jMGYyNDNh
MmI2NDYgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbWVkaWEvcGNpL2ludGVsL2lwdTYvaXB1Ni5jCisr
KyBiL2RyaXZlcnMvbWVkaWEvcGNpL2ludGVsL2lwdTYvaXB1Ni5jCkBAIC05NjYsMTAgKzk2Niwy
NSBAQCBzdGF0aWMgaW50IGlwdTZfcmVzdW1lKHN0cnVjdCBkZXZpY2UgKmRldikKIAkJcmV0dXJu
IDA7CiAJfQogCisJLyoKKwkgKiBUaGUgQ1NFIGxvYWRzIHRoZSBmaXJtd2FyZSB0aHJvdWdoIHRo
ZSBQU1lTIE1NVSwgZnJvbSB0aGUgSVBVCisJICogdmlydHVhbCBhZGRyZXNzIG9mIHRoZSBwYWNr
YWdlIGRpcmVjdG9yeS4gQWZ0ZXIgdGhlIElQVSBsb3N0IHBvd2VyCisJICogKGhpYmVybmF0aW9u
KSB0aGUgTU1VIHJlZ2lzdGVycyBhcmUgcmVzZXQsIHNvIHByb2dyYW0gdGhlbSBhZ2FpbiBhcwor
CSAqIHByb2JlIGRvZXM7IG90aGVyd2lzZSB0aGUgYm9vdCBsb2FkZXIgbmV2ZXIgcmVwb3J0cyBp
dHMgbWFnaWMga2V5LgorCSAqLworCXJldCA9IGlwdTZfbW11X2h3X2luaXQoaXNwLT5wc3lzLT5t
bXUpOworCWlmIChyZXQpIHsKKwkJZGV2X2VycigmaXNwLT5wZGV2LT5kZXYsICJGYWlsZWQgdG8g
c2V0IE1NVSBoYXJkd2FyZVxuIik7CisJCWdvdG8gb3V0X3JwbV9wdXQ7CisJfQorCiAJcmV0ID0g
aXB1Nl9idXR0cmVzc19hdXRoZW50aWNhdGUoaXNwKTsKIAlpZiAocmV0KQogCQlkZXZfZXJyKCZp
c3AtPnBkZXYtPmRldiwgIkZXIGF1dGhlbnRpY2F0aW9uIGZhaWxlZCglZClcbiIsIHJldCk7CiAK
KwlpcHU2X21tdV9od19jbGVhbnVwKGlzcC0+cHN5cy0+bW11KTsKKworb3V0X3JwbV9wdXQ6CiAJ
cG1fcnVudGltZV9wdXQoJmlzcC0+cHN5cy0+YXV4ZGV2LmRldik7CiAKIAlyZXR1cm4gMDsK
--000000000000c3e24406634ea205--
