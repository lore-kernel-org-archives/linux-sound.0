Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364136;
	b=XUB0Wfg00nYx0wp0tsyciYtNUG5EV+OkilAxsfvWH7yj3wTjBME0AKWLLjrxA1gelYTL
	 bLOIFHDAXTdLxXRYINX9UBB3ACyJPeW+ifXxy99pMX8CmTAOnV60KJwgKZMFF5brJewyd
	 srkBvHnpJiyFInrq7W87ebdhcPwFB95r0oiPoGj33tFhjsoxdOnvVVp/UKyLZwZr6uZcQ
	 Ln/qulOMmKsIxSrxn2ETEG/0ZcEtU5V/JNQkMq4ywzE8LNwbWv4Z0Uh/j47Wc4/rzymBW
	 Jl7Y6wdOE2Ls3SxJJeVgjxMNS0ZjTXqxLAnuDawi8ALYpHj7AVH9vOQiJTdo4pGw/8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=SvBoH67dLE1HdGr/4Bmgnje/TyBImUH9Fuhojn/jxH8=;
	b=nPHowu1m3WVYuH2Wc/e91tntrKgx1X2UdzrSVr84+u4gEmgi/5+K7IpX2Tl2BnANujul
	 HZs6WmCRsK27KcybSXjX/8P60S4w5ztcCHw5JaZi80Xj29VwBqit40N1wyc+jWObXwVYe
	 RnfWd59tQGT4Cm0upNURs7+FpqqnNEqEWiGwuGlsEPO+bjbEgmH+l0wF9N8GENJCe/KKJ
	 ydlbzYozOlbeXcNDgiZEjieRHpNmjZKZCdXFfS6ei+EX8H3MJ+7HBfENTK9U/JDPzPm0H
	 UbS85FfCs6HMbkDZOyqsgeL0YksDzk6KHAMEQ/ySfOj/fohugfx5BkGnI0TodA1Zmyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0zpqUNn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EFB606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 06:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26EFB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0zpqUNn
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b5f67966adso5055517b3.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 22:02:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364135; cv=none;
        d=google.com; s=arc-20260327;
        b=D5sj6t2Dh5tEULrKrBW3407cIwRwCzbhh1IQqgvxSmxbb9qyAmXsezoU0fmm/qaQe5
         KGnYdL4TQ7pyR3IABlAGiJL9rgWLuNGNpVqMtsJyIA1uo6uT4//jhH+yvy8XnCAnRALD
         xNonIN6UjK6BBTHGq19P+OtuoCSwKmLf+O0GESOyrs18vjGOU5iu2cYZ9sPdW6yEUZyu
         I+SJlKspcos7wBq4fHuTBg4QA4N7IyF0vEEQ62zjWOYscwp/TCWeXnLmmmwmiiQT+Z0P
         pU2lWO5pbTdhfvu11vizDXyfZcRMu6oAnJpIpeGakdOZQ4egfTDp5Wz7ZEgbEAJG7WMZ
         4i4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=SvBoH67dLE1HdGr/4Bmgnje/TyBImUH9Fuhojn/jxH8=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=cFHV4/07oDfs4dn90yuqU3/Ozh1KUH1cQHLQR/D0UF37XINZtuKfGTPM/G4kxwwczt
         SB+KHuRkv5C/4+WoSFFJaNmM0g2h1V5dK9X0eAx1kFuGsypbzWmOwIxsJyiaJ4jJ2ETo
         IpzAjvk0NuGNlInHg5GkYb9piZ1O6gbeNDhX7yUggbmiJMwDGFMpWllyy1xXnw9DMfwc
         yAk5lV0bhav1WKbmQLAU6btOlIesQHNSr4Wp5Ih9wRATYKMdFEIp7BqVKK4pl+e7Ibk8
         DufaQofdncRdC65Gio9R3CEIyHRNExynqtTNFLd0HTmR5sluuWK2HkB0gjmvLyAdbshd
         BAzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364135; x=1796968935; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SvBoH67dLE1HdGr/4Bmgnje/TyBImUH9Fuhojn/jxH8=;
        b=u0zpqUNnb5rSeE3KNribAuF4YpXC+7a1l+cJzNhbOwMGtaot9OAs9WabvFFZGWpw6O
         vxIL0WEGtSih5c1s4//bDvTlOP0fDY0gEOOwg4mkKrxb0xIoLXBg4UsOLf94IL3onGux
         0VzDqYHT5yC7jDBqO7s8TVFo4e46Dcl2wv3qbqblxlx329W1RCNxGbzGiueliXulFaJY
         1ZGLUCGFdB/cbAZ/RTf/v9y7d7cBisvMWHXygms5t42rFFzAUpQssh9pdIOU7ok3VNDK
         yGFTJ3PjcBtGWIzuv8UzeSQp/WrcbUs74qkua6S/oiNzXBQQrizhkGlrUyeftK7S0f4H
         T5mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364135; x=1796968935;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SvBoH67dLE1HdGr/4Bmgnje/TyBImUH9Fuhojn/jxH8=;
        b=CQGtVeMdLo7MO86iWiG2TuWMiITm6REpVI2ohslIczG0ECWaFRHgLEc8efdpSO/qeM
         mzCbdzDPjeyO3g0z33o2UzeJFGB+pS1fplalQc2qliq6ZK6WCMtKrXR8nJ5i7sn5nxnp
         8fsuohnd1Dr3TzRiBGnlr6TVdGKu5O9GDCLlels13cuQj8ck8YMXNEV7pE60F/pf3Ve3
         siv7E2OmTr3ayJSkOB9Ci8fFjtzc97RLRqHLrv8vL+DYID+2fQh61Hn6lyCZB8bBk36y
         9J/IzK6A1roiGrj1TyT+TSYBmvQLC4PE46jHbklKLSLGNmr/73W/JI/FzwLyxhgbdxz5
         Szvg==
