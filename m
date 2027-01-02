Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889702;
	b=L7zGVxRNwBASuz4NtniNbzyeC62HC75k/RyJojQBpoFxnOdzyFCkGrrbfXbQRkQ4CXe6
	 g2aYflOJRYD98bDJmPt5iiCsyqBh/S61dDID8t5YhnU9LIkXW2Q+92mpjFb5t/iuUIGoY
	 pvQlls68BFHUQTDyPZF4z9wh7+NuBR2jnx0IvWs/2emi4a7ftSO7ujHnkRQHEDbA+ij8B
	 Do9dcT9ZP45lgRW7abVgi4Ez8Riy3wJ7K4UJNUL0EjrRhch1bfBNlRzJptlAmniGYsy+x
	 2PE5leMZqfvOm43Z1EgDEm5c/yoca34sWoM15HyxoMvtpy1KJM7mFggUmC+J+mLeVSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vaeyadgUQG5X3AHeNsAVTOidL0xhOgBnnugNDQGyGXI=;
	b=zgwFyzoNFHwldhhygFGMcZQ7U5jCtFp2JLc+h3PEgs4sKQHCRsV+Z+fvayUiSroJRT2i
	 kcuRlEpIPJD6xjfI0CHB4RY4tn1STTCKtffFNRNhhkhuij5NoBzkUYyOdhTPZIho356C/
	 jA110emtpa7yW4G8CcXtBzw4KIAFhA9KCBIRNvKLTR1BgBFJEfEncOtBC7ep0arvCIUfE
	 8XXmJ4wV9i4aQWQbatYuDhKL2AVcsmRn6/6ewDrcyINbuMiY5lxn1EReK1EP9yuIRcryf
	 x85Gvadz5khVRx44kBIhCPZfCCnFrmLeUrPSyKgWlQwyQRNJtEI0VMHj8cwvBxJhglw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSN0AAe9;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD5E606A684
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 11:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD5E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSN0AAe9
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38adbe81e8dso10964073eec.1
        for <linux-sound@vger.kernel.org>; Sat, 02 Jan 2027 03:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798889701; x=1799494501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vaeyadgUQG5X3AHeNsAVTOidL0xhOgBnnugNDQGyGXI=;
        b=KSN0AAe9g9zHZ2P73xJhDTffPMe/t6QBonmjud6uSJFeKvYKVAg9ddqtyKZMf47yRD
         yxjSxkCTi+bj+84Vt5cEIIZ3Nw++oRG1uMQC/RePdZlvYhvNcA26l9IlLBVAqTUo5Wc1
         ilhwzuM3zhA1LXHxpZIIG57n6wFNERMzpM/6P+hCAEt34MJGMKpdRF3ERsPDH6xLgjvD
         SNmQFOmVzYQeFNcWt7cwVM08pl3tJNs3PVzBCi5dX3wDhgX1E73mzNNwj15j4eRYFXwE
         K/82eHJl59iJG8bbTkyxHMtrTZSagOFHNMWt4pPwvgkjHXw5ajcHdmVA7EfTOPt9az71
         Ialg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889701; x=1799494501;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vaeyadgUQG5X3AHeNsAVTOidL0xhOgBnnugNDQGyGXI=;
        b=aVaeQ0jd7h+h+fHLvHL9it5l7zhczVfuK+PVvrpjHDkE6g5CpYXrDRFZSa8WU/DToN
         Oy45JaB/9EO6zztXO7GLmS816FuzX9G2suKpNrp/h/KjcnZFr7Bur2Q2SQ2xYfp+wrfP
         CgsDmf+yabVoctRBeIocKS8skjtbTiTyeh+smiikBilCRIFoqgtj90X/Cn4AW9uXV2xL
         p/gHMFgKvoS6sDgxWKaxJBzFpuyNO3I/wvNCURYZQzdU2w40jdxoujqs3AhnlvIXFQJD
         MmkF8cHpAU5+HzikFHA9Pw0L0vXJFALjgXP0WGVn9p61yjTwfZxgQ1Y7YLqq/ZuQurJn
         YfgQ==
X-Forwarded-Encrypted: i=1; AL+hErGlHLjG18Bz6j2nT3ohFmkk9QeLJZbbhCrNv1aZX8DATZJQ1DOk9qJvbJLkr/1bLavR01IKGbvFDxwpYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3kyIP6lf/fWx7hAq0+jtLjCu3HiJ2lqOrVlI2QkfdN1vj++EA
	+KDijr1MVuKk8nDxexdLrWpLbcvh0fvbd8wvIU86QzXkW0Os34yc8gr4
