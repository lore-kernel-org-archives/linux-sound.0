Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223857;
	b=RFT5C6Wf/G87YEW/dgVgtsF04lyOlclKat21easVin9L7xYZHG+4XJvAICpQoYePEHH1
	 hKrR/Y5Dh5P77Z33mvVOskxCgcz46xWw0i09lNMuTvySWZbiRQqUswuJKO7F+qN7+MtvF
	 wu4jKhVOjLMO5WjJuzDjUmgg/boY7CvIOSsxmNrYfCDqIPa2orsGEBPs4iJ5SJRMy2j59
	 FTBAFW4AQKCV5gIckMki5jdJ36bwufCXp/n5Uc1GT/MQ0muVUIGbP6q5cLbP/bIBQFwbw
	 MD0/5zQb7CEZLPU8laaFRdVdWSkOMfr0orS2oCWAd7LOyyycybns8lX2sFmqUVB3Ohg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RUhxVhigpHnnn/KzlZvouUMNfvLoClx8SiDM1zNVlzg=;
	b=tboNl2fmSkXvxgo3wXmwQ2xZv44FwqqwLoF4tqCSrBlm9K8eO2i8x6Ijh8+1dmPH1+Kl
	 YnobS2DHMGyq6wvyhN2KjpSwga15aFrOmLlVfW52iDf7gR6LceBtva6pekZzCgqpLQNHs
	 HxAjDzQ20nHFTqbY0BooR8uySSqfAHWRLGff1q2qam9A7UUdEb/5HTJwCl5haUmRsx9Y7
	 K9+Ffe5s4S9ok3FunegC9empocWcv0R0CoNWe4E+ehdMgu0aWihhUy8iTLi4nr8Bbpxwf
	 OB0vCDQBrynNAuZzIe7H6wz5/uwTCS/CyZHxETWZIQjPopzwE+ZVSbBKHF2KF27LkYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRatxlEV;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AF8606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 18:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31AF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRatxlEV
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so24754835e9.3
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 10:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223855; x=1798828655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RUhxVhigpHnnn/KzlZvouUMNfvLoClx8SiDM1zNVlzg=;
        b=CRatxlEVLlt5UbgSzmQuXMbzrGgyYalUXAmxqf2fdnMJR6IH2HzeFYBJL6eoyUTtqR
         /RkSXeFGROnPknoj423ByPkqLmn5H2ed9tDIP/tcl+Bg1Dux40bzML9eijco3qW9D145
         KxdhW6zu9B4C5Dlc3dIfw9LJJ8tH9eBSWvn/wy9rtEFz0Bc5A5QqG93bXGRaOdkhbT8M
         SV76CgN843OTsJ11HdcnbIDWoMWQ6rhbm79v3NbiZjGnev8SPCsQL+3T8Fm736lqp2h6
         IJ2Q+iMBjSVGoNybGMOdiIc/I9NqVmG5pGT+9OilbRmhl7AkKnq0dqf2Mmw1uGkEZ9NJ
         DlVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223855; x=1798828655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RUhxVhigpHnnn/KzlZvouUMNfvLoClx8SiDM1zNVlzg=;
        b=jXC65PrVLgaY74AfIniii9wBoFwbomBGYos/UeFuJZRCbulv6ON5bjBegPmWTuO7SS
         13UJdF+bc31aSKECikAMiI55dULZZYt6P1gHYyrFt8vcTpyzuB0rELXOjrb8bamvl2/I
         e4vo+I6h6nhoVciL4R/Cv5L7+/RaRqF0+d3sag2T4ugxEdGWgdbnXimpdUh9zSu6XVCj
         L35bR7CbjRXjdDSqwME7YQGT1QbDLAX493tQ5dXFkw77g9QffWzyal57R/R10+7ele3e
         P8uZTkaDFKLgdo6aXwfRB6L2Uu5akvWecwg0hWd7XfDo26u1txDOP7Vrxeb9IS1Q8rae
         tw+g==
