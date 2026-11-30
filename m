Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026342;
	b=gJQDO4JqrC6VKQkM62gQc6BOxJTFWwwvvj1QZ6yxqdioQauixjXy++z/sBMuFUTNzWSA
	 hJgrJyRaz5cWS1DMVh+ZFhGyupLPqZtzd6S5MEnzUZlB5t9sZnC8xheWfQB7i2ohhXCv3
	 LSJH4LBZ+V8kBdBonhOme7cJxv3nE6Goxh7cT7y9U27jwO6m3pX+x1fAcHgtdbN5vNmTk
	 C1iOiJv4X9rQmv6WVoLcoByySrMJnmY5Y1OdLTMCN86jRzFm+Hh+uTb98FgaNpwquzS+I
	 dQYfI5G2i9kBZaX60NKAW3T1zTeJ7WN5RY/qwsS+FhrGaENfkHxwvA6yqb7g9nKZysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026342;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=xFM3zf6fRA/iHjSTMR7rFFAdAzp9OpUmIBMwxAWh5io=;
	b=iOogPMs2rXJKnPV1N2V/GzfaO8GyBqwLy6Xxup+/mMnt8TjhQ4aocGxJdoe3e83jqk36
	 MGfMenk71LI4Mq1hi9n7cmw7OSkTqFgRjmJDZbr9WhKFYcc5fTHhzGmAfHkCIJHBd96Ph
	 qGp4gVnzXPs91Bcf1VeXHslRp0mKlI8tKstX2CF1oXjNqDZN5D+pkHjQlxg1VXoheHcRl
	 Ff62VkJXrX7Q0a8F5V45mtJGWGk1mcqcZ5h5hLsXHyXgJvWwDQ9Kh95Zrxe0/BKl20nMC
	 eYLID+ggNBwNfwi/I0xGjgdPzP6jiN6Dmshhg+0sppAosfpjrzkm8pf2+oebSsY++Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=senarytech.com;
	spf=pass smtp.mailfrom=senarytech.com;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=G+8bwh0J;
	arc=none smtp.remote-ip=220.197.31.77
Received: from mail-m1973177.qiye.163.com (mail-m1973177.qiye.163.com [220.197.31.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C1F606A325
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C1F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=senarytech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=senarytech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=G+8bwh0J
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 567bf930f;
	Mon, 30 Nov 2026 16:12:09 +0800 (GMT+08:00)
From: Qianghua Wang <qianghua.wang@senarytech.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>,
	Qianghua Wang <qianghua.wang@senarytech.com>
Subject: [PATCH 0/1] ASoC: codecs: add SN622x SDCA SoundWire codec support
Date: Mon, 30 Nov 2026 16:12:09 +0800
Message-ID: <20261130081210.40316-1-qianghua.wang@senarytech.com>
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
X-HM-Tid: 0aa22b82ea7409d8kunm19c11d44c488dd
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTk9PVktCH01OSh0YSkwfHVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=G+8bwh0JvIaOeSTpwhZxY5kunBf9Bf2/7gsyIxFD2MPbjXUhxJiNRghuRK4rQTG+G6dUQ0N2z7QLFghVSK6LYhY/1AEXk8xn63BcC3rgbU35d8ELot4N/Uo37CQalxUun4tES/eQcig23T0Hm5J01vitLxST34PqBSWGIx1nYxk=; c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=xFM3zf6fRA/iHjSTMR7rFFAdAzp9OpUmIBMwxAWh5io=;
	h=date:mime-version:subject:message-id:from;

To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
    alsa-devel@alsa-project.org,
    Liam Girdwood <lgirdwood@gmail.com>,
    Jaroslav Kysela <perex@perex.cz>,
    Takashi Iwai <tiwai@suse.com>,
    Cezary Rojewski <cezary.rojewski@intel.com>,
    Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
    Bard Liao <yung-chuan.liao@linux.intel.com>,
    Kai Vehmanen <kai.vehmanen@linux.intel.com>,
    Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
    bo liu <bo.liu@senarytech.com>

This patch adds kernel support for the Senary SN6220/SN6224 family
(SN622x) on Intel SOF + SoundWire platforms.

The codec exposes speaker amplifier and DMIC capture only; headset jack
and HP/SPK routing are board-level (same product scope as the existing
SN624x SDCA driver, without UAJ).

SoundWire part_id handling matches field boards:

- SN6220: part_id 0x184c (decimal 6220) and 0x6220 (SN624x-style)
- SN6224: part_id 0x1850 (decimal 6224) and 0x6224

Panther Lake and Nova Lake ACPI tables use sof-*-dummy.tplg plus
function topologies, consistent with SN624x bring-up.

Tested on (fill in your hardware):
- Board / BIOS:
- Kernel config: CONFIG_SND_SOC_SN622X_SDCA_SDW=m,
  CONFIG_SND_SOC_INTEL_SOUNDWIRE_SOF_MACH, SND_SOC_SOF_*=y
- Playback/capture smoke test:

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>

Thanks,
Qianghua Wang
