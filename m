Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796553057;
	b=OiICQ/aMiEzx06SUyjN5/au5OP3UwJrt4v+8CTRWF96IJmrbgybVi/GFCdnwXyns8K3v
	 ZtdcjKKkIxpacFv1Jlx/UUQftwujK1jiTs8sh2R6vNK47ivY5VG5kK3QMPrbjaf5beJ4K
	 XOAkFHsH6YZ/5Pki9WhQfwXkP4/W70q0D9uSmTQmcTSoLph2NIRNjJ9FwQR4jKppHXAyC
	 24DWbywkXOmuJCQuDQPSTbbM0xPtxBAu6GfKg9X2mi6ezZ5qY+uczxwEg77+oB9KO3xIe
	 4caWq/yr5X7xVvGVmhK2jQCcerrzLhdZcigGpEoDwUUP0BTkp04mP1VWlA6VvjDIYhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553057;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ZSUd/2riy3vL0R/hwCqkm25fBLuWUXsmuQvjvtpcj40=;
	b=4mSS2VlpDUO2KuwjGrbrxOhfnWRxQ9XHdBfGTINYUBorGTQFqEMKP7tul4prmgOyPEWJ
	 Fs431+xZDGML+eYR3+vSwvvSeiuL3CDSuq1NIPqXm/Pbjy/YQYA8ZOHB3HTl85hjh32gF
	 u3IGBRtdDdGFTC3i5EXfReBqCTNCiKd/xevum3+j/bz6nZvxgNDGIpML0LGrJ6wbP9LnC
	 ZFkviCPHKkuHgrE9U+ub4YDvbeFMaNwL4j86/wEs9AQxOdG2KRat+Lag3sg9cPbVBFwJ8
	 l/lg1+y+qPCpS4E0f8w16Cz9gkxQ5mOR29Hqt421bDXAOFRHlWMAwvkHa4E0kqCGfmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=livV8cCM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EA9606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 10:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=livV8cCM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796553056;
	b=Mezc257VzwZKf5UyrzSmLWnBPpsrEBxp0PO430aqSFcnbHcCVucnAeRka4GY0hqkdg4T
	 PbSuEFkW5pLqLN+20fbZcCrVCu9y2p1Zusm+OeprVSddznreTXtymj3oES+PClpY4qo5G
	 Ikl1MrjC7FpcsrH7Xgm3qXb5DQZwwZ5+szz8ZRW1LYl+v4V35e/61CdeQTxbbUbg+/Axi
	 I1HWXND/xY+2Z7yubwtCT65sAGqpXwm5dVTANtU3sKQ26WoDRFAHfE+ETUPul3HV6MWE4
	 CRbH/vbrLR5uTMyzrwuUoFJNFXj7TWR3mbNkZfqcBYhVX3f61DOttBR+7mXGPaojeOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796553056;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZSUd/2riy3vL0R/hwCqkm25fBLuWUXsmuQvjvtpcj40=;
	b=GDCKvF6CBky7kh71GA4rt5fdIhNBZ62eJgdZveJ8R7dI8uHCu/jujhe1gp+viH7R5y9i
	 erMqXb67jC/OP58j6d9+AwAqfmomWOdj7zzFiBDkBO2hk24nbOMYWnp+rc7RgLPAfcTKp
	 7G+TjuH3UJqDUCYhDGyzsAa2SLhRtu4hgeTIFKwrqjGg5y/VwRAr0d6E4cgvOEw5og0AG
	 9D82lCu6wqnSIJP/SFYToh/JwcUYQnCXC/+8VHxrTwQw/O0piLj0BDHjzZvbNnlVBQ0+Q
	 qbfMMngEpqTCxlxOl2xiTSfFis0AuCkmJidMnqvAgvWOBYHcRBGIybFw8CsL1D81Kyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24C8B1F0093B;
	Sun,  6 Dec 2026 10:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796553056;
	bh=ZSUd/2riy3vL0R/hwCqkm25fBLuWUXsmuQvjvtpcj40=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=livV8cCMmfe8TDUuh7MM9LIMIDSS3YM0XGxdB0cylOETBP83stspPRg5X28BpLm3p
	 U+z5TstxNEvpk2ldP361nRnanL73L9FFtBjWo1rWOalNsTIPMbjLJh8yMnCaNi65jM
	 bj2a9S0jVlvQvdSkUtdHeE6coC/mswGmzM34X3jLtpYvQbYp+l/WN/LAw8FVHLnVJQ
	 bOmNHAYvgM+FMzlr/23Tke85tJrxleNDp6PPRwZbuhRKXXAVKYd8IyUsvIv3rWs7py
	 3Wf2RNsoHtCOsaP2Km6UpoYOf4kOAyOJVTasHKUq7TE+rMs2nZg4ljnEZ6CJFNdanZ
	 XuWmO6HCvyS0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7AE2650701;
	Sun,  6 Dec 2026 10:30:55 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH v5 0/3] ALSA: bebob/oxfw: bound AV/C response walks to the
 response length
