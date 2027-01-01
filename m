Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810866;
	b=uzGGAz26cr/nK1FBJTLCU/L2jZY2BRP6GVz5DA44/oHaw36BBoSsDFEfQiW98zJlbHzx
	 SxDGFcGcpOBkIy1doHL6SUapKM19HcB+IzUtLYBpLk4rzWV8FUOWW48HKwqdRN9h2ck3b
	 0pQ8j6bGCevaluYrKF3KdDwa2l7QgHQi9U1LImoVG1qEJMwNzZ6l+HofM+BqaCmvGVnTF
	 dasXtyQ3VcgmhWtOZa/Y7DyXGbh3C8zkgzE0Hwz2w2tbqcgatQM4jKg+K+iLqnJw396Vu
	 BJZZpQ5q/1WRNBZB+R+aXPV92UqTQV+HmjDPlE6q6nkz6IKdYCrr4/geqfnZkm7PQmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JLZKUzioy9bT11spCc+5NzpNt8bQzltNHrxgRw66Tbs=;
	b=1fdXRvg9X3GEZE5TNOybDlAKFsj8+/m0w0Ztl3lk9J2KDVBadFneI4JezIc/NTcpGUvU
	 v/kpPGJtPd1ikuHLtKegnHFTITv727Uu+JzT0XESHSgjnrZyC95YcuD2mOooRXffxLIzw
	 lTG6qA5DWZQ4nu3wMQ8RD2W/UMqDRHSKldLqHjFu/2qlHn5gIGRsJ7YCGl6tRIgqm03ec
	 mawKdnb15xr6nkXq8TmuuT3nLhqWg+hRZikEfmV65WWrCQr1zk1KtSwaQY2RE4r3c+N3d
	 3U/yxDQAxHRy70U32GhyKqUbAqNytQ6/EhZ2W7rWCuvUMt4IhXnA/oHD8xbzFSylKUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wECFAeS3;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986F0606A683
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 13:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 986F0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wECFAeS3
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ffcf1681so11691372c88.1
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 05:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810866; x=1799415666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JLZKUzioy9bT11spCc+5NzpNt8bQzltNHrxgRw66Tbs=;
        b=wECFAeS3AW8rboAc55+zC9bw80h0Tc3SrEeoz/rMRbfA4mlEtdilkdIVDgcz/IEKIW
         3fT0BLTvgeyZW/PLcCqBp405qfi7UX9QJozCE31goWcz/rP4efCn9IG5WsGLWPyXjU+T
         fgWRl6ltnTkN4Ns4QPIrLtOzka8jgMnvQeaXhpFbK6w3eOqoRxCkLMFpVo8YpJ+4Moug
         zl4eCZrabCZWJ22j7sLEdxLyQfVeTYmHNaYDyChKMnrVL/WTIy9v1RJaD/HQqiC7hWIf
         1yahfCh3Nm0OAXfsMYIsY6SgLLj+Oz/4m1LNWLB9UkqD0Rqymo/RO1jWn//dbwEfhnCI
         0dAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810866; x=1799415666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JLZKUzioy9bT11spCc+5NzpNt8bQzltNHrxgRw66Tbs=;
        b=ymn0lcH3+/+QK9TUIIXo97BCAgasOvo+UUI37T7PC9Si1FmDRNgjnU1Lbk9sfrt9Sx
         OJf4bgn/60NFoS6a/YK+9U4kZHtaG+03+WN8nb+IB2WDE4uSExSULUrJecYxX72B0/9J
         IBtCmOFTx4bDxp5Z3ucKnsf4uB78K+aGjzauN03JaqUMM1HxMhvnpWF0nL/m/iPv8fnP
         Ic3uywkUXooBSe9Q4OUXJPr7oB8SA93H88j+dLfl0GywO0sH3hCtOmNHcrAQ8q4uckdF
         QhMCWr/zURCTwwvISP07U/Q7IWSW4Ev7z9H3JRPJjGQAQ2JGMvnqwAhSLWkgnzpHHFnl
         6wlQ==
X-Forwarded-Encrypted: i=1; AL+hErHF/URLo92sTQkpE3hzjGktLN31djUdoMWyN7x+wY/9u6Xh9PKtGAcPVUvUAwk7hpLh99l0bzgmW6tLgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUlriNDcdMIHIOVGxKMNYJYuhY8zFsU+2IqLx6bBfO3up7jVe/
	IU65mN6TN6roTc8GXVbEff8Q68q3PGzkexNtnh9H0H2feWRMp/AqTqv4
