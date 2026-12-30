Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798625604;
	b=mkYl2+OYqto2W7IF6Go+bQKYLAY2a5DD2Md0/B3EJMpbCEMMm86jyn6fVFLvPRNLtSnz
	 iaZDod2iPvgIjDxN54XWDK2tXa3oWsHM1SptxyggolKMbTSf6SHbrWdpJw/MC586rvC9L
	 mp9H/fy4a4W60UiNOYAWHDVA1wZxURpUweJIwbyNhzP5j1qBeCNyKCSTshTXzlY1V1J1B
	 ocClAfpOwFRXDCkDZvOrPaJJUqOZavRHoDLPK5+En/6cfYt25Rk02suT4aKxkuQwQGKGD
	 QtjmXLqFnztZbSTuln9AR6bj5IrVDeb5uoNABZODl+0uC41pyUveD7u2qayqGFFiCRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=PR6DmWgF6EBgtexEWzisGcx6clChay4pSPrPZtcvsD8=;
	b=es9c5c9LLllQ79m2QhC7pUCU5ohf3GvVU1lc9NGd2qRpOvX/QDrqod4qpaPzglq1GKrF
	 9pCuoyvW9Hj5WAftVKKU5wX5oL+G6jRuac/GMzbUg5IZ1/g/tCw9AQ0Jbd4T1KJmcldN+
	 kClwOh/pQNIht9jPJrMm54fvVkl1vewM1Aa6Tgv6NvVHbGJ5lIF5fIaAUvQEOxqkSitMR
	 7+3ynxxexOEUDJyJqbPLhiv36DG7l+XxHTBoipryP8NL580FJJYqDXE4fN86b5sG6+hNL
	 ktT6+UGaeh2I16CWL56E3G7Ys8oTb7AHts1ZmNoBrjsEFVjKc14gGcY06p0iDi5m8mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WW22P6Eq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4613606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 10:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4613606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WW22P6Eq
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so6339269d50.0
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 02:13:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798625603; cv=none;
        d=google.com; s=arc-20260327;
        b=EXO2PuUKKeO/K8mc7OJGZkhzVbEWn0H+iGHAj/oDveXESOYu2waBNK5E4UKirbGX1l
         Kk3NCaDMR8/v37mCSvTSEpIldwvE1l7yXKDAyOduzH/NLE/ayL7qm18BxsBKuZL+VKf/
         8OaWig1hENdUpIHARayrbzgq9l0f+g1LbFpjtidkla4kDG5iMemYhC+9R3WAL7t+o//B
         BOdNYibahJ1OrqmV2FpYtyeF0OPR+Kq0H+2UvryozdAQDHP10r8+TiAUqfVFnUrbr1Et
         hGvplXHzsRjGLg/M1FS6Gqx1whT/al8iUuhLeqW7QFHb/nvX3frl9cBOoBWYbEmznmxZ
         hOuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PR6DmWgF6EBgtexEWzisGcx6clChay4pSPrPZtcvsD8=;
        fh=aFlrpHv1AOXZ+fMPrh3oNUa+oJNOUgS+f1d4q+b1mf0=;
        b=gvxfLGVvq49VT5AMLSIM4XUlORjoj7MaGvizTJ5+o2IEaT4jKtp35LzQZgZP6QqTe3
         XKfW1NfOjlMZuAUdadCpuEeeQmeEMRpLXb8ernX6BhAgxAJLa/n+Ysqa3gkCJ6tOQKlq
         /1xTU6WTKfCPJFWFD/upRJ8Xz5uZwTrXUnmAUxmtpkyno1eQlM8Mt56qE1WeMlIdWvaS
         GY1K86X6ELBaWEI6ALZDZvmZTaT3OY7YrpXs6SJAHfM/mFYembLYYJ8tKhLziSanm8yz
         zteRWKsVxYS0Wy8hl0iHOAXYEDlxAGMGl3FypGIKjkmzjhO0TJH84aG8EN/BuM+MEZcn
         SYuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625603; x=1799230403; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PR6DmWgF6EBgtexEWzisGcx6clChay4pSPrPZtcvsD8=;
        b=WW22P6EqbUL8q3xawAJUSkEW7PW+AmszbjVocqirFTSigi22sJsBGG5iEZLIUluYMy
         V1GUOOvP3gI6XuCPqFckJH1JIWdBV56BmEGeIL86KKi4CNVPtLRW61EdGOtebBrRqwGl
         Ce6Hvx2t5uzKsLCdWkyK4wI8odAB/qYgHrb78/f1nqaqA3zUSqZYsasq2fm1Az6XUP6K
         r+o4kLwWjT1IkdMlO5zCVwMXL2RD9Quj2hy03rqvZVaJZxPPKbLOlMT2Z5Vn+taq0c8x
         9ITr3T6hBI04bzlT+WJ/m4qen2Jpbiccl33mCOcg+NAwS7+Rfb7HQ+AlG61VhZrpQpXx
         tIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625603; x=1799230403;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PR6DmWgF6EBgtexEWzisGcx6clChay4pSPrPZtcvsD8=;
        b=N9ixlQaFunLb10RfxjXu6Nbt53q3QILNwbG6ocMG6+41nsEIAzqiN8GWVb8OzlF/lC
         3sX3jSJD1BHoReLS1APKN0S9p9IacX8eyUYjSVxwgflp6B9Y5jFJBltUD+o8duVxOrt1
         WtR0BquvZqOAqR6595Zf9sKvqjJTv16nIerQokNOihudboG4RMZAieEajVBbJFamo/7P
         0/tcknVAXwws4l1T2Rltmlyakkg9WGCJovyGyehK03r9GdPgd4H/9SgziIV+6Pn33wF4
         +KnfOKRJE38tyB2rf4naMHGKxkN8C/eZvbQqsV+oHbhvRw7JhOGLAZoAhJIsvQFjQx/f
         FeNQ==
