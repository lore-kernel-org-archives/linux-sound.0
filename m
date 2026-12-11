Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981326;
	b=pcfKOs8+ATqDKvmD5ftaCPYwW6siY2IH7Z5e1QVBhbQ9ds/Y9f2qQYW3bjhd9wDCKtd8
	 gwsfuGydrJe0qQRFLK4aW0uJFF2Hctsu5F7DXlRj/+RtNKoFnaqVDgrn26RPtiIuZsUTD
	 kxBURI9Fgt5qhIZPFML+KNxdOZiMrUSxnmeA7gFYiZdBidRSBXvv+6jI7xKC96JKTlZ6N
	 gNoLKbumSeV7/pEHe6ILP62QB+NFLiJDmTKlf2lGcJijqZ1yFUGem9qNhwu0hWRCWhMoC
	 FjjPK8y2LQqA9u5AWRYvkEbLUpd68GdvjyhEU6RvTtBOH3bZITT0sM891BwJgw/O9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981326;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=UnxagpTw+pMjfdu2V7GvE0XetVhZCv3h6zXvs5fHz94=;
	b=qwZgVDGjq/6OZJb9Ny6plf1we/4dYYDAq0kfeqxjXIrfKlrw6aaxEaXyxrfMXMJsFecg
	 VtkGnK0kofE8DTbdQf5V24mqdRVjmIPYkXoiygZ2C+hVrt0LfCSEJCIAIDPxpAL75iltF
	 AO9+TiXHZCnSn8lFV2+Nx5SwLxaHHXqiCOU3sCnKoHt46iovyIe8hdNDhH+jp19fQpXhg
	 AmBg8X7Hqr1cPSI32IEM4JUfryb9ZlzMmoTcNgVUtVvgQJhm4qYqCzQQsQAaqAHXts7TQ
	 owk3B1T6uD6gyAffpvC9xpya3czO2rshLRquIKQz0KIUFgk3ORTm1KCSqZ2WGsGrqvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=dd1D3xHT;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674DA606A325;
	Fri, 11 Dec 2026 09:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674DA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=dd1D3xHT
X-UUID: 4005b522f54511f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=UnxagpTw+pMjfdu2V7GvE0XetVhZCv3h6zXvs5fHz94=;
	b=dd1D3xHTal8p/VAHNB47cmVqwWrTdwrh9dVIQE/zxd5wdJS1tU413rfyhc+fS/GUxXScTvIHV1DICcc1ztPQGQRiOzwTXIzPGdIpl2F84bN+jPFS3SqAMDq6VLZiz8chyEIgnpqSQaU4yXh+jQwWsqRfH+GdMK9gBaLktbrvhxs=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:cd8bb113-c701-45ad-95bd-7475b5476bf9,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:b99a33d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI
	:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4005b522f54511f1a7aecdb2598be72c-20261211
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 871095030; Fri, 11 Dec 2026 17:28:40 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:28:38 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 17:28:38 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 00/12] soundwire: mediatek: add MediaTek SoundWire master driver
Date: Fri, 11 Dec 2026 17:27:34 +0800
Message-ID: <20261211092750.47819-1-trevor.wu@mediatek.com>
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

This series adds the SoundWire master driver for the SoundWire manager
of the MediaTek MT8901 SoC. The manager is described by ACPI, and the
driver registers an ASoC component with DAIs for its data ports, so
that codecs on the links are reached through ASoC PCM streams.

Patches 1 to 4 add the controller core, patch 5 the top block control,
patch 6 the codec combination tables, patches 7 to 11 the master driver
and patch 12 the Kconfig and Makefile rules.

The manager shares the register space of the MT8901 audio front end
(AFE). It finds the AFE device by its ACPI HID and uses the regmap
named "afe" that the AFE driver registers, so its probe is deferred
until that driver has bound. The AFE driver is sent as the separate
series "ASoC: mediatek: add MT8901 audio support". There is no build
dependency between the two series, and this one should be applied
first.

The manager is based on the Cadence SoundWire IP, and its master control
port registers largely follow the Cadence layout. This driver still does
not use cadence_master.c, because the control flow verified on this SoC
differs from what that code provides to its existing users. The flow in
cadence_master.c might work on this SoC as well, but checking every aspect
of it here would take significant effort. Supporting the verified flow in
cadence_master.c would need many new options in shared code that I cannot
test with its other users. Keeping the IP control in a separate file avoids
disrupting them, and also makes it easier to follow any future
customization of the IP by MediaTek.

Trevor Wu (12):
  soundwire: mediatek: add common definitions and core register access
  soundwire: mediatek: add bus properties and port configuration
  soundwire: mediatek: add slave status and interrupt handling
  soundwire: mediatek: add hardware init and reset
  soundwire: mediatek: add SoundWire top control
  soundwire: mediatek: add machine selection tables
  soundwire: mediatek: add ACPI property parsing and link setup
  soundwire: mediatek: add MT8901 clock operations
  soundwire: mediatek: add ASoC DAI operations
  soundwire: mediatek: add ASoC component
  soundwire: mediatek: add platform driver
  soundwire: mediatek: add Kconfig and Makefile

 drivers/soundwire/Kconfig                   |   12 +
 drivers/soundwire/Makefile                  |    3 +
 drivers/soundwire/mediatek/Makefile         |    9 +
 drivers/soundwire/mediatek/mt8901-afe-clk.c |  126 ++
 drivers/soundwire/mediatek/mt8901-afe-clk.h |   39 +
 drivers/soundwire/mediatek/mtk-sdw-clk.c    |   75 ++
 drivers/soundwire/mediatek/mtk-sdw-clk.h    |   24 +
 drivers/soundwire/mediatek/mtk-sdw-common.h |   93 ++
 drivers/soundwire/mediatek/mtk-sdw-core.c   | 1037 +++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw-core.h   |  262 +++++
 drivers/soundwire/mediatek/mtk-sdw-mach.c   |  537 +++++++++
 drivers/soundwire/mediatek/mtk-sdw-mach.h   |   20 +
 drivers/soundwire/mediatek/mtk-sdw-top.c    |  304 +++++
 drivers/soundwire/mediatek/mtk-sdw-top.h    |  137 +++
 drivers/soundwire/mediatek/mtk-sdw.c        | 1144 +++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw.h        |   37 +
 16 files changed, 3859 insertions(+)
 create mode 100644 drivers/soundwire/mediatek/Makefile
 create mode 100644 drivers/soundwire/mediatek/mt8901-afe-clk.c
 create mode 100644 drivers/soundwire/mediatek/mt8901-afe-clk.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-clk.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-clk.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-common.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-core.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-core.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-mach.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-mach.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-top.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-top.h
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw.h


base-commit: d9ea256ee889f3db9f0bd07ce5d114ce92e31b4f
-- 
2.45.2

