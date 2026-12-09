Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855327;
	b=CNcBJ1+X371wF0cdAmmA3UrjGnyJOH0wtr+sd0/0YA0OWC8hUOqZTYo6WDBS9tg+6j1g
	 fYGDlixqw49Sv2gmEA0A2FgNEcU2+rykwxl6EYVaNtsCZrbS6EfQ7UFAu3HaPLn+LiW17
	 +tub7huHQQgB4MmYF9Vx+/9+QiGASorugYsyJoyJij1Y/beuwjv4OthyvaC/FRM4u9vYc
	 0ABJgV4IJMLh3/FRvI/ArdFVwM9hsfW8frb8/tz1QxU/iI8j05G92HtOa1sHeeb3QTK6V
	 aPvPkjnuOQEmnz1MyFD03m21UrtM5tSVVVlCwqt8XOtD1fEeePVIjdxQtbnGDZieffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855327;
	h=Received:DKIM-Signature:Message-ID:From:To:Cc:Subject:Date;
	bh=3NjVidvgNaXknkaxNHVXAjfJQUas3ghxM2Ar2gXlJ88=;
	b=wY/sobk6wPZ6r5dcvJKPmaI459dFuJ3odn2sR7i7IfIT/M1wBwdLpgJGP9QFIkbF0otY
	 J2hMA0ceLYsjzCFm9DtsyqT9nzVS/vKaSYpTe+SqSpnzwYnWFeCpgh4APBR2cpPxiESRU
	 4tO78k42l1pzV/NkxsknplEQb/pUNwXNsB7B7k97rgrmN6kYV3lhWNwxCQZSPv51u7GUJ
	 I/+j+ntpK9FUHR8wHwaoX5Ut11i72GKr7t0NlHlbhsti6re2yINsSBLg5LMwokGxFucOj
	 gbjM0BICPA/VwSWTRKizLPybkUvXf0MLbym915JQZALiSHXhQhdjd8UpE0LwJTQ71Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGkXvkbb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 28C5A606A31A
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 22:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGkXvkbb
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4AC001F00A10;
	Wed,  9 Dec 2026 22:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855326;
	bh=3NjVidvgNaXknkaxNHVXAjfJQUas3ghxM2Ar2gXlJ88=;
	h=From:To:Cc:Subject:Date;
	b=EGkXvkbb6JvfhuH+KnI+M9vtPwgBfU1mgtRpI/LDPjXJQtYGwZcDA2OJLit/syfOv
	 2gDmQcJwRSos2mXVN7nh8aEr97qxYvWKaAxWPiFMBjhadD3smhaYn8vnAaJffX1emP
	 ca77x/Fn5lxIVAqO2EMINXhfarB4SuV/6z7VTN0YA9znyyKKQ4sFiX+d/3aH7HkCT3
	 cDAmq/dWqFAQNP+mqiQqOj4yGfDOIBfvLt2ccuL4G0W6B3xypnS4MrjfpPRK8y3LBi
	 Pec0+r6mA5vn7j+dRFe2veGKmqQgP/LJcpl/qH8/5PxCb8dKgYPZ7D94N5n0FR/NbQ
	 d48IALDWTRqWA==
Message-ID: <30b6c00b7c5f70fa8f19a8b013cca2bb@kernel.org>
From: Mark Brown <broonie@kernel.org>
To: Takashi Iwai <tiwai@suse.de>
Cc: Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, alsa-devel@alsa-project.org, Mark Brown <broonie@kernel.org>
Subject: [GIT PULL] ASoC fixes for v7.4-rc6
Date: Wed, 09 Dec 2026 22:27:45 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git tags/asoc-fix-v7.4-rc6

for you to fetch changes up to 3bb8ef7119298ae3e24cc787d719dd79b60546e1:

  ASoC: tas2781: Fix wrong config count used in fw header parsing (2026-12-09 17:31:47 +0000)

----------------------------------------------------------------
ASoC: Fixes for v7.4

This is actually mostly quirks, though we do have a couple of bug fixes
for TAS2738 and RT712 which were causing regressions in real systems
along with some Qualcomm and TAS2781 overflow fixes.

----------------------------------------------------------------
Andrey Starostin (1):
      ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23

Binye Qi (weearc) (3):
      ASoC: amd: Add ACP ACPI flag override for MECHREVO WUJIE
      ASoC: amd: Add ES9356 SoundWire support for ACP70
      ASoC: es9356: Fix jack detection on MECHREVO WUJIE

Jack Yu (1):
      ASoC: rt712-sdca: extend settling time in PLL2 clock patch

Lee Mann (2):
      ASoC: tas2783-sdw: restore the stereo split when no SDCA function data
      ASoC: tas2783-sdw: only split the stereo stream when the amps share a link

Lorenzo Golluscio (1):
      ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()

Mark Brown (1):
      ASoC: Add audio support for MECHREVO WUJIE 14SAG

Nguyen Minh Tien (2):
      ASoC: dt-bindings: sun4i-i2s: Add Allwinner A733 compatible
      ASoC: dt-bindings: sun50i-h6-dmic: Add Allwinner A733 compatible

Shenghao Ding (1):
      ASoC: tas2781: Fix wrong config count used in fw header parsing

 .../bindings/sound/allwinner,sun4i-a10-i2s.yaml    |  1 +
 .../bindings/sound/allwinner,sun50i-h6-dmic.yaml   |  1 +
 sound/soc/amd/acp-config.c                         |  6 +++++
 sound/soc/amd/acp/amd-acp70-acpi-match.c           | 30 ++++++++++++++++++++++
 sound/soc/amd/yc/acp6x-mach.c                      |  7 +++++
 sound/soc/codecs/es9356.c                          |  8 +++++-
 sound/soc/codecs/rt712-sdca.c                      |  9 ++++---
 sound/soc/codecs/tas2781-fmwlib.c                  |  4 +--
 sound/soc/codecs/tas2783-sdw.c                     | 27 +++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.c                  |  8 +++---
 10 files changed, 90 insertions(+), 11 deletions(-)
