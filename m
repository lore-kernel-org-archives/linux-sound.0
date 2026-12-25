Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186369;
	b=PaPeDD9JFRhO514AN4pmQUqeN25fgBeVz3WSGqNo8vc7/aKPdTU3RpNBuGDIIo2ePbI0
	 Uj0QyjqGxle1ku6274fKJBfnkcv6CBa9fPAGNTeOoBAqdaO1QzikyQk8zBe8BBg2vR6XQ
	 HMsh3vkAnwfMtTpCRPZ8d9J7UKXydPnFtwiDYwkonrFKxeFlND0Yce1/GB65haigAWc95
	 D6a65QKLxTpmrd4FfccSVLgBis7UoxTKl6TKOfBS8eeh9177g5nzhfFQ/UNxmpwxzhYJv
	 PIdY/j/ns9MOAhCQt3ZpQO+ld8Niyx3hLI9xYOVMAM9cfKPWF2bn5w30dSEqYH7fR6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=cqksbkjucNtGEMtYQZXQ2RhPEhtBj/YakNLynI37dIE=;
	b=It2+opE8/cJ70hWOt1Ia31wdtGFxm6yN17WsNLZ/Pxajtt3KUa11B4Xz4Xnur65GBKf8
	 BVHi5bHKvyCD7qx5siiF0yIYyJM3HcascXQaWzHNs+9OBLqrwvBG1qidKKm9OqqQf0nug
	 e6knLsTBEdEw45pMEkBncWctsw17zVW6vE8VBDOPFuZLcghI099l9lHbWwaFCb2ZIBlAH
	 1baagCN8mlpNvwnRvCdF1IiyKXBnHo6BLEuieoBXO3RtOxLyG/IttIlWBNbc8mRmbzaTo
	 Rqqlj+uf7ZQu1EKp+gDCIrBdL0JRTYJ5Yij8Gwa/H2EYtBLypq4b6943n5if395lH0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l82zaYd0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18748606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 08:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18748606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l82zaYd0
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d26094beso28031507b3.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 00:12:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186368; cv=none;
        d=google.com; s=arc-20260327;
        b=JA2HCuz18873xrAtKhlRip7BELO8pZHqQd6JZKbFoNfLNRInAsl8em2V9V2deljdkG
         PaXLIQwQOQKY0MLZJy+NJmoHcGOhuwTQIJmEwvwEMnP8518a1+31qU1xjQArbi5Y/IgJ
         ComvjIY3JINrHkJDA2mevj5S1FT3JyfQYWSiirqz7CLSfHUo3qw4tibHrsStDDXMQUTt
         mnK7j4OesezoD0glqbhIzfdAmKJ1AA1vALbmnFH0eoy4jL7gdGBF4uPv6A0SnJxAUryt
         3wBAN4zraqL7eBkEShcIOab1JyY8tnKXtMxOdeTT7Mq/vb0iJJZJWBBfaGy3z3QREtgv
         lPWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=cqksbkjucNtGEMtYQZXQ2RhPEhtBj/YakNLynI37dIE=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=tCWAen9tqgGVY2v4sNNkPP6AgQHQFLO28zBcicQB1Xut8wkj5Sfr5KUHqUFMCmOg2T
         LmuVi8IELO5HrbdncReblogzlBBoTbSdy42JbYi2y8T7biaA5mUyycxVapBIkvDt6L2m
         Aw3CjLA1Y0D0AsKyY/KHuQLo6jpzjSV0B0gU3K+4iD0M6/UYPCBqHfEgapAtQ3HEe3t4
         oxi9969UZNhsSPwXWLcg88zS4Z1LUDXa4eVQI7Gmtzo9xa/ScVFVBZMCb6jEYG5aXXA9
         jyZONlyvu0wCmlDYauTOCGrwP9vkmnfV0vAqZGekyluZL6mmzdemPlC1e0xp/XignT+i
         SXrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186368; x=1798791168; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqksbkjucNtGEMtYQZXQ2RhPEhtBj/YakNLynI37dIE=;
        b=l82zaYd0S1kRZ4i0tP2IkuU7YtWIIp6oKbS2HrxfqgLQntvMnRrmdo2ZIplzahd+P7
         S5KAmZ2bd+P4B30kiSK8JyGNrlivIR82spTJz3GThkp8vPKte/9TMW32W9sgC6LVfLlw
         2H58G/AEQzC5KnRgP8QYLrNZVd8CXp5tadlF2RGKogq9sRijmG1hFdF7LJu9unyps6vp
         bOajJis7PH4HtzDe68Yatp4tdUAivrq6VUACKdqYjBrJmHWdHPI5xx+EB57HBAUaUChi
         IPd0k08gmtGKENGI9h2Z8S/x+tzrAptEdgsNM7MlIB5TcwOBhZbbVVKaTHtGy+aQRoPW
         WkNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186368; x=1798791168;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cqksbkjucNtGEMtYQZXQ2RhPEhtBj/YakNLynI37dIE=;
        b=eXTlrt+g1Qq4iqPUeZRn3w9Bp03LF8FW55AhqhZJdJNMoAv3jh/aiHl/8l71xKg9jB
         AWwap+o7KZHq4Pilv+5nMx8V4g1pejeG7i+lCgyZzPg/YdHc1cMjknpy6nesbsVpP9/4
         uhm/BxLl6CWUeJHgzc1h/3y6HCYWTZhrqxZKFszmYyDzSPz6Nx2b0BER0szdc4GqqKMj
         DPpFWAoA1RA2oHF6O2xbPdhAhq6c64XYAWX/Omax/Dm6+zTRoBeHJmyWXJBX+4NueI32
         RvraehRZoYdNr0ykgHaOnqSPEUDjN6+5EILX6+Mpc2N3kUBwuDUqm+4oSQCA1o9XUCZ5
         /rRQ==