X-Forwarded-Encrypted: i=1; AL+hErFkQR/zKCM90NHLgEdADHfuOqPcdjRqpKPmydcc7xe6VQOo3ERqP/nKhnQfmscWkCFZpm0hVb7uneFqcg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEblbVeoQzdwqdUkxZwIXecHW17wDE0UOG3oSXzL9Ed9NBfN3wA
	6HfMkhLS7fd/srsrJgujRT2iaAnUmA1PdD8FjsrwouTfj+TsAehQLefX3IRfWVEHRZJFrK6WipQ
	kNB3nC0X4NtCv8PO+lyS4HX5hvIVbYQECMPLpNJI=
X-Gm-Gg: AZFdTZevhSF5SIfIHyR0uIvHKl096t5TKwOmEgaxY6W0qzCABM4vBwNFRTd9Pg0lp4e
	6cgl6Qqv43zaBmFLGnQdVqjBoIUU8CqHnQrnxOStsNUP3JlSL5hb7onUaIBH5gdwQI+cXsvHH0I
	ZQ5lMWJYKvvZVZvdVA9DYU/Y/RKUn644YOMIZJmZfg/yiNPBwZ6luRWY9Qz2VR13/hfsh/6HNdE
	yU3ArlkD3mRffqioIXXWv2QHmO3zXf0J1QTrUKoGr95khjrF28f1au2ZCy76ZMtXq6t0qBVmCHb
	mqeNGivpHuSowho4d+7Osc2i4EITWDSDqUEIK34t7Vmgsme/vQC+H+ByD+jVb6mkY57QnPDggoj
	JOwacEV05bpilEuQOSxr+21+Tnt/v4+i0K73oApCl1wb1OJsBRSoHR+m5pb1lF5n70DYnYrOrEU
	ZGKW2MVJXoJuxHQZk=
X-Received: by 2002:a05:690e:12c5:b0:67e:9b9c:e8dc with SMTP id
 956f58d0204a3-6820ebb9ebdmr6063562d50.87.1798625602667; Wed, 30 Dec 2026
 02:13:22 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?VHXhuqVuIFBob25n?= <tuanphong662k7@gmail.com>
