Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242699;
	b=ge1inwcRl1akOi4t9TnD2FshTG0+Flkp1SEftqJUUg4ah7eSHeBpn/7ssNoeZHFSzPTp
	 QMvqdfe/pD28wSkqlzN2EngIEk/GL5lXIa5mJAE/qZutVH5A4wQj8e9YqEmAEHHwi3Pw4
	 p9gFET/I9c90AfRUTY6IRrMPirF/6oM7SVikdNUHsdeOzybuU3YxtOL+pM8k4k8YIeIH4
	 kHx4GfGPQgqLnoic3e7YsQsENGW/DGgfR/ejquxKkCC/12/e6kAvBqZJ2hg64BfUWjKmx
	 B1pINJqWNgND8grtGzuuXVoJkb8m1SrVe6l2ms229aauPItuTk/vXofypOmxXboH6iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:MIME-Version:
	 X-Received:Received:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5hRZ+v2A7mkpZWqCgCiX9AOzJFy8dAXKdfrcXtzYalc=;
	b=XE5VLUmViSIpIDLNByTIf9P968lkCUa+G1LYcejKZhdUyH2gTbQMKK8qIj2IGYwEUWyY
	 U7M6nfK38sl8252rVsrbOtT+mvgWVW4f6Oqd39CiAp7Ma5YUE3DtAcFqzoBL8pUtYc6Ur
	 K6ljcG++U3AjPSBEzM26HBmyeNslvXgt/qQY97/050apM8iwwBDQ3aMGpaUh1jzR5Ee+8
	 Ev/R2uYeBS7vogeBkfJg+Ra/eBtlVUriu9/vfivx77VLkbA/LxB1eACIkhyOAqdbARbJ3
	 7ETS0Cv8CjDfg/QKvCAT+qQ7tHj2pf8drviFi+lAn2FsvqZn7RWii7Hh6jiglckao3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tRb92rhi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CCE606A32C
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CCE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tRb92rhi
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c344258d79so179012e87.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:18:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242697; cv=none;
        d=google.com; s=arc-20260327;
        b=lbObEMuWWUyoJcDnEWZeBVZgtNTxnRhADMD+ow9Niz8W53FP9GF0/hGg3rH9bRQXbr
         BCsxdXkfZze6jTuNLa/ICHYEK82XCCiogogNPNymgpOWikSBboGvo8kcEEu02XXA2Xsp
         t47uLEasrb6aSMV+mQLuM95AFQqm4PrfbL4/S7c+I7KTnMFzZKqi+Jti1iqMFp03Ma8q
         8JaffCW0h7LF/cR7WJOzVHZL/IYGAmDVDUWH2rAUBCbqDe6V4Z8Aga+y38WZvK2LvnYX
         rlTbKxkPZmLzp1fDfUpFPZD5vVeAsXNkMQfgxeMr3q/ARMUConqI3oq4u1YLO411Mk+u
         llfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=5hRZ+v2A7mkpZWqCgCiX9AOzJFy8dAXKdfrcXtzYalc=;
        fh=Zv6x5gilUoOOTKX96uFQpIw6KSnkQsV45x4ILv4ay6M=;
        b=X3VbFW2v4jRXlY4/s+gJeku+Rj4Y+slBHC8ajYW9bAwgHqpX4FQ4Rf7HnuEebE55d1
         I9utk9e9XjDVRiJiMUkLZ8pwbHKChMwwFu7N+Lcla64ykXZPq7tJyjrNcEXupljJFwDC
         D1XRwtJQUhW6cP3NOaVTzsfL4qnvieifmIe6IpyRxMGzATCVb5ePm7TC54VBYxY5nuZn
         u0zj0rmJB2HeIedIqvTss7ut1eJh738bjoNRyVaqxtrg+rNLFraeZSkhcuSKswCvAbmB
         tcUzJu6dl9HhXAbg8IuC/8BYkOp90z4LuR9bRRaiL2+3Tj+MqleKvY7tYo3FsRFQi5L6
         WM4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242697; x=1796847497; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5hRZ+v2A7mkpZWqCgCiX9AOzJFy8dAXKdfrcXtzYalc=;
        b=tRb92rhi0FRfma82uBYqqy11jE9Ixsmbu+huX8VeZTkbdvSl3VYUghBva/MT7r5TqY
         +TIRe8WjY35TCzYjlgBYf22N/KQWeKwj2Bth1QyV/v2qoBzGa7x90uS7E6JdTK9p8r5E
         zA7feiApYdKOKaFjWYRpule5u9KUFoWeXAE0j22fCmhxeJf4PTMT8EZisV20yEU9YCQK
         cz2kSKPEGdW6ZOKWPys3Q1Ouag82Mz7BxmZHDKB9/U24zqvKy2ygGKBmQN8pG1kwgadz
         v1uh5WM68wUnZavYie9tdt7X0cZYx/Ef3u3dLwIWPcMz/VSSigFlZghM8qccH2sUWq9y
         iOhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242697; x=1796847497;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5hRZ+v2A7mkpZWqCgCiX9AOzJFy8dAXKdfrcXtzYalc=;
        b=f7TfJ9trs+Ie3ljSI6WC0I7yzNhc9nM0YsRaQqoIHgQhym0DDq1Mp1bory8alKW+vb
         1YNB4OPhUZ1rJNXI7KoFShRcyxUhMf+Po5JFIRvSE7fo1d89vXb/tUQLd+8/fDTtouSJ
         fGVv/yMUWzBtKFGbF0zBlRe7wKdtEdrjC3u0jdQ9Q/237AjM2w1mYJaQii4XkcAao+c2
         +z/eyTI+vqqfYAZNMToN2ZYZg1BZDZE9GGE+8Mr66ni6fsDNIx0srAoEeg12UbbvmZUR
         c12zwhgGVrJbR2Aiu74vksC7Qo4/bg0mAfyZ6i+fLF7s5j6EpbtE05QsvIkarNgoT9pG
         gJCA==
