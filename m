Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758589;
	b=GarvQW1hVvKDA05l93qiJpWVzaP+c4S/jVybSml6XfgMJDpgppKIkJAxFypEo21tHHEg
	 HI7rjfQVQVrdOfJPMV0CZ4cTRdWkpAHdCvynb3Ld7UU642eGpilcZih3vWTFsDaMafBuu
	 63a0dwR19/kmdTahGdBh/gWPiM/7u9gOL0RYiiesng7x8rLiFzqLxxB2IMu6vEGHcF637
	 cokePMW/UhZv0gMQ9Xw9fUclN6teR2QMb80nEWNJefKsB8Qu3Mv5eTbl9WF6XNIYXrb8e
	 WEy12DNm26FX5ckTf7PiW/p9ClvC3pbKLpYKrm0z3U/i5//8v4+wSaf1ulMVcG/mTPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758589;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=AyDcjvJpPNoMi4UTfIwU9vtVXLY4OuRobLz/ICjMw2k=;
	b=C+EinRj1cIvPFNk4HVwo38l1AX1NrD8j510wi8BNqZJPAkjpJMWca+VgpXRG0u7FdWOC
	 MwXO9+bgbdbQFyzBf5IhkseWzX/l4R9dIVMCf3ts5pNYs9+/MUDKzSvM9krIVIRtEbPlY
	 leU5Nahij3fL3hzO292NgExGZLGVpuMPNAs6NAHrcDSeAufdawkj6ZmzT+ivTlQc6RsSd
	 Zx1k8MzWvsnOqIhBpib+sHW/aw/XXqaSS/tq7cHRC+3/fq5Brln4O1lPkuUjyC9ZauzDQ
	 zUexz0rqEI0bFebeDAGGXxG+hMPlcneJPGQ/gtn2Jy+PmkpTzjMBwjIRQB6VJKu8X2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BnKtAxR0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t9igqHgC;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BnKtAxR0;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t9igqHgC;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9AD606A682
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C9AD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BnKtAxR0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t9igqHgC;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BnKtAxR0;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t9igqHgC
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D26BB33799;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AyDcjvJpPNoMi4UTfIwU9vtVXLY4OuRobLz/ICjMw2k=;
	b=BnKtAxR0GPuM6RxxNRguKktiy1cKpEnYs1q+LMiYR3X42fe39nYvm6RsjBKiIFZmUHGJtX
	QaxgUzGsN9VTHwS0js2VuN0D+oI9GmRIdA+ptMy0VUz3yDfXOS6MWwLEOf6xUIJ4/Fms8v
	0eA+zqKLhaSt519ERjyeYbtj2KpM2Ko=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AyDcjvJpPNoMi4UTfIwU9vtVXLY4OuRobLz/ICjMw2k=;
	b=t9igqHgCP4NuswnQ/PRFjIKesj+qRCiGnzSmk5/KNXdHjC0WhWBichUM3KXkJr9xlIw2Em
	sQxCpWIiQPRUPzCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AyDcjvJpPNoMi4UTfIwU9vtVXLY4OuRobLz/ICjMw2k=;
	b=BnKtAxR0GPuM6RxxNRguKktiy1cKpEnYs1q+LMiYR3X42fe39nYvm6RsjBKiIFZmUHGJtX
	QaxgUzGsN9VTHwS0js2VuN0D+oI9GmRIdA+ptMy0VUz3yDfXOS6MWwLEOf6xUIJ4/Fms8v
	0eA+zqKLhaSt519ERjyeYbtj2KpM2Ko=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AyDcjvJpPNoMi4UTfIwU9vtVXLY4OuRobLz/ICjMw2k=;
	b=t9igqHgCP4NuswnQ/PRFjIKesj+qRCiGnzSmk5/KNXdHjC0WhWBichUM3KXkJr9xlIw2Em
	sQxCpWIiQPRUPzCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4788A13A22;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T10
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:26 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 09/12] ALSA: pcm: oss: Use snd_pcm_lib_get_and_xfer() for snd_pcm_oss_sync()
Date: Tue,  8 Dec 2026 20:36:18 +0100
Message-ID: <20261208193623.58899-10-tiwai@suse.de>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208193623.58899-1-tiwai@suse.de>
References: <20261208193623.58899-1-tiwai@suse.de>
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
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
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

The silencing in snd_pcm_oss_sync() used snd_pcm_lib_write() and
*_writev() helpers, but those don't take the proper buffer_access
locking.  Replace with the new snd_pcm_lib_get_and_xfer() helper that
does both locking and transfer.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 10db15879311..a973ce5c754f 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1720,9 +1720,9 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		if (size > 0) {
 			size = runtime->period_size - size;
 			if (runtime->access == SNDRV_PCM_ACCESS_RW_INTERLEAVED)
-				snd_pcm_lib_write(substream, NULL, size);
+				snd_pcm_lib_get_and_xfer(substream, NULL, true, size, false);
 			else if (runtime->access == SNDRV_PCM_ACCESS_RW_NONINTERLEAVED)
-				snd_pcm_lib_writev(substream, NULL, size);
+				snd_pcm_lib_get_and_xfer(substream, NULL, false, size, false);
 		}
 unlock:
 		mutex_unlock(&runtime->oss.params_lock);
-- 
2.53.1

