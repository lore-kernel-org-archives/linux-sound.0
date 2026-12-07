Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796602601;
	b=OnbNjnrZ40F4tmX69ZgZ3MAmzbwWZAx8EXDsH3Kp+eWK/3ilZUWHK7e34vzhVKksi7cg
	 2FyKUQJUp9eZhPUygGu7e0NpwVq4b/HH15pWiy+FENp9FjBOpangKptr6AyliIsryx6sj
	 s1PSXVV4HMgChbcpjX1r/lWQt7Hzfbq9piX1gyv+jG1mb69246+bbJks3po3VGGlL9H/1
	 vF7EIMfrhhMO6v4uMelg9c21UDJgLLVpMf+UUPHVSngGIK9heajlzj7RGwkH/KQ8Eff4A
	 5c/rZKsNSvhbj9ObRToP8QjgA8GjZ/G9RIkC8yRacLe8bat7cYG1NdTDr6/LRqHJa9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602601;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XCN/cUyJf5PpN2LzTuzZ1z4grw6IgeMAWrZ5WilCKe0=;
	b=erw9euV5uJDmIfaqrgrOvD8DHEhJ1CrFezyAOI+pkK6ACJoQJpyjtjd/+j35YhSYn6fO
	 NdAF5cxv1fwbTyi8y0VP6pFnyEvP0SrLhySWmrvlk53z+TnJX0obVrNaI95IFJzqh/Xh0
	 ofdNf3JLmZMTljSfVY9bXTTbXX6QZbUNlfcY/NHGxPh6ygylAxdZxEiksyjA4q1zuTwGH
	 bhhK3uFOLMhrS/QxTYlrK4tDbadss4Ys7yXXzrfwo0bbNAJUPxhsfj3yRLZ8DLiTtwmFO
	 EihpY1sel1mYToefxcNip6KNmB/LqJxkgAvoccjnslgivZ0HDne38jDONHmw0CmwHNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X19wqNw+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8722D606A324
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 00:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X19wqNw+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796602601;
	b=kmFv3iQnBNLXHvcGOHtp6NDWSgtGWz3wqgxozCseDEOa7y2KXQEdfmVu/IYydaX9p0LW
	 /p1VxSuwJEo92u2VSofDGLjMCJh0D/dBv6KycFi/94CdM9HjbpuhkAdUmqrqrDBn6+vh3
	 C3JjmIoUlagTpm3EO34TNBrnR4PsYZIPnpxit2XwdAvrbqsMehei04sXSiUpJjl/UOcJu
	 slqswQTmXkjIJeiIJnWM0RPUsx6fYQ0k4Na3taR5tG8po5yO9jJkbdF+nVKjHWF6nSDnS
	 3nAxcDFyZCIjO3WO1UIW5rqiSj6pnWz4GG+MSl9HH/5T5Zz4vj/nyiSfJQEQ0/zJD5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796602601;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XCN/cUyJf5PpN2LzTuzZ1z4grw6IgeMAWrZ5WilCKe0=;
	b=01pdfcAz6N9kVn/HA9GsvZ6gR+r8a8XW/I5p0B0fAGbWkrM/zLYfohPt/KcHANM45T0O
	 R4oeD9TKhzGZhAW5YtdPq7ENcw9hQMMk8i6Mmx532O8WPgXooevkjjxJHmsedM77ThMS0
	 8kYETWsKWH8KWmmvjdUCJFJmclIAG6NwPBH4ZL7U5Lj+i5IaUqq5ZCr1zPLROl2ZWBCOz
	 zrgWjsgwVtR8OXdUJekKY5Fvl3z4R4FvNSUghiJVYXBbFh+raT+bu39zEiGeC490libu9
	 /Tgu0t4OPsYz3NIvwyoM96vq6H8qcFE0xsz3oN0si1iE/zdTLykCVmU436RdPSbgSEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E09911F00936;
	Mon,  7 Dec 2026 00:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796602601;
	bh=XCN/cUyJf5PpN2LzTuzZ1z4grw6IgeMAWrZ5WilCKe0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X19wqNw+BUv+GW/hQg6d2ndYGC0e7Fwu3GujyKsZzkvUxg6WixfeLZOLCLRo3JxFr
	 zlKQ/ooY5B9v13sRG3cF8GfpcmAu9PiTl81uwUcOdKoLVQuapIT0D8VlmsaSudkaGc
	 gn2TRle3zicBat5CzdYc5f9RRHa+a4ooHtrXuluX3RzgcSO5XUBvNpLEAWxIDBmlig
	 4CcEyYyCIz9pnc+jDNNArDgoYWOZipek7pVOcluPEx7NNo/078x9mgy18YjXoTrdj7
	 RLfuB9nZ4+3r1xB9TiY6aThy+ZYLDDXRq1yNsaQlzprVxQfPOP3P1oudPc1Pa3uNFX
	 5EeeeHwAsn//Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68D5D509E6;
	Mon,  7 Dec 2026 00:16:40 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Mon, 07 Dec 2026 01:16:34 +0100
