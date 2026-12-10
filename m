Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903306;
	b=0UMn0k9Eo2N78sw3DgViG82OwOgKM2i57xgFWptbbKpQfL7+kf4IY/aE0OjvJ+kh3tm1
	 +bSnKsmK/OSHQ0MoCO60zXKCX8vt31m0/xm4p/LTcxrttVfsMCDmxaYlRcB6xE+4jhaxH
	 +ATXcG/TOez/ZMLud+ScCgX2QDZjyRJKJTVqkP8ltoJWUWvHW2Hm2wrly9kUQZhcYDhXM
	 EWgJNRps1jDO+EIA0N8ikcIU2ZvZKouhTwuvzY7KTO4CazaHiA7D7QrBxLwM9swiZ+ViK
	 gys0g++c0ZY7GaNk3W/yoQseORXSjrJe6eE+GFGUDJ7O0mKdem1l0QCK6vp2/Shg4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVlKSUYw+g6bRVc+ziU7m/m/v3+oZ/OogvMVqEeVleI=;
	b=pf1ZDzEp2+mcLOywU6fWDdznMsId9rgn78cXp4cREpaRiATR0/YVocW75ToEjJlc9o/y
	 rx4u/U89qa6FrK56mUgdSxOT5PNtRZ1zYlyXDs77uk5tMGhQiayPcZAlgmGFPfI2bWsWO
	 XlEY6bqDps/qmNt0Kf74t79+sNjrJlBjKObyQb3TlHrsQHwdEjCpwte/tNA7RS6SBQhmt
	 CtiY3w1m5+pHUDNvFZ56WmRMrJwuDn3B7+N7n/Dx9Q+ljQaiw/pT7k81KGmKMBsHrD26X
	 JXOVlLx7y8qvFBqHXFTpLX2K/kKGOuiCmlJCm8ckFNVzoeQGljwSqivyU0DjRIOUDaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7NIYQpC;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBA7606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7NIYQpC
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04fab527eso5291955ad.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903305; x=1797508105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVlKSUYw+g6bRVc+ziU7m/m/v3+oZ/OogvMVqEeVleI=;
        b=B7NIYQpCLbrx/HIB/3yul/pDZQo37trPrlICuqSZjGH3NsVO2+v+dgdWTd+b+LJ5At
         rrv+dsY1Avm2LR983j+NYRcSSIimrUnmT3PpWKq4hY3HkDWHMh8qsD9BdnjzTO7GH4xd
         511r8i6FpfAUHcv8O5SyAnPsChMgSOxa27MoU582GppCv9UwRvmgynU2J8Ipne0xRpVh
         U7Nu/KZFy74tGgJT7jF21Ehn9I0jji6BGttecz/bM0Ds5ISNEdDCiSRrXCPTlJGet4MC
         lflxbv31z/4fQZ1SSrzD2LkYdtZTGIuAM5pEffgWWGXjtYwYjWrfGNuk9ZkkRiFCA+34
         I1Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903305; x=1797508105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVlKSUYw+g6bRVc+ziU7m/m/v3+oZ/OogvMVqEeVleI=;
        b=tFKDM8kGhChk79CVMB+l53MfY1rKyl+N2uBbdDCpIlzVR71HxC9uYAKPCCTaOgf8Dh
         Iv1+k1HNBSeUm/5DRNWzGG5Q5A9E7n/Cll8BObzyb7+O0yLlnySEd5dDFHIaYTfioHQm
         mdADL0x+7eSWEkpm0Kq3fiM8dYudvW0sgEKHNlpeyXuwrMlRpovP8jHO0StAVeO9+y2+
         dnjYSGa9Ahj/WFFAFhWYAEl0cr2wkyifdfyEuf2Ybx7hlg4J+ySAlCDT4WTvKBVGsQMT
         rGg0s8EB9aTxPSTAtQ7dkBuMIoL3FqQVgDCbwEAS/qMsfL91U77f6gBp8n2XLVUBsJaH
         e1zA==
X-Forwarded-Encrypted: i=1; AL+hErHF42GOz62oqHTriRK32jyAKGGEqp+wQBm7lb6D4ByFjgA78Dc9G0W+2dhJJVsGTIFsT5OyAvJ4p3MZtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeDhhh+gBCQGz5t/4KrQAearxqVmGYuqD7fSX5KiLCM54EHNJX
	3YsS1BJET3TxqFss0x4o/U6SVpya8WnnG2tB5yBwCD8Y9Wm8YyqCz3Zv
