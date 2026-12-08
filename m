Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721707;
	b=q2dMmYwX5BMtpO4UCGSoTNdVpC+jWMBk9i0xCFA1RNZ3/iZQGBOprf0wW9GO1t0ByyJv
	 sCp/RX29hviRBYXTLF+PbRocY0AYa5Fmcc/1fQhl/vsFMhcT90Ac1u90K8dj60Oj/6vuG
	 UiAK+2qvxr4S4tU6m5q1td25lXOcEIpcdNZxZSyksFydTx5jUWNDLUiE4Fb78Eg3V3WPe
	 t+WCVZCTWXRSkj/V5Pbzk8HU8goJqMoz+mlTlQ9BveayKqnIpTQXCxRCSUfb4Q0Zy3ERH
	 vVKuciU1SZSscr7GhDTpLEJwSiwBp4he24P1XhBka5nrdlT8Y99Ecn5guyzABCLgrsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721707;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=hkSJbWahFS+wpW5ne5qMUJtJOp4yQktbaUUvGwfuRDg=;
	b=ax4jQE70YuY0hHh0qU5JoGUc3kd7pzVcW2u7MHcdCSrBA5BU/thW/9AZeQcuKxoAHKkV
	 WEmy+b+/2qdZ7f5D0ziA0V7q5d231nE9sQ6aEQ+zNLI1R0HhsODvODa2PsreRJhqzNMG0
	 tw9mPuDVnSKjDM0wf8zFBLFB+I6slMeqwhw6hsTCWaLR/qu/nkF2meh4JXRRpc+Fs6pIe
	 +pKAVO3v1/al6VRdhQCxrtBjEt07SLnDtwsrAV2HIZUFsNLaRn2+bpZfTkU+yG1kFFAS9
	 xegUiugXBkBUVWHjDM9l4+/Wd9ajUOcXgI7ylTQjmpZZp4g51L+kmotfsilvhmleKuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=senarytech.com;
	spf=pass smtp.mailfrom=senarytech.com;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=Yik2fjY9;
	arc=none smtp.remote-ip=160.236.52.149
Received: from mail-m16023652149.xmail.ntesmail.com (mail-m16023652149.xmail.ntesmail.com [160.236.52.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6569B606A33A
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 09:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6569B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=senarytech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=senarytech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=Yik2fjY9
Received: from Wangqianghua.localdomain (unknown [163.125.217.35])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7024a3eb1;
	Tue, 8 Dec 2026 17:21:34 +0800 (GMT+08:00)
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
Subject: [PATCH v4 0/1] ASoC: factor Senary SDCA helpers out of sn624x (step 1)
Date: Tue,  8 Dec 2026 17:21:31 +0800
Message-ID: <20261208092132.764704-1-qianghua.wang@senarytech.com>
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
X-HM-Tid: 0aa254f5553209d8kunmbdd3e4b84905ec
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSB1IVhgYT0xITE5NTkMeT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKTUhVSklOVUlKTFVITllXWRYaDxIVHRRZQVlPS0hVSk
	tISk9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Yik2fjY98JViRI7TzqVR7aDxZh3QBb5H9vn0ufYt3R5XNYfEjdjAK09YpUJ3G9Lm3PWXSd/58BgIjd7txDoqKq1uSwR41uTcMcGgvQk/UaBkPLa5GSlaJqL9B+7aocMP0fNlo4HsuetVbc03DrQDCamHgoQhl8YT1UIhdoFsQJ8=; s=default; c=relaxed/relaxed; d=senarytech.com; v=1;
	bh=hkSJbWahFS+wpW5ne5qMUJtJOp4yQktbaUUvGwfuRDg=;
	h=date:mime-version:subject:message-id:from;

v4 respin per Mark Brown and Pierre-Louis Bossart: factor shared code out
of the in-tree SN624x driver first, then add SN622x in a follow-up series.

This posting is patch 1/1 only: senary-sdca-sdw-common.c plus an SN624x
refactor (intended no SN624x behavior change). No SN622x driver, sdw_utils,
or ACPI machine changes in this mail.

Base: current in-tree SN624x stack (dummy topology, SN6245, DMIC DisCo
handling, sdw_utils name_prefix, etc. — already on mainline for 7.5, not
in 7.4-rc). The diff is against the tip of that SN624x work (4e6ecc281).

Follow-up: SN622x on the shared helpers, then sdw_utils/ACPI, after this
refactor is reviewed.

Build-tested: x86_64, make M=sound/soc/codecs sn624x-sdca-sdw.o
senary-sdca-sdw-common.o (CONFIG_SND_SOC_SN624X_SDCA_SDW=m)

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>
---
 Qianghua Wang (1):
  ASoC: codecs: factor Senary SDCA helpers out of sn624x

 MAINTAINERS                               |   1 +
 sound/soc/codecs/Kconfig                  |   3 +-
 sound/soc/codecs/Makefile                 |   2 +-
 sound/soc/codecs/senary-sdca-sdw-common.c | 392 ++++++++++++++++++++++
 sound/soc/codecs/senary-sdca-sdw-common.h |  77 +++++
 sound/soc/codecs/sn624x-sdca-sdw.c        | 311 +++--------------
 6 files changed, 521 insertions(+), 265 deletions(-)
 create mode 100644 sound/soc/codecs/senary-sdca-sdw-common.c
 create mode 100644 sound/soc/codecs/senary-sdca-sdw-common.h
