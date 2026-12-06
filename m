Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578459;
	b=IKFfAdgM5wbLIASwCqUbYvJCBLpsER8mKbDVVefm604XO62sn8pmK6cw5BhmBd91m6uV
	 OfnhlJTkVYg9igZ87nDkfToQkFnoKmFHozlt1pY3ykMQcDmG59KoHK85wP5lkLpPYf2/l
	 uO0kPqnqi9i/5s67FHpkyucZGsTYJDmYrciEGqs6kOvWEs5CjxSre4jyJzbZc8tBNQcKu
	 mCF9Q8JD0TWC5kGmuHfLsXBj8R6I7x6AjegI1ttDbYXmuRy17Ca5FDbNH7QmHcRVEhIfz
	 IwFB4+BWo4i3daUa3eSFeamCjDVH5MdV5Ln3niyjNm2/qJa13flWq5dHjphOCd/sk5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578459;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=mXUvi3Xfo/oJSRInV6EB7I7Np77DaVoL44GSMPjA/o4=;
	b=FMya+tmjUOfdPhKQRKg9j1cHShIyGEnONq37bILtEc88xtbkOKCFyJ/kezVov06lsIiv
	 wk9WeJgaoogB0ogZcgzDakNR/P+Ygn3W4n0H0ArhCAXpkgHWSTekt0pybA3URqymwClHw
	 i//+WhxjhH/J9owW8TZQFlVBJZxHDcVQf8Tf+nUew79v/E3QYkN8Ovr15nN4TCsCLmdA3
	 hm//Gv3MUHP3ChHcmwOyZu+/oh2aur0hf2x27098NuUHBvy1QUSroh3lDVJdQytas+KFw
	 vdJsUNm2dBrGnUhTm7/81gO8z8wkuhGkf7qszAemK584dEuahF01Z4MfVqoHQtZOXTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qKs+egSU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vi0t7gKs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qKs+egSU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vi0t7gKs;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6B7606A324
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6B7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qKs+egSU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vi0t7gKs;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qKs+egSU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vi0t7gKs
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8A3792253C;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mXUvi3Xfo/oJSRInV6EB7I7Np77DaVoL44GSMPjA/o4=;
	b=qKs+egSUfQWD+dlqtIer7HUKm0J+F1o7sObJtN34NsQyfXTqKMK6GVzQNcmuyTS1951ne7
	cppOHco+0d3wkX01VNoPrAI0+6igfd/fHDovXb/bwVhEAyReBmCaFNDk45mpr6mREUiZm0
	7UYHRQ9PlB0zkITHoN7MfUnH1laiR+g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mXUvi3Xfo/oJSRInV6EB7I7Np77DaVoL44GSMPjA/o4=;
	b=vi0t7gKsWYbxmgGt1XI6pVo/Hna+s6tOALbZNMj2fx1elgx6jsY1enycKV3+AkLftyu6rq
	YuJHxFVYrEP6DVAw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mXUvi3Xfo/oJSRInV6EB7I7Np77DaVoL44GSMPjA/o4=;
	b=qKs+egSUfQWD+dlqtIer7HUKm0J+F1o7sObJtN34NsQyfXTqKMK6GVzQNcmuyTS1951ne7
	cppOHco+0d3wkX01VNoPrAI0+6igfd/fHDovXb/bwVhEAyReBmCaFNDk45mpr6mREUiZm0
	7UYHRQ9PlB0zkITHoN7MfUnH1laiR+g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mXUvi3Xfo/oJSRInV6EB7I7Np77DaVoL44GSMPjA/o4=;
	b=vi0t7gKsWYbxmgGt1XI6pVo/Hna+s6tOALbZNMj2fx1elgx6jsY1enycKV3+AkLftyu6rq
	YuJHxFVYrEP6DVAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 486E1136E6;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VyAjNJecFWtFeQAAD6G6ig:T3
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 17:34:16 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v2 2/7] ALSA: pcm: oss: Prevent mmap while reading/writing
Date: Sun,  6 Dec 2026 18:34:04 +0100
Message-ID: <20261206173412.2111488-3-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206173412.2111488-1-tiwai@suse.de>
References: <20261206173412.2111488-1-tiwai@suse.de>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

A concurrent call of snd_pcm_oss_mmap() during reading/writing may
lead to a free of the currently-used OSS buffers.

For preventing it, just add another sanity check of
runtime->oss.rw_ref (under runtime->oss.params_lock) in
snd_pcm_oss_mmap().

Reported-by: sashiko-bot@kernel.org
Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index b8b44faeeeb6..a6537dc9b448 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2940,6 +2940,11 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	if (!(mutex_trylock(&runtime->oss.params_lock)))
 		return -EAGAIN;
 
+	if (atomic_read(&runtime->oss.rw_ref)) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
 	if (atomic_read(&substream->mmap_count)) {
 		err = -EBUSY;
 		goto unlock;
-- 
2.53.0