X-Gm-Gg: AZFdTZeICYXkY/rBhccOvthqVdOi0B6WBkTAslJGHax/pjW3WSIvJyMQbvVfUOwy2QH
	eG2z9+VRxUWHogUjnW0WMURPRHpI1dZVrkISieAAetwjNKsCTmWJMbnomsz2FKrw7pizM7zOs6M
	xxuXPWVp9eJwKQiIDTHasU0FhbqY/DnBhL2Ph1IUhFpPlVh8cuc30PrI7D0dv4inraPfgizzkcJ
	PXI2vjHxafCud+fiHoD8L3NGGV51LdTnUhg7B5qUSTMe2ZqgeqqgxSKVhVbm3UfP3ApB95Zr4xZ
	EERGUUQ2vqxMoyAKl3k1o1uBY8KSp1jUkgijsk7YEEtzbdTPOOjPHqSK1lrvF9TGPt5QJ1hfvp+
	MIB6YryHPDZ/SIN1JbkXZe8CvuHC721gxNXk7aYLI7Q+gfkUyr3NLCAufsnLQsil3l19uh25KSc
	4YCjKjOCAJy34gw8KClAeMTCsMwB3aAH+ojWOMJfc/cZ9IbMChhPm/5rW5kos3DUMsAAwgDg2lH
	pXqa+CjdCRBXi2Yus2LSCkKfZVLFURHF5Nz3KE7JliFm5FwQLXF7bSW+NLEcyazWCh3Kf+BWTcs
	SkgE9hQHjBx9/lao7OLul84VJmZuw776gCDGZLPhZmDCdrFIzjxQMOYjZio1RQuVVO4M02nj1mU
	x5S4vd5z81Kz0CEo985VmFHvmywtfH4SAqWkE6eSAFet1L8mw1GLi2hR45gAUG3IG7f0SOm4vrJ
	23T3qhE4el
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr55888169eec.14.1798889700817;
        Sat, 02 Jan 2027 03:35:00 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm87926368eec.20.2027.01.02.03.34.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 03:35:00 -0800 (PST)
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
Subject: [PATCH v2 0/5] ASoC: max98927: add MAX98937 support
Date: Sat,  2 Jan 2027 08:34:49 -0300
Message-ID: <20270102113454.56170-1-mest2011mest@gmail.com>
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

Changes in v2:

- Patch 3: give the raw regmap a name, so that the two regmaps no longer
  use the same debugfs directory (sashiko-bot, Alexey).
- Patch 3: add a readable_reg callback to the raw regmap, so that debugfs
  only reads the registers the driver uses (sashiko-bot).
- Patch 4: fix the commit message. The switch is added before the other
  controls, not after them (sashiko-bot, Alexey).
- Add Krzysztof's Acked-by and Alexey's Tested-by tags. Alexey tested
  patch 3 as it was in v1. The change since then should only affect
  debugfs.

v1: https://lore.kernel.org/linux-sound/20270101134048.59477-1-mest2011mest@gmail.com/

The series was first reviewed for the sdm660-mainline tree:
https://github.com/sdm660-mainline/linux/pull/262

The device tree change for the phone is only in that tree for now. The
mainline device tree of the Redmi Note 7 has no sound card yet.

Testing:

- On a Redmi Note 7 with the sdm660-mainline 7.2.3 kernel, I loaded the
  max98927 module with the same changes applied to that kernel's driver.
  With v2, it binds and reads revision 0x43, the debugfs error is gone,
  and each regmap has its own debugfs directory with readable registers.
  The amplifier powers up, playback runs, and "DRE Switch" is not listed.
  With v1, I also checked the speaker output with a microphone, and the
  volume controls.
- Alexey Minnekhanov tested v1 on an sdm660-mainline branch based on 7.4.
- On this base I only built it: max98927.o has no warnings with LLVM=1
  W=1 after each of patches 2 to 5, and dt_binding_check passes.
- I don't have a MAX98927, so that chip is untested. It should only see
  the longer reset pulse and "DRE Switch" listed before the other
  controls.

Current and voltage feedback for speaker protection is not wired up on
the phone.

Tool use: this series was written with the help of AI assistants.

- Patches 1 and 3: Franco's original commits declared Claude Fable 5.2
  in an Assisted-by tag.
- Patches 2, 4 and 5, my changes to patches 1 and 3, the changelogs and
  this cover letter: Claude Opus 5.5 and 5.6, through Claude Code. I
  asked it to port the patches to this driver, address the review
  comments from the pull request above and from the list, build and run
  the tests on my phone, and rebase the series.

I reviewed the patches and take responsibility for the series.

Franco Ortiz (2):
  ASoC: dt-bindings: maxim,max98925: add MAX98937
  ASoC: max98927: add the MAX98937 register layout

Miguel Sobral Teixeira (3):
  ASoC: max98927: add the chip type to the match data
  ASoC: max98927: add the DRE switch on the MAX98927 only
  ASoC: max98927: hold the reset line for 1 ms

 .../bindings/sound/maxim,max98925.yaml        |   4 +-
 sound/soc/codecs/max98927.c                   | 154 +++++++++++++++++-
 sound/soc/codecs/max98927.h                   |   7 +
 3 files changed, 156 insertions(+), 9 deletions(-)


base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
-- 
2.43.0