Subject: [PATCH 1/3] ASoC: cs35l41: Factor out PLL setup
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
Message-Id: <20261207-work-cs35l41-pll-v2-v1-1-0ac348a53886@dawidwrobel.com>
References: <20261207-work-cs35l41-pll-v2-v1-0-0ac348a53886@dawidwrobel.com>
In-Reply-To: <20261207-work-cs35l41-pll-v2-v1-0-0ac348a53886@dawidwrobel.com>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1569; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=CEKqYq8v2zngrXCokpTEUXnL3FXdpfaeuc/fbpqUbqk=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSL/nr2Iv2sArOquf675OgJug/9NZdMjmgK5Ntmtvtt4
 pPNC1kZO0pZGMS4GGTFFFn00oL2WAW//P7uxe9wmDmsTCBDGLg4BWAiZusY/hkrzJNMtpksZecX
 xTKZWS+TL83p2/8zX57v0pD56HvxRQXDb/a6be/lv4c+u73p34afy859kSp52HNl7arSqaott7T
 2ebADAA==
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

The PLL is programmed inline in cs35l41_component_set_sysclk(), so the
DAI set_sysclk op cannot reuse it.

Move the PLL setup into cs35l41_set_pll() and call it from the
component set_sysclk op. No functional change.

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 sound/soc/codecs/cs35l41.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/cs35l41.c b/sound/soc/codecs/cs35l41.c
index 0e40444a1003..ac3c9b581a0e 100644
--- a/sound/soc/codecs/cs35l41.c
+++ b/sound/soc/codecs/cs35l41.c
@@ -808,11 +808,9 @@ static int cs35l41_get_clk_config(int freq)
 	return -EINVAL;
 }
 
-static int cs35l41_component_set_sysclk(struct snd_soc_component *component,
-					int clk_id, int source,
-					unsigned int freq, int dir)
+static int cs35l41_set_pll(struct cs35l41_private *cs35l41, int clk_id,
+			   unsigned int freq)
 {
-	struct cs35l41_private *cs35l41 = snd_soc_component_get_drvdata(component);
 	int extclk_cfg, clksrc;
 
 	switch (clk_id) {
@@ -859,6 +857,15 @@ static int cs35l41_component_set_sysclk(struct snd_soc_component *component,
 	return 0;
 }
 
+static int cs35l41_component_set_sysclk(struct snd_soc_component *component,
+					int clk_id, int source,
+					unsigned int freq, int dir)
+{
+	struct cs35l41_private *cs35l41 = snd_soc_component_get_drvdata(component);
+
+	return cs35l41_set_pll(cs35l41, clk_id, freq);
+}
+
 static int cs35l41_dai_set_sysclk(struct snd_soc_dai *dai,
 				  int clk_id, unsigned int freq, int dir)
 {

-- 
2.56.1


