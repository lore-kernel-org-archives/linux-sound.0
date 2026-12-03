Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299917;
	b=GaCyRmYv9Sj6AM5s41J9kYKjr/NXniF8vrAlXb07c4IgB+unTUye2gdJ5Q4mfSfJghM4
	 AxYl8L9Kp/HZVizYqxTsaE/5X6S/BXxISeZ0lxAlN/SiRlm6ftWlOOqfVjNECJhPt2qDQ
	 VNlPW9yMjLbfqFXl0UPsl/PZnItF3m75rvlklZZyLwIT14dX1+2hiw9dsOpItFFBIaHh1
	 758BqP47gKTYnpXCKF9s4U4f/bbXIcNwc3hoMPQxyJTfTTtfQ+2UhZCvht85RFhdvHBwN
	 zeLWlV9NoU2Ptdb8I6zHaJ9PheUi9usWGHEkS+G8H28rWXeypkSxFVYFYgz0MeLPoFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=LeywoOzuwef3in+T5XjfTNBimP1yDhKsP/RS+x2swng=;
	b=FxVO8yj9YDYPY4sc/IvDg8QSfhcGnbHTRygHMfcE/T7eb71ys21T0dmZsxfcC6Y+Pmty
	 et7U/p+x1QVcRbSoO7NlkK38NLsfniQXJuFt5jJxzo7VVbOeq8tTYhuZ3oWWRPubcLly3
	 zl/uIysS+zPCJC7xA2Le4w0TvG3HjYgV3nbV0+0Cg0vFPzz9IhfTJsfgbqPsCmnxO/rZ1
	 YjTwU6G6LnPQfMbih6MdGZVnmCdkVN43drMxLk1G3txdZHuEGdc3MDTfR2xv1h67+jn9w
	 bwO/Dil0RUxQS6nPZDx7GvnyOUDScVdlvxlp/WXedlTy218mjQ7iEGjkbrDplbgLrTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnp1dN9s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4381E606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4381E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnp1dN9s
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67583c777abso1019159d50.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:11:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299916; cv=none;
        d=google.com; s=arc-20260327;
        b=hdIRMnriyRuj4JFMZH6atobb++QLc/YQJrrxDDQFPVQ5fPFiMOevIP4kERGSlwrFtI
         ZQ+ATWYIIUBKvWFCyff9DdMeAQsniZYlpqA2AWf6/ceavZfp8D0Cgba6UKef0Uiym3Ih
         j9W3kTxEW6l+AUeY69eNNEJzYknhakpcv2vxYApO82h5k8a5a3A6ys4A46XS0Iu8XvEq
         CwM0/FFTyITbsyiQ6puicGtYoriwKQtIR6OS7kiJba5u6dfDIjNd6ErIY/Z27TUypkER
         gzhiKExmNQfaLcpFAQnQskFXUxWw1LmxUxRTbjlATNaNazY9QXj3o5xZMeoSvrklbHOg
         ERCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=LeywoOzuwef3in+T5XjfTNBimP1yDhKsP/RS+x2swng=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=mCPR59o1FbHAP5MyZ4HO9xUr/wqUTebXq8bpYCif704nHdZfh48GPfr0oXQHJv9xUT
         JchdxMQHYQoDpxhvH69hGZMFDbO0z6VlNpx23tldkk/DozaqskAJBliWMLskFxFds+J4
         w+K2HFvrTDBO9arYSQk/OG+0+1Q7kETiSBfViYEUbocAIptfV7BUg8vvMwc1tCnBI4Hz
         FakxhB5lHZVVs7AngNq1kDKk+XCsSG5/NkEwUEsZvzKi3KKoFhE8NLLsDbctxAGvxZ6j
         RyYfWoslFgcu6byjF4lqFvBrGGXieuXemCbHrYWjNZkS7Y/nhjIBxSq1Q+jxBWXiGP2m
         m5Aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299916; x=1796904716; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LeywoOzuwef3in+T5XjfTNBimP1yDhKsP/RS+x2swng=;
        b=rnp1dN9sZYu0QEJ+y+tQaYI81GyYZrkPNp6r1FK/Ai5xUqcoNxNny6AHxleARn+WBG
         AornRY3kGyi8T7r0OkqKKTQ3G8SnCzTVhyQRjWuRx3nZx9AUGm7vUwjEHSGPurK9HeV1
         LVsksSYHerqh0hKKvw9n/o/Qk9s7yx7S5GuHxH+/bTR9MWpU4DjarKClGWn4oG1BnBJs
         ViUWSlwVRak3Ef4GD+uy13OxQnYjMaLh79R6QXWzW8AGEMhCah0iDxJYcbjeewFjcjpx
         H3KqfvI3IBsW5EI52bxt28NvRIdQHVPSumnl+6YrBl1M/ehiD9hVqWwtZCCgATyebY5t
         A2vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299916; x=1796904716;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LeywoOzuwef3in+T5XjfTNBimP1yDhKsP/RS+x2swng=;
        b=QzKdxBYGYjBHOfgk/pI6S/t9b9k1YW7ua5Ew3GbzvAeIOMKbdFhOR7MK2Htmz/fV/z
         xcNwc5WJ1/s4Jm6YhUdLNdv0uj4qELPdD60VG7E3sIJtRL/Wl5EDNatgtXOsVLRDaknU
         uqMS2zX7wLtAu+gxVPRoJdqQFc5F0h4kTJOrgjI96z8xxSCf0vm11+3cMCm/e93onV5+
         YO0MBaSk8OFky8n3fve+AKWiwktxZp8MuZYWj25p/usVx4fz3Ivnmo8DdbY91O7fOfjq
         5ypnGoyh9/VRRsynpy9Vr12OT/8QJuhadpqftB6c2g1a0zxC1CY3dzj7fBmUvhoIQgw1
         0Pow==