X-Gm-Message-State: AB4q+uFOA1hjpRBRp4rg7WmgwmnzTPAQ5N+ZiKg/iL7hXZRYIB+t/Oom
	lYIkw/hDQzWXz1wt2pEpswnfhnK4jMpGCCTVx4pfgCCMTOJZxUFN4gpkfCJsitwVXPI+gmz0apV
	q2rd2SdSsLmObazOlyVwSW/u2C6XtlBI=
X-Gm-Gg: AZFdTZcXdtGevG7iUouryDhQx1Jd/s2+oK0S0NmcLMmVvDhZQtTJpSytmuqmhvGQ6p4
	w4Pw/nE6dw4f44KccL4kCzgdDbwpAhNqMTn0mfGddajaCbJ84OhpjM/3WGbr0CUhQd7JtEEeCHf
	cjVEUkSCfofkI5EUYY76lwSJ6u6GnjrFjbODAZgWTREdGMB5+dL699m7N6tQu+ttomP7ckKsvCx
	0MvaT/C6kJvt6XoV/ZMVQEggAzt71neD5/S8sELjYpzeZYRKztqGjjM5ppzpEs8k478DMHhg24U
	2Z/x5UlZRTDeHdHLAoCk6gh6QSPVhv/VApkxqCV0rthdjXADZ9V+z2/7uKcMmZ4/cyQUsMw2mBW
	hSSgcEqPTJP7vpLN6SrWfbZCKdDHwRZjPHQ==
X-Received: by 2002:a05:690c:6b0a:b0:8b1:46a1:2893 with SMTP id
 00721157ae682-8b659dabfb4mr7159347b3.6.1796364135086; Thu, 03 Dec 2026
 22:02:15 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 22:02:14 -0800
From: MuXian Chen <a18165943161@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 22:02:14 -0800
X-Gm-Features: Aa3M54p45Gnqz2DiA20X97LRpY2V-Ehz3fUrCqqw3nk-tCB5kLOnA4RpkOa1Tvo
Message-ID: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
Subject: [PATCH v5 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

The ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec and
no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is a
template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

Binding the function on such a board has no upside and a real cost: the
probe path runs acp6x_init() and the runtime suspend path then gates the
audio clock (ACP_CLKMUX_SEL = 0) in acp6x_deinit().  The block shares
that clock domain with the HDA controller on the same PCI segment, and
HDA can end up with

  snd_hda_intel 0000:06:00.6: CORB reset timeout#2, CORBRP = 65535

sometimes without recovering.  This is the regression analysed in
https://gitlab.freedesktop.org/drm/amd/-/work_items/5529, which contains
the amd-s2idle reports for df4148a5a3cf with and without the commit on
this exact platform.

This series makes the existing board list -- already maintained for the
machine driver -- the signal for "a consumer is wired", and declines the
device when neither the list nor the AcpDmicConnected property says so.
Nothing is enabled, mapped or initialized and no register in the shared
clock domain is written; the PCI core suspends the function after the
failed probe.  Boards in the list behave exactly as before.

Patch 1 is an independent use-after-free fix in the teardown path and
can be applied on its own.

Patches 2 and 3 are refactoring only.  Patch 4 makes the probe decline
unlisted boards.  Patch 5 adds a read-only module parameter for boards
the list gets wrong; it can be dropped if it is not wanted.

Tested on a MECHREVO JIAOLONG (rev 0x62), which has no DMIC consumer:
two s2idle cycles, no CORB errors, onboard HDA and playback unaffected.

Changes in v5:
 - patch 1: the defensive !yc_pdm_data path now clears the write-1-to-clear
   status bit and returns IRQ_HANDLED, so the level-triggered line cannot
   re-fire in a loop; the IRQ is left to devres instead of being released
   with devm_free_irq(), as pointed out by Vijendar Mukunda
 - rebased onto the ASoC for-next tree (7595ea9)


MuXian Chen (5):
  ASoC: amd: yc: stop the shared IRQ before tearing down platform
    devices
  ASoC: amd: yc: share the ACP6x DMIC board list
  ASoC: amd: yc: ask the firmware once about the ACP DMIC path
  ASoC: amd: yc: refuse the ACP function when no DMIC is wired
  ASoC: amd: yc: allow forcing the ACP DMIC decision

 sound/soc/amd/yc/Makefile       |    2 +-
 sound/soc/amd/yc/acp6x-mach.c   | 1028 +------------------------------
 sound/soc/amd/yc/acp6x-quirks.c |  897 +++++++++++++++++++++++++++
 sound/soc/amd/yc/acp6x.h        |    1 +
 sound/soc/amd/yc/pci-acp6x.c    |   36 ++
 5 files changed, 945 insertions(+), 1019 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.56.1