X-Gm-Gg: AZFdTZfzeyTsbuHvozRjOHKx+84AAcqDIpqrbzmWjZBCNj95LH2bRKJAh/Nb/DswOyR
	3Mc2tqqXj3sqa3p1QTqBqtT96DXomqORqJHvopapdgqZyrh/oWGgzs3wTql+aQ4ks9VXFlaX3CL
	H2Q+wmw9FPCN78rr89T7c+FMtBPBWD5JfS1E/86h+CBE7AbigjoG1vzzcr6DIJCFR6owMzG5wRF
	tfP4KrR91fFWhokdqNpCISDPYphII3wgOu2rYtRJ4gUt7d1Re/KLJG877PSHq8FvRmhw2rjaWq5
	HXWRdFW8kpokMr1rFX+wZV5BSF0/yecB66QDz1IsWFRfIut7JGYfFHNOqUgusDIt6UGfnRw61ln
	HtBRKh1CjYsOBqlHWhVoq3NwESrh89p1HoYI9PVJUZE2hnlgefrBvB+g5BFWiitNU6xETspPmk+
	vcEOYqd/1pvnk7AYLzA3sqLuaBZ8vKffRHqmGbF2zDWUWBima339DCVm7w+7WKcRQqLfcUrBtby
	2mFbfguDw35uoZawRO9psXtNyp7MDumTK/yn/NKxq3RsFq/teujp9qrav/TzlQRyq2UfZ+QwSRF
	FtoHccHwIwUDGQ/WK1vDJUay/nuuBckEYHhA8soEq/8zGMZ4t7UwETS0nUN60SoOOXFyjyPlLWE
	9lyb4uAm+0F6PavCR3ICy2+wbmLMdnd74jX3I1pihF30VETC9joSfG9Y45a4nfldK9w==
X-Received: by 2002:a17:902:ea0d:b0:2ef:eb06:387 with SMTP id d9443c01a7336-2f42c5457ffmr62120675ad.47.1796903305486;
        Thu, 10 Dec 2026 03:48:25 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:25 -0800 (PST)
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
Subject: [PATCH v5 00/10] ASoC: amd: Use devm_pm_runtime_enable()
Date: Thu, 10 Dec 2026 18:47:55 +0700
Message-ID: <20261210114805.355101-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in AMD DMA drivers to
automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Link v4:
https://lore.kernel.org/all/20261209133619.1215-1-phucduc.bui@gmail.com/
Changes since v4:
 - Remove the register write function following 
   Vijendar Mukunda's review.
 - Add Vijendar Mukunda's Reviewed-by tag.
 
Link v3: 
https://lore.kernel.org/all/20261208111409.59054-1-phucduc.bui@gmail.com/
Changes since v3:
 - Move the ACP_EXTERNAL_INTR_ENB restore before
   pm_runtime_set_active().

Link v2:
https://lore.kernel.org/all/20261204111644.63432-1-phucduc.bui@gmail.com/
Changes since v2:
 - Move devm_request_irq() back after component registration.
 - Add a patch to remove redundant error messages.

Link v1: 
https://lore.kernel.org/all/CAABR9nEtxzKfPEfD_ayUf5m8yMY67SEyH4fytz06UE4W1AZD2w@mail.gmail.com/
Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in Raven and Vangogh probe functions.
 - Preserve original error codes instead of converting them to -ENODEV.
 - Remove redundant error messages.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (10):
  ASoC: amd: ps: Use devm_pm_runtime_enable()
  ASoC: amd: ps: Simplify component registration
  ASoC: amd: raven: Use devm_pm_runtime_enable()
  ASoC: amd: raven: Preserve probe error codes
  ASoC: amd: renoir: Use devm_pm_runtime_enable()
  ASoC: amd: renoir: Preserve probe error codes
  ASoC: amd: vangogh: Use devm_pm_runtime_enable()
  ASoC: amd: vangogh: Remove redundant error messages
  ASoC: amd: yc: Use devm_pm_runtime_enable()
  ASoC: amd: yc: Simplify component registration

 sound/soc/amd/ps/ps-pdm-dma.c         | 20 +++++-----------
 sound/soc/amd/ps/ps-sdw-dma.c         | 21 ++++++-----------
 sound/soc/amd/raven/acp3x-pcm-dma.c   | 33 ++++++++++++---------------
 sound/soc/amd/renoir/acp3x-pdm-dma.c  | 31 +++++++++----------------
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 30 +++++++++++-------------
 sound/soc/amd/yc/acp6x-pdm-dma.c      | 20 +++++-----------
 6 files changed, 57 insertions(+), 98 deletions(-)

-- 
2.43.0

