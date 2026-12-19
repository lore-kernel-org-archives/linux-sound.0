Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708999;
	b=BkgUB5bLAwGd3lr6BZK0g2paX50UVoS535wsw5K33c4OWgD7CBLkCycy5nGf/f3cihui
	 WzEjebe2fHPv5mAIMchExclbAP+r7H8V/9qVvS8R+JC89wYl7u5krE+g9vsqRENqu3lo3
	 QQxUm9508S8keNd9kKzowz/JT9JttkwpeYQd/eKNsrPUPcx1qSEBU0XsktkUOPi6qcslV
	 mYBiE6hP2fnZia5TIqiGyag4RdTauPfY9UhIF95mtFSuM+P6XiXFllRGN4O7BAWevUVTa
	 WVASAx219jK07ws0sowwRwW67bDzvWS1sSQaf3IOkebkikVdgzoveV5YO46Lw9oeV7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7W903lw/ejxlpmn8YY9n9QDdoKCDIcPgrL/Qd8Ehhes=;
	b=nZ2fopX3clGRG9lx+ZnY4p8JIlvwG1DDK9Bx+T/28UlF1mZBqhzh4lbnz2+K0VOsfIQj
	 1jb5ZnTT/HzWIm7LDR8ohRhwMB0sSYQkMkgDFz18Lvfri6glhD+PnZS1/vLCaTIJ+qeIX
	 TR0hjIr75ky5pOAqmK7pGjGXUoW0qMlPUuOSly722Vu1mN2Xd86y0EO0lWEIv8g/bVO2Z
	 gNe+F1N9dXthIpSTfUGeq05eCv0c+Z9RwYjesdp9WXgJE4iiioZIAZ70Xp938TIECa/7C
	 H8oZBrUPwucghFXlU+MgQYQ78EKc3aexS0ldkc32yQoEoqea7hMqPKI+BEdiae/Vryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uh4LeQiR;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E00606A32F
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 19:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E00606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uh4LeQiR
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f09190e85fso2296605ad.3
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 11:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797708998; x=1798313798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7W903lw/ejxlpmn8YY9n9QDdoKCDIcPgrL/Qd8Ehhes=;
        b=uh4LeQiRCyudV/1EZ+tKol3o0m+7UE2AREpkrybdGgWaa02kOXlCjvDe86ZIhU6U5f
         vYR6fCgNtix5e3alyVP6b/WNszfzvhcDEr+Hkpb4l33UjZuyEyhg4gZ+Pm4NRIfrFhN6
         tY+prOppFSG3FncLhLv785s3kI3cdmOoAsSUP7EZrePtgSMLvAAy3rnmtxPt7s8y8QkA
         Qu88tVagxUXbzTK1Dlc40qLTobooSCaYEBl6XrJnJBc2kQz5ezzQw29lSLpJQ/7yeRO8
         6Km+B2vziP6kZ7iBFiuAD7gzq7wOX1TRdNl2ncozJpmA2AmmnOoXkhTCKvu0kkNKX0rB
         oZcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708998; x=1798313798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7W903lw/ejxlpmn8YY9n9QDdoKCDIcPgrL/Qd8Ehhes=;
        b=neN6lGKsbSsn8JNUUIbQvMwz51L5dCdz2hVdQdFOp7xQ5oP9iAUMf6vxxJchJ+bE9m
         +PoRnHytsvFyYQ4wnzBtEtsJf34oReFkc9BQpxE1RcDY0vcjZE+eI9CTtbytV0fk8gHl
         R70rVtZL5p8G9vS5r7IN69t9qWRq58aXMhPXQ/EHmrHKm6SrR4vJLlw//TrXLQAkWAU8
         VQnbpZhVdN5nxfBOR5EI7h14JgVwA093powNbi5AlpoAmLQ5xTqj/cFBCd9b/ZjDzhxE
         8DsQBfbDyuDBVasQPnGeoIi1WR3ASvMS9+i2qOYTRUUd3rNMfe3BdCcG923RaKJlP6Vv
         OD1A==
X-Forwarded-Encrypted: i=1; AL+hErHGvkGcVEULUEjTjSM/c8EMfQAafccoMiuIHJvfwBVUoDtIXDabAQEFelIQj8ADLXnEo+NLbUHtZ7RTmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFICO7blEIKUE9ETp5XObj4j/INKxwkiMfw+sbMwgmehQkxCvIj
	AH1bLQIqgnD1plHhUh3V0ufRG6OwmTsMlCVWrDMTF4jU/LYbDdSvDSAWNa/My2PHJ2cJRA==
