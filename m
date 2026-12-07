Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635639;
	b=n2P9n2NsXAbH9iStHh5C1K/04TJOAGnbSB0o6dqr1W/Lr8lJCM0uUWdGXCzVwPclfzhi
	 Lr+UmQlKuRiB1AgJmq5uyc3ReuzM5LMK+TUT6A9f12zufUX5FUBN9r4dqRBdnJCXAhJz+
	 s/N98jrPsK1p3vbu7YE1iP6A/zYmUn2ml7Cp3CWGZW8v8YzbpZtc3rZEznmcsEmh2He1Z
	 TmBWIh7dHmI62ZM90AYeQFurqWzkujxp6edUKClFkbzQtm5B+nc2NLQ0oJmkRP+raxDDM
	 hhuHYJZLWn0xXmLHJaMiIZqVS4AzWkivbWt9mP/gH6ERjQDBR2dVpk3UBKGzmjJfKzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635639;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jD+l5SUr45XUIP0lfHHa5PLU1GcWmpzhLRpSIcnnyEE=;
	b=JRq3O4fXmkckxcVScftMJOulTC789wHhRSGLJuMceMD0Dy/ErDZI8TmX9j7DEJZnvyYT
	 1xnShJJe9TEe8N3g1BfqH1PeHaMo+i9ItUb8Fjj9YHYa0uhIDed32E5/wQsluK1gdUPfG
	 HPiTd9xAmvaktBfsd5QQP/xmu8tuS/IFH/fMKw/KTBU8g7v5DpxSf+RV0ftg5C943jVd7
	 2Y+6YOZz3+t3hu6hjkSpvdVhjCLjmR/SReelZcOzYxuvUewpTkAQXSXCYSpawM5mttcxG
	 XvCSAbQKkVK44VlKAwa2Mx/XbFOMd6IiEBZAu9qUw1rQFgEYX8h18r35mnV3fI+4wjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAfUCS2d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44951606A33C
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 09:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAfUCS2d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635639;
	b=nzrDNMCdcGKRJuMQbRa7809PmL8+vao0MwIwl+rCTBN+2B/NQCUWYgbm5Hi8A0uRN5RY
	 YHzPoUL3pHXQDVZgmzkd4GXdTdI3BX/4b7NqNHaj5XFHcLtRiWGZ54fM+zHvX0Vpc6CmC
	 twEcfx1j583KxrdYqHb5dirpayrAEUIsZH7kWqVCmDoPV4bOsvAjg2YBf9ufs2C+kp2Kw
	 DIcxG1ohEh2qSqrC9Aoh6HGVAfep3agIXrB8ZORWtMPYV44DPIpTnS6WHuF758m8OC4Oz
	 pcV+US5vOEYYm126IoLQayc5g3fgnvocGw87nNREoyVC8stAo1zYAvYzIKhc62C8p+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635639;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jD+l5SUr45XUIP0lfHHa5PLU1GcWmpzhLRpSIcnnyEE=;
	b=OGx/a6kfrPy2HUm4JHd9jB/iH6XA0uf3vKKcFD3roJMa834oKhLuIQpnq71ZYsKARnu0
	 YakZLoa14i6muF6N+zHimmU3dc5JdkZrd7ibMtt3LFzLuwivVeSOkxIzhI3VOG/wk7VR1
	 aExT77ik7ECritlWodSjQ1WJckN7JIJiuPv9MAf6qZRUqw/qMMkCGsI0QnoJlHJgm+VJm
	 vCH2QpHQF9cKUdg+JJK/ODEd0cZ9Ps6R9KZ9HNZZUQltYFa2md4JvSHkidzWAkpw1z/J2
	 gMFXR29RP2Xw1U12vWpYTP53YUSVSQ0mmWJgBpUiYoUu2zzBPfF6XkroXcIF9y26/Eg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C0351F00A12;
	Mon,  7 Dec 2026 09:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635639;
	bh=jD+l5SUr45XUIP0lfHHa5PLU1GcWmpzhLRpSIcnnyEE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gAfUCS2dS/5DCEDYH3Wz3ul410K+z483dNGlKm2GmlCbrWGdbQ4UzqzJ6/4eYX5Wx
	 Ps5abQClGo3qL0wRNcSO1JCI9uZ9rXd3gXbIvOFME0nzxbVUTT+7vvwbmxRxTZv0GD
	 tIxjUxjK1zqa5qkYoRVxZqyYWvl4s1AWUV+pemexWjiAaBbtkU7FnkT/N+rDshDSC/
	 AvtSLprDabyOMll089dLS6vnt2VbIahppinvMl1rsMSKnrfy5CNgAZGYF62v8R/yRN
	 QEcIO8jWZ6bHIySAobi61kL3RzwD7vMBlojuKQAXqdJYbKfVmIEq3eC8Svnn0piIiV
	 GTNDT/Olx+Ixg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89EAF50C15;
	Mon,  7 Dec 2026 09:27:17 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 17:27:17 +0800
Subject: [PATCH v6 2/3] ALSA: bebob: bound the stream format entries to the
 response length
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
Message-Id: <20261207-firewire-avc-bounds-v6-2-7a37a140790e@gmail.com>
References: <20261207-firewire-avc-bounds-v6-0-7a37a140790e@gmail.com>
In-Reply-To: <20261207-firewire-avc-bounds-v6-0-7a37a140790e@gmail.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 Maoyi Xie <maoyixie.tju@gmail.com>, Jaroslav Kysela <perex@perex.cz>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635636; l=1768;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=NdkYj/XHYFDue+XPWVt4MyHjaAat1EasAhvL6YZdgIg=;
 b=1ggcHAnsMUdwVvUaZEuX0X2mw8sOMhJmxaHmCGTob0IKFzlFhQIyEOrUzQegZnq45mAA36GTO
 HXc4ShflHeQAfvHb8269+SssmqoTxosNkHa4iU42vc0/9g/FECYCqLX
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

parse_stream_formation() takes the number of two-byte entries of a
stream format from buf[4]. It ignores its len argument. A count of 62
or more can read past the 128-byte buffer. A smaller count can still
read bytes that are not part of the response.

Return -EIO when the response ends before the entry count or when the
entries do not fit into it.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: eb7b3a056cd8 ("ALSA: bebob: Add commands and connections/streams management")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v6: No change.
---
 sound/firewire/bebob/bebob_stream.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/firewire/bebob/bebob_stream.c b/sound/firewire/bebob/bebob_stream.c
index 5850357cb3da..0cf6304028c7 100644
--- a/sound/firewire/bebob/bebob_stream.c
+++ b/sound/firewire/bebob/bebob_stream.c
@@ -714,6 +714,10 @@ parse_stream_formation(u8 *buf, unsigned int len,
 {
 	unsigned int i, e, channels, format;
 
+	/* The response should hold the header and the entry count. */
+	if (len < 5)
+		return -EIO;
+
 	/*
 	 * this module can support a hierarchy combination that:
 	 *  Root:	Audio and Music (0x90)
@@ -730,6 +734,10 @@ parse_stream_formation(u8 *buf, unsigned int len,
 	if (i == ARRAY_SIZE(bridgeco_freq_table))
 		return -ENOSYS;
 
+	/* The entries should be within the response. */
+	if (len < 5 + buf[4] * 2)
+		return -EIO;
+
 	/* Avoid double count by different entries for the same rate. */
 	memset(&formation[i], 0, sizeof(struct snd_bebob_stream_formation));
 

-- 
2.34.1


