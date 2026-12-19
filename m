Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708729;
	b=vt4qfLbWt1u4mte5CgBMGEkTYoiY8zkTmhqE6r0Ye/Lzh7CAK3/9ErUmgdSBoPRTWV38
	 Tpm0eXK1PRsrG2kwCP4vB8vuriZBm2a8KAC9clwa7/bqARkt5Qih8eANfrvXoJYYSAx92
	 2hqwkOJNkDaBNUrq5OYybAR+1hfk6rylbJReCr3p8oD0xOpapEvJ9pcTHa7ne7HqpuZkY
	 fF02AMV6vw/AaS21xiWS3vJkrkZ0q7A/AM6CuRmYOKV8OQoYDXKv9ki1lMUPevei/4BUG
	 jQICo4Q5k11zjHxrEp5OqMUuDCDrXiYbU1lJ4Hnnng1tkJ0EfmTmweCRRJaHiNr80hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pc7nqbnZpbFgpcsWF3rMJWDjUu/y6d9dGBKPykyPWh0=;
	b=U0ISPP+NOfEppwZSqfb05Bg2k5n5GZLsDsN0v5a4V5ASK0Ieenw8vo9/z10o4fqPdSjv
	 HXGLHT19wYruV/OnBsVQYn9FMVT0EVQXonutB92oqY1EOwzaKl2yTg7gJdMgBs8vsc+NU
	 UEpWz22auOUghavxENGPkF/GMsF3Qhf2qBhLlZUpyRqqTlbw4zxKPteRFWFgnIfroxwfo
	 nG7XmmoaiGPBXPfP1ZjgIfXksYpi3IJTD/L2qahINUSAGWfM0vjd2aMqDANcY5XDp7ZPD
	 Ljz0VX+Axf2243u+lTY3vp+3yEYJcC6kOtdhN6GyjsMiWpahPHyzctqodiIGxgAJdGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBW4+nkM;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C1E606A32F
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 19:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C1E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBW4+nkM
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f45de3b78eso6622645ad.2
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 11:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797708729; x=1798313529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pc7nqbnZpbFgpcsWF3rMJWDjUu/y6d9dGBKPykyPWh0=;
        b=SBW4+nkMy2G3WLfu8Cf3TMaq7JrfRtTVkU2ppj/amkmDq5Roawo5gGKyVVhb5dNLJF
         aRgV4VL2A3j9ITXfLzvHdxDe0l3o2efM/2OaWw+zQ+K9F8VhVygWi44PwQ9Kn4LwVN1R
         G0nnmTy86Z+EpJLhdE4+0U3oA5UuH15vH5RYinUIESXhiaxHB6/g7Npq/ftxCJGqGW40
         eToEHJupAH3QaeT5XShfYr+z0usHwLSUZM4vyRMPsaI7gJRrgDtfLEHUoIThvxC8Ku/c
         YQ3R4snRRKo0RXOOQZh7mtpZv0MJ7611N5zLWjfdK27nGX0/aadsmzdPPGbDxNkr2q2U
         8UzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708729; x=1798313529;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pc7nqbnZpbFgpcsWF3rMJWDjUu/y6d9dGBKPykyPWh0=;
        b=MVnTRIOU3nabV2SkiO2P2Lvz8W4Odq9VovNYsQ8yuJY3KS8zH9kWvU8HdODimSV8ue
         bRlxEbBxDkPaAroSru1wHYUQc7oKH3VzQn+FRx65cwrmLM82PwmcmvINBNvIFtraqPaR
         HM+ZkfiLSJs2JSsP5F5dSn8TJfSEu8jFK+HnPDo0KYdou+RscdRQtvRotwwjAJkJIl8N
         1zUK4Ep60M+hRxqm0iWKYuRsZfgC1BB+qr1nGJe8lTSMGAxDSzHLjEDstzoQnMO5VhvS
         1kp8D4CFQdWrgtaKjExCMIOXROGHTWkpF/R/3xgD9rcHHC8XhfWThVmt+DZO66bOCwF/
         DYjA==
X-Forwarded-Encrypted: i=1; AL+hErEaMarAqgM6rmZaPeV99OYn1dU/U5wF/GXTzomHzfUV0G7+F9KwPZ7/0pVqS5zF454ZldPKfucKTEeD5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBX7B+B0mvFpATcU3IWgdkszzlAgAAeZBQ6KSD+NR6UT5NByle
	2WxHk1b2LGnlJElcfBDi0iZYiqVmLIFbpfkVf/5raf9N5NeO1V6S06Gw0GM0m6oKcTo=
