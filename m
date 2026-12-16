Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438077;
	b=HiNd1Ko9YBRSIYUNAugXj+70GsK63EbSLvHjsLzTl9rZqDcOjmkUWVG9kB44ymv0ILNb
	 gMKGEs71t/NnsdqkiKdQlilFj6Luf+fLz8HcOZeO7Te2yicu5lEfkz9nQPBPy84RquOyd
	 K+MgekhCCA81hbPPcRD7OFO1A7+iWBD5UA6I0rYkxXsYmPRIBsNPHYpJ19kMEQdBbHW0s
	 mAx1x3BLCGQ6msgF5cx7PmXPP1yc0BvU/wQe4B05XPYALHcg3SjUPHAMj6HCJOygk2wuX
	 oazemAeJlBUk2Qene8G3j+YArlgjlCsrZmAg1UC3yxnRyuvGXYHdcektaw15TktE4tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438077;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:DKIM-Signature:Received-SPF:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=ZeYus9+IjjuwLJOqg2kg4fjsVkWafOisqjT0pezz+/k=;
	b=K/VCSXXoLD3YWSPSS9gChWg3DisVeMjIIVl5qpTCEewAr0GwDFO+C7mfecdkxQWzvb25
	 5OhdsxWP5id1J0WpNJ2c5ELfGAmssI2eoqKAQpQYdN/cKDwjY9W5CRUKE7uRI+6b7Mppi
	 YrwG9dTRSLPMhINCP4VoXft60s+YH/o7EG1GKp7Gxv4uIxr0YaZIqzqxTyLjEpQZpl7/4
	 wYGGwswMn92dwpD7tQi+jR6d7+oWLOP69qrzRfKBHhkJDz4LDqlVBACK0a9gVBlO7dYrw
	 YErPvJVLI/Ht2hyIphGKQlUcan731YZ+GLJ6KWyNEamt2ppd6LdJW2jYXsGS6TQEaGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mowerk.net;
	spf=none smtp.mailfrom=mowerk.net;
	arc=none smtp.remote-ip=92.204.71.226
