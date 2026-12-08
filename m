Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728464;
	b=Mpl9QMGBhQqSu8uqb24/lKxWUaWn5vjg/DfibpMhand/BtC+UMKSvC4miAynRVY+hCZY
	 Gc4/gqN4jN5uYAf4gBQTEbv7APPJodFOgpSO33yOcSPhv6fYf5acHpHBqnX5GvjHenteZ
	 GnboZWpX6xtpGLt4Ul00zR1umoVA4DKg5kpLGF7eqVplkataO9F8VyLMpqn9ZS2EWDeh9
	 on1bbhmZwfM7M4k/buMJ5ARyNSx8rpubJ0/1fXoXu5E3rVsuHthFLICpqiEmWRbSY8mKk
	 6WcM3Xz/VWNFRDfKLkqvI27n0okimFyJzMgH/EVlmrrQmbMYz03EXS1Ln2ZQcGwnRxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d25npgrNayDYhM6DuSoxlygvtf2ISbB1DWKMiwJR84A=;
	b=DE21FM3+HBKIr7p+SVOoFHuZMpPQMGx0GLb9NCytspoqmBUAzDvZKcNmV4iiWLFzJ4Eh
	 +0biTuoozN86e2BWn5J9k3mDVqEQK9/e1YJB3Eh/Cc+e/uFQEMnOYIcqCsGtSdgfdQSHP
	 0/MbXoH6cyojH8SEBrsOS4RAhPcyL/XVT1ENxJvfJ9hwU44zOb38cp9rpGNz8iNCyCyRH
	 l4benAS30UDgp3KDYm6Q/Flgw+/WBy2su5yzVpknKlq98wun6BMDNxFHPYrgrEMYOtvfD
	 vnEutIqSjxnD6h4W3JJNb0psLkwrsKfqfDyK7QnJPW+Al8sXj9UNMTWnnW99vVJ3NRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgWpvNNw;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948EA606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgWpvNNw
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f045b921caso30328895ad.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728464; x=1797333264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d25npgrNayDYhM6DuSoxlygvtf2ISbB1DWKMiwJR84A=;
        b=BgWpvNNwz7htuBF0Q3cpjYKBPPMI9J4RdFUJ5tACxSv11v7ixJhkw0OVvo0p4IY8tv
         SZNxFkE6wXy95he+PagS7RuTPp9WxGwsbNN65xce0CMjXYv0pc4wcEoTUmBgMoyII7u3
         1zOyXhb2WRTWuuR/2F436uKdpoDxJKqxJWDGMpA3xw26TpfsTZdDceEbz8dw7b0WFHZ1
         m+Xt2pWReX/H5Eb2Vx7KAGu6aEnrVb2W9FW9z66fHlAlgm0O1GF2YD7G3zD+TqmZXJck
         gwXFoPze4r8E3rc5Vg+uYE6QUzOAt8vtdu06SFaJUHwGiXr/DR4MWIX+Kup37PM7oZ9W
         vgag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728464; x=1797333264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d25npgrNayDYhM6DuSoxlygvtf2ISbB1DWKMiwJR84A=;
        b=E29J7WkJ5k5a5Cg8z9fw1dZa3QqLIgX4RGX7UnGRUYSQjgQ47arXWFaIxIoqjosElY
         MkBvWAQ4XLYZ8zClB+tuDCLxHMjx5PebV9zogPPmFpe0ZeWOAth7XqwGKyRi6n8a3+Wg
         vAkiQ6RDMYKBMG2ZNhx++4YUiOUmEyRyJl/mz8/nMr1HbZ9oRAi3VLkUZCist53so66v
         PAsSJSArrJfiFT0CgYdph7NvfQHtRiK4QLhVCM3eAi+Fn5IiK/HiROTszDwAuowq95Di
         FHBFpeI8EYHwZqV/Gorj1n3ESAH3VeJXv3FR1ww4kdfgvQ5MNvlEaFDAyuT/2mShNqie
         aPGA==
X-Forwarded-Encrypted: i=1; AL+hErHYXA471CFauJHfO3WroNmu81yiwm07WzkmjMKpu1B/LGRhENlA/iO1fvSJ0mb8+x3Lx7p6wVapQZBwvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHq2HLuEJwAmInypglaLiXjrSET/M00XUZg4rGOr89eHqPSqc3h
	55UrcAzJ1FRmCHZmE01h5XvH9uHfExJscnJ/ZhOedjct+OuP//iu6RCZ
X-Gm-Gg: AZFdTZeEMLPHhjQO1nxPloM+Bct82BKsBMtxOl+vZwni9NdCbRXmc2SRWX10+r97dy0
	weFo0eaJCZcD9LGDlqzx/9Ved3NL3ksX8y2e7uIkdn0OYIrhh0XhDcddFCVwK3/fjWyVa62Dy6u
	6PwjUCYn5BQD7jrSV35g7m/CyhhTtMN2fiai9ATuSOFpREV+tXqYGD72i4ceN3Jf+HB3TKqmY/N
	eRcDtQuO8y2e0+PF76lMcm8Tsav18jXDIPrK0E+LWByKyl4VcyIUyI/rw5NcWOneuZgenr/imdw
	ux0zFbOtllgKPOyEp4vKACITYJKZafGNLH2DU6wiyDwZ4ENWkNCdt+QuS9KZJD8T9yK9zxrQ3p9
	tY02lkVbk+LiNciA9eFYMvAYUbX+NwGwNwYj3ApbSBxbfAERHEyXooF/Mbh/wFdhYWjKKJkHhEC
	KyjloUwRIWaGn9bYpybJlqnfxlNsErxY7/t1eY7x9IUKaLKP18pQaisahLutfTiahX0wZ1Vcqnk
	r/4OHFEZfMi03+6CzlAIvBcS8UvdrTLOMSBhW13m6j9XS4k0VGAx+U8WLlN9u6uXCFyOI1qPv6Q
	bgsOlALnvz2PGtgyksKFNMuKFfOcoyL5STzNRzgpzOdG1vOf+CS3rJaJArfoIUq244jPR3COFRT
	lsIFBaPZGry8ACQVZuO2ChJYbr5Vs/5j3fnO5bt3L1ZbW
X-Received: by 2002:a17:902:e542:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f1ba12c5aemr139242205ad.21.1796728463932;
        Tue, 08 Dec 2026 03:14:23 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:23 -0800 (PST)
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
Subject: [PATCH v3 00/10] ASoC: amd: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:13:59 +0700
Message-ID: <20261208111409.59054-1-phucduc.bui@gmail.com>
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

 sound/soc/amd/ps/ps-pdm-dma.c         | 20 +++++----------
 sound/soc/amd/ps/ps-sdw-dma.c         | 21 ++++++----------
 sound/soc/amd/raven/acp3x-pcm-dma.c   | 35 ++++++++++++---------------
 sound/soc/amd/renoir/acp3x-pdm-dma.c  | 31 +++++++++---------------
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 32 ++++++++++++------------
 sound/soc/amd/yc/acp6x-pdm-dma.c      | 20 +++++----------
 6 files changed, 61 insertions(+), 98 deletions(-)

-- 
2.43.0