X-Gm-Gg: AZFdTZcuaELdLcohqCFymkKvw39H5ZLrY+HZ5Aqots0bY381fXX0CM7tlsDtzWolh2Z
	dHjqqBQLKD56GNtXlrfVAt5YtBhyfCxpwaJSAJr4MUiYaiXqGCRxH4EvA+asO4ywgN5lD4nNnlN
	cjUIH7a1zc9Q4+SfTaRBqcLYM9jhYichPfn5TIXXlcuuTYBfi7Z9tTMx+5EfXOa66eYto7lWOue
	PT9wrokdnKfUH67Qx3Q7DPVUoxv8zpq3ekBB/5Is3aXrnTSUr+Am3mu5qnjY6BHjCdPhqwggG83
	1UMFLul3QyJUdra0InV5hvpeWUm4LNxBgyJTHX6OlObPxYh5Z6x+trGWMUZ2usPbhRwy65tPWfm
	3dmawlrETBswYRAo5sxOLlNneJSPrMIdfBNowHkfCDbBpzCO2b+i+qPsKXp3obdN/8Mh7lnYNU5
	AgUyHQbYnzzt40LZ1QD2SPL+90Hh483X0CuT7N5QeUU90Py7KW4nSpPeSLXCV4Xrarc4KO2NOS5
	BYhQ9osE+RHsqFLdYubeuvdE2tRajA5pq8Ul8Ich2NXVmDs2x0yy8aujpVuB57lgvOHEYXsxA0E
	dqVvQUlgV9bR6sdCZm50hqPPUQ4bk+rGpYmF+IvwLrBgOBfdnzPW3o0p//19YlXMaSVc7kE+Y1Q
	iiNQBed7Y7N0qyJadlVHZKLog4pBawIG1+dyT4qVjEj1XqC6gC3NGW+GY2Fl5VA0=
X-Received: by 2002:a05:701a:815f:20b0:147:a685:9125 with SMTP id a92af1059eb24-1c9b40ebf38mr27840822c88.2.1798810865521;
        Fri, 01 Jan 2027 05:41:05 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm121986684c88.0.2027.01.01.05.41.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 05:41:05 -0800 (PST)
From: Miguel Sobral Teixeira <mest2011mest@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
	Franco Ortiz <franqitto@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH 0/5] ASoC: max98927: add MAX98937 support
Date: Fri,  1 Jan 2027 10:40:43 -0300
Message-ID: <20270101134048.59477-1-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The MAX98937 is the speaker amplifier of the Xiaomi Redmi Note 7. It has
the register contents of the MAX98927, but many of them are at different
addresses. This series adds it to the max98927 driver through a
translated regmap, so it doesn't need a separate driver.

Patch 1 adds the compatible to the binding.
Patch 2 adds a chip type to the match tables, with no functional change.
Patch 3 adds the MAX98937 register layout.
Patch 4 keeps the "DRE Switch" control off the MAX98937, which has no
DRE control register.
Patch 5 holds the reset line for 1 ms, as Xiaomi's driver does.

The series was first reviewed for the sdm660-mainline tree:
https://github.com/sdm660-mainline/linux/pull/262

The device tree change for the phone is only in that tree for now. The
mainline device tree of the Redmi Note 7 has no sound card yet.

Testing:

- On a Redmi Note 7 with the sdm660-mainline 7.2.3 kernel, I loaded the
  max98927 module built from this series before the rebase. The driver
  binds and reads revision 0x43, the speaker plays, the volume controls
  work, and "DRE Switch" is not listed.
- Alexey Minnekhanov tested the same patches on an sdm660-mainline
  branch based on 7.4.
- On this base I only built it: max98927.o has no warnings with LLVM=1
  W=1 after each of patches 2 to 5, and dt_binding_check passes.
- I don't have a MAX98927, so that chip is untested. It should only see
  the longer reset pulse and "DRE Switch" listed after the other
  controls.

Current and voltage feedback for speaker protection is not wired up on
the phone.

Tool use: this series was written with the help of AI assistants.

- Patches 1 and 3: Franco's original commits declared Claude Fable 5.2
  in an Assisted-by tag.
- Patches 2, 4 and 5, my changes to patches 1 and 3, the changelogs and
  this cover letter: Claude Opus 5.5 and 5.6, through Claude Code. I
  asked it to port the patches to this driver, address the review
  comments in the pull request above, build and run the tests on my
  phone, and rebase the series.

I reviewed the patches and take responsibility for the series.

Franco Ortiz (2):
  ASoC: dt-bindings: maxim,max98925: add MAX98937
  ASoC: max98927: add the MAX98937 register layout

Miguel Sobral Teixeira (3):
  ASoC: max98927: add the chip type to the match data
  ASoC: max98927: add the DRE switch on the MAX98927 only
  ASoC: max98927: hold the reset line for 1 ms

 .../bindings/sound/maxim,max98925.yaml        |   4 +-
 sound/soc/codecs/max98927.c                   | 136 ++++++++++++++++--
 sound/soc/codecs/max98927.h                   |   7 +
 3 files changed, 138 insertions(+), 9 deletions(-)


base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
-- 
2.43.0

