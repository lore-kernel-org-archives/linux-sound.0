Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688620;
	b=gc/tozqFOkumWVkjukmVjNTvyI1h9YRiMhrpj1ZlmfYFMEqJl2ZPdY1XNoSPU4ZAqSxk
	 9sZC3otqpPkbxHBFbNsi+xxNAUMo9i9BZb4OQGAobBp0leMx5nhZR62Z+X9SJF2FOGSLX
	 s5ayKmDm4oA3QDWz4e8hT0Dn6plvb0bfDjHO65Ee4bKOhHo65NoJyDyhe4VWjQFLHxGX/
	 EghvG4ATiE8DvliFtJQ4O2PbhPb/+1FgZZsRP1hopvLVpVMWv/tGwyhC0gbDLVTvqkttq
	 oodPk+GqvZaYCTLXpbgyupmVzQp/lWRzFqeaGa2OvD52JhYTh2m0fxLVaFTSvxZjDdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iJopVLjUHIpg2KmhYHYP8usF1sLdxK5dNrxMLKnp3k0=;
	b=kUq1bhxXdBJ5SoDUTiL0uwIJOFcdfg0AgmrustqOpAZ9ayb60wOvq40NsSUpuKm2Znrm
	 w7p0sWSax/XZqwuzFiDI6qXEKyMG8tcslE0nx+EKxUjbRHiF9nI5FWmXEP839sZokF431
	 yOtQhbvFkbQATeFbdDLns6Ka/7HmTR0GrfLs5PLVYB93ADUU1qJOeHl4eFbjdbrYfOh/Z
	 lhNY2vKWnhcb/u48tv706oI0bMz0pLXQ9aOwkiH6q9brSqnC53/RbPlG+CYKiTkPGRcud
	 pD54P7HEpDQXKtVi7qyYwXr0RD803HwptG5V01iQaGUJ7Lf+EMIIwyQBfqi0YZi6t1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcvPXOv5;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F89606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 00:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F89606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcvPXOv5
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0634667aaso1982755ad.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 16:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688619; x=1797293419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iJopVLjUHIpg2KmhYHYP8usF1sLdxK5dNrxMLKnp3k0=;
        b=vcvPXOv5r6TEgYo77MIfizR9YM7uOE/gPwCi36W+mfK+7jje9V9fVrZpbd7WoAIb8D
         1l7th2XBgqV4M2DXw0Yb7No6zbT4F5PJH7Tp+TfYxAiSBdbuyUqntBeGd20Qa/MoXl/X
         wTWbHZ162ScYGDcr1TKkRhfxGd79GhAtFILDigknVkhqR1ZeO1aMM92SqGnL5gZLFQ46
         /83WSixWJlh3jVjII/FLevk5wgu5OVkWKbkLkVL/zb7wjSpUQ6H8BiFOXLllmixzqOaj
         XecOG07PjkJNC8amdrrRcJApu4MWPsehHd4VQqLv439cFHePIB1BhC+pDkYtwWpdskTM
         kRtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688619; x=1797293419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJopVLjUHIpg2KmhYHYP8usF1sLdxK5dNrxMLKnp3k0=;
        b=vb+0tZW0cRatgUCTrBNZ2U5o0rkGMUf7DtiWx81HY4rgkWp4wRZ5Lhc8b/t5WzWcaD
         6Pa2pRmMBY51e1d+92y0mFKYrKSgqLobqWkFzFe8tUb0+QhBy4pAinzqbKW65j1lBIYQ
         /LvmFdNofOLLE14717ug5+A7yPb5Ghl/KiZKbtGp3sfM92ttDTwHGxdkeekT0Su/YWCP
         rYh15DOklDaJFJ8BCC+1ImL2q1hKwyWs+fCh/IJScgMIr5+/3Evba/W9ZAU/dChWeHwL
         Y4Vl+6k20ezGfPOUQDP49nStuOHDyrfclGVRKl8oDw//SMWISjgtJOLlzjBYGBzW/yCr
         8j9Q==
X-Forwarded-Encrypted: i=1; AL+hErFybIVsPtOC+E4NEC9TKiuKNsq/nZhxOYpFh3DpGVv4lNHy8vn2y6MCL4EHXr9sH0boeNJXUgJCuXrAow==@vger.kernel.org
X-Gm-Message-State: AB4q+uG9+xCEq1J4EF51sukFNDZMlbVJmk0M0B+AceVkB7nGjQyaH893
	1BoPNMD5BNFwu/bEpUwrAu5GnSNrjXYspC7OjUCFACf0bRtX6PDKCWhT
