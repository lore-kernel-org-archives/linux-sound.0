Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435097;
	b=XqGmTEGRtksRmmf0PiutCti1niT5/jy1a5hIkFnRM1+7nzDZrLg+FW7F0cE494BZMha0
	 bunL2khE/umz5x4sWVxO9Kfu/jjZjwZsDSYp+ElklIG9gliGKVpNRkBS9AJ33JmTWLTnC
	 AkJpfxVxsvNF1912zoEPC4NwGZfj9h2GQ3nQA68yOjyjdPqrjz0ysTGz2nSL7Zt4b8Yvp
	 YArwpaHeoc7q7kXLTLJZmOWMAVS4RXxKoo0ENrbKX8HVessKeU5119W7mnO2Vl3ViB1yK
	 4HF1xlLzvLtrr8C4J0HRyw8Iv/QUXiDVaFUiJv/YF5wpJKXPjavcPqt/YLG2SbAhznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435097;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:DKIM-Signature:Received-SPF:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=YbB4uTSTASpZ9cbxCwLjLa5fZKv6r4IzAA5zFLCuATE=;
	b=UySCJ8VuVvGl5tmMzo+bZuaOe+2c4fR9qod9rKVDakioPt9wNs7cpVccbVjpknaiJqKs
	 h94v2XoLruM/v7vskyq/qqtpFgM8sJND9ethWr+yOjzIoN95YwCX5V+9EmAGxoWw5WZyq
	 Q/0+W0kkv8MZ36wsrCTXmQ2vF7SPzj+Lo9A8YY++tVgdMreNGcXdw5L44dkszOgh6984Q
	 novITL7tnrohAgA7tASHHxcW4OLjafaYOBJw4QN5qel/1O5C6mqJCNFA4q76MJI2xBeh6
	 2gQSDbYcAmcMH58O+EVlbDZnoHQh6imjh96iUI1mpFDds9JO1I+5DqZkdsivK7xXE3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mowerk.net;
	spf=none smtp.mailfrom=mowerk.net;
	arc=none smtp.remote-ip=92.204.71.250
