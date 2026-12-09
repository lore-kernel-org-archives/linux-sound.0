Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801832;
	b=s7Le/k4xjc/2XvyI9B0lgNYtGT6uUV0oEmWloNvwXxvabjDyJnPanpSyCMxJHk00SMo0
	 jeKsnvS/u1lW8HFoRqkX8QhwcFeJRYTu/HfgBQ/mZ6f9SVSGeikJUTwrBfaTnhzFVXCHA
	 hdMHls2mmkg/JEOfVUQDtgJpJXkvxu8R8jlsgZXrCRfXUeRD36XOUE3bvoGTOzrQkkrk7
	 lppVk/3EA1zLjzd8l2wCYpvk03DJ2QDEJqD027ZG5gaFx/u0nabaKLXRr7BfBmsQAA39J
	 iOOsBwFBfRnE/2eDOqqwD2t+e58UzTXCfC2a380lyRO60UVEHhsnPLT6Kxd+37YWBvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801832;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qv/8lLpHfKWKf823+eJHpla0I98l20bdMjFSUMvB+pM=;
	b=haomQD/5O0avPwL3sdxAYmq3DDVfTxFs/Vt2BlGdqjOXMPrFB3UuapxnJkEmh0QGR5YE
	 K9G3gepr9B8Q15oQYW7OaC7oIPvdm1IO4GH0QTl7j8QUhLkK/5oQX+RxU+LsOqjO/nsBq
	 y3EM2TbWbb4WknChniDsX4OSoMYwIa+rrwUADNmLgA/DOSi454EuccoGGujxTvl/MgKYZ
	 l1/Vg2QLdl4uKuB6dlsnanqTPmTnbaSXKC8IJAH1mgAFvQHXV733wDxleYRfLBCLeQsV/
	 1xDbQsjnNCmL7Vz8X9MJyOlpFYDvapr/Ei1q+CVuIYPTVQCroyomeCRLi0w5ErMGskw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFb7EdAH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5282606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 07:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFb7EdAH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796801831;
	b=nL4CWB03fVDbUgD40wbcKelEadcmWKb29DIBbQAvKB5nSsrlQsIsw6a1KcWbf8TOjdbn
	 pvgbPoy9ItQBIjggrQRhfWUb6GAer1+OLRbj4KKgFzQ38fCanlBeS8mYixgtjp7mu8PZN
	 9l6TTNq+dIvFe7UdCBfnQ9BOriiDds0IeXWjfQ/BtqRmsXrKLc4e2260qb/mrDTCX6a7m
	 g964M4DhQ/QAoys+9oJZ+gXcJu7ECxKcDP2qKCs0ZtHe3U44Liwo1lb6vZxJ7fvMeAfxX
	 WCZPMBVcpEE1XEix0C0J2s6o4sb11nORhX7+ywXY6mk659M3SbcDO2cAY4cgSe2eTOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796801831;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qv/8lLpHfKWKf823+eJHpla0I98l20bdMjFSUMvB+pM=;
	b=rRgUsIqJ8A8MOrW10CL5sdyYA+Axsv2OD5kZWz/gzePeSShb1K51vxvnYGwM587eSs4F
	 I+c1MzFVT0JMw5VB6oSRxighjZkmjkzm3VKoHa++SPPN8pyUvv4WLTFj44daOcmfoGY4u
	 JbItoLd6PtbG3ChlpFt+WG4StiAZT6aUvbzAWEI+1QI14PabWiL1drGfyxdY4l4dvcjB3
	 IeGLf/G/Fjuabt0ByTpRm6JfJpdHR9ykT01wDoX/RoY+jIxUDV826kPoTcs49XGEzp7h2
	 MIJdO75/fiyxNuvl2A0Pjt468k937EXhBYS8bBxvp93zlE8O3KypADig9K1S3BVKMew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06ABA1F0092B;
	Wed,  9 Dec 2026 07:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801831;
	bh=qv/8lLpHfKWKf823+eJHpla0I98l20bdMjFSUMvB+pM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bFb7EdAHPa6zGEfNeywPPEMFGMzjvN6uIpy6zU0tMaL04Q3InAP8muzAMFSp46x5W
	 aGamfhYJ+Px4V5mqquUtIOnPEy9aFtiNxRCZ46eZY3YqXES/0QN4d9nCHJjNTf65vv
	 hJWprsXy0LkC4G5oMS6WinHr3e26rdH6aA338PdLPOTL5V94hF/bRiINXt5nrU9DV5
	 ZCql9ueuEoc1mQmodXmXQZPaOjKMsM0ZpBUrCxzDolvyc4Fu80kaR59jzkzBzlBXde
	 MtIzZsDT85LGd1j2ZbrCHZmdWfUY+zH3w4upLEMoo0UjJKRxV6B+mMhuADsaOaypE8
	 h9elHe+U/3VXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D14051794;
	Wed,  9 Dec 2026 07:37:10 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH v7 0/3] ALSA: bebob/oxfw: bound AV/C response walks to the
 response length
Date: Wed, 09 Dec 2026 15:37:09 +0800
Message-Id: <20261209-firewire-avc-bounds-v7-0-f7676b006292@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIACUFGWsC/43OwW7DIAwG4FepOM8VJCQ0PfU9ph0MmIZphQpS1
 qnKuxe6SzVN0w4+/Jb96b+xTMlTZvvNjSUqPvsYalAvG2ZmDEcCb2tmHe9G0fERnE/0WQewGND
 xEmyG3krV9YhOSGT185zI+etDfX37zvmi38ksjWoXGjOBThjM3Fa5OeBigkDXpR3MPi8xfT16F
 dmgvysUCRzsxGkSxPluR4fjCf3H1sQTaxXK8A9jqMbEtXCKBjS9/WmMz4b63RirobBXKCRXtc+
 zsa7rHWoEI/1xAQAA
X-Change-ID: 20261206-firewire-avc-bounds-3d4723aaf14a
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796801829; l=2257;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=2w+qAwOeeHC55LCwghuSw0Y6CrDdbQxZdg7rR2wI+xI=;
 b=Wgbn0Spmtx1/ZG0NvCdh+hH5cP0J0xa/cbA6RqdAFjCd09ccEzqIMRATNr/e8XpAo1/JPhrzr
 JksI4yoqMryBBHQqrMYllb+LP8z2t4yusWfz6CFuXJzWqdQoIpTc8tQ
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

Changes in v7:
- Patch 3 checks the entry types, the rate and the channel counts in
  check_and_parse_format(). snd_oxfw_stream_parse_format() now only
  fills the formation.

Patches 1 and 2 are unchanged.

v6: https://lore.kernel.org/all/20261207-firewire-avc-bounds-v6-0-7a37a140790e@gmail.com/
v5: https://lore.kernel.org/all/20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com/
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

 sound/firewire/bebob/bebob.h         |   2 +-
 sound/firewire/bebob/bebob_command.c |   5 +-
 sound/firewire/bebob/bebob_stream.c  |  19 +++++-
 sound/firewire/oxfw/oxfw-stream.c    | 122 +++++++++++++++++++++--------------
 4 files changed, 96 insertions(+), 52 deletions(-)
---
base-commit: 9cef9067672e1bdd71b397264d03515ffed099f7
change-id: 20261206-firewire-avc-bounds-3d4723aaf14a

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


