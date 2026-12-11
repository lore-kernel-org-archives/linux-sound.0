Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983411;
	b=IsegC5zyJHzZOSieJJNAYTVoHNW17iMya9Kw1fuMUaPQMGw0xYXKLeXwHEO2wwrLMw80
	 CZu8KmvytLApfMlwIiNeaP5ZgCG0ejeQF9LImeX2dLd4SetTyEfaRTVbPpbNXt2kAcqOQ
	 dj/WMsawH1ACv0njmqmD8y8zVByLLdJoHHducf2wD1Ai7V1O0pG+BBxILx0vhHG1o0icz
	 Log6tuVpRGA+91rgSFz2CBKslCMsbwb/3pO8Rid4nIX1J0Fp46wFygo9/xGW4Dpy2u8di
	 qeAJ1gDcRm2eDcplPyU+OkaIG0Y9D0zQMRag9AjfjXFFHdDFMdb0e8HzIWdUUlqj4CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983411;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=Ny94aGyxNrtNvEQzNeLLMXbsaM5aQXh469ffTytYHPo=;
	b=F4n26YbMe8VtvsXuhSQ5UiLaQsdVf0MVzpOOjAW8mULaCYZg8/PAvvHXNiPjZ3eZefPY
	 912cYrCagK8SAAQBkwZTc42UiidUNXw/FhB/nb5FBdwgb00i0/ASMF0PG5+rb9IVt1t59
	 pYYO7RKfmPIWWuxpPO7TS/sRKJI5pNIyNmlcuu3eAau3BbB//F8fKmdaSTxRy0HIVzSJQ
	 JqKIZfyWWzeOCCHnnvI84o/ts45hEzk13wyXnbra0Mk0g5aRvrf20syAhQgiB/NIVBbyM
	 +7A7d61oPrnHAIAKPkZB4si6sT6GOvn0Ees+TWu0jIsDjj0HUNhznjBLzU6GmOW73oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="a/pQ/tlU";
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D260606A327;
	Fri, 11 Dec 2026 10:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D260606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=a/pQ/tlU
X-UUID: 1a4c73e8f54a11f1b9cf3d4034dccee2-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=Ny94aGyxNrtNvEQzNeLLMXbsaM5aQXh469ffTytYHPo=;
	b=a/pQ/tlUsZ+dLLs5/hwhe+ZATlaCdwo+yKp1Wk62bJ6DPftzlRRlRY/d791wdabnqEYHFGFDAiVKvtt+UkA/pXY6r/gbior+SBVSjdr/QmLGbjlAvRAGU9oua5vt9oDJHwz/fzy1nX2fTYc9JOrvC7kbn2xUk+MsIa8kgPEr8s0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:a59bf510-6571-47fa-bbde-8cc89741d5da,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:33ef33d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:102|136|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1a4c73e8f54a11f1b9cf3d4034dccee2-20261211
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1254734978; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:23 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:23 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
Date: Fri, 11 Dec 2026 18:03:05 +0800
Message-ID: <20261211100320.55882-1-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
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
Content-Type: text/plain
X-MTK: N

This series adds audio support for the MediaTek MT8901 SoC. The audio
front end (AFE) is described by ACPI and its memory interfaces are
connected to SoundWire links, so the series adds the AFE platform
driver, a SoundWire DAI, and a machine driver for boards whose codecs
are attached through SoundWire without a DSP.

Patches 1 to 4 add the per-memif and per-IRQ fields that the MT8901
needs to the common AFE code, which now also programs the memif
channel number register, so patches 2 to 4 drop the same write from
mt8188, mt8195 and mt8196.

Patches 5 to 12 add the AFE platform driver and its SoundWire DAI,
patch 13 the SoundWire machine driver, patch 14 the Kconfig and
Makefile rules and patch 15 the card SSID taken from the machine
parameters.

There is no build dependency on the series "soundwire: mediatek: add
MediaTek SoundWire master driver", which should be applied first. The
option of the machine driver depends on SOUNDWIRE_MTK, which that
series adds, so the machine driver can only be enabled once it is
applied.

The regmap of the AFE, registered with the name "afe", is also used by
the SoundWire manager driver of that series to access the SoundWire top
registers, which are part of the AFE register space. The SoundWire
registers are marked volatile in the regmap so that they are never
cached.

Trevor Wu (15):
  ASoC: mediatek: common: add memif and IRQ parameters
  ASoC: mediatek: mt8188: drop channel number register write
  ASoC: mediatek: mt8195: drop channel number register write
  ASoC: mediatek: mt8196: drop channel number register write
  ASoC: mediatek: mt8901: add register definitions
  ASoC: mediatek: mt8901: add channel merge support
  ASoC: mediatek: mt8901: add memif and IRQ helpers
  ASoC: mediatek: mt8901: add front-end DAIs
  ASoC: mediatek: mt8901: add mixer controls, DAPM widgets and routes
  ASoC: mediatek: mt8901: add memif data, regmap and IRQ handling
  ASoC: mediatek: mt8901: add SoundWire DAI
  ASoC: mediatek: mt8901: add probe
  ASoC: mediatek: mt8901: add SoundWire legacy machine driver
  ASoC: mediatek: mt8901: set the card SSID from the machine parameters
  ASoC: mediatek: mt8901: add Kconfig and Makefile

 sound/soc/mediatek/Kconfig                    |   28 +
 sound/soc/mediatek/Makefile                   |    1 +
 sound/soc/mediatek/common/mtk-afe-fe-dai.c    |    5 +
 sound/soc/mediatek/common/mtk-base-afe.h      |   15 +
 sound/soc/mediatek/mt8188/mt8188-afe-pcm.c    |   10 -
 sound/soc/mediatek/mt8195/mt8195-afe-pcm.c    |   11 -
 sound/soc/mediatek/mt8196/mt8196-afe-pcm.c    |    9 -
 sound/soc/mediatek/mt8901/Makefile            |    9 +
 sound/soc/mediatek/mt8901/mt8901-afe-clk.c    |   29 +
 sound/soc/mediatek/mt8901/mt8901-afe-clk.h    |   17 +
 sound/soc/mediatek/mt8901/mt8901-afe-common.h |   89 +
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c    | 1922 +++++++++++++++
 .../mediatek/mt8901/mt8901-dai-soundwire.c    |  231 ++
 sound/soc/mediatek/mt8901/mt8901-reg.h        | 2190 +++++++++++++++++
 .../mediatek/mt8901/mt8901-sdw-legacy-mach.c  |  614 +++++
 15 files changed, 5150 insertions(+), 30 deletions(-)
 create mode 100644 sound/soc/mediatek/mt8901/Makefile
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-clk.c
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-clk.h
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-common.h
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-dai-soundwire.c
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-reg.h
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c


base-commit: 949040f170e5b846fbd9df581859d67de9fbebfa
-- 
2.45.2

