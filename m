Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796790890;
	b=OI/PLpR/S+smclfpRMZsWODHa7/Xu03OFEE+r0ImDOFmLL44vBfWcZyW/DRqQmlL3xXH
	 8vLTrjqXMz6O6Hx7iVf/E8VVWZfVR7B+ERTKPHgCFm8QKWT9ywClLO3W2Zhjc9n9eVxWN
	 LoAT9/6eE1RwMqINOyIJ7uPofFCN+rxFGdRRQjRrnqepkR3msg6SuM77r0DtrbSHRM7h6
	 kz1wm16ICz1jXEXxao6lRLQn8GwfK6LJKb/GeOgUmbL8OCSUviBfe+3MeCnXvyhdhIOcU
	 Cf4hU1JRumI5pgK/xmWPgfWPUJ8xPAH4un5MsbeNEdsRP8FpjoKRYNY/NPI0eaZsjfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790890;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=jk8knGaVovco6ka5Yn0GHn6UbrESqHbDiwt3IKL9ON4=;
	b=THvQN+t8hp7+Pgbf7a35zO0V9kVusKl2hL9pX4GGM1kDF2pWTbembrMJ307VHAImJYju
	 2zRrdFjbauU7W7KQoOcy8T3OG3fa3pRtoSzTjnKlDXosFREf5dkVPRTLkPPhqRMa1oUJK
	 00O7Dxsyo609mULW5Z/Iz98Zt3FL/GvZnVxJPDzI+wOMnQSSkgN6n6lb7Gnxl7DMt9FhU
	 a199T52GHE7ArSX9LP2uQEvQiAAn8RNeAtR+o9zJY45X84HvO7LVkNUAjo8UwhCRevm/s
	 QHzwLdZrqaS1UYZuF213pN0PEulkHSXP/nnp8RKeLmMomRXziWIargKUIwht/apbiMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=Fof8HySt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B988606A31D;
	Wed,  9 Dec 2026 04:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=Fof8HySt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796790889;
	b=TmyCxDYm+DfU5zGX9Ok+IqiHrZanOm1hwpDScwpGhKJT6kppVuMw3GkjXP9mLpL2Ookv
	 QmUJM3caDi2+Z+LnMZhL4lvSfgm9UtmEO2Wsv/n52ArLKnkCoX1RP91w6GZ0WlU2VMNGv
	 aRSUllMIIQQUe2O7Daq87qShejoPbuGayCsU9qNoyotC0koasTr1WDpA6am67jcXcUNWV
	 J63VRvvZj38m38J4SO4n0lBxPKUADxlIDzCBzVffknw0xSF3AdCAq608/10dP1nb14ALk
	 lXIy2KmHQVGW4MDj3IJrRnnVnd3jnYFgX8lnkmuTVn1BaeGsscG+aq99S+3OuJ+pDuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796790889;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=jk8knGaVovco6ka5Yn0GHn6UbrESqHbDiwt3IKL9ON4=;
	b=tLxM9us5oArctSpkq+pOu1Cln4nFt4mqAA7J/I/SIHZTH5qiLN8usuigzwdz924pGwZV
	 pChC4j9AFQ+/ZXbljV1KfFNmjQh2sQv+cYdRudf5cJELCx32G+hgT7IaTzgBQldp/Q99A
	 ewNILE6kQeLK2Q23sFt5DJ03IMbniOm7QrsHScYqjcu8wyvbP8cEdc3borDB1pt9+KTXW
	 Xg0nMaDXWUZunaCg84r19UPVht9B5byTPjy1h0kxiU2lTt/KtuLS4qkftxJieQZSw5jth
	 C557qVxFeAf2UvA1eLuJoUwpPoCikHu8aHk9JCtXGfxjnsO2mw1bg7O/V2cowN5+4ZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41A971F00936;
	Wed,  9 Dec 2026 04:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796790889; bh=jk8knGaVovco6ka5Yn0GHn6UbrESqHbDiwt3IKL9ON4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Fof8HyStaMfm4djcO6jI5fgTLkDjaesOFkuhqzvgAkM1DgBVhikZ8idyvXKFnwWfu
	 LFLHzxDtMtFVLtUWTZKnbFoICDnxCZjvgXtHdXJBD44d+hwZniOxqHn3qc4upzLTcc
	 AjpK5c4gVQW2rjdfUoRRkVfIZqLTfyafKCCGBLQU=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C304651702;
	Wed,  9 Dec 2026 04:34:48 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Wed, 09 Dec 2026 12:34:45 +0800
Subject: [PATCH RFC 1/3] ALSA: usb-audio: report mixer resolution in procfs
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
Message-Id: <20261209-sound-rfc-v1-1-da82e842da35@linux.dev>
References: <20261209-sound-rfc-v1-0-da82e842da35@linux.dev>
In-Reply-To: <20261209-sound-rfc-v1-0-da82e842da35@linux.dev>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796790887; l=1271;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=w1oIH9lGzFi3XNAK27tVBCcf0aS1duukjDZpHwGOjOM=;
 b=eMtEM4kRb3yd/+4Tpw7bXhGr9PPCIe1RXrJG+o0SIOemXkN0oWBOTBwsfprC71aAmkA6pcM5H
 VPepZI7ElRxAz7Q70ORrgd+CVoaASwPEm3PKmjjIWGGe8F+QR+oYggi
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

The usbmixer proc file reports the minimum and maximum values of each
mixer control, but not its resolution. This makes it difficult to work
out which raw USB volume value corresponds to a given ALSA mixer step.

Include the resolution in the range dump to help diagnose devices with
broken mixer volume ranges.

Assisted-by: Codex:gpt-6.2
Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
 sound/usb/mixer.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index bc1bdd5c43f5..5cb16cf150bf 100644
--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -3731,8 +3731,10 @@ static void snd_usb_mixer_dump_cval(struct snd_info_buffer *buffer,
 			    "channels=%i, type=\"%s\"\n", cval->head.id,
 			    cval->control, cval->cmask, cval->channels,
 			    val_types[cval->val_type]);
-	snd_iprintf(buffer, "    Volume: min=%i, max=%i, dBmin=%i, dBmax=%i\n",
-			    cval->min, cval->max, cval->dBmin, cval->dBmax);
+	snd_iprintf(buffer,
+		    "    Volume: min=%i, max=%i, dBmin=%i, dBmax=%i, res=%i\n",
+			    cval->min, cval->max, cval->dBmin, cval->dBmax,
+			    cval->res);
 }
 
 static void snd_usb_mixer_proc_read(struct snd_info_entry *entry,

-- 
2.56.1


