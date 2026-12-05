Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490846;
	b=oajsBAMCHZvLNZ04U/i2QGdtseCAXLBpp1MTlgxmCjmTnBbBsxAJDG5gfd4W1j2Xqn+N
	 Dc6ZjWfwZFFe58xivirSVUL7wFgg1kFpFLjlrDsRXnzTM3dLdY8EpIHbhBIBNQRwvg/tA
	 0s993E7nWYfVupc5G+lSuA6AGXgBQO8ll6xrWp0N6ieYC+ypPgUVwdJLCFhke15YrTBBg
	 Rjdifp6LxblxsYar7TtP4AevYNfBU73vEeEnLtzWvodnp4e/7pft2+pdpDLFgKcT56rxk
	 oKy4V4O2W0HL65MvruAZ6ASvxPmlmjNnd9+BI/9b4OlRIWYcL163j3hfYWn0ifbb7fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490846;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f/E2WltYrdRwd0flk0OzXMPuTXVVAZwY69QWXUNu6ZA=;
	b=j2H9LAkwLUdReZ1dFYuBhRRIvscC8QQW9IkAVL1nH2OlQAOiiWKXkt/2LDGw9BKud9nt
	 p7TRPKsuJ3yDogRihujHoGHTjC39ezuCZbsbtC1HfeoAPYNWYdd2/096mW5zxrieBQ76p
	 0uWJj9VQ0uRXVOgyhVIAKgrZe60F0EzwgpMjhOkChEnDi3+nc6/yRhh3Yi5jF5TUjVxMv
	 Gcwt5GrzPkiaFS7FWntjFJN+VZnoIYB2MiFbieqnhZ7uzXqg+uuKOydom4VMFv3f1y9TP
	 sZyXPs9GOnPx7okBUL7u4k2lSqdb7zxwo48Ijg7kh4c3L62WFoMH8wfXct0l5AVsZog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7U6E5Bf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041C9606A332
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 17:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7U6E5Bf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796490845;
	b=oKmKa6KOaqukNL6H2080p8VemGnDsjNj7c2kTiwP7hKKUTfaEsJzPVuT+tcsjMTF583O
	 I7h65XCJRWlaB1cqIX1HMz8tldAc6yRxHRTKWr9a0wTTHhEOOtobFzOq8CAjffDsGRLHT
	 mo13s/NfYRQNhbHftbUSboIoGl0NooKMDSv2A7KpXDKu/H/MERka8dbUUbVSkg1qUGmGG
	 8xilnjH0lyaqip3m2y1JBO+zIc7hVpzFaVic9U4vAjAv4nhjnR/3+XhYH778qdBCTkKtk
	 pt8fnDTjkFUzRN0A5GDNKUeS94uSL9A19rU+v4IrslwJ5Qi2Av92ipKDqLDpAv93xoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796490845;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f/E2WltYrdRwd0flk0OzXMPuTXVVAZwY69QWXUNu6ZA=;
	b=ErxDrHvkz9G3QKnI0HEgT8UqDOStpQokEJY/B8rh9nWr4wYECAYm9kZfJ11L2HvfKxsx
	 Q6ETKMKeqZTejyd2OFBq5B2frHk+Z9SxU9AMCfKJHkgHIZdj0iBQCQY4NCWZt1DnXkLt1
	 cde+JXN8ZOBh6GskMDyXaKUc5DLgWBSjgg3k1Eyb2CGzlHn/tbax331ci5s7byTZQlpr3
	 RtbFH40rYSL/i4OiHniFEXuF3wAP4uz3gwsd2T3Z90MS3esgo/7UwaSbQELf7YEsZol5R
	 /iD+cikwpYbEEbVX0XGipQ+SorKzrcONMW3RVUreFvcX5muPpTpgmXyOHSQxDEqG8BQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEC111F00A11;
	Sat,  5 Dec 2026 17:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796490845;
	bh=f/E2WltYrdRwd0flk0OzXMPuTXVVAZwY69QWXUNu6ZA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L7U6E5BfwdlzUa9DE63LWsN+Q4o5VggiZe0HzVcPT+d3PgWiytcs23S33fLa7aAUM
	 Yh2l4q0b3cJSYiS6AVKucfadoVWAZkuaLfxgfuZ97+RVf/4nW2umN9k8ACSKQ3X0rK
	 kNFOBTKMzgNkNN5HjEkZ3Jsi8xb7jWZAZS8u7DHglG0KTIXqd6DLADfJyVeEdeLhnp
	 H0sR2pRN6wQy8ZaCsJHgXvO/H27i37hAXkBlizMPmuUVYFq8hi22sL64Q9SaocgZEk
	 h4YtuBeC1q5TjRdxcbxCtiDS5d7mHMi5+meMGGXqMc4HOtZSLHxAkzIeBPwhZAZPXg
	 B1aMS8xFbuoag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D21F503E1;
	Sat,  5 Dec 2026 17:14:04 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:14:04 +0800
Subject: [PATCH v4 2/3] ALSA: bebob: bound the stream format entries to the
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
Message-Id: <20261206-firewire-avc-bounds-v4-2-d90e91e0088e@gmail.com>
References: <20261206-firewire-avc-bounds-v4-0-d90e91e0088e@gmail.com>
In-Reply-To: <20261206-firewire-avc-bounds-v4-0-d90e91e0088e@gmail.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796490842; l=1412;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=Y+j5JcZ33gsdM1tvTLsay/7AFQyNU/ylDUlF4cNFqK4=;
 b=Ly0PJSHriwA78WXhMJ+0sdZuqoEfITtOLsiPJv4ZJfIoUqtTUtvZ7DCCwOYE9JNGC4U+LQqnM
 /Rc5Sx+jbmoBSotmx43oqtZPnhLQ/tHG0j0e0hJNMNSOeYQTdT7Ie3D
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

Return -EIO when the entries do not fit into the response.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: eb7b3a056cd8 ("ALSA: bebob: Add commands and connections/streams management")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v4: No change.
---
 sound/firewire/bebob/bebob_stream.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/firewire/bebob/bebob_stream.c b/sound/firewire/bebob/bebob_stream.c
index 5850357cb3da..8eceafc70a44 100644
--- a/sound/firewire/bebob/bebob_stream.c
+++ b/sound/firewire/bebob/bebob_stream.c
@@ -730,6 +730,10 @@ parse_stream_formation(u8 *buf, unsigned int len,
 	if (i == ARRAY_SIZE(bridgeco_freq_table))
 		return -ENOSYS;
 
+	/* The entries should be within the response. */
+	if (len < 5 || len < 5 + buf[4] * 2)
+		return -EIO;
+
 	/* Avoid double count by different entries for the same rate. */
 	memset(&formation[i], 0, sizeof(struct snd_bebob_stream_formation));
 

-- 
2.34.1