X-Gm-Message-State: APuU4Z+cDze2faSMhMfCdDFfo9wq0q57B+rD0hlYibHb+jYeLq1mHtuc
	cAVE5wzi7y47qr26AN/obMY/9afA2GdBsXXjXD3oU3eorVJCCZ3gvbXicrnh1IF01EB14hCDjmQ
	+V9Tlx34qr569TMP3YG8EqLZwsqKHul4=
X-Gm-Gg: AZFdTZeV5SOJRZvjzZmwpKda9YGKrapFPNf2oCBz4UT9C8/ITgWfASFV05WEM1SiSFo
	xdDbVp9iOX+ldQroQPhygLYK0AuGjM6HV1ja4gw9AfRskEzPxL4g3/WCRnjxXcYU4UVs3nfD9cw
	k/bJGzYPZw84P5dgdX68DLLwWUHYPfWeHykx6/jD2MdS1acfVcX/CefNWF6o0tER/OZIBw+k8IK
	DR/tIHuN7Qi21zUqVFmos0BfVE2yCCVl5fh7Vwd305gXSwFEdpEibxyEaNlKV4Nxv3JvHebmYFG
	rgktjTJUXnb9eqwnbhHebMguzI9q/cVezs6P8dacqzWqtOLJ5GbicNbhkFHpBj8wbAwVa+KMydE
	WdAV+g0kKluldxk7icU7B7e19hzO2639kRb7B
X-Received: by 2002:a05:690e:144d:b0:67c:7c1:bda6 with SMTP id
 956f58d0204a3-67ece04a0ccmr1187398d50.47.1796299916445; Thu, 03 Dec 2026
 04:11:56 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 04:11:55 -0800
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
Date: Thu, 3 Dec 2026 04:11:55 -0800
X-Gm-Features: Aa3M54oz5ZKuGhz_9Dz1Xbs17cRNqXp9VO2bfmhXniVI_HGWCV_F4AfeOyLEwI8
Message-ID: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
Subject: [PATCH v3 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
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

Changes in v3:
 - rebased onto current mainline; the board list carries the entries
   added since, and the PCI driver uses the devm_kzalloc_obj() helpers
 - followed the current machine driver behaviour where _WOV evaluating to
   zero falls back to the board list instead of vetoing the device
 - fixed a missing blank line in the teardown hunk of patch 4


MuXian Chen (5):
  ASoC: amd: yc: stop the shared IRQ before tearing down platform
    devices
  ASoC: amd: yc: share the ACP6x DMIC board list
  ASoC: amd: yc: ask the firmware once about the ACP DMIC path
  ASoC: amd: yc: refuse the ACP function when no DMIC is wired
  ASoC: amd: yc: allow forcing the ACP DMIC decision

 sound/soc/amd/yc/Makefile       |    2 +-
 sound/soc/amd/yc/acp6x-mach.c   | 1014 +------------------------------
 sound/soc/amd/yc/acp6x-quirks.c |  885 +++++++++++++++++++++++++++
 sound/soc/amd/yc/acp6x.h        |    1 +
 sound/soc/amd/yc/pci-acp6x.c    |   30 +
 5 files changed, 927 insertions(+), 1005 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.56.1
