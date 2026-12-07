Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796603653;
	b=ehRvKuQT3Rv5dy7rWGvneuX5JsEvytEAGe2u3aCTdt/Eeygj8mZi4oSiwBrKUOhHKjMn
	 m13Mz05NdR0/lv72ad7ylvusDwRC+IIecP7v3KBCADXE6wusXE1G7es+7CZpilxrIOAOu
	 sbggZuI5/rSN95tnzasSG+SF48VdCTNqjgPKaeMZxzveU1vP0WKKQROTMtopqMrmBgCNU
	 RGkvPU97FphXU7xiXuwbKpicx7akLddAacmDBFS1/fPc7kZ9dltAcPzlRgEJFPF3kcdZ+
	 qJ1Fr+X+Kg6AcfPvPnxfnltEuf/V/Thz7unmktxh8p274dF8ZjrptJTcA6CyBOqd6wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603653;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X/BNH8m4FBdwEpaM6zOdotA3pLYAPC3b9YdWqCFuzP0=;
	b=YDvg7/vZuABuzIPEkCbgu0TDRAtUo0QqxTj37e8fAlasaPuN4CxHri4It0hHwaJQRCzh
	 RfawfR2e9RIAEPIM6FfTARmHCNkmW5OoP7WMdjILtWUruN54VswlSZfXbC7eIQAHLH+pZ
	 2Y+NMm4hnBUzWvP5DREuSGuP1rie425syWsAoNAeaV/66TqDopgPiK2V+9203mj3EWySF
	 /XaKGqkqk9571NA4FD8nnBof11XMetnXlH/HJlD0BWMBw1/eijzUFbb1KNbd9xOOF5KNr
	 YLqRfnK6eQ5qXV+qBxnFfdTNUbygjJbuQQduDUdz4gFwAF7JuJ3mMKEgf6qpWaEox+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQkxf8aI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF66F606A322
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 00:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQkxf8aI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796603653;
	b=bcv+Vbos9ZNHrHJGXeECS+Ei1OzZBYKCu6jS3jWnCvNELc/583I9XeKlKSPU1ylwDOzo
	 f4LqlCYi4asHAQJoAokEheUHTbLITUi0hYvtGS3GNWGHcpH27qjXFQA+v2NPdRPvszCJM
	 YMs+rkHrJiQM+czlLDLjQNZrztSUgvwZU2sCm0MLCJRMcWeQAqHSmiG++X8UhPzWS0ASg
	 SJ6v63DG9HyVQ4kx13dUrL4NwZMRibOGC+Y1c438bD+yXuokiXPWN5pA8sIHUW8vYk6hV
	 9+8ukZ9P+1QeRyMkCozC+6lKDH5jpRbXdJZMNade33vtOL5u2TDNcMMZr0FsIz3JLNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796603653;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X/BNH8m4FBdwEpaM6zOdotA3pLYAPC3b9YdWqCFuzP0=;
	b=JhwEwXR9cyF7A9NMGgnw5m+/lPoe63w5KOw7fM+lj8Rl69ngXrdsNgV8Ab86MRJFv3zN
	 fwHoscccO2RZNYHFIdVYGT+/YC060vAmnxppdgb5CG7gC71AflC7LxDnQnZxsWEi8Rjoi
	 D/ZM6dx9Puq/P0pzUgk89VmE5pIPnGyLtu58QUa/Q95BSBdUMq18tLMvFOSUwcHUnaWef
	 BP+1c9bG3tiLXqE+S2SQJliawfaDH/DoXifi4C2QOB5q8Mvmi68B8LJTbVdOU1XjZWqhY
	 4tnhACJbcfMf9O6GYr7KcUgq19ucsU5q/+FVgUIx5cKfw8supZ3EQW3KRWUOMRUqpFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5E221F00A07;
	Mon,  7 Dec 2026 00:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603653;
	bh=X/BNH8m4FBdwEpaM6zOdotA3pLYAPC3b9YdWqCFuzP0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NQkxf8aIs+bsnwxJhfSsVm0AqWYbsBL6rFqmw1dS+rUkkGkNLjPBvPFC13/c4Quji
	 emLfrdDhfjQ0Rk7nO4AYMAJGAoMDD9m7XCfw3Nb1AKit+DlCNHaArwTH2zPUusCi+j
	 kT0Yh4NrgYUNaV/fi3FuSQFWpeDDOa4jMk3AtnqPIRdoxbZ+YVsU+KUqzS4/jBnkxb
	 9oQuTA79IXP/MlRGTgIi2vl6x4qnbePA2VOztkH9e4GyIf57clMR/QM9YPc2msjz1f
	 1wiyEu0xnqWxAOIl6Ty8mfo2jCRMx9TvynW1qn6m80HrJ9rMWfrMic6tR8a+e/WnsU
	 j4XzG0CRVoDlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6303A50A07;
	Mon,  7 Dec 2026 00:34:12 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Mon, 07 Dec 2026 01:34:01 +0100
Subject: [PATCH v2 2/3] ASoC: cs35l41: Program PLL from DAI set_sysclk op
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-work-cs35l41-pll-v2-v2-2-da06f19d6e5c@dawidwrobel.com>
References: <20261207-work-cs35l41-pll-v2-v2-0-da06f19d6e5c@dawidwrobel.com>
In-Reply-To: <20261207-work-cs35l41-pll-v2-v2-0-da06f19d6e5c@dawidwrobel.com>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1396; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=YKrnfl0wMfifPN61EAApVYjyvDN/f6HsAYipHkCAHh4=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSL/mfuyk+46aPWzNl+6mjx7RNuhp5GKxdfKY/LepGw6
 VHP/OfBHaUsDGJcDLJiiix6aUF7rIJffn/34nc4zBxWJpAhDFycAjCR4zMZGVoZt7AtT++6djKU
 9dGm7rk/d3+b0Po+88CC0JkXl51/vmoBI8N1AZ9D8lHrXohyMJ8u2Va9bc2mCwabnTec2GKQdpl
 D1YcPAA==
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

The component set_sysclk op programs the PLL, whereas the DAI
set_sysclk op leaves the PLL untouched and configures only the FS
monitor. As a result, a machine driver that calls only
snd_soc_dai_set_sysclk() on the codec DAI ends up leaving the PLL at
its 32.768 kHz reset default, so PLL_UNLOCK stays raised, PUP_DONE
never asserts, and the amplifier remains silent.

Program the PLL from the DAI set_sysclk op too, similar to how cs35l45
already does it.

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 sound/soc/codecs/cs35l41.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/cs35l41.c b/sound/soc/codecs/cs35l41.c
index ac3c9b581a0e..54700b225b36 100644
--- a/sound/soc/codecs/cs35l41.c
+++ b/sound/soc/codecs/cs35l41.c
@@ -873,7 +873,7 @@ static int cs35l41_dai_set_sysclk(struct snd_soc_dai *dai,
 	unsigned int fs1_val;
 	unsigned int fs2_val;
 	unsigned int val;
-	int fsindex;
+	int fsindex, ret;
 
 	fsindex = cs35l41_get_fs_mon_config_index(freq);
 	if (fsindex < 0) {
@@ -883,6 +883,10 @@ static int cs35l41_dai_set_sysclk(struct snd_soc_dai *dai,
 
 	dev_dbg(cs35l41->dev, "Set DAI sysclk %d\n", freq);
 
+	ret = cs35l41_set_pll(cs35l41, clk_id, freq);
+	if (ret)
+		return ret;
+
 	if (freq <= 6144000) {
 		/* Use the lookup table */
 		fs1_val = cs35l41_fs_mon[fsindex].fs1;

-- 
2.56.1