X-Gm-Message-State: AB4q+uGIdRdnf07IA9oqD7qqWSJzFIiOvnwlhppxp0k7cQGwhL/1riLB
	3noY9PAgFViKD9MLwhhGqlqrhWYK/llO5IaMlXSNEfPqToL9iFpvI4IgArXz31apcNxHP1oKWUO
	fs8/HNK1BtDqOXba29C+aV2Gj+LeEK+g=
X-Gm-Gg: AZFdTZepeKSjAPnNQmDITfUy6BQ3uDxyFAY6YyYBu4S4qsI6cR3/0jQfVK2pAEzmJRk
	nZ/bKSkeXdQlvwobYyAX9OXtWLxTh8fAnOFuBIna0O6hvs3dERhKsGlVJGrVfSLc8YeJj5UkJ7V
	xNPLhYYVoQMDMjo7tHF0jRn3hXDE9FkTbg22xwUj9gXjnc0xmbaFvvmfdkeqxYVAxPI904aDMeI
	MeMWCfvbSidWIgFxfU2MQj9R4nJSrC02bJNOCfttOnpBSQEK7tATpS8T9EazcaR6MiQ1qKudkn4
	0RCGvSKsTIKavdnnSo/7WOIHqnLqFP7+a+FXWVWzVY20ENB2GbHiaL9gZ6Pn9Zoh9G1W+7xoP9U
	feKmzRHR2moH3/c/gqvGb14FW8FghdTIUUYP7wcUmFhpwNtyVlh10hN5t6DY=
X-Received: by 2002:a05:690c:81:b0:8b9:14:1c60 with SMTP id
 00721157ae682-8b9192989c1mr44987857b3.41.1798186367997; Fri, 25 Dec 2026
 00:12:47 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 00:12:47 -0800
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
Date: Fri, 25 Dec 2026 00:12:47 -0800
X-Gm-Features: Aa3M54pceRlg8lXagbU2dkmWHi78YVSRnu6ZFpLZeC5cKC2jnRO_bvSYPMh8yt4
Message-ID: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
Subject: [PATCH v6 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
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

This series makes the existing board list -- already maintained for the
machine driver -- the signal for "a consumer is wired", and declines the
device when neither the list nor the AcpDmicConnected property says so.
Nothing is enabled, mapped or initialized and no register in the shared
clock domain is written; the PCI core suspends the function after the
failed probe.  Boards in the list behave exactly as before.

The reset timeouts in the work item below are not fixed by this series.
They come from firmware: in the AMD CPM SSDT the ACP and HDA _PS0
methods set their "present" flags outside the lock that protects the
shared power-up method, so when both functions resume in parallel the
power up can be skipped.  That is being fixed in the PCI core by
disabling async suspend for the pair:

  https://lore.kernel.org/r/20261016135042.44914-1-diogogsousa@gmail.com

On a MECHREVO JIAOLONG, with the driver bound, two s2idle cycles with
pm_async=0 show no CORB errors, while pm_async=1 reports them on the
first cycle.  Not binding the ACP also avoids them; the reason to refuse
the device is that nothing consumes it, not the regression.  The two
changes are independent.

One report for a board in the list (HP OMEN 16-ap0xxx) says that
blacklisting the driver, leaving the function without any driver, caused
hard power-offs within two minutes of boot.  That is still being
investigated; if unbinding turns out to be unsafe on some boards, patch 4
should be dropped rather than kept as a workaround.

Patch 1 is an independent use-after-free fix in the teardown path and
can be applied on its own.  Patches 2 and 3 are refactoring only.  Patch
4 makes the probe decline unlisted boards.  Patch 5 adds a read-only
module parameter for boards the list gets wrong; it can be dropped if it
is not wanted.

Tested on a MECHREVO JIAOLONG (rev 0x62), which has no DMIC consumer:
two s2idle cycles, no CORB errors, onboard HDA and playback unaffected.

Changes in v6:
 - rebased onto the current ASoC for-next; the board list carries the
   entries added since v5
 - corrected the rationale: the CORB regression is a firmware _PS0 race
   fixed in the PCI core, and this series only avoids initializing
   hardware that has no consumer
 - patch 4: the commit message no longer claims to fix that regression


MuXian Chen (5):
  ASoC: amd: yc: stop the shared IRQ before tearing down platform
    devices
  ASoC: amd: yc: share the ACP6x DMIC board list
  ASoC: amd: yc: ask the firmware once about the ACP DMIC path
  ASoC: amd: yc: refuse the ACP function when no DMIC is wired
  ASoC: amd: yc: allow forcing the ACP DMIC decision

 sound/soc/amd/yc/Makefile       |    2 +-
 sound/soc/amd/yc/acp6x-mach.c   | 1057 +------------------------------
 sound/soc/amd/yc/acp6x-quirks.c |  922 +++++++++++++++++++++++++++
 sound/soc/amd/yc/acp6x.h        |    1 +
 sound/soc/amd/yc/pci-acp6x.c    |   36 ++
 5 files changed, 970 insertions(+), 1048 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.98.0
