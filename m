Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797388170;
	b=AENoN8RzneKU5ivloio6Anqk4V5L1Vzt2/xW+D5zABbwQJHrgrJP18mnqfLshxuyR0en
	 JIGXyzP/ytVJ6oi9sA+ul8rvYCNpK/Efm//NZlBhlx6ZQ+xuMXcKpyo701mD6tMUTgu6L
	 ayiqAdVn24DFJtZ5JuCrjnqzEZFIUXMMZFpVEdJarpx/eQ1Ky5LjwzCOJqqO6HmcduugK
	 +60NYxROMGJn0PCyv44V5bwalPJ3OGFjgQO1yzfHXF/V79vFtTuv1Z55ozCkQ0BWwXK/C
	 r8lvRsrHJnylH7ZQCmkejv4RIKhFXE0X1AkyAu0oYNY8WZbPY/3SCaZltV9luJyJVFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388170;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=miaPnf8r53EsXciScrXmivhW9XnmYhY4e9f+E4nkoSs=;
	b=vNbs21VZgU+uVAk2HPkB2E7crXxOzatn437kXBypmQu48TlIPp85l09S+rArp4bw56eu
	 H4zNZkMi38LPDO2AsF3qKH/VKJuDyftqS5r+dKoKcPK+n6COweE1cDJKHLZfCGGbgMxLi
	 WbSmHWPfqE3O80Oj4114Wk6DD18l0xC9w/uLabHjWlImgwffT0d8E86nW4+JQhC3V5GFA
	 OxQjfOAtmxDl4KTacHfrfhEWm3Dag8nu7HYi1wxctZMk3/FBRmKfgpfsnI5YxkkEdp6gX
	 Dg80r+eMf7B6i4eOaTXzxKCE3axNwWisJT2006mP65I75ryNTKaqAB1c6+HcCdX8LHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5n6PI1h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25194606A69F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 02:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5n6PI1h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797388169;
	b=cUuOm4TBWFhsD1WRXePwjo/MPAHKtcx7zdpkxHEjqAYwHYYYNYf82ipv3E7b33X5imxg
	 YNDKF3sy4hsfzrNPIKppKkGTpwaUplVSgEoHMKncUOrcjAZ9fIGL8yNrNct1VCizNIy8T
	 F3fJUZ0RHWT8ADlltcxRjJ7cj+/8bGPTppdhK8b3GNZHhP5fD9O4aGqcN6An7BEwNs8Bs
	 Hc+mPQ/qFrz8itrlBwFuBFoR9vyScoA+PUB50GlxTKyiuiKUy7L22JKIQB0QRmJfbwej5
	 kq5GdICbndlkCv0FupsXlFOs6W+7Kt9zx8633aB+cTAJEE/HVZBfDJI8LrcysJLIK2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797388169;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=miaPnf8r53EsXciScrXmivhW9XnmYhY4e9f+E4nkoSs=;
	b=AnzSCPPIvJKbAf1i/iZvjlZgxXnXBi5qRpHVW1sARydJbE1Yn8WThWSe3u3zQsNyIYud
	 /z7Z8o+HxZEMzaja0O7saH/ltPDU9vjUyBGGYHMm9jraQWnMSOxo6MSk8/+jAtexp1hyn
	 LmxB3gVFnugoGl72ED0vWCw/5MSpdbeeCIYsd43SiPh16q3Xe1myrS0QZkR6aC/Z9yQZl
	 PQMKhNerPNWi1zGR6BbivGjbidoy9JSG9i8J+1TUCb+cDr/+TMV2fm6EGqg0VQdBAEgId
	 ksfy6B66x6wm9NWuWhMIvzpMFn6L9WOCg2/p75y/1btEyNDGogdy92IYf26UPQQPFfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 190141F01569;
	Wed, 16 Dec 2026 02:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388169;
	bh=miaPnf8r53EsXciScrXmivhW9XnmYhY4e9f+E4nkoSs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=E5n6PI1hOLg0Tp8V5BxdcEvgnA8gvzo9brrKo8r8Jf0uEAHyPuSLIiNpMy6VZGKUQ
	 SM6t1j17xTphXYtqSukeSFHWsdZ46SuaWK43bXINlJlo9AkD1ldTPYxOxMdz5g+yxC
	 tJaBCIrpoNEihua3Y0BTlSJkWBEKi3DtjmJvuUxyWVFoidDvuGKSTm2rkU6RvcBEps
	 uzOlYNLCSpZMkt1Dk9VkcfxikYk5LVfab3IZ6dTk1GWAiTt/hnSrkLdRMOB051xIlM
	 rvqnG5d25WuLq6M6d7/gUqVGWFII5nFG8rQXxSy1JsO71JsPgfjz+WKeyyrWqAXavx
	 6eWu3ktAjISGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 724C354451;
	Wed, 16 Dec 2026 02:29:28 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 10:29:19 +0800