Date: Wed, 30 Dec 2026 17:13:09 +0700
X-Gm-Features: Aa3M54qgEqLNwAtAaojrLeiqFrthQSOUE1jIoN6NsZts7L-uYdpLQnBNCXT1Cas
Message-ID: <CA+kZopKLKHGRKG2kQ6RWZ2td5cYHsSed4RTuj=zo3U_otWcHzg@mail.gmail.com>
Subject: [PATCH] media: rc: imon: fix use-after-free on interface 1 probe failure
To: mchehab@kernel.org, linux-media@vger.kernel.org, sean@mess.org
Content-Type: text/plain; charset="UTF-8"

To: linux-media@vger.kernel.org
Cc: sean@mess.org, mchehab@kernel.org
[PATCH] media: rc: imon: fix use-after-free on interface 1 probe failure

From: Tuan Phong <tuanphong662k7@gmail.com>

imon_probe() calls imon_init_intf1() to claim and initialize the optional
second interface.  If initialization fails after
usb_driver_claim_interface() succeeds, the error path calls
usb_driver_release_interface(), which invokes usb_unbind_interface() and
imon_disconnect() synchronously.  imon_disconnect() then releases interface
0 (skipped while interface 0 is still probing), drops ictx->users from 1 to
0 and calls free_imon_context().  This frees the shared imon_context while
imon_probe() and interface 0 are still using it and leaves interface 0's
submitted RX URB with a stale urb->context pointer.

The same recursive disconnect also dereferences a NULL ictx->touch for VGA
devices if initialization failed before imon_init_touch(), because
imon_disconnect() calls input_unregister_device(ictx->touch) whenever
display_type is IMON_DISPLAY_TYPE_VGA.  The urb_submit_urb error path can
also unregister the touch device and leave the pointer set for
imon_disconnect() to unregister a second time.

Take interface 1's reference immediately after a successful claim so the
synchronous disconnect drops interface 1's reference instead of interface
0's, and make the VGA touch teardown tolerate a partially initialized
interface.  Remove the now-redundant refcount_inc() from imon_probe().

Signed-off-by: Tuan Phong <tuanphong662k7@gmail.com>
---
--- a/drivers/media/rc/imon.c
+++ b/drivers/media/rc/imon.c
@@ -2328,6 +2328,15 @@
  return NULL;
  }

+ /*
+ * Take interface 1's reference before any failure point below.  The
+ * error path calls usb_driver_release_interface(), which synchronously
+ * runs imon_disconnect() and drops this reference.  Without it, that
+ * disconnect would drop interface 0's reference and free the context
+ * while imon_probe() is still using it.
+ */
+ refcount_inc(&ictx->users);
+
  rx_urb = usb_alloc_urb(0, GFP_KERNEL);
  if (!rx_urb)
  goto rx_urb_alloc_failed;
@@ -2373,8 +2382,10 @@
  return ictx;

 urb_submit_failed:
- if (ictx->touch)
+ if (ictx->touch) {
  input_unregister_device(ictx->touch);
+ ictx->touch = NULL;
+ }
 touch_setup_failed:
 find_endpoint_failed:
  if (ictx->display_type == IMON_DISPLAY_TYPE_VGA)
@@ -2445,8 +2456,8 @@

  /* Newer devices export a second interface for display/touchscreen */
  second_if = usb_ifnum_to_if(usbdev, 1);
- if (second_if && imon_init_intf1(second_if, ictx))
- refcount_inc(&ictx->users);
+ if (second_if)
+ imon_init_intf1(second_if, ictx);

  if (product == 0xffdc && ictx->rf_device) {
  sysfs_err = sysfs_create_group(&interface->dev.kobj,
@@ -2518,9 +2529,10 @@
  } else {
  ictx->dev_present_intf1 = false;
  usb_kill_urb(ictx->rx_urb_intf1);
- if (ictx->display_type == IMON_DISPLAY_TYPE_VGA) {
+ if (ictx->display_type == IMON_DISPLAY_TYPE_VGA && ictx->touch) {
  timer_delete_sync(&ictx->ttimer);
  input_unregister_device(ictx->touch);
+ ictx->touch = NULL;
  }
  other_if = usb_ifnum_to_if(usbdev, 0);
  }
