Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302058;
	b=MN8LdtpGqDA8HtLRDrWQF+AjmOJukIqkwW9p5EaLPHjIZWlbvHQTpk1ffDLD9wqkDhsY
	 w2QvnwBwSq+BDWDcl+8sY/8VfXXEoepSed0vnxwCU2dnGT/1DkWHCpUau1YYCW9IId4Hq
	 I6oXHJeZyEoMQ2LqfjuTVWTxvZxoCzMlJNN7F0JTLJSU6bK/aduqygrM0YS41xn60v6uW
	 FDkB5VBGUaQyOssV3nQOpaT/01l9FCXLURv4GQjbbc1Im+OajPMcQdpc+TLQWpwyF0NQT
	 cOy06XO5ElTEPgY4vL4W1nBreN/PYociyppZPoLrrkEVHi6OFMRzOA/t43Cf06XFesQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
	b=gwFMcDZnELsnzoePSUZiYS9HGwQ9StSvdQHbqt98bfOoAwvQeaQuR4Tp3N2Olh78cc/o
	 Srnd8OpkgWPUDPyoU0elhKolCAgc16wntoe1sgDKkSrLbTPiZKEjeSjmyW6JeQNBdD5wF
	 faPn3MWo5CtuYoZNfreiYY3P8iKlucnoOSRw0iBMyxulS+QF33Uj4vSKFwi2EHDUayk3B
	 xE/j5/L+Wet7KBVvCFjXc7N4MWPcHZrR6HpSmjkvkOzb7FZVQZnbjzutUCdOmWo2oYkmJ
	 Qd3LHV8Y9qm9XuZNbCKzgBne7TfRwIM7kHmJUDEbi3aNj+9/sA3KFVeGD5+XJHd+jtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylG8DQKH;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531FB606A32D
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 531FB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylG8DQKH
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so114004795e9.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302056; x=1796906856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
        b=ylG8DQKHX+NLHy/SjyAZ8/ROREcI5gJfFC9/0du94ieb4LUAfQKqTROFoF59Lr/HxE
         wc9E5wsB94kbMuUSNtU+UoEa2NfgQvx2qdmo8og3VNRVmNRewm8XAJI9M6np/bXSeY89
         ENwbfJA+Pv6z20fE0iLqAJjvzbti2uEUxXwylepR7wP7Vfmi3TgbNWmLabw5WHa8/wLI
         EumT8DUGv+kgyKNr3odruYrazjeydSYp4rPuwohKHuPVX1gcyPykF8A1I3/JcW9opNSF
         aHPEc5LkE0+j4TbaARaL7OPTM9OeTdIwwZXNelFOReMYSm4boaKZubNMLntSIWdj4Hr3
         PujA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302056; x=1796906856;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
        b=vbPG8K819ScL+SUZkyMHXFq3/n93Ggnm1DhsHZPAAIn25OXpFG6wA/gpYVAyfAwTJh
         e6DJCzqBN9HSapmwU1HWySfXa3L4lz/UclcFeSEMVNw6yW3k+lJORbKUCimiLQt08B1F
         lfgZ1CX/ubJaQai8FwRZ80Y26ZntOU2SjTpbBWLMZMc/wgMbxD33kHnxzZXmb9+csyvz
         ADsI26dZxF/Y7kjTrjtvL1yV1SXbcPqEwo/BVu2di7s1XeOKreo+zaVoCzkt8uNoyrlK
         kBQF/r79nQYasivPFQ1IIZyfwf+RWiF2GUzgHDe2FcVHcbM7VfoHtee2rFTDErA9ttJw
         XLtQ==
X-Forwarded-Encrypted: i=1; AL+hErHYPvxOJdVcwFYAWqqmUbMxQFjGf8SCtCflyqU4HgAXCHjNCTV6li7Sa3FOpGzK5t3vEDyztIein9UW8w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8wdq3dPku/ZWRgrbRzt1vb/3O8ToduPWeEXwqDEuXLe0L5UUUq
	ZHEE5rkOQKbNYc19zWghIudvIeVhhWjsJb98vBuY/Gnad7vFXr7T1fr/
