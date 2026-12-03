Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291173;
	b=D9ksm38j9u57ZsZx5c4XXZY8+svfjGjX99fn/Hkdjxft0ZJHUdxwPTh0dNAyoQnwbulr
	 Esr8KFvxfAmeUoFtqdno4mBHBEZr41FXJVWs3+dy+8zKu+4CyM4SPDuxVnWfQpR9+13TH
	 lu7vODht9SabjhtEkO9BrsbXzJQFfdDfPzXJmqfBbSSry4eP3J3/loKjU32XPK+79FeE3
	 6VtoJK6261KTJ/cSrqKEViJ7RdHfVJ6ZYdbjPkBj1rUxYi4zSuDb8fcqcFqy2nq2vKoqj
	 hFiU1TyPHQ49zTG/04IwCGWapvly0RgrU+cVdI7Gnm8hHDXjvn0b7jKIxLnHOpVHNBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F6AMuzbA9U+DFvpowY8CI4uh1ew18Z+9qYuXX0ycpZc=;
	b=h0GOPnKnZmb+YsI31EUmVKzZD+C1S2Fa3GHsX3ay/3wc5O4n38tNviOaVRAZXH6MJxC6
	 t4bp2GeJZZdYMXDVJsW3SKM8NKFjiAtdgSwdWWtKG5h13qwq5uqYtqWu5Cg6zBtHnHRV/
	 8/iAcBbQY5TOINm+Dpr3fHXwwDEetysjQCTGE/hjBoWlHqnnVAtG2G/bb/TSVPoTiHxc1
	 FwhaEzKyv28EXm/PSDIQIySRXlWrCgJtl+bCWyYtnBiUNFuEoH3294eZOg/sS/iEWLqXs
	 fO3v970u/jxnKjUBa/E+A8HOQmhmksQvmRlR/CgJm1inGprWsBD/LiCz+uS0Mk49gqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6u7Y3Hc;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D456606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 09:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D456606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6u7Y3Hc
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso6310143a91.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 01:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291172; x=1796895972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F6AMuzbA9U+DFvpowY8CI4uh1ew18Z+9qYuXX0ycpZc=;
        b=X6u7Y3HcBX4Rn6AdJeK2m6WkjK9U/Iush2xEFhMhriKBuQsI5Sx4I66SMgTmvokBCg
         ADvl2WxXQGBbdgG5gwOkYClLUxre8Ggf6QGPB7XvXGRcye9chjP5UHCgBHpRZ20cq36r
         WhjT5zakzQyNYXzKll92obB4xdykQsyINBENUKGn/ZUCI7CSHW59VfUX8nTxQ3dufX8c
         gZzEb/ib5465lOLe5CG7Xz+gSAEJYxCc6y0hiSdkz6FJsj5n3PeUG6anjRDDv8BM8rxb
         QrPlNwV8h6hkuMmwGlRS0jI53PyhPWsJNaaAG5G556Jxa7t+sGdtdG++qeseGSvzlOXU
         Ot+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291172; x=1796895972;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6AMuzbA9U+DFvpowY8CI4uh1ew18Z+9qYuXX0ycpZc=;
        b=K7GdWBjEOWGvA3oihJfLfcLolO8DeEzEYcPN7Um2T/BKJIE1KPNYnWV/1RB/YaXue9
         PHOK5wZ9rZPP1PTPr3Zb9cAUlxGpC1ILBh9y694uaZRjEl31Cn0Q2LanD9sv0sbyJSDq
         SFlHBBqYhJQ9+K/PZVZuKtnWiUoni3ECF/QfIFfe7V+VR89gIXuzUKTaFWCoawR5sjIx
         aBphLzjWuT3phPuua+4nFd8Wv3Yl8eerkiUfs4rmROj+IhVMjfzZBEKWOdWeKsIh1F6U
         tEylyZPkHOP525OivJ2jFVdWfTM+G7SPMhFpQXSuPlsfi45xjB1CYtDV0qZv3Gvk+8VW
         Ulng==