X-Gm-Gg: AZFdTZcn37ev8VyuKRqxWgpcJRE3gw3KZn0KjxRgrudVL9VZH6HBO4R8kL4+3An59bM
	vJanukCoTnWQTrUIZhuf87hVEvdt02wK21vegyn8W3GyVSNSkPEx9os6uK4vRoOa34ni9o5/XbC
	995VXWLUO1fmqRlLao0PqQDAXzcN12rwNIvrZwSMyRyw2hewBG4iwJWxcIuX+4ukJ4s6VMcPSUt
	FsD2UHS+W29bsQbiU7FHP7jrcLjSK5p9rT4DS6M8bZl1se93OgYnRchJo0zdllZKAGJGR3lyu2d
	OX07PGybs/DHEeb+uSVLkg5yVLyzcM2CkwX1Z5lH6JWRnyTOu7s2R2ev6VjEI9D5hkyEtfkF43W
	45snjA9bEG6VIA0sGFwsHiRNHTPAPLdciLn93y4Krd8XhyzKmIED87NyQ0lyArFPX+2ZWKhYBc6
	FVGjnnBlczkOJaVFVEiaYx4nBHDzidrPjEPFIqsBihEsLhpNUK8YmnF9OY2h5pVMCsXd0kbeYzG
	jVtI4sFPHHCrByL3fudUyEYrRaPhD+D/rjh9N4KHi9jIEkijmr0qrNeaeLmj5vmBtP2/0i86BBR
	OBoiKjzPnt8gyf3VAAF2jY1HqCxhuxLE+GHIXSTx6iSRuGH78w==
X-Received: by 2002:a05:6a21:8121:b0:42d:a9c5:662b with SMTP id adf61e73a8af0-42da9c56789mr565804637.2.1797708997978;
        Sat, 19 Dec 2026 11:36:37 -0800 (PST)
Received: from pohao-GE62-6QD ([211.76.56.141])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143aa9sm1964274a12.13.2026.12.19.11.36.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:36:37 -0800 (PST)
From: Phineas Su <pohaotw@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Phineas Su <pohaotw@gmail.com>
Subject: [PATCH 0/2] ALSA: hda: Don't misprobe an inaccessible controller
Date: Sun, 20 Dec 2026 03:36:29 +0800
Message-ID: <20261219193631.15948-1-pohaotw@gmail.com>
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

When an HD-audio controller cannot be powered up from D3cold,
pci_enable_device() still succeeds and every MMIO read returns all ones.
snd_hda_intel then sets up 30 bogus streams and reports a codec in every
slot before the probe finally fails.

Patch 1 makes azx_first_init() bail out on GCAP == 0xffff, which stops
the misprobe at the source. Patch 2 fixes probe_codec() so that a failed
command is not mistaken for a codec response.

This was found on an MSI GE62 6QD, whose dGPU HDA function is re-enabled
by quirk_nvidia_hda() but stays in D3cold. That specific machine is
handled separately by a driver_denylist patch [1]; this series makes the
generic probe path robust for other machines in the same state.

[1] https://lore.kernel.org/linux-sound/20261219193200.15773-1-pohaotw@gmail.com/

The analysis and the patches were drafted with the help of an AI coding
assistant (Google Antigravity); I have reviewed them and tested them as
described below.

Tested on MSI GE62 6QD on sound/for-next (b68ca538670e,
7.4.0-rc3-test-d3cold+) without the driver_denylist patch applied:
probing 0000:01:00.1 now stops immediately at azx_first_init() with
"controller inaccessible (GCAP = 0xffff)", eliminating the bogus
30-stream allocation and all 8 hdaudioC1D0..C1D7 errors, while onboard
Intel PCH audio (0000:00:1f.3, Realtek ALC898 + Intel Skylake HDMI)
probes via probe_codec() and plays stereo audio normally.


Phineas Su (2):
  ALSA: hda: intel: Bail out if the controller is inaccessible at probe
  ALSA: hda: Check azx_send_cmd() result when probing codecs

 sound/hda/common/controller.c | 5 +++--
 sound/hda/controllers/intel.c | 4 ++++
 2 files changed, 7 insertions(+), 2 deletions(-)


base-commit: b68ca538670e6fc7c4cf0d58d20be98c7b449da2
-- 
2.53.0