Date: Sun, 06 Dec 2026 18:30:54 +0800
Message-Id: <20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF45FWsC/32OQQ7CIBBFr9KwdgylWFtX3sN0QWFoMQoGWqxpe
 neh7l3M4k3+f/krCegNBnIpVuIxmmCcTXA6FESOwg4IRiUmjLK6ZLQGbTy+04GIEno3WxWgUvz
 MKiF0yQVJzZdHbZbdeut+HOb+jnLKqpzoRUDovbByzK+QPaCdB4vLlAOjCZPzn31X5Fn0f0LkQ
 EG1FNsSKW0avA5PYR5H6Z6k27btCwoK8njpAAAA
X-Change-ID: 20261206-firewire-avc-bounds-3d4723aaf14a
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, Takashi Iwai <tiwai@suse.com>, 
 Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796553054; l=2048;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=yKLTfhy9YkSDK3xc8hxTOdr3JKDQy6hnSekEFTWeaHk=;
 b=pKyEdnZMc9kK0a+u4I9O8PDlJp0PtvKRXweZ4nJqGMeBfZVnW3t1knzk/EvWYi2EqRCcpERpl
 TXeolFfsWwVDvxfP8vHDarQNajDazehCC9DPVS61F65xn2UtfQzoEFD
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

The BeBoB and OXFW drivers walk three AV/C responses by counts that the
device puts into the response. None of the walks is checked against the
length of the response. A count that is too large reads past the
response buffer, or later past a stored copy of the format.

Each patch rejects such a response with -EIO. A complete response is
handled as before. The formats in the Griffin FireWave dump at [1] pass
the new check. I found no such dump of a BeBoB device.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on next-20261116.

I used an LLM to help write the harnesses and these patches.

Changes in v5, both from the Sashiko review:
- Patch 2 checks the length before it reads the header.
- Patch 3 keeps one parser and checks the length in a wrapper.

Patch 1 is unchanged.

v4: https://lore.kernel.org/all/20261206-firewire-avc-bounds-v4-0-d90e91e0088e@gmail.com/
v3: https://lore.kernel.org/all/20261202070452.732525-1-maoyixie.tju@gmail.com/
v2: https://lore.kernel.org/all/20261130104949.2216908-1-maoyixie.tju@gmail.com/
v1: https://lore.kernel.org/all/20261125121238.1602172-1-maoyixie.tju@gmail.com/

[1] https://lore.kernel.org/all/543FD6AA.5080004@sakamocchi.jp/

---
Maoyi Xie (3):
      ALSA: bebob: bound the channel position walk to the response length
      ALSA: bebob: bound the stream format entries to the response length
      ALSA: oxfw: bound the stream format entries to the response length

 sound/firewire/bebob/bebob.h         |  2 +-
 sound/firewire/bebob/bebob_command.c |  5 +++--
 sound/firewire/bebob/bebob_stream.c  | 19 +++++++++++++++++--
 sound/firewire/oxfw/oxfw-stream.c    | 18 +++++++++++++++---
 4 files changed, 36 insertions(+), 8 deletions(-)
---
base-commit: 9cef9067672e1bdd71b397264d03515ffed099f7
change-id: 20261206-firewire-avc-bounds-3d4723aaf14a

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