X-Forwarded-Encrypted: i=1; AL+hErHyIQRf+UmnOGpsjZHQdEwngxN4SJoQn9aditM8Q4NgmOVc9gsWfUAf48vxUr/v20Hj6LFFAKf3nAcR0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tn4OJbstBacbLiPj1B1vnkIus6l03h8Wjfw6tEgDMdLaRU3Qy
	bQVKH8qYYuimPl9M4P5/tJxyIXUCXPFu4H/WgSvbZXgB8VXjPk9oLbrf
X-Gm-Gg: AZFdTZcYvTUV5yFAKr/AUuyLknNpy19Nw0K18NjJZQFKEOiVaJ51EZvsZCfBdc2Kgdv
	Z1k70j1CIRWEOYMAWALkgdSnRmdrkFmTI28iQ7ZY7ppLeqST5l/wJhiMuDdM/JK5Eclrsft0VYd
	8k4VBLaekPqj9/qJeTXtEVjwO0wUfIX29ag4wvNGCdFo9N1KhXBQFjAUFqjaihH1NBFQ1xO4RqE
	gaIV2SNWq5Rm3EitcsWlvqk6KBoyCEGEpShdqMogGXr0hDKwvsv244ONLPpPwGGijC0FPg9gMFB
	B+6kRD/x7Ifztu9pyaZssVg1CBjORmdTHX+njItWQDC8nFT4XsJRtKxZ/5bg3GNA6KHhN9vfZgj
	DrZFnpCUdDZWUJYXQLbi0m2EsUavia9j2rgbrOAt/hjkf5zsfhQMw60eqeaeDXooT8LDx5qQ0Q7
	MePiqpxLAUIGuHdyV9LnCT+subn/DdNG7gWaErAb+H8hNmCfHVnKoi0K7A8+j4avO0e5IQGfEgb
	lG1XasR1+YG9DCqeJosiuFXWCtw9KPiAkzT9qtmS5R312wULP3vu0cuOmy3ITpWX8qv0dlsJuXI
	r64+DlGIwPVe+8zsPV9g7gQ1de4n+iXM1afkzXUbxp5fKi2T1OsuYToOcaPx9j++ShaBNTIq/N9
	cvo8ifHZ2EYaTCrtUZqwnLmJ1SkkRDwxfM5DEPBPBu1KY
X-Received: by 2002:a17:90b:1d4d:b0:3b4:ca86:8bc4 with SMTP id 98e67ed59e1d1-3b4ca868c1emr32952587a91.46.1796291172300;
        Thu, 03 Dec 2026 01:46:12 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14875158a12.20.2026.12.03.01.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:46:11 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/5] ASoC: amd: Use devm_pm_runtime_enable()
Date: Thu,  3 Dec 2026 16:45:53 +0700
Message-ID: <20261203094558.26423-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series converts AMD DMA drivers to use devm_pm_runtime_enable()
instead of pm_runtime_enable(), allowing the explicit remove callbacks
to be removed.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (5):
  ASoC: amd: ps: Use devm_pm_runtime_enable()
  ASoC: amd: raven: Use devm_pm_runtime_enable()
  ASoC: amd: renoir: Use devm_pm_runtime_enable()
  ASoC: amd: vangogh: Use devm_pm_runtime_enable()
  ASoC: amd: yc: Use devm_pm_runtime_enable()

 sound/soc/amd/ps/ps-pdm-dma.c         | 8 +-------
 sound/soc/amd/ps/ps-sdw-dma.c         | 8 +-------
 sound/soc/amd/raven/acp3x-pcm-dma.c   | 8 +-------
 sound/soc/amd/renoir/acp3x-pdm-dma.c  | 8 +-------
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 8 +-------
 sound/soc/amd/yc/acp6x-pdm-dma.c      | 8 +-------
 6 files changed, 6 insertions(+), 42 deletions(-)

-- 
2.43.0