X-Gm-Gg: AZFdTZdYMDgNmwW7eaKXUbl5h/9sfsIB0eKRgrejCAUZirWu4InupBImcWw5KsYyh/A
	zFmRoypaeJdQgp+Kql8XJHg4JzbUeRElJeq9JYhL/8t0BzstbfoppcEZ4zoJif80JXyGWObQssJ
	WANX7c0IWedMSjw4ahdsqx3CstsFA7jQ+8msMgV9XmvKj2epkU8S3S+MfnggExUNtXvH/N+MyQQ
	HpqI5NS8wiUdcsUfXB2iMv+5nFFVfwn6mo2Ij5W56hSNLPeta9wKEIrST43W7CLqO+whtkhvOgm
	3st/ndWveqjhEYxrzVs7vrCRVkJ7t5fQDLNcS1nI9dWth44iZnUQV4wzNvrH+i7wFptF9p5HlSJ
	6cT4fHAAEqd9zlG7ABCwxneY0ZUwcDFJi+9QIlkWB8UoYRax+ajUweaUBX0s4biJ9GWJvdJfJHb
	V6ejTNOIXr6Zm9DVIT021FxCBOfDpdQsK9hy7c2rvM/bl8xsbzvLm4qcoDs8tgF+GaYadf50opc
	f5K1cHKcgfJ0lsOlwQtoiJttZlWCBmSQ4shqmSzUbIAbNZUxHl2+7Kv6+txrQ5UJb06trtct66M
	vi9CtjBHAgNQc+FzFzQyt78qzu41beu//Q04nEoQHUlEyTczuA==
X-Received: by 2002:a17:90b:1843:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3b9b38958demr3192777a91.1.1797708728586;
        Sat, 19 Dec 2026 11:32:08 -0800 (PST)
Received: from pohao-GE62-6QD ([211.76.56.141])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b229c3sm4997791a91.7.2026.12.19.11.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:32:08 -0800 (PST)
From: Phineas Su <pohaotw@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Phineas Su <pohaotw@gmail.com>
Subject: [PATCH] ALSA: hda: intel: Add MSI GE62 6QD to the driver denylist
Date: Sun, 20 Dec 2026 03:31:59 +0800
Message-ID: <20261219193200.15773-1-pohaotw@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The MSI GE62 6QD (MS-16J5) has a MUXless NVIDIA GeForce GTX 960M with no
display outputs wired to it, so its HD-audio function (10de:0fbc) is of
no use. The BIOS hides that function, but quirk_nvidia_hda() re-enables
it and it then stays inaccessible in D3cold. snd_hda_intel still probes
it, misreads the all-ones registers and fails noisily:

  Unable to change power state from D3cold to D0, device inaccessible
  number of I/O streams is 30, forcing separate stream tags
  hdaudio hdaudioC1D0: no AFG or MFG node found
  ...
  hdaudio hdaudioC1D7: no AFG or MFG node found
  no codecs initialized
  GPU sound probed, but not operational: please add a quirk to
  driver_denylist

As the driver suggests, add the function with its subsystem ID
(1462:115a) to driver_denylist so that it is skipped.

This problem was found, and the change drafted, with the help of an AI
coding assistant (Google Antigravity) while auditing the boot log of the
affected machine.

Signed-off-by: Phineas Su <pohaotw@gmail.com>
---

Notes:
    The subsystem ID 1462:115a is shared by the GPU (01:00.0) and its HDA
    function (01:00.1) on this machine. I only have the GE62 6QD to test;
    if another MS-16J5 SKU uses the same IDs and routes HDMI through the
    dGPU, a DMI-based entry (like the Ideapad Z570 one) would be needed
    instead.
    
    Testing: Built and boot-tested on MSI GE62 6QD (sound/for-next
    b68ca538670e, 7.4.0-rc3-test-denylist+). Confirmed snd_hda_intel logs
    "0000:01:00.1: Skipping the device on the denylist", leaves 01:00.1
    unbound, eliminates the 30-stream and hdaudioC1D0..C1D7 errors, and
    onboard Intel PCH audio (Realtek ALC898, card 0) plays stereo audio
    normally through headphones.

 sound/hda/controllers/intel.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/intel.c
index 1f754f04e..9fca221f2 100644
--- a/sound/hda/controllers/intel.c
+++ b/sound/hda/controllers/intel.c
@@ -2115,6 +2115,7 @@ static const struct pci_device_id driver_denylist[] = {
 	{ PCI_DEVICE_SUB(0x1022, 0x1487, 0x1043, 0x874f) }, /* ASUS ROG Zenith II / Strix */
 	{ PCI_DEVICE_SUB(0x1022, 0x1487, 0x1462, 0xcb59) }, /* MSI TRX40 Creator */
 	{ PCI_DEVICE_SUB(0x1022, 0x1487, 0x1462, 0xcb60) }, /* MSI TRX40 */
+	{ PCI_DEVICE_SUB(0x10de, 0x0fbc, 0x1462, 0x115a) }, /* MSI GE62 6QD */
 	{}
 };
 

base-commit: b68ca538670e6fc7c4cf0d58d20be98c7b449da2
-- 
2.53.0