X-Forwarded-Encrypted: i=1; AL+hErFepkn3KWiryeEvfLDK1AllpGE6KS/ilOtoUoz+lhQ7JzlJQDqH/bc5lwcmU2PPK9lwkwDnzfNxjLTSeg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8PuejOhShRc8jkjMZcmqmHsH338IRwPNyVpuhHoo7pmyo48l2e
	NMabSz3O9SPkAWeUlMjcHHDw9kEF/udSLDa8zmRopR3QRlQOmaqPWmJUz7YJgy8fzqQeeFMthMA
	8GYO2obH014YouHztpjZ2yG5pfu56Shw=
X-Gm-Gg: AZFdTZcNYD19alP46C+FJYwVubZPIvxRYQeZPoCWroC1les2yLT8IFCtbtMuWGpiefb
	KkAxMzrs2RtabnUcOGLVHjnVJi0ukk74rXiesA3TU9HKtlvsvYtpyRg6mi8Sxl3f6QPNuYoDRtO
	zl4O92MekA0QCjBoHFYrA1FI5BEc5/7c0DwDZ9+cUKDqTQMQIOEUpJEL6NqMkr1Ia5q8FDYWpfX
	POT5pn6voM2lcA+rh+pAszjuPPSqTr+8r6Glb1DFTOJWAUy1yT5K/s52USkGiC/Ga3XVrRGXMcw
	wBvq9BUKhDo/WubkViFDMUsqf2wsNVs6yhLMuySFn0FRMt/gXfz6cDMb5LkbHpdLc6afFPlPgdb
	n31LbQhv9qGZtt6Z2cFKqbXF1hNDAHP7lizTAidBrSZJSZ8UHu608Ih5rEkMKA3drvOKxMWRV6m
	WCbMRutlDIeJJO+jcsq9PKZzQv+4Z7sEDv
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:ac2:5695:0:b0:5bf:a872:e73b with SMTP id
 2adb3069b0e04-5c1b7c45af4mr11481437e87.28.1796242696530; Wed, 02 Dec 2026
 12:18:16 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 12:18:15 -0800
From: Prashant Aithal <prashant.aithal@gmail.com>
In-Reply-To: <87cxrl1lsn.wl-tiwai@suse.de>
References: <87cxrl1lsn.wl-tiwai@suse.de>
Date: Wed, 2 Dec 2026 12:18:15 -0800
X-Gm-Features: Aa3M54rXjNC-ttpWxKW5XupUs5gVjGW63M_HcIdk0GRPwckZRHg6xBTsBcwXPfA
Message-ID: <CA+tAuhM-jZ2ivUzcPVSQO9mGv0fH0LnnivT_cp_2r9odfgW_8g@mail.gmail.com>
Subject: [PATCH RESEND] Documentation: sound: fix "binded" typo in utimers.rst
To: Takashi Iwai <tiwai@suse.de>, Jaroslav Kysela <perex@perex.cz>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Ivan Orlov <ivan.orlov0322@gmail.com>, 
	linux-sound@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The past tense of "bind" is "bound". Fix the typo in the
userspace-driven timers documentation.

Signed-off-by: Prashant Aithal <prashant.aithal@gmail.com>
Acked-by: Randy Dunlap <rdunlap@infradead.org>
---
Resent because the previous submission had a line folded by the
mailer and could not be applied. The patch itself is unchanged.

 Documentation/sound/utimers.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimers.rst
index ec21567d3..c9280e972 100644
--- a/Documentation/sound/utimers.rst
+++ b/Documentation/sound/utimers.rst
@@ -79,7 +79,7 @@ So, the example code for creating and triggering the
timer would be:

     /*
      * Now we want to trigger the timer. Callbacks of all of the
-     * timer instances binded to this timer will be executed after
+     * timer instances bound to this timer will be executed after
      * this call.
      */
     ioctl(utimer_info.fd, SNDRV_TIMER_IOCTL_TRIGGER, NULL);
-- 
2.43.0
