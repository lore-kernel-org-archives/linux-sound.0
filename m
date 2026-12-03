Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322432;
	b=fHh50Lx53RtWOiquiF4DsUVz536cQVuCzS4Y76p6w/J6KGlUBQzF6AkYSrUB17/WRzf2
	 6hRTGJSwZD1Y9ij/777baZVTly//QK7eY6zViwBREI8fc78MbvXhJODVMKNhlAu1vScZU
	 4W5WZP8q13OKVQwInmjk36yJzJojd12M4rY5s2LwOdZj7d6KTpmAXJsE0gc1a4S1FbuRy
	 SIncW3Yn3GiaXEr3v4n1fS1Elr5krjGoUb9/CcWfvSTCGUstWwE9WktElT3qxj+iezTGa
	 z0qmJIpx899cjDIw5fjCAAap5BZGRF53hCIncqg0BnZoCV4RXwllfoTm1cAlsbSRguQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322432;
	h=Received:DKIM-Signature:Message-ID:From:To:Cc:Subject:Date;
	bh=mKn+qXOsGj0beWcbvIBAJC4DclBeVnARgjIzljlZH/g=;
	b=DeicWKrGF6XmQnt9q3b1PU5cqORbOUberwXKsYT7Vi/YAwHb6yer+mdafgY1Gj93V6Gh
	 nhj6Dic9IlmT9fidFSd0WBBo0B54yl3itlaG13hAspgqS8WDlSjSZMFgnuF6xKGcvHaXG
	 id9chpDvhp2K1isS0dheUrf6UG+Tna6VpRpbavj38AzB829tZSOqCAqSM0c7YSxhWgUQe
	 t0odTVrRGosgH2gOyKtjfZVGa5mgMsCvMbMKlOSZFaXYR18QmAO8XzWbvW6+TmXXmqVyt
	 i7Zg2wPHr9D3tW8F8UiXFddDdye7t5qt/YNhyLt6x2wn8/kcjFPMD3F+T8rqTgTT18Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRKFBKZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4E988606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRKFBKZR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 613E51F000C1;
	Thu,  3 Dec 2026 18:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322431;
	bh=mKn+qXOsGj0beWcbvIBAJC4DclBeVnARgjIzljlZH/g=;
	h=From:To:Cc:Subject:Date;
	b=CRKFBKZRjWVmLB+y/P6/Ng/UQQHHe/ZF9nbPeYPnaupY5ReaFSc+nVqiOvk/rdOUe
	 oSYXvcixMuMLnmGQ6ZpfXDVLB8xBm9/UsPrHNt6piUJzSZmGFCDLWRpWdlFIulx5P2
	 Wbp5SrQh+t13hvYmQ6RfPxxXPI3gujPdfwBhPO5EY9yji1Gg8p56r1wQykwlMicyWN
	 Ac+UhVftbDRFC91HSTbQz4dhXRk4lnn4GUH58O4TyX8jWe1DHP7iRbluw8UU7ZPr8u
	 VC29R6yILPNQZRtDQrtSBkSw7yyg4U4YlS4u31Tnq+1qtXvN5a/0B3arilCFgQsblR
	 RBBWMK+wtYtoA==
Message-ID: <4ff48ef22592a3820b724886ede3f438@kernel.org>
From: Mark Brown <broonie@kernel.org>
To: Takashi Iwai <tiwai@suse.de>
Cc: Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, alsa-devel@alsa-project.org, Mark Brown <broonie@kernel.org>
Subject: [GIT PULL] ASoC fixes for v7.4-rc5
Date: Thu, 03 Dec 2026 18:26:11 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git tags/asoc-fix-v7.4-rc5

for you to fetch changes up to 390cdd61a94732e60f69b435306898baa17f156e:

  ASoC: nau8822: reprogram PLL after it has been disabled (2026-12-03 10:53:28 +0000)

----------------------------------------------------------------
ASoC: Fixes for v7.4

A few quirks here, including one that fixes regressions on the Arduino
Monza which finds it needs special casing with some recent changes in
the generic card, plus a fix for an issue with PLL reprogramming being
skipped on nau8822 which broke audio when streams were started and
stopped quickly.

----------------------------------------------------------------
Gianfranco Mariotti (2):
      ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
      ASoC: qcom: sc8280xp: move Arduino Monza config out of qcs8275_priv_data

Juan Raul Rodriguez Gil (1):
      ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG

Matheus Barbosa (1):
      ASoC: nau8822: reprogram PLL after it has been disabled

Zhang Heng (1):
      ASoC: amd: yc: Add DMI quirk for Acer Nitro AN515-46

 .../devicetree/bindings/sound/qcom,sm8250.yaml     |  3 ++
 sound/soc/amd/yc/acp6x-mach.c                      | 14 +++++++++
 sound/soc/codecs/nau8822.c                         |  2 ++
 sound/soc/qcom/sc8280xp.c                          | 34 ++++++++++++++++++----
 4 files changed, 47 insertions(+), 6 deletions(-)