Received: from sxb1nlsmtp02-04.prod.sxb1.secureserver.net (sxb1nlsmtp02-04.prod.sxb1.secureserver.net [92.204.71.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CA3606A329
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 15:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CA3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mowerk.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mowerk.net
Received: from 64.189.205.92.host.secureserver.net ([92.205.189.64])
	by : HOSTING RELAY : with ESMTPS
	id dqxXxKNjG8RljdqxXxxmlR; Wed, 16 Dec 2026 15:30:28 +0000
X-SECURESERVER-ACCT: 92.205.189.64
X-CMAE-Analysis: v=2.4 cv=b7UncdGx c=1 sm=1 tr=0 ts=6b22ae94
 a=CBZFPsu8XN3xZqRUUnmjPA==:117 a=CBZFPsu8XN3xZqRUUnmjPA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=hmkcLg2-ik4A:10
 a=-38Avk4fAAAA:8 a=5RtTYH0BPXgAEbjWlp0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=qEJGOrSQMkVTVZfT2C9t:22
Received: from mo-e15-eos.fritz.box (p54b43e1f.dip0.t-ipconnect.de [84.180.62.31])
	by 64.189.205.92.host.secureserver.net (Postfix) with ESMTPSA id 57B893C0;
	Wed, 16 Dec 2026 15:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mowerk.net;
	s=default; t=1797435027;
	bh=YbB4uTSTASpZ9cbxCwLjLa5fZKv6r4IzAA5zFLCuATE=; h=From:To:Subject;
	b=X7igR2X7LSaVX+BnBvu/VbDy8/trdnYiRi5dC8ZMMjklDtn5a8BiPLPzUc2a2EuGi
	 YuPzOHvkMOcXF5dICLZbM1is38hGOo0qNJrLNfCMAV9T1Ca51SetpnZdiZjaFC94Fp
	 NNIihwgKq8cL4PJKBZDOJxrytiv07edm3vaLYNELVcLp6b5rMH1uHn8tz0BMv1Qckz
	 p0puXMZcV1f7IYrKaYq7x9B/bb6juug4eUTjHEoOxOBq9UUeTs5zG3i8W9BrD4utb0
	 whpTwHJLlPOZekAoT+iLUGgERZ2xty6q+xjrqsojyRW75vRCVwrKdIldF9i4QGHGmS
	 pPinsciPLJzgw==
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
Subject: [PATCH] ASoC: codecs: wcd937x: read the SoundWire port switches per channel
Date: Wed, 16 Dec 2026 16:30:11 +0100
Message-ID: <20261216153011.3599287-1-mo@mowerk.net>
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
X-CMAE-Envelope: MS4xfDX+04bq9ckdfNBFngxckozQXnoRrWSqJEnW3em1YCkdmhjUulHe1YDgglUGN5hi75iCJJZCCQtGo+vYUEY5GnZK4coV/YCxLOjr0Og00UVQXLxPalV5
 JIrWcqbRjRNbdxHONNap0w102bSwzKYL80p/ynyOnXyZaIsZscmLWgZJhXSYSDS6PkLTtmgJiUbEpSFNmo2P3PL1hB32DhiJBMA+31aEdt9GimYKdxOkxeUW
 xNhZlfnxZO5qMOFO/dBj0yggUOlY35AMXZG1hst4natvE3oJWDc9NnI1f9xKhHMuwM4qQ5UEd3BmhiZO9SyO1E7RJ6sy95/EOLgCx9D/rIZRZC2fHOFrqMIa
 pA4/oVT+HeAgHRKCD4r65r8lC8lFfrPPEmoUbSfuA6EgtPsnYXv1W4GL6egMmoNczEt8tN0s3ytsNlhEj2I/naYIohauPmKH0EVYEY3PPAdh2ohyXJg=

The "HPHL/HPHR", "ADCn" and "DMICn" switches are channels of shared
SoundWire ports, but wcd937x_get_swr_port() reports a per-port flag.
Once one channel of a port is switched on, its sibling reads back as on
too:

  amixer cset name='DMIC0 Switch' on   -> DMIC0 and DMIC1 Switch read "on"

Setting the other one then looks like a no-op to userspace, and
"alsactl store" saves both as on.

Read the channel's own bit in the port's channel mask instead, drop the
now unused port_enable[] and return 0 from the put handler when the
switch does not change, as done for wcd939x in commit e7860dc5d8d4
("ASoC: codecs: wcd939x: read the SoundWire port switches per channel").

Fixes: 82be8c62a38c ("ASoC: codecs: wcd937x: add basic controls")
Signed-off-by: Timo Könnecke <mo@mowerk.net>
---

Notes:
    The fix was ported from the wcd939x one with an AI coding assistant
    (Claude).
    
    Tested on a F(x)tec Pro1-X (SM6115, WCD9370), 7.4-rc5 based: for each
    pair of channels on one port, switch both off, A on, B on, A off, and
    read both back with amixer after each step.
    
    Without the patch, HPHL/HPHR, DMIC0/DMIC1, DMIC2/DMIC3 and DMIC4/DMIC5
    read off/off, on/on, on/on, off/off. With it, off/off, on/off, on/on,
    off/on, so each switch reads its own state. ADC2 and ADC3 still move
    together, both are mapped to the same channel of the ADC_2_3 port in
    wcd937x-sdw.c, so that is expected.

 sound/soc/codecs/wcd937x.c | 10 ++++------
 sound/soc/codecs/wcd937x.h |  1 -
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/wcd937x.c b/sound/soc/codecs/wcd937x.c
index 2ae226fbc5d4..a675882eb4f8 100644
--- a/sound/soc/codecs/wcd937x.c
+++ b/sound/soc/codecs/wcd937x.c
@@ -1342,7 +1342,8 @@ static int wcd937x_get_swr_port(struct snd_kcontrol *kcontrol,
 	wcd = wcd937x->sdw_priv[dai_id];
 	portidx = wcd->ch_info[ch_idx].port_num;
 
-	ucontrol->value.integer.value[0] = wcd->port_enable[portidx];
+	ucontrol->value.integer.value[0] =
+		!!(wcd->port_config[portidx - 1].ch_mask & wcd->ch_info[ch_idx].ch_mask);
 
 	return 0;
 }
@@ -1363,14 +1364,11 @@ static int wcd937x_set_swr_port(struct snd_kcontrol *kcontrol,
 
 	portidx = wcd->ch_info[ch_idx].port_num;
 
-	enable = ucontrol->value.integer.value[0];
+	enable = !!ucontrol->value.integer.value[0];
 
-	if (enable == wcd->port_enable[portidx]) {
-		wcd937x_connect_port(wcd, portidx, ch_idx, enable);
+	if (enable == !!(wcd->port_config[portidx - 1].ch_mask & wcd->ch_info[ch_idx].ch_mask))
 		return 0;
-	}
 
-	wcd->port_enable[portidx] = enable;
 	wcd937x_connect_port(wcd, portidx, ch_idx, enable);
 
 	return 1;
diff --git a/sound/soc/codecs/wcd937x.h b/sound/soc/codecs/wcd937x.h
index af217eae493e..774b13477f36 100644
--- a/sound/soc/codecs/wcd937x.h
+++ b/sound/soc/codecs/wcd937x.h
@@ -515,7 +515,6 @@ struct wcd937x_sdw_priv {
 	struct sdw_stream_runtime *sruntime;
 	struct sdw_port_config port_config[WCD937X_MAX_SWR_PORTS];
 	struct wcd_sdw_ch_info *ch_info;
-	bool port_enable[WCD937X_MAX_SWR_CH_IDS];
 	unsigned int master_channel_map[SDW_MAX_PORTS];
 	int active_ports;
 	int num_ports;
-- 
2.56.1