X-Forwarded-Encrypted: i=1; AL+hErEbulMv7T82fMYYZMfFPkEgCD+pZgHuTPWinprtQXnwPH9EXGevnJ5WaC+la/CMlCNCOhM+8Sj1CH+4tQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/0tdYUWAD52hi3GZZgFEKsdbsA3zWK827Y6pzwZhTp9GHK1JT
	mSlzgUHlt7Kc92hCO60trkUZyavQk72ZRrJBeXbCTCHBfhlJ34Ow/MOr
X-Gm-Gg: AZFdTZeU/zcKRdL6U3dHfvhIemureo97wsAkL1TWc/1md42CxN5oz4688XX/D+hp7O7
	kx2RozfjB69s/Bxp/ZnSwJ0E7oD/A4bOE/swUsp4PZBNXYHSlJHGm7WL3IyOCBf6ca6+UvqTcm6
	I/eVlBQg/vjoM1XujiiqRCl0GzSVnj0BtjeNJ606SYAInOkGwhgNAT4T807E5nUkRkYR21LGVGo
	TdrJdTm1C7+cNGRlCmUfJykNvpoGrXSaOJHohNIuNFr29cgAOBKZsxjob/vRUzJFU3NFpruTU4v
	VLiUM2yjSjc3PFUceytGBg7urJygeSUO7tatORIxADKxFyEDsgY8bpFqmU2o7F7FqAwpR4bW2Ly
	yjWrRfhGaZeuHXr/0RtXrKT/hOPcoe/OhmVqBnUZSHrEtBkvgeBvPDarWi8tjt2KasqL3wlQ2RV
	+nNYJQfge++Tgfe6PJhnjOF2cDcJOGmBdZ2GaUcqxdeYn/Cr/SkJ97oKUhN3CwGGNxX6RWyeWVx
	4vs/PCDxGqdgBxUGMREyXfM7lTKZ3sxeftG6J/NZrZgMxkQkufNJEGABiSIGpnw1Ryw7VuK4bVU
	4Qp7wvxt4+ea4kDQ/76sIoD924Hml99opYgb8F+z54FbpxrhDhKfOONLdf8eob8O2c5fbuOh5GM
	NjqRoDRFGZa8DLng0j1IUhzPa24qNYouH2PQ=
X-Received: by 2002:a05:600c:6016:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bdcf8b9317mr148610475e9.28.1798223855343;
        Fri, 25 Dec 2026 10:37:35 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:34 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v10 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 19:37:18 +0100
Message-ID: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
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

The Lenovo Yoga Book YB1-X91F/L uses RT5677 microphone bias for
TS3A227E headset buttons. Restore button detection after a headset
swap during suspend and restore the amplifier outputs after codec
reset. The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v9.
https://lore.kernel.org/r/20261225140546.445667-1-mauriziocasciano7@gmail.com/

Changes since v9

- Publish card bind completion after the final DAPM sync as in v8.
  The instantiation flag is already visible during that sync.
  The worker no longer needs to try the card mutex.
- Start a fresh recovery window when the card returns to D0.
  Preserve the last accessory sample across key disable errors
  and allow a bounded resample after a failed interrupt read
  while arming keys.
- Reserve the headset ladder bias on cards without an SPI hotword
  path. Move DAPM sync out of the DSP worker. Fetch firmware
  outside the IRQ lock and share cleanup across shutdown retries.
- Quiesce the switch before legacy SST starts device preparation.
- Keep the Yoga Book GPIO provider powered across card rebind,
  retry pending cache recovery and require DMI for board matching.
  Restore the amplifier directions on subsequent DAPM events
  if the initial GPIO restore fails.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects on
ARM and arm64. QEMU tests with mock I/O covered jack registration,
power transitions, failed transfers and retries. Separate tests
with mocked transfers covered DSP cleanup and amplifier failures.

On a YB1-X91L running a Linux 7.4 integration with the companion
platform changes, the codec GPIO outputs retained their directions
and low levels after s2idle with the jack empty.
A JBL headset was detected with its microphone. Play/pause
produced one press and release before and after s2idle. Removal
cleared jack status and microphone bias. Playback stayed muted.

SPI hotword operation and legacy SST were not tested on hardware.

Sashiko reported issues in v9. OpenAI Codex assisted with analysis,
implementation, tests and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
