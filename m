Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796603654;
	b=aE0Dy3porit2us9Q15EwjhzJtlgfDVmAkU4VFHh/0br/MMT0fONnz0nmBySZlBgXLph7
	 8mwMprTk9wE2l91w/jwmSCAly21McyNmuVxDmWFCThac+0h2rZoPGdnjcpJO6CGJsQNn/
	 b0RCTfwvP2jSAnFxK8lLa8YbCqEYRCtGXNXcTeYZPRKhApV8cf+tONTGzrC30U6XeHMP3
	 oBR2mCvrwve+yZlXaCUrPz8gRBzUirnzYO7JX4gqaUOKQ9bB0fF4g5bUKu1I9WF8qEebF
	 cDL/cdbkMz27Ppwf8BSq3Jiei3va8gi87CjE4sg1ia4OvYm37e+ok6E2EPKgrXSHBlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603654;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=tA/waPtXPMLTvMMLe5rvQ/Eup9bi2tBicX5NmyWkNZ4=;
	b=nIoXhSmV1QUrZK+iNlVOaA+ZSbY2HjPYMQrid8kuJ8OJQUKLbde4wV13xOBkLJyixF4b
	 MglVd2fORABSLzgDAFEfKp0GLz3j/F9GtGPuKChXEdLC5/oxqxBPTFo8i/TgBcUjvvLYu
	 yJsu5d0EXCfwT6r75aCoGsddDOh2yu/gXM/HwxHeaH5ewL/7JWmRDp3hcfOxZ3QoZtLfZ
	 93DW7gaRsJeSqUbGUtEXyEkJIP49nc7hfJ92Yle3+JfzOqND6a+bDxw57slpcnxRPkljS
	 Jc7o/Q9nviLsi3Fccr6uw7BajzRI8xH+AGHGN/QvoMfIgDxqd7dzlOBgKqHtY4nwPow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzFZGRQ1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D48606A32F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 00:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzFZGRQ1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796603654;
	b=qaKGvC/0b1pdrP4MqEdD7rdtudJW+3XlAuJOTnci+cui8s9wzWgPTRKJLznujTm1LdZL
	 ucI1LFofzr0R7KDZ917xYivdaEVglz40RBHlFcsYRh0Ml0RswNegnXPBslMPxjl3y37+s
	 luDoyVoI30k03aMbTMI3M8CYBcZbR/G3S5Oetk+dl1szYH4xlIC/gBvzYodR+CQ9YOHoG
	 PKjNgToEk8KRZtkbcpPeyTBTekj6SE6E7BrBD7iakkvAwfU1BeO/xRwbqSmelPKKe+DoH
	 oX3x4y/2VE6PRBilLsr4uEaB9JxUbUT8Da9Uv8ep2143vDG0/bAopYBBnhOWdbWcAdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796603654;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tA/waPtXPMLTvMMLe5rvQ/Eup9bi2tBicX5NmyWkNZ4=;
	b=CBu4djBxix9w/Vqr2YcBAXu8oQu0KdPY9RHV2Gy0mcsgZDU4i6AX7RMXqQOw4WCuZxi4
	 9KSFfcbKMKmKHn227I0TmdKX9TfInA//BJ3QJjjq1RgOEnBy0fGJuB9By4SrgH1gZ18OQ
	 hp+JUlORwXJB1GOzVZXnOHcOpiM7g+ky9vKSXJeIU2v5VHKzbyZPjY3S3K9gXJ1HvwE61
	 /FAFsVHLybbyCDATR04M8HFtPWaYEzjxw5sg8cd6y+wwL4oitvwLAqsttFCK8rY+EHlIX
	 Ks/XAi+9qFNm53Nc9GUB1AeFN/YJktaDsSnoi2Uo82KMoLfAVQQLQAiqRKylI2Zr3jg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAFB91F00936;
	Mon,  7 Dec 2026 00:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603654;
	bh=tA/waPtXPMLTvMMLe5rvQ/Eup9bi2tBicX5NmyWkNZ4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nzFZGRQ1RJCr9EcrpbDVAFsIk8HiyXdGnC0bMWqp+ZLGKsdL2kvcB7D9kwQ6lT7Lp
	 jpPOzA2YnxTJhRacgCilXrlBtn6pJifsUOJjsvwV01/N494m1zKf+fgTHTRmY7RN/H
	 ryCd18k4aMP3dRZvi+Ay6YZlSey86wOmYjV+grw74g0S5uOGphkEgjJ/4soT8TYlFY
	 DM6TxNtJSexd+iGAYqTQhfAvKYz3tf6Foqq1DvMghxxmaO75hn1MPanHTFDcoy4e08
	 TWGfuNfpzE2KW1pyYJtMc0TiFQ8+h2yZu9+RsPP9erCkvYy08lF0xVO0h8Hx6iVMht
	 3UxoifDpwfGtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0BDC550A03;
	Mon,  7 Dec 2026 00:34:12 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Subject: [PATCH v2 0/3] ASoC: cs35l41: Program PLL from DAI set_sysclk op
