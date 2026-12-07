Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796602601;
	b=GvHqUK2XXWh22P0c3V//lYozDA56WgvAXx/8XxfIcN5CllYfIDlcJ6GrvS0uLy8szDZ2
	 5hmXU/Ie+evh+EdU+SY0DM8NOAKiuq8tTczxOlZSlbCFAFBf9XgcCHFW/dvZ7fp5yTBV4
	 wvA2s/Hfcl8mHpDTTzYpURX8exaZYL0hI7c3YjSD9gfkgwQv1WQonxetvhtyutSGlNnjY
	 9hQkbCxi+XDC/mL9JYSLmkqRXaLVfRgyHA9W3toHw6aj0AU6nFMaeT3YLOGa5rwFOrzZN
	 I5s7lMoFS0KXGqgU9M50T5t/8q25UnJHzEzha0+ng9gX6z7s7kfaL7L6pYBdvQox3aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602601;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X/BNH8m4FBdwEpaM6zOdotA3pLYAPC3b9YdWqCFuzP0=;
	b=vgkt4QMp+4vRU3onMd3jCpJ08DzctxC+7IlgrkifbgZfn4T+1jSmuAOlzSjli/YtMZAw
	 P0dUKj/2Gmkedzr76azVSn2T5wSkUIyui2aojyPVFP5pM3cJcQ+Cxl8/j7VxDc5wZaBzu
	 fDW8dOvK6mvROpD7omdn1xU78gNBcoIptcXH/EZgRdelodcOmgHJBO9E5vyvgvOABrwNj
	 HmHwCBAbmWNUA5Ps/ymKTC4+KVoqy7n4JDPXmx8NCpreDC8M7KOQig8RfrhyvVI7xPXYJ
	 3ru7XnQhjJeHG4edRCE5gl99ssv+FANSZrtvndP26CReaGVk5Yg8XMlIkVv0ALC8Lsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NDzq/5I4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C49606A330
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 00:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDzq/5I4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796602601;
	b=aRKPm8u6FavS/vwr18BcWrXn70RKdTgcpYOSyt958/duzVhON8DfbDXc0W20B+9MMZu2
	 XOBebgl6ivM810hwJz2SneLWnWoiZufyjZElQNLkv7nXYxWsnxDFv1tWxcaDCG88GkK+w
	 N5cQ0zKIJrAZxIaeQP31zVcUJl70Wn+yUo+2MpSROlD1kJ2FxUYqZPVKOesgdYNgo/GHa
	 +/8DzZsuVk6rorAJhkSJ9dwn3kYArFuG/CCbi424zZN4ck49TNvDgiYAWmcYMRoZDGXSF
	 jcwDJjr3jfuZzcnHfS60oeUxa63D8nAQQXRiHk62+8wVmKP7HGDmt3zqtnCb9SwA9mA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796602601;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X/BNH8m4FBdwEpaM6zOdotA3pLYAPC3b9YdWqCFuzP0=;
	b=flKfOTbqlfCBYz6I5iv0xESMsv+HTC5jJzkANlgxHCxvBVgk7QULf4GaBGbovpuL48+K
	 kzMIcdV79mLs2ZdbaM7IWu8AbX4irichpTN4tKIaoU5rEtf2vKSweZ0LoiPeeIeotFVE8
	 6TKyWv5LqKGIyBoxWui2b9m/VMclg0dGlhQCxGKbcDE6vHG1Q/msN/kqOwlleDdJgFloU
	 iUfTD5o9saU3pR6qJ3npmJVEjowM9FrgIje5Em7UznOp0szuS/TY28nahWaUh81F1sYoC
	 Lo9Myg+UWDgDcmicXHUOWAAtzZccJ8BetIro/LIqrzsClWu8VHKHecIJ7VZyPYBPi8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1929E1F00A07;
	Mon,  7 Dec 2026 00:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796602601;
	bh=X/BNH8m4FBdwEpaM6zOdotA3pLYAPC3b9YdWqCFuzP0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NDzq/5I4cZEHKGJMbKjQP50vW0n6LSbaLlxIVUuNBSCq8vm02UoMOIr1ahhiiBtyu
	 2/KUxb66wZ+tzNbDyHtuR6356Bw4uOmqqvlXK43oToGkpsB9gE8afMJTRjLhjOru9m
	 sr4h8IaqUZBbjpLafrw3yRZA7xKb4JvnNMWSR7bFmgbVHxk2hUeYcTYYi26HIJNNH6
	 pv/D9vC4CS5/pktGWAb8k6JbbTIyfiIy+fs+T9hGT0kBw/DHRZcyPEZa+aO1IhmCyc
	 b5M1YHAToQX1ZPxts++JbuxWP39lOni6K4viLnmIe8nvHZG+SkLSydPe3zdubDsRlF
	 SIxN4PC7r5nHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95413509F5;
	Mon,  7 Dec 2026 00:16:40 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Mon, 07 Dec 2026 01:16:35 +0100
Subject: [PATCH 2/3] ASoC: cs35l41: Program PLL from DAI set_sysclk op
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
Message-Id: <20261207-work-cs35l41-pll-v2-v1-2-0ac348a53886@dawidwrobel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1396; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=YKrnfl0wMfifPN61EAApVYjyvDN/f6HsAYipHkCAHh4=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSL/nruaS1XZbrxzqzamCyuCR2JWsdn+wY9Lpr9+hNvq
 mfV7BanjlIWBjEuBlkxRRa9tKA9VsEvv7978TscZg4rE8gQBi5OAZjIkcOMDFsN3Lb+y01dqG/z
 /lK3qgzv87N8fWys98uae4q1+zaWeTP8L/7Uwr9/6hFe539b+0NN7l1cI7Jta/GznQyf3kwxjX2
 rxQEA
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