X-Gm-Gg: AZFdTZe98Mr8uQKFkk4xFIUDaM68vGXxXH3jPA8C+BxjCC3DJx/e10lmh1W7+Ku5YDx
	Ph+G+VRACMh6XEgNW7jxAlCB8A9obsklwHyilIZXCKBeLjW2VnloWTE+QITzzEwybmRvKQ6DTHN
	pSWWe3CFOYXpOEO7kZW019HgQhw+xchNfs6PZvY5ICDl6vmSYQRuZp0L605BnseQW3gvLCgPK1S
	RuiLiB7L1l9MUKs0hExAI8Yp22EaNQJKAOJEBxtq5OMmagwzl5gHyN46UTUozncZZEL4qO0c4ne
	NITItJzLBe0WxmE37uUf76A1GAnyHouKtucbdCGCdZQLDPhmDfFF6iSNP0JnCWVGnyzKFKMFlGv
	yA3hLevTSwb9fztjcVm4qWCQZKCx+lzg1WfJeYCLjzrUlM6IfK0lFsFxrcNWZ1occCtAj7EwHCs
	mDHGUnumlczVQ4fKbG5KwsoRTkVzFt7C2+Kirvv15Ljg8T9Yy71Q9VKnmQgqsHmcLuU8OXwDWLi
	n7CbVvkn4Q3XqFBmFGKcLe96JsnT/+Kcr7O9k4c6IqbSg9vhglaG2S8eW/s1ZC2y5ES/uGZaA41
	BoeqnarGUZFi2BI4L1wRRxzPIS2pq3Dkynk=
X-Received: by 2002:a05:600c:a08b:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bb88922ca4mr798907885e9.14.1796302055607;
        Thu, 03 Dec 2026 04:47:35 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:34 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 0/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 13:47:26 +0100
Message-ID: <20261203124733.2101884-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The NAU8810 needs an internal master clock of 256 * fs, which the driver
can only divide from MCLK. With 25 MHz from the AM62 AUDIO_EXT_REFCLK1,
48 kHz and 44.1 kHz both play at 48.8 kHz.

This series lets the driver take MCLK and make the system clock with
its PLL, along the lines of the nau8822 changes, with two differences.
PLL_EN stays with the PLL supply widget, so the problem fixed for
nau8822 by commit 390cdd61a947 ("ASoC: nau8822: reprogram PLL after it
has been disabled") cannot occur. And the PLL is not switched off while
it is programmed, as in commit aeca8a329502 ("ASoC: nau8822: Add
operation for internal PLL off and on"): the NAU8810 datasheet does not
ask for it.

Tested on a Verdin AM62 with simple-audio-card and mclk-fs = <256>, on
6.12.120 with the series backported, also with lockdep: playback from
8 to 48 kHz and capture at 8, 44.1 and 48 kHz run within 0.2 % of the
rate, and a board without mclk-fs keeps the old behaviour.

Mehmet Fide (7):
  ASoC: dt-bindings: nau8810: Add MCLK clock
  ASoC: nau8810: move nau8810_set_sysclk()
  ASoC: nau8810: set NAU8810_REFIMP_80K only once
  ASoC: nau8810: Lower debug print priority
  ASoC: nau8810: Do not configure the PLL if freq_out is zero
  ASoC: nau8810: Don't reconfigure PLL to the same values
  ASoC: nau8810: add MCLK support

 .../bindings/sound/nuvoton,nau8810.yaml       | 51 +++++++++++
 .../bindings/sound/trivial-codec.yaml         |  3 -
 sound/soc/codecs/nau8810.c                    | 87 +++++++++++++++----
 sound/soc/codecs/nau8810.h                    |  3 +
 4 files changed, 126 insertions(+), 18 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml


base-commit: b5b604242c1cc418d202d29d73fe8ec2db833a03
-- 
2.56.0