X-Gm-Gg: AZFdTZflkpUZiIuQicysTV/pb6fqyGnHcfKRGL3OAnPeEhhPYLt+KS+sYXtFSIvMz+x
	ttURYr/uvj7MkjwhorbNpa1kE7JLSgtwjD7yZbwZgCChOGhnTE/ewdRxhh4PLShY+wqlUFqJ633
	FKkx9/sNKxUJHDkWbIW2gwEhS+vigQY2AE6nqtdkIj0pymMuBelJ5yf6AwNJ2LXerAaTaiUfR3I
	iWPW06c9ylMU7X9axp2s/Xr4CwK8rkNlmjoRbivlQ4AxRrOlVWFmClPIMUIUJotC2s4tYYFQnBl
	2JsyprJW/hts/5r65SXI/nRrdyAghIuS8/AcHds94tDmMAfBrboFx8N8/D3h6uX/GyyY3snjJoO
	V/Fi/8V1fXReZorYtgeHhHOfCZyRjqlqnYI4a5BWVUkiq0OMpoSR6f17DqMP4l8YBjxERGUZQM9
	woyn2F3dlh/ZQBKlZXRmiaLNrlL3UbedSJYzBu2TYatO/IQrf2mFH/FHpiie+82BKRzVVJIIZ32
	x85EsC0VrFQL7ZTV0yc+6Aruzwmy6R5dF1/08sICnmZfXrYPTr/C9UhO8xBh3u/Li0QutCef79g
	K9APfvCLvRTNzCAesMTziD/xU7vLBSFEASrH6Kwn+681oL98t/W/KkC/XPSwB6eOobpNNe2rRGn
	xxI555kaPq4IDD/bE0oAg0iWPTQ8Qbv1D9wHKdUMJ
X-Received: by 2002:a17:902:ea0a:b0:2e9:57bb:72df with SMTP id d9443c01a7336-2f3fe81ebc0mr7247755ad.28.1796688618793;
        Mon, 07 Dec 2026 16:10:18 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3b362d622sm23858105ad.17.2026.12.07.16.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:10:18 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] ASoC: dapm: Don't shift by a NOPM widget's shift field
Date: Tue,  8 Dec 2026 09:10:11 +0900
Message-ID: <20261208001011.1301320-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The dapm_seq_run_coalesced() builds the mask and value from w->shift
before it checks that the widget has a register. A widget without one
can carry other data in shift. The wm8904 driver stores the output
register there (0x5A and 0x5E), and a regulator supply widget stores its
disable delay.

On the Toradex Verdin iMX8M Plus with a wm8904, mixer-test triggers this
on the 6.6.y kernels in the kselftest-alsa runs at lava.sirena.org.uk,
here on 6.6.159-rc1:

  UBSAN: shift-out-of-bounds in sound/soc/soc-dapm.c:1602:19
  shift exponent 94 is too large for 32-bit type 'unsigned int'
   dapm_seq_run_coalesced+0x1f0/0x250
   dapm_seq_run+0xbc/0x3c8
   dapm_power_widgets+0x5a4/0xa68

The debugfs dump and the initial power state read check w->reg >= 0
before they use w->shift. Do the same here. The mask and value were
never written to the device for a widget without a register, so nothing
else changes.

Fixes: 81628103dd85 ("ASoC: Coalesce power updates for DAPM widgets with events")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
Mainline has the same code. The 7.4 KernelCI builds have no UBSAN, so
only the 6.6 runs show it, in all 20 runs I checked, for example
https://lava.sirena.org.uk/scheduler/job/96961
No other driver in sound/ has a NOPM widget with a shift of 32 or more.

Built for arm64 with W=1. Not tested on hardware.

Prepared with Claude Code (Claude Opus 5.5).

 sound/soc/soc-dapm.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/sound/soc/soc-dapm.c b/sound/soc/soc-dapm.c
index ce2e92d4d599c..0bef8ec8609a7 100644
--- a/sound/soc/soc-dapm.c
+++ b/sound/soc/soc-dapm.c
@@ -1907,11 +1907,14 @@ static void dapm_seq_run_coalesced(struct snd_soc_card *card,
 		WARN_ON(reg != w->reg || dapm != w->dapm);
 		w->power = w->new_power;
 
-		mask |= w->mask << w->shift;
-		if (w->power)
-			value |= w->on_val << w->shift;
-		else
-			value |= w->off_val << w->shift;
+		/* Widgets without a register can use shift for other data */
+		if (reg >= 0) {
+			mask |= w->mask << w->shift;
+			if (w->power)
+				value |= w->on_val << w->shift;
+			else
+				value |= w->off_val << w->shift;
+		}
 
 		dapm_pop_dbg(dev,
 			"pop test : Queue %s: reg=0x%x, 0x%x/0x%x\n",
-- 
2.43.0