Received: from sxb1nlsmtp02-04.prod.sxb1.secureserver.net (sxb1nlsmtp02-04.prod.sxb1.secureserver.net [92.204.71.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDB1606A331
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 16:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDB1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mowerk.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mowerk.net
Received: from 64.189.205.92.host.secureserver.net ([92.205.189.64])
	by : HOSTING RELAY : with ESMTPS
	id drjcxKYZT8Rljdrjcxxt66; Wed, 16 Dec 2026 16:20:08 +0000
X-SECURESERVER-ACCT: 92.205.189.64
X-CMAE-Analysis: v=2.4 cv=b7UncdGx c=1 sm=1 tr=0 ts=6b22ba38
 a=CBZFPsu8XN3xZqRUUnmjPA==:117 a=CBZFPsu8XN3xZqRUUnmjPA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=hmkcLg2-ik4A:10
 a=VwQbUJbxAAAA:8 a=-38Avk4fAAAA:8 a=KC6JrDkLZIO7BTRTntEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=qEJGOrSQMkVTVZfT2C9t:22
Received: from mo-e15-eos.fritz.box (p54b43e1f.dip0.t-ipconnect.de [84.180.62.31])
	by 64.189.205.92.host.secureserver.net (Postfix) with ESMTPSA id F080FA25;
	Wed, 16 Dec 2026 16:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mowerk.net;
	s=default; t=1797438008;
	bh=ZeYus9+IjjuwLJOqg2kg4fjsVkWafOisqjT0pezz+/k=; h=From:To:Subject;
	b=NkONdRo1JQrya8zlpKpSjzFH040QBxUwbziW9LKfVSUDj6i7qJ6CcdlZMEEtQqkdf
	 EyU7hlhPjXXg3NdUbNUD5NWpUGnfCG4jZe0m6cLixk+edNcUXN8WfPASHvoKS/voya
	 PSf3oPs7QVhxKqwCgLpUa+sbqMYzs9kqc0n81nZUFRUR3pr6VTjBzddlKCGoIlDSfD
	 hnB/c8TBFerfRTEaEePXVuG//A5KUJieY8cDBeu1AP4A+/MLVxOObeaCt+CQzAnR1G
	 I0CGIUvDnrany2pgAyFUwAqWOg8DxRPdOjNZVOdzEDx3SC6GBLXo6gQNUHgSKVwBky
	 Sh1GO4IfyB9vw==
Authentication-Results: 64.189.205.92.host.secureserver.net;
	spf=pass (sender IP is 84.180.62.31) smtp.mailfrom=mo@mowerk.net smtp.helo=mo-e15-eos.fritz.box
Received-SPF: pass (64.189.205.92.host.secureserver.net: connection is authenticated)
From: =?UTF-8?q?Timo=20K=C3=B6nnecke?= <mo@mowerk.net>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ASoC: codecs: wcd937x: keep the SoundWire port switch state per channel
Date: Wed, 16 Dec 2026 17:19:51 +0100
Message-ID: <20261216161951.3631257-1-mo@mowerk.net>
X-Mailer: git-send-email 2.56.1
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
X-CMAE-Envelope: MS4xfHQHHSDCoH0Wmv/C4MR+ozGYLVCAG5easLvt2NXYETLl6JPHN0NjncSFlf5ZveWqtvfQv/cYdRgEFx01Nk2DujXhWKMtiF89gmfHgDuZ5bGzoG3VDtii
 6nzeSqE2Yu+0bU+HdjLJWS2H4u2rAb88ByzBga470QZB37ZdYOa504YALo+AIQm0wcYTujQ/eY+S+K9WF5hD69l99GH9dJcnjtWp4EMwuMRF/BqeCuo2KKqQ
 huPwaN56dpoI4cG3MdTouaqvcw/BvhRMRtd+j1oAiK35aiqUGTE4c9jAf/TPKYwqjI9IVAsNFd2WC0uzfuzRTY1CGusD0+z02nVirwk7DBJBpgI/mfdLftmt
 J+moSvc1/FTFESHNkJXaPI//tb+In/8VLw/3smEYDVnCQonENosV/dY7eesR1TJQZqF0E9nmDoTsTXr8HowH28mOcnuDxcnE3kKxerAkEYoX47+AsY4=

The "HPHL/HPHR", "ADCn" and "DMICn" switches are channels of shared
SoundWire ports, but wcd937x_get_swr_port() reports a per-port flag.
Once one channel of a port is switched on, its sibling reads back as on
too:

  amixer cset name='DMIC0 Switch' on   -> DMIC0 and DMIC1 Switch read "on"

Setting the other one then looks like a no-op to userspace, and
"alsactl store" saves both as on.

Keep the switch state per channel instead and return 0 from the put
handler when the switch does not change.

Some channels share a bit: ADC2 and ADC3 use the same slave channel,
and so do MBHC and DMIC2, while the board's channel mapping can put
them on different master channels (or two channels of different slave
ports on one master channel). When a channel is switched off, only
clear the slave and master channel bits that no other enabled channel
still uses.

Fixes: 82be8c62a38c ("ASoC: codecs: wcd937x: add basic controls")
Signed-off-by: Timo Könnecke <mo@mowerk.net>
---

Notes:
    Changes in v2:
    - Keep the switch state per channel instead of reading the slave
      channel mask: ADC2/ADC3 and MBHC/DMIC2 share a slave channel, so v1
      skipped wcd937x_connect_port() for the second of them and lost or
      leaked its master channel bit (Sashiko review).
    - On switch off, keep the slave and master channel bits another enabled
      channel still uses.
    - New subject, as the patch no longer reads the channel mask.
    - Link to v1: https://lore.kernel.org/all/20261216153011.3599287-1-mo@mowerk.net/
    
    The problem was found and the fix written with an AI coding assistant
    (Claude).
    
    Tested on a F(x)tec Pro1-X (SM6115, WCD9370), 7.4-rc5 based, with
    qcom,tx-port-mapping = <1 1 2 3> and the tx channel mapping of
    qcm6490-idp:
    
    - For each pair of switches on one port (HPHL/HPHR, ADC1/ADC2,
      ADC2/ADC3, DMIC0/DMIC1, MBHC/DMIC2, DMIC2/DMIC3, DMIC4/DMIC5): both
      off, A on, B on, A off. Each switch reads back its own state.
    - With a test-only print of the masks: ADC2 on, ADC3 on gives master
      channel map 0x3 (v1: 0x2). Switching either of ADC2/ADC3, ADC1/ADC3
      or MBHC/DMIC2 off, in both orders, keeps the shared slave and master
      bits until the last of the pair is off.

 sound/soc/codecs/wcd937x.c | 38 +++++++++++++++++++++++++++-----------
 sound/soc/codecs/wcd937x.h |  2 +-
 2 files changed, 28 insertions(+), 12 deletions(-)

diff --git a/sound/soc/codecs/wcd937x.c b/sound/soc/codecs/wcd937x.c
index 2ae226fbc5d4..9a36d5d6aa46 100644
--- a/sound/soc/codecs/wcd937x.c
+++ b/sound/soc/codecs/wcd937x.c
@@ -1217,20 +1217,41 @@ static int wcd937x_connect_port(struct wcd937x_sdw_priv *wcd, u8 port_idx, u8 ch
 	u8 ch_mask = ch_info->ch_mask;
 	u8 mstr_port_num, mstr_ch_mask;
 	struct sdw_slave *sdev = wcd->sdev;
+	int i;
 
 	port_config->num = port_num;
 
 	mstr_port_num = sdev->m_port_map[port_num];
 	mstr_ch_mask = ch_info->master_ch_mask;
 
+	wcd->ch_enable[ch_id] = enable;
+
 	if (enable) {
 		port_config->ch_mask |= ch_mask;
 		wcd->master_channel_map[mstr_port_num] |= mstr_ch_mask;
-	} else {
-		port_config->ch_mask &= ~ch_mask;
-		wcd->master_channel_map[mstr_port_num] &= ~mstr_ch_mask;
+		return 0;
+	}
+
+	/*
+	 * Some channels share a slave channel (ADC2/ADC3, MBHC/DMIC2) or a
+	 * master channel; keep the bits that another enabled channel uses.
+	 */
+	for (i = 0; i < WCD937X_MAX_SWR_CH_IDS; i++) {
+		const struct wcd_sdw_ch_info *other;
+
+		if (!wcd->ch_enable[i])
+			continue;
+
+		other = &wcd->ch_info[i];
+		if (other->port_num == port_num)
+			ch_mask &= ~other->ch_mask;
+		if (sdev->m_port_map[other->port_num] == mstr_port_num)
+			mstr_ch_mask &= ~other->master_ch_mask;
 	}
 
+	port_config->ch_mask &= ~ch_mask;
+	wcd->master_channel_map[mstr_port_num] &= ~mstr_ch_mask;
+
 	return 0;
 }
 
@@ -1337,12 +1358,10 @@ static int wcd937x_get_swr_port(struct snd_kcontrol *kcontrol,
 	struct wcd937x_sdw_priv *wcd;
 	int dai_id = mixer->shift;
 	int ch_idx = mixer->reg;
-	int portidx;
 
 	wcd = wcd937x->sdw_priv[dai_id];
-	portidx = wcd->ch_info[ch_idx].port_num;
 
-	ucontrol->value.integer.value[0] = wcd->port_enable[portidx];
+	ucontrol->value.integer.value[0] = wcd->ch_enable[ch_idx];
 
 	return 0;
 }
@@ -1363,14 +1382,11 @@ static int wcd937x_set_swr_port(struct snd_kcontrol *kcontrol,
 
 	portidx = wcd->ch_info[ch_idx].port_num;
 
-	enable = ucontrol->value.integer.value[0];
+	enable = !!ucontrol->value.integer.value[0];
 
-	if (enable == wcd->port_enable[portidx]) {
-		wcd937x_connect_port(wcd, portidx, ch_idx, enable);
+	if (enable == wcd->ch_enable[ch_idx])
 		return 0;
-	}
 
-	wcd->port_enable[portidx] = enable;
 	wcd937x_connect_port(wcd, portidx, ch_idx, enable);
 
 	return 1;
diff --git a/sound/soc/codecs/wcd937x.h b/sound/soc/codecs/wcd937x.h
index af217eae493e..ba1080eea81d 100644
--- a/sound/soc/codecs/wcd937x.h
+++ b/sound/soc/codecs/wcd937x.h
@@ -515,7 +515,7 @@ struct wcd937x_sdw_priv {
 	struct sdw_stream_runtime *sruntime;
 	struct sdw_port_config port_config[WCD937X_MAX_SWR_PORTS];
 	struct wcd_sdw_ch_info *ch_info;
-	bool port_enable[WCD937X_MAX_SWR_CH_IDS];
+	bool ch_enable[WCD937X_MAX_SWR_CH_IDS];
 	unsigned int master_channel_map[SDW_MAX_PORTS];
 	int active_ports;
 	int num_ports;
-- 
2.56.1