Date: Mon, 07 Dec 2026 01:33:59 +0100
Message-Id: <20261207-work-cs35l41-pll-v2-v2-0-da06f19d6e5c@dawidwrobel.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NQQ6DIBBA0auQWTsNoFLjyns0LhCwTkrFQINtD
 Hdv6gG6/Yv3D0gukkvQswOiy5QorNAzWTEwi17vDslCz0ByqYTkV9xDfKBJdesbgZv3mCWqWTe
 T0u1k5QwVgy26md6nehsrBgulV4ifc5LFr/73skCOXJu66XRbd50arN7J7jFMzl9MeMJYSvkCj
 934crwAAAA=
X-Change-ID: 20261207-work-cs35l41-pll-v2-6fa4b6a5bd2f
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2122; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=StiNBx9GqNxJgTixiFz9CX7CFJiKVN7NQHPQ328erzg=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSL/vv9NmzCsVjrOT/y9boq18WXPbQ9d2OS8wmHr8dbh
 BjupQaadpSyMIhxMciKKbLopQXtsQp++f3di9/hMHNYmUCGMHBxCsBERHkZGV7+2rTpSmKQZnPU
 V77Vb5WFRZe4nDzHnuso9qB4vmjEgnCG/5nt3ytv7Mlt1N3r1HA19+IM00MP683zIptCp+yS2vZ
 ZgQEA
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com

The cs35l41 ASoC driver programs its PLL only from the component
set_sysclk op, whereas the DAI set_sysclk op leaves the PLL untouched
and configures only the FS monitor. As a result, a machine driver that
calls only snd_soc_dai_set_sysclk() on the codec DAI leaves the PLL at
its 32.768 kHz reset default, and the amplifier never finishes
powering up.

- Patch 1 moves the PLL setup into a helper; no functional change.
- Patch 2 programs the PLL from the DAI set_sysclk op as well.
- Patch 3 skips the PLL setup when the PLL already runs from the
  requested source and rate.

Patch 3 is separate because it changes behaviour on existing boards.
The Intel SOF and MT8189 machine drivers call both set_sysclk ops with
the same clock, so after patch 2 they relock the PLL twice per
hw_params, and patch 3 removes the second relock. It also stops the
relock when the AMD Van Gogh machine driver sets the same component
sysclk again. While I don't immediately see how this optimization
could negatively affect those platforms, I have no means of testing it,
so please drop if you think it's safer.

Tested on a Xiaomi Pad 5 Pro (SM8250) with eight CS35L41 on two TDM
links at a 12.288 MHz bit clock, whose (not yet upstream) machine
driver calls only snd_soc_dai_set_sysclk(): every amplifier powers up
and plays.

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
Changes in v2:
- Patch 3: compare the PLL settings only when regmap_read() succeeds,
  and program the PLL as before when it fails (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261207-work-cs35l41-pll-v2-v1-0-0ac348a53886@dawidwrobel.com

---
Dawid Wróbel (3):
      ASoC: cs35l41: Factor out PLL setup
      ASoC: cs35l41: Program PLL from DAI set_sysclk op
      ASoC: cs35l41: Skip PLL setup when PLL already runs

 sound/soc/codecs/cs35l41.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)
---
base-commit: 92c8b08bb15f44e23aa616700a380293a3eb0c35
change-id: 20261207-work-cs35l41-pll-v2-6fa4b6a5bd2f

Best regards,
-- 
Dawid Wróbel <me@dawidwrobel.com>


