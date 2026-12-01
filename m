Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.88.81.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093813;
	b=f5/B+cybSkpD5vJCb5aO/sF3NezeetFTp5Ewq86z213RQosXbe8gQrGBgmLWgKLMsQww
	 +yqeh9IAyEhoDJXcs63H+ptrgl0r3yqmDPOV6i56SeQWPbmV1vIo6j9OraQt8kvXZlX/2
	 K6+mRw9ANukhnOP8tN1DtzgceHipxMcEmE6K9zY4N2OqAH19aoHGer8A4W9QhrAP2yo7Z
	 9YSqnc6K5KnXivSZ/VqQ22z82eGXVF3IlY+qaj86fJasMm4KWCh6u+lzk6dzRtHScSZXp
	 1IzKiBQ8V9QEay2Yl8Lp0PgI6lksW4g72LAtrFI+uk2VTw38sYshRqHDeJEaGRmxJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093813;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=zJl4D9Qrqir5M0xCuymN2slbGok4WOejg/Ar6XmW9eY=;
	b=c44pdT+9JY4RqpYmrVhnGdE/v2Qz/xoIBUzMZ1CkCBQfvETWU7nWinY3RtRXT+12p0pX
	 YnIMYUH6Ux6wcq2reINL2ucLPkpZSGVNa0o3OEQYpMiU2bcA2FtfgCkt3L/GSMAkPooYx
	 ikMVzl1BPId4Wx5Gx/+rZkMLEryEMAmKNjBBjKM2ezQYvUqbNbQchFm0Ujt0Yuf+e2Enr
	 7f5FQMytpmtT89gct7WFtlv4fYtIOT+Dji4cJdBH+UAgrXsLqTkrekGmXN9fYzs+j2/S9
	 Tio2+J3I79Hc6gacZ5mI4araR/63W6hmtpP8L8Y4ygTCrq0MKCDHVF00TS2GwUgV98w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=senarytech.com;
	spf=pass smtp.mailfrom=senarytech.com;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=Dy5coJAj;
	arc=none smtp.remote-ip=47.88.81.135
Received: from mail-m81135.netease.com (mail-m81135.netease.com [47.88.81.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CFE606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5CFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=senarytech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=senarytech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=Dy5coJAj
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 569a2f867;
	Tue, 1 Dec 2026 10:56:39 +0800 (GMT+08:00)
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
Subject: [PATCH v2 0/3] ASoC: add Senary SN622x SDCA SoundWire support
Date: Tue,  1 Dec 2026 10:56:33 +0800
Message-ID: <20261201025636.60506-1-qianghua.wang@senarytech.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22f886b9409d8kunmbf374670ce5350
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGEIeVkpCHksaHkhITRlKH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Dy5coJAjJ5lDE+/VeTQrZyH0RofgkzO52J+7XmXSvC8tTHXaAiCsxmUSMd769ChbzeA5a6DD3Z+Aw90yT3uAG1CSpwvSH8LZAlvkxJKEOX/AG/UKkUmrsQ2ZuBMkEG+aH8/SrRDwLIxqTp03l4PGZQw2mbduGDKaVe/LNgwasas=; c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=zJl4D9Qrqir5M0xCuymN2slbGok4WOejg/Ar6XmW9eY=;
	h=date:mime-version:subject:message-id:from;

Resend of the SN622x series (same 3-patch split: codec, sdw_utils, ACPI).

The SN6220/SN6224 codec driver is trimmed and aligned with the in-tree
SN624x SDCA pattern: PDE via sdca_asoc/DAPM, no debug mixer controls or
hw_params attach polling, DisCo function init tables with a small OEM
fallback, and devm_regmap_init_sdw_mbq_cfg().  Speaker + DMIC only; no
codec jack detect (board HP mux unchanged).

Patches 2–3 are unchanged in scope from v1 (machine/DAPM hooks and
Panther Lake / Nova Lake ACPI entries).

Build-tested: x86_64, make M=sound/soc/codecs sn622x-sdca-sdw.o
(CONFIG_SND_SOC_SN622X_SDCA_SDW=m in local .config)

No hardware testing on SN6220/SN6224 yet for this v2; Tested-on will
follow when EVK is available.

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>

Qianghua Wang (3):
  ASoC: codecs: add SN622x SDCA SoundWire codec support
  ASoC: sdw_utils: add SN622x codec_info and DAPM hooks
  ASoC: Intel: soc-acpi: add SN622x PTL/NVL SoundWire machines

 MAINTAINERS                                   |    1 +
 sound/soc/codecs/Kconfig                      |   12 +
 sound/soc/codecs/Makefile                     |    2 +
 sound/soc/codecs/sn622x-sdca-sdw.c            | 1873 +++++++++++++++++
 sound/soc/codecs/sn622x-sdca.h                |  104 +
 .../intel/common/soc-acpi-intel-nvl-match.c   |   79 +
 .../intel/common/soc-acpi-intel-ptl-match.c   |  120 ++
 sound/soc/sdw_utils/soc_sdw_senary_dmic.c     |   19 +-
 sound/soc/sdw_utils/soc_sdw_senary_sdca.c     |    9 +-
 sound/soc/sdw_utils/soc_sdw_utils.c           |  205 +-
 10 files changed, 2394 insertions(+), 30 deletions(-)
 create mode 100644 sound/soc/codecs/sn622x-sdca-sdw.c
 create mode 100644 sound/soc/codecs/sn622x-sdca.h

-- 
2.43.0

