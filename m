Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796603653;
	b=L+sS1XiVPyOrURuewTu8KZiLqGh21OKLbwprwRVtxrXblM5CfkC2i3mUHg4dp+HYrrKU
	 WpiPH+pUmDDJqfq+/0wNq7m1kcpqB7yGZDT4Hd/mxPG5C1u6o7ijlqWEcxWB6v6r0srcN
	 4yHRdW9108e0dunrp7fy5RXfvLNSne0wqIAlH+uhsR3OWz1DqScnHwGeqx7OaoSk0ERyE
	 hss6Y1C94UMWXJdb7a9IQlF5tLrbbh9kJDtifvaWzWY9mG/ZNd52tMdv4nPYJu0+FakkG
	 JS+vxqhfRNqfgESPtxV3eKcdbDCLyFuQtuV7DfqErkfxyGRqUri4oXbLYhF9SaO0hAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603653;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XCN/cUyJf5PpN2LzTuzZ1z4grw6IgeMAWrZ5WilCKe0=;
	b=MAiVjSdEslw6kRI8plocrQMgcxqCBjlcjhBe3+NbtIIMMw+MiwCG9qpLZyyC4xtQ2LRL
	 RPGKjLQas51EclJ56Y2oag6VWthIEqILS0R8AFn3zv03NCK7g9VblU0vdXU3RfuN3YoUg
	 XSYGql/vHJaqMZ5TbBK0B9VXx1cHKiwxuRwECzjkRC3Ab4cb7bDw4JetfZwtTPfXzNm2Q
	 CyY07uRuYm25yZN0bvoRnq+JGnzaO7xKJLS2KHaCpkFSznHgdPj0TKykekzQ5Uin1oCUX
	 DfPgXbyWNIIjaj441vCha4E3AVPl+2EzTFsmSPVLU/YcS0IoK2RrSv2Ti7US9jX6JRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xzc5/kQB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E7A606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 00:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xzc5/kQB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796603653;
	b=lw1qAE6KCeT5rrkUxtTIGC+jQxiFp/QbldnQVxT2rE0UZHrRTOw1qQzOAWbOJHzjkp19
	 P36BAQ0+8EwlKRiZggRyEzN2F0ij+vG5nLM/TwdVQdwG35ec+ZOpq5MmEXhkArCW/BnWL
	 S/Er2aLAIo1wqDMhu6DbNipZ1KMaEFtixPxkLX7h8wsteXrtmPba6OBHrFnnHAw4/CF1R
	 KlcagGUP9/UIi4qE4KYmBoaHeNpCP8tGZMtXCMG9SIFOGY+jVaHSmMfHwMz6dfl8FI6jY
	 afDsnBTEkJjULm+Z0Calalmc/Czl3TFUDzDc8uRgBDjN9Ci+ykKpWpvJ8FJFxbIRzlg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796603653;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XCN/cUyJf5PpN2LzTuzZ1z4grw6IgeMAWrZ5WilCKe0=;
	b=Lg1Zb3sDvKTKa+l5VkXguNA0Izx+kAOXbBp43DccklWZhI/BK96v57iRtr330a4RfTg9
	 KAp4qnMmHv8G1GP6GMsUavA1oXF6BWlzzGbcyqIQYa4mciCoMKflfsm8gT7uRBK4FNxpD
	 w52BIshCeOSkOjWN9ThSbzZ/g8czfrjGGGG46zdro5l63UcjMxgPMpMfVpjXQg7BQ/OcI
	 Re2ZJMmayBCgD78jqnXxsgADbqi49Iw6H7+Ey4PyZ0/UW3gBNTYJjZz9J31lRE7WL/tXV
	 XycdfBsns/zDwHR6PcQ1mMrcowJO6r+7wem0+zrnd32GirNT/9MW46e3cFfKfAo85Zg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AEC471F0093B;
	Mon,  7 Dec 2026 00:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603653;
	bh=XCN/cUyJf5PpN2LzTuzZ1z4grw6IgeMAWrZ5WilCKe0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xzc5/kQBULHgqd4pt3uEDkd/d8JrZZJBrAxx4HBLzXObbrzD8Fp5D4emV8vNHm5ux
	 diOvGjN7+HptS/paNLIGJQSvsPhHIdmPcQnuXBo4s7pj9u+ge9lCzbN09lsRbDSf48
	 RJEd647bye27NowTRlY5Xlsyy8j08GvfkFr/Hdj83Vzigatqm98jnE5fp4U8fkxYG1
	 Bx0O7TMxnF7hxFUo8II8bH0xplbI31qtHWCwhgQB9K+b8J5FVCA6MCnwZOmMUgQdLG
	 xojYU3KOTJk2QwI/oyDC97JQ44vThj5GFAUNL3U+7J500rQJAS9dvk41enOI/UCJNC
	 65EsORn7ufCYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A9C450A01;
	Mon,  7 Dec 2026 00:34:12 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Mon, 07 Dec 2026 01:34:00 +0100
Subject: [PATCH v2 1/3] ASoC: cs35l41: Factor out PLL setup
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
Message-Id: <20261207-work-cs35l41-pll-v2-v2-1-da06f19d6e5c@dawidwrobel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1569; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=CEKqYq8v2zngrXCokpTEUXnL3FXdpfaeuc/fbpqUbqk=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSL/me+LLNk9tmty+ojWc4UONv+UZ+pIOaYHfzPfnncR
 xu5zKNrO0pZGMS4GGTFFFn00oL2WAW//P7uxe9wmDmsTCBDGLg4BWAiD2UYGX56TD9T5rR2yiLd
 4BsLImuy0/at5o5Xj1xsNG1ezBz2JjOG/06PclpKrYu03gQerzoyfXf270trZvmFfa12Wfm7Y61
 1ORsA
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