Subject: [PATCH] ALSA: firewire-motu: fix zero-size event cache for
 MIDI-only sessions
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
Message-Id: <20261216-motu-midi-only-event-cache-v1-1-2e0d66e37a15@gmail.com>
X-B4-Tracking: v=1; b=H4sIAH73IWsC/33MwQ7CIBCE4Vdp9uwmQLQHX8V4ADqVNRYMtI2m6
 bsLevf4TybfRgVZUOjcbZSxSpEUa+hDRz7YeAPLUJuMMr02uucpzQtPMgin+HgzVsSZvfUBrGB
 Oyhwd3OioAs+MUV5f/HL9dVncHX5uYns4W8Au2+hDm/7Y7Un7/gFJEY9lsAAAAA==
X-Change-ID: 20261216-motu-midi-only-event-cache-0e25024bebfb
To: Clemens Ladisch <clemens@ladisch.de>, 
 Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Takashi Iwai <tiwai@suse.com>, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797388159; l=2035;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=KLY2LdWwje8qcZHBfoUNyyr63+t5lRKedv8wqTZLo5c=;
 b=FzgI+tPyDM7DVtdQZRQ+33u+8ZEj0EgF1avPvhrrmVb9yC69xQvAfNkH5j0QPJW9qKT7jjTxK
 VgKO40ny7ChDZcjPPMqllfVCRbhkGcB8UGe3YR+xPsiSS5I8WQAy5Wl
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

A MIDI-only open passes a buffer size of zero to
snd_motu_stream_reserve_duplex(), so the event cache gets a size of
zero. kzalloc_objs() returns ZERO_SIZE_PTR, which passes the NULL check.

cache_event_offsets() then writes through ZERO_SIZE_PTR and divides by
zero on the first data block. The kernel oopses. This may be the freeze
reported for the MIDI port of an UltraLite mk3.

Use the default buffer size of amdtp_domain_start() for the cache in
that case. The domain still gets zero.

Noticed during an LLM-assisted review of
snd_motu_stream_reserve_duplex(). Reproduced in a userspace harness that
opens only the MIDI port. Not tested on hardware.

Fixes: e50dfac81f73 ("ALSA: firewire-motu: cache event ticks in source packet header per data block")
Cc: stable@vger.kernel.org
Link: https://github.com/takaswie/linux-firewire-dkms/issues/66
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 sound/firewire/motu/motu-stream.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/firewire/motu/motu-stream.c b/sound/firewire/motu/motu-stream.c
index a8e67d12ff2c..56b4dd62459b 100644
--- a/sound/firewire/motu/motu-stream.c
+++ b/sound/firewire/motu/motu-stream.c
@@ -185,6 +185,11 @@ int snd_motu_stream_reserve_duplex(struct snd_motu *motu, unsigned int rate,
 			return err;
 		}
 
+		// A MIDI substream gives no buffer size. Use the same default as
+		// amdtp_domain_start().
+		if (frames_per_buffer == 0)
+			frames_per_buffer = rate / 100 * 3;
+
 		motu->cache.size = motu->tx_stream.syt_interval * frames_per_buffer;
 		motu->cache.event_offsets = kzalloc_objs(*motu->cache.event_offsets,
 							 motu->cache.size);

---
base-commit: e1e553fc1fb67532fe38c48aae9d80851b041b8a
change-id: 20261216-motu-midi-only-event-cache-0e25024bebfb

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


