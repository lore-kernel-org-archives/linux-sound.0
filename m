Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178143;
	b=FXVWlBLFxDoK4KLXV6YGq3yhM0cAzuWZmElStati7uSbu2QEoy/BheDDPemL4OY/iymT
	 fBhrYhN4vXhVnGRj4hl0URjAv08kAA6atIFuCHInr2iCI9VuQ5PB0ewIlsxlboEIPr2jO
	 6SBW7JIn9olboQPbWBXVwZQA/7nbZKZb2P3NgKK4yYQMWVR4Ugp6+9a2Bcbb7PlDXnfmu
	 fs5kDiS3T6C/cO7NKnNKSnKRSt1T/u57TeX2qQYDcT+iImhNnZGDyWs1vxXIcY5p1VaCj
	 9LwROloeUS2JnQwW9yU+vELOTjHx5xO271GESHeKdCX5CLHLfLwRnvsE3+BlkW/mjVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178143;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=8T7/D7sRvZ3FStwvAmvYzVcl0QK2Ld+CVGcdqIo+zQg=;
	b=bksa+E0veu7bRcyvoWZidYGj+AbZJaj4TpYttb/HgpSQTJIF4tg7W6qo8RP92GmD2weS
	 WacNLA6F2TIadnSf0IOCroBUp6wt49Gu6ogfUVccB5NdimuLwwjS/tB6w0+xNJSI+/fPA
	 G9aRipiLgSvpjNZ2NVWFQsBc28dRMiwar793wRJpd5kRrMaYJcOKY9A71dDO/Tb58YwyZ
	 gEpAHVAZtJwlLHJZn5VmSQYl2RWTKRtb8Wwgn3VUs4ne/KhbFTUYSPsDyC8EmD9ruOfr8
	 R85h59QrTlEDVLys+UKENFL5SkaPcHBLkFiTFSOe7UkUTb9ogc9KfisZeoTQ96m7GMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=senarytech.com;
	spf=pass smtp.mailfrom=senarytech.com;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b="RFm1k/ty";
	arc=none smtp.remote-ip=103.209.128.218
Received: from mail-m128218.netease.com (mail-m128218.netease.com [103.209.128.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6BB606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 02:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C6BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=senarytech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=senarytech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=RFm1k/ty
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56c097daa;
	Wed, 2 Dec 2026 10:22:10 +0800 (GMT+08:00)
From: Qianghua Wang <qianghua.wang@senarytech.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>,
	Qianghua Wang <qianghua.wang@senarytech.com>
Subject: [PATCH v3 0/3] ASoC: add Senary SN622x SDCA SoundWire support
Date: Wed,  2 Dec 2026 10:22:06 +0800
Message-ID: <20261202022209.77448-1-qianghua.wang@senarytech.com>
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
X-HM-Tid: 0aa2348f36e409d8kunmf567d604db0458
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGkJJVhgeS09JGElIGh1CSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=RFm1k/tyT16OHhYRX6utcF5QWD++Xq1yVul9mDcSwNP3bgcX5S9hvK7atPA39AkRgUpitXCsI84K0t338P2IlyJI46Ha0qEvIcJfLFdGwXaRtvuT5eyINnQLY4s0FbBqzODAHdTDwVr2TUwc5vr1l1aL7N7APaYjR7UVbBZd6RM=; c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=8T7/D7sRvZ3FStwvAmvYzVcl0QK2Ld+CVGcdqIo+zQg=;
	h=date:mime-version:subject:message-id:from;

v3 of the SN622x series (same 3-patch split: codec, sdw_utils, ACPI).

Patch 1: SN6220/SN6224 codec driver plus senary-sdca-sdw-common.c helpers
linked only from the SN622x module (SN624x driver unchanged in this series).
v3 rolls in Sashiko/review fixes here (attach/PM/IRQ, DMIC DisCo, MBQ
volume, senary-sdca-sdw-common extraction, etc.).

Patch 2/3: same diff as v2 (sdw_utils codec_info/DAPM hooks and PTL/NVL
ACPI machines). Review-driven edits for this round are in patch 1 only;
no new changes under sound/soc/sdw_utils or soc-acpi-intel-*-match.

Build-tested: x86_64, make M=sound/soc/codecs sn622x-sdca-sdw.o
senary-sdca-sdw-common.o (CONFIG_SND_SOC_SN622X_SDCA_SDW=m)

No hardware testing on SN6220/SN6224 yet; Tested-on will follow when EVK
is available.

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>
---
 Qianghua Wang (3):
  ASoC: codecs: add SN622x SDCA SoundWire codec support
  ASoC: sdw_utils: add SN622x codec_info and DAPM hooks
  ASoC: Intel: soc-acpi: add SN622x PTL/NVL SoundWire machines

 MAINTAINERS                                   |    1 +
 sound/soc/codecs/Kconfig                      |   13 +
 sound/soc/codecs/Makefile                     |    2 +
 sound/soc/codecs/senary-sdca-sdw-common.c     |  388 +++++
 sound/soc/codecs/senary-sdca-sdw-common.h     |   78 +
 sound/soc/codecs/sn622x-sdca-sdw.c            | 1541 +++++++++++++++++
 sound/soc/codecs/sn622x-sdca.h                |   96 +
 sound/soc/intel/boards/Kconfig                |    1 +
 sound/soc/intel/common/soc-acpi-intel-nvl-match.c   |   79 +
 sound/soc/intel/common/soc-acpi-intel-ptl-match.c   |  120 ++
 sound/soc/sdw_utils/soc_sdw_senary_amp.c      |    2 +
 sound/soc/sdw_utils/soc_sdw_senary_dmic.c     |   28 +-
 sound/soc/sdw_utils/soc_sdw_senary_sdca.c     |    9 +-
 sound/soc/sdw_utils/soc_sdw_utils.c           |  201 ++-
 14 files changed, 2528 insertions(+), 31 deletions(-)
