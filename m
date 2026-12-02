Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226881;
	b=KU3GbTCtAgcoI8in7nPGpsZLKu8feC+LwuLuO5DhyroW1hftXhPrwgOTNmNUJL4iXj9O
	 HWBDYuAAXXgfk2klOEcCQbjSgML/XXF4VH20okYkHIEENSJuAU3fyuqKQnuEgf9ENrOti
	 NXkyrkEBJDawV0M9j6jdiLtg+5xe0hCnqi95OCE1ALSyUGZLwqq6EFchDsiKV2FvPX/g0
	 3IuW/06BqXtpLe/nL/2G+EZ846j0/48XH3WoexHG45mxb1oDtyCnd/8cxaR9lM7yyuVwi
	 OLv/q6xkTDbrQ9FcZc5K1oakVoEi4zvEUXsC5kIHv/9Lue1dmnaKGnJEpqAaDBoOItg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226881;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=sbcYc4P1WB1v/8Q3COWAbJTiEBLeHjiCWHu4dLC8D4M=;
	b=B4q57hc/PkZ8fyKXYU0gUUkghRUE7XBNIwasaql0OLPnsavdfsMlCSo78WB9E17P78bN
	 U7FXeLHpBINngvFndNVGAN0fqBuVoFTMOvHwlCtKF5gH3QmnE/yKiOLX5+lUIHVGep/vQ
	 FiecO3Za6O+NOmUUGC4kqqMYc/sTZYN8DwVjC1+sFdowPJCl6Y0OTERjMs/vc58qJipKJ
	 8YMsIv/DUSHaO0jsWIEAMDgubXx2y3QiLOlCHS5+zZHnSLdAtg6ZORpfkQgU6XkRiZD/g
	 EXRsCX1wvssvBWUrrzhrgn3jahsupVBszoPzF43SOe6WskPf0zCXzkymC/Xmn4/WdXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UpQQvGf9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kM2QltuF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UpQQvGf9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kM2QltuF;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E237606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E237606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UpQQvGf9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kM2QltuF;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UpQQvGf9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kM2QltuF
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A37921FCBF;
	Wed,  2 Dec 2026 15:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226878; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sbcYc4P1WB1v/8Q3COWAbJTiEBLeHjiCWHu4dLC8D4M=;
	b=UpQQvGf9SPCGxAVnGNXQxm/P7qE6mFJ8VYs9WKQ9dnIdOxDA2VES9exH+zWaWVDyFlFTHh
	ukoh30npLVxfS9hrRNRBsjSzT4Ksc82/9gBpTr4iEbo6Eh3pW5+fyJqLeFhN9nyEtp1Xtz
	YWwIzYxKwN1p7NQCkq0933EYZJC33Ak=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226878;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sbcYc4P1WB1v/8Q3COWAbJTiEBLeHjiCWHu4dLC8D4M=;
	b=kM2QltuFdNCmLeZkVDRTh8MVhRg64/nyNQgQVHP5h5LYVrO8nmFrGW//UfMRVTpDYSr6hd
	1U6Ma2yUW0ZTEUDg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226878; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sbcYc4P1WB1v/8Q3COWAbJTiEBLeHjiCWHu4dLC8D4M=;
	b=UpQQvGf9SPCGxAVnGNXQxm/P7qE6mFJ8VYs9WKQ9dnIdOxDA2VES9exH+zWaWVDyFlFTHh
	ukoh30npLVxfS9hrRNRBsjSzT4Ksc82/9gBpTr4iEbo6Eh3pW5+fyJqLeFhN9nyEtp1Xtz
	YWwIzYxKwN1p7NQCkq0933EYZJC33Ak=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226878;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sbcYc4P1WB1v/8Q3COWAbJTiEBLeHjiCWHu4dLC8D4M=;
	b=kM2QltuFdNCmLeZkVDRTh8MVhRg64/nyNQgQVHP5h5LYVrO8nmFrGW//UfMRVTpDYSr6hd
	1U6Ma2yUW0ZTEUDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 53B0A136AF;
	Wed,  2 Dec 2026 15:54:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id LYgoMT0/EGvqOwAAD6G6ig:T3
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 15:54:38 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH 2/4] ALSA: pcm: Reject hw_params with buffer size changes while mmapped
Date: Wed,  2 Dec 2026 16:54:27 +0100
Message-ID: <20261202155431.720872-3-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202155431.720872-1-tiwai@suse.de>
References: <20261202155431.720872-1-tiwai@suse.de>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_CC(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80

Due to its design, OSS emulation allow switching the access type, etc,
during the buffer is mmapped, but the actual buffer size shouldn't
change; when it's changed and the buffer is re-allocated, the mapped
memory may point to a bogus page.

Add a sanity check to restrict the buffer size change with the mmap,
and avoid the buffer reallocation when mmapped.

Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/pcm_native.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 6d17be7f9beb..7366788de367 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -800,6 +800,7 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
 	int err;
 	unsigned int bits;
 	snd_pcm_uframes_t frames;
+	size_t buffer_bytes;
 
 	if (PCM_RUNTIME_CHECK(substream))
 		return -ENXIO;
@@ -826,9 +827,17 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
 	if (err < 0)
 		goto _error;
 
-	if (substream->managed_buffer_alloc) {
-		err = snd_pcm_lib_malloc_pages(substream,
-					       params_buffer_bytes(params));
+	/* OSS still allows hw_params change during mmap -- except for the case
+	 * where the buffer size actually changes (that can go wrong with mmap).
+	 */
+	buffer_bytes = params_buffer_bytes(params);
+	if (atomic_read(&substream->mmap_count)) {
+		if (buffer_bytes != frames_to_bytes(runtime, runtime->buffer_size)) {
+			err = -EBADFD;
+			goto _error;
+		}
+	} else if (substream->managed_buffer_alloc) {
+		err = snd_pcm_lib_malloc_pages(substream, buffer_bytes);
 		if (err < 0)
 			goto _error;
 		runtime->buffer_changed = err > 0;
-- 
2.53.0

